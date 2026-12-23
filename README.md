# Amesio

[![LuaRocks](https://img.shields.io/luarocks/v/amesio/amesio)](https://luarocks.org/modules/amesio/amesio)

Official Amesio Lua SDK.

📖 **[Documentation](https://amesio.com/business/docs/sdks/lua)** · 📦 **[LuaRocks](https://luarocks.org/modules/amesio/amesio)**

## Install

On **LuaRocks**: [`amesio`](https://luarocks.org/modules/amesio/amesio)

```bash
luarocks install amesio
```

The rock installs `http` (lua-http), `lua-cjson` and `luasocket`.

## Supported runtimes

Lua 5.1 to 5.4.

## Quick start

`require("amesio")` gives the client and one command per API operation, named after it. Build the command and send it
with a client.

```lua
local amesio = require("amesio")

local ListBookings = amesio.ClientV1WorkspacesReadWorkspaceBookingsCommand

local client = amesio.Client.new({ api_key = os.getenv("AMESIO_API_KEY") })

local result, err = client:send(ListBookings.new({
  params = { workspaceId = "<workspace-id>" },
  query = { limit = 25 },
}))

if err then
  error(err.type .. " (" .. err.status_code .. "): " .. err.message)
end

for _, booking in ipairs(result.body.items) do
  print(booking.id)
end
```

`amesio` gives the latest API version, the same as `amesio.v1` today. Require `amesio.v1.client` and the
`amesio.v1.commands.*` modules to stay on that version when a later one ships.

## Authentication

| Option | Sent as | For |
|---|---|---|
| `api_key` | `X-API-Key: <key>` | Server-side code acting for your own workspace. Never ship a key to a browser or an app. |
| `access_token` | `Authorization: Bearer <token>` | An app's OAuth access token, for workspaces and people who installed it. |

Give one of the two. An API key cannot book, move or cancel a booking, charge, or add a client: those take an app's access token. `endpoint` defaults to `https://api.amesio.com`; `headers`, `timeout` (seconds, default 30), `max_retries` (default 3) and `retry_base_delay` (seconds, default 0.5) are optional.

To use another credential for one request, give it to `send`:

```lua
local result, err = client:send(
  ListBookings.new({ params = { workspaceId = "<workspace-id>" } }),
  { access_token = "<user-access-token>" }
)
```

A credential given to `send` (`api_key` or `access_token`, not both) replaces the client's for that request only.

## Errors

`client:send(command)` answers `result, err`. On a non-2xx answer, `err` is a table:

| Field | Value |
|---|---|
| `type` | `ValidationError` (400), `UnauthorizedError` (401), `ForbiddenError` (403), `NotFoundError` (404), `ConflictError` (409), `RateLimitError` (429), `ServerError` (5xx), else `AmesioError` |
| `status_code` | The HTTP status (0 when no answer arrived) |
| `message` | The API's message |
| `body` | The error envelope: `body.code`, and `body.details.code` when the API names a specific reason |

A 429 or 5xx is retried with exponential backoff before `err` is returned. A POST or PATCH carries one `Idempotency-Key` for all its attempts.

## Pagination

A list answers `{ items = { ... }, nextCursor = "..." }`. Send the same command again with `query.cursor` set to `nextCursor`; when `nextCursor` is absent, there is no next page.

```lua
local cursor = nil

repeat
  local page, err = client:send(ListBookings.new({
    params = { workspaceId = "<workspace-id>" },
    query = { limit = 100, cursor = cursor },
  }))

  if err then
    error(err.message)
  end

  for _, booking in ipairs(page.body.items) do
    print(booking.id)
  end

  cursor = page.body.nextCursor
until cursor == nil
```

For every operation, its scope and its parameters, see the [API reference](https://amesio.com/business/docs/api).

## Telemetry

Every request this SDK sends carries an `X-User-Agent` header naming the SDK and its version, for example
`amesio-lua/1.0.0`. Nothing else about the
machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables,
installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps
only aggregate counts per software name and version, never stored with your account, API key or IP address. See the
[Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, pass `telemetry_disabled = true` when you create the client, or set the environment variable
`AMESIO_TELEMETRY_DISABLED=1`.

For example:

```lua
local client = amesio.Client.new({
  api_key = os.getenv("AMESIO_API_KEY"),
  telemetry_disabled = true,
})
```

## License

[Apache 2.0](https://github.com/amesio/amesio-lua/blob/main/LICENSE)
