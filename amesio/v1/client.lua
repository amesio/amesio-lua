-- Copyright (c) Amesio <support@amesio.com>

--- HTTP client for communicating with the Amesio API.
-- @module amesio.v1.client

local Errors = require("amesio.v1.errors")

local Client = {}
Client.__index = Client

Client.version = "1.0.8"

-- One product a caller names in front of the SDK: name/version, each half an
-- RFC 9110 token. Every punctuation character is %-escaped, so none of them
-- reads as a pattern item.
local TOKEN = "[0-9A-Za-z!#%$%%&'%*%+%.%^_`|~%-]+"
local PRODUCT = "^" .. TOKEN .. "/" .. TOKEN .. "$"
local MAX_PRODUCTS = 8
local MAX_PRODUCT_LENGTH = 64
local TELEMETRY_DISABLED_ENV = "AMESIO_TELEMETRY_DISABLED"
local CREDENTIAL_HEADERS = { ["x-api-key"] = true, ["authorization"] = true }

--- The well-formed entries of user_agent_products, in order, at most eight.
-- A malformed or overlong entry is dropped rather than raised: a library that
-- passes an undefined version must never break its users' requests.
-- @param products table|nil A sequence of "name/version" strings.
-- @return table
local function valid_products(products)
  local valid = {}

  if type(products) ~= "table" then
    return valid
  end

  for _, product in ipairs(products) do
    if #valid == MAX_PRODUCTS then
      break
    end

    if type(product) == "string" and #product <= MAX_PRODUCT_LENGTH and product:match(PRODUCT) then
      valid[#valid + 1] = product
    end
  end

  return valid
end

--- The caller's products, then the SDK, e.g.
-- my-crm-sync/2.1.0 amesio-lua/1.2.3.
-- @param products table|nil See options.user_agent_products on Client.new.
-- @return string
local function user_agent(products)
  local agent = valid_products(products)

  agent[#agent + 1] = "amesio-lua/" .. Client.version

  return table.concat(agent, " ")
end

--- Whether AMESIO_TELEMETRY_DISABLED is 1 or true, in any case, spaces ignored.
-- @return boolean
local function telemetry_disabled_by_env()
  local value = string.lower((os.getenv(TELEMETRY_DISABLED_ENV) or ""):match("^%s*(.-)%s*$"))

  return value == "1" or value == "true"
end

--- Create a new Client with the given configuration options.
-- @param options table Client configuration options.
-- @param options.endpoint string Base URL for the API (default: "https://api.amesio.com").
-- @param options.api_key string|nil Workspace API key, sent as the X-API-Key header.
-- @param options.access_token string|nil OAuth access token of an app, sent as
-- "Authorization: Bearer <token>". Give one of api_key and access_token.
-- @param options.headers table Default headers to include in every request.
-- @param options.timeout number Request timeout in seconds (default: 30).
-- @param options.max_retries number Maximum number of retries (default: 3).
-- @param options.retry_base_delay number Base delay in seconds for exponential backoff (default: 0.5).
-- @param options.user_agent_products table|nil Products that name what is built on
-- this SDK, each "name/version", sent in this order before amesio-lua/<version>
-- in X-User-Agent. A malformed entry or one over 64 characters is dropped, and
-- only the first eight are kept.
-- @param options.telemetry_disabled boolean|nil Send no X-User-Agent, and
-- ignore user_agent_products (default: false). Setting the environment
-- variable AMESIO_TELEMETRY_DISABLED to 1 or true does the same.
-- Headers passed in options.headers are still sent.
-- @return Client
function Client.new(options)
  options = options or {}
  local self = setmetatable({}, Client)
  self._endpoint = options.endpoint or "https://api.amesio.com"
  self._timeout = options.timeout or 30
  self._max_retries = options.max_retries or 3
  self._retry_base_delay = options.retry_base_delay or 0.5
  self._telemetry_disabled = options.telemetry_disabled == true or telemetry_disabled_by_env()
  self._default_headers = {}

  -- The SDK names itself only in X-User-Agent and never sets User-Agent,
  -- which stays lua-http's own. Header names are case-insensitive, so a
  -- caller's X-User-Agent in any case replaces the SDK's rather than racing it
  -- in an unordered table.
  if not self._telemetry_disabled then
    self._user_agent = user_agent(options.user_agent_products)
    self._default_headers["X-User-Agent"] = self._user_agent
  end

  for key, value in pairs(options.headers or {}) do
    for name in pairs(self._default_headers) do
      if string.lower(name) == string.lower(key) then
        self._default_headers[name] = nil
      end
    end

    self._default_headers[key] = value
  end

  self._default_headers["Content-Type"] = "application/json"

  if options.api_key and options.access_token then
    error("amesio: give api_key or access_token, not both", 2)
  end

  if options.api_key then
    self._default_headers["X-API-Key"] = options.api_key
  end

  if options.access_token then
    self._default_headers["Authorization"] = "Bearer " .. options.access_token
  end

  return self
end

--- Check if a status code is retryable.
-- @param status_code number
-- @return boolean
local function is_retryable(status_code)
  return status_code == 429 or status_code >= 500
end

--- A random UUID v4 from /dev/urandom, or math.random where it is unavailable.
-- @return string
local function new_idempotency_key()
  local bytes = {}
  local raw = nil
  local source = io.open("/dev/urandom", "rb")

  if source then
    raw = source:read(16)
    source:close()
  end

  for index = 1, 16 do
    if raw and #raw == 16 then
      bytes[index] = raw:byte(index)
    else
      bytes[index] = math.random(0, 255)
    end
  end

  bytes[7] = (bytes[7] % 16) + 64
  bytes[9] = (bytes[9] % 64) + 128

  local hex = {}
  for index = 1, 16 do
    hex[index] = string.format("%02x", bytes[index])
  end

  local digits = table.concat(hex)

  return digits:sub(1, 8) .. "-" .. digits:sub(9, 12) .. "-" .. digits:sub(13, 16)
    .. "-" .. digits:sub(17, 20) .. "-" .. digits:sub(21, 32)
end

--- The client's default headers for one logical call. A POST or PATCH gets one
-- Idempotency-Key, reused by every retry, so a retry of a request that reached
-- the server is applied at most once. A key the caller set on the command wins.
-- @param defaults table The client's default headers.
-- @param command Command The command about to be sent.
-- @return table
local function headers_for_call(defaults, command)
  local method = string.upper(command.method or "")

  if method ~= "POST" and method ~= "PATCH" then
    return defaults
  end

  for key in pairs(command.headers or {}) do
    if string.lower(key) == "idempotency-key" then
      return defaults
    end
  end

  local headers = {}
  for key, value in pairs(defaults) do
    headers[key] = value
  end
  headers["Idempotency-Key"] = new_idempotency_key()

  return headers
end

--- The client's default headers with a credential given to send in place of
-- every credential the client carries, from api_key, access_token or headers,
-- in any case. The client's own table is never modified, so concurrent calls
-- never see each other's credential.
-- @param defaults table The client's default headers.
-- @param api_key string|nil
-- @param access_token string|nil
-- @return table
local function with_request_credential(defaults, api_key, access_token)
  if not api_key and not access_token then
    return defaults
  end

  local headers = {}
  for key, value in pairs(defaults) do
    if not CREDENTIAL_HEADERS[string.lower(key)] then
      headers[key] = value
    end
  end

  if api_key then
    headers["X-API-Key"] = api_key
  else
    headers["Authorization"] = "Bearer " .. access_token
  end

  return headers
end

--- Send a command to the API with automatic retries.
-- @param command Command The command instance to execute.
-- @param options table Options. raise_on_error defaults to true.
-- @param options.api_key string|nil A workspace API key for this request only,
-- sent as X-API-Key in place of every credential the client carries. Every
-- retry of the request carries it; the client is unchanged.
-- @param options.access_token string|nil An OAuth access token for this
-- request only, sent as "Authorization: Bearer <token>" in place of every
-- credential the client carries. Give one of api_key and access_token: send
-- raises an error when both are set, and sends nothing. Headers set on the
-- command itself still win.
-- @return table CommandResult with success, status_code, headers, and body.
-- @return table|nil Error table if raise_on_error is false and request failed.
function Client:send(command, options)
  options = options or {}
  local raise_on_error = options.raise_on_error
  if raise_on_error == nil then raise_on_error = true end

  if options.api_key and options.access_token then
    error("amesio: give api_key or access_token, not both", 2)
  end

  local last_result = nil
  local defaults = with_request_credential(self._default_headers, options.api_key, options.access_token)
  local headers = headers_for_call(defaults, command)

  for attempt = 0, self._max_retries do
    last_result = command:send(self._endpoint, headers, self._timeout)

    if last_result.success then
      return last_result
    end

    local status = tonumber(last_result.status_code) or 0

    if not is_retryable(status) or attempt == self._max_retries then
      break
    end

    local delay = self._retry_base_delay * (2 ^ attempt)
    local socket = require("socket")
    socket.sleep(delay)
  end

  if raise_on_error and last_result and not last_result.success then
    local status = tonumber(last_result.status_code) or 0
    local message = ""
    if type(last_result.body) == "table" and last_result.body.message then
      message = last_result.body.message
    end
    local err = Errors.from_status(status, message, last_result.body)
    return last_result, err
  end

  return last_result
end

return Client
