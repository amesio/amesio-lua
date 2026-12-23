-- Copyright (c) Amesio <support@amesio.com>

--- Get the authenticated user identity.
-- See: https://amesio.com/business/docs/api/operation/client.v1.users.whoAmI
-- @module amesio.v1.commands.client-v1-users-whoami

local Command = require("amesio.v1.command")

local ClientV1UsersWhoamiCommand = setmetatable({}, { __index = Command })
ClientV1UsersWhoamiCommand.__index = ClientV1UsersWhoamiCommand

--- Create a new ClientV1UsersWhoamiCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1UsersWhoamiCommand
function ClientV1UsersWhoamiCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/auth/whoami",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1UsersWhoamiCommand)
end

return ClientV1UsersWhoamiCommand
