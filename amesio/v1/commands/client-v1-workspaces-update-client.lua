-- Copyright (c) Amesio <support@amesio.com>

--- Change a client.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.updateClient
-- @module amesio.v1.commands.client-v1-workspaces-update-client

local Command = require("amesio.v1.command")

local ClientV1WorkspacesUpdateClientCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesUpdateClientCommand.__index = ClientV1WorkspacesUpdateClientCommand

--- Create a new ClientV1WorkspacesUpdateClientCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesUpdateClientCommand
function ClientV1WorkspacesUpdateClientCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients/{clientId}",
    method = "patch",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesUpdateClientCommand)
end

return ClientV1WorkspacesUpdateClientCommand
