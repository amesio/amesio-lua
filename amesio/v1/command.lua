-- Copyright (c) Amesio <support@amesio.com>

--- Base command class for API requests.
-- @module amesio.v1.command

local http_request = require("http.request")
local http_headers = require("http.headers")
local cjson = require("cjson.safe")

local Command = {}
Command.__index = Command

--- Create a new Command.
-- @param options table Command options.
-- @param options.path string URL path template.
-- @param options.method string HTTP method.
-- @param options.headers table Request headers.
-- @param options.params table Path parameters (optional).
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return Command
function Command.new(options)
  local self = setmetatable({}, Command)
  self.path = options.path
  self.method = options.method
  self.headers = options.headers or {}
  self.params = options.params
  self.query = options.query
  self.body = options.body
  return self
end

--- Percent-encode one path segment: every byte but the unreserved set
-- (RFC 3986 A-Z a-z 0-9 - . _ ~), so "/", "?" and "#" cannot reshape the URL.
-- @param value string The raw segment.
-- @return string The encoded segment.
local function percent_encode(value)
  local encoded = value:gsub("[^%w%-%._~]", function(char)
    return string.format("%%%02X", string.byte(char))
  end)

  return encoded
end

--- Replace path parameter placeholders with actual values.
-- @return string The compiled path.
function Command:_compile_path()
  if not self.params then
    return self.path
  end

  local compiled = self.path:gsub("{([a-zA-Z0-9]+)}", function(key)
    if self.params[key] then
      return percent_encode(tostring(self.params[key]))
    end
    return "{" .. key .. "}"
  end)

  return compiled
end

--- Build query string from query table.
-- @return string The encoded query string.
function Command:_build_query_string()
  if not self.query then
    return ""
  end

  local parts = {}
  -- Encoded like the path: a raw `&`, `=` or `#` in a value would add a
  -- parameter or cut the query short.
  for key, value in pairs(self.query) do
    parts[#parts + 1] = percent_encode(tostring(key)) .. "=" .. percent_encode(tostring(value))
  end

  if #parts == 0 then
    return ""
  end

  return "?" .. table.concat(parts, "&")
end

--- Execute the command against the API.
-- @param endpoint string The base URL of the API.
-- @param default_headers table Default headers from the client.
-- @param timeout number|nil Seconds before the request is abandoned.
-- @return table CommandResult with success, status_code, headers, and body.
function Command:send(endpoint, default_headers, timeout)
  local url = endpoint .. self:_compile_path() .. self:_build_query_string()

  local req = http_request.new_from_uri(url)
  req.headers:upsert(":method", self.method:upper())

  -- Apply default headers
  for key, value in pairs(default_headers or {}) do
    req.headers:upsert(key:lower(), value)
  end

  -- Apply command headers
  for key, value in pairs(self.headers) do
    req.headers:upsert(key:lower(), value)
  end

  -- Set body if present
  if self.body then
    req.headers:upsert("content-type", "application/json")
    req:set_body(cjson.encode(self.body))
  end

  local resp_headers, stream = req:go(timeout)

  -- No answer at all (DNS, refused connection, timeout): status 0, so the
  -- client reports an error instead of indexing a nil response.
  if not resp_headers then
    return {
      success = false,
      status_code = "0",
      headers = {},
      body = { message = tostring(stream) },
    }
  end

  local status = tonumber(resp_headers:get(":status"))
  local resp_body = stream:get_body_as_string()

  local parsed_body = cjson.decode(resp_body)
  local success = status >= 200 and status < 300

  return {
    success = success,
    status_code = tostring(status),
    headers = resp_headers,
    body = parsed_body,
  }
end

return Command
