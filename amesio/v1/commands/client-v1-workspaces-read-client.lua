-- Copyright (c) Amesio <support@amesio.com>

--- Read a workspace client by ID.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient
-- @module amesio.v1.commands.client-v1-workspaces-read-client

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadClientCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadClientCommand.__index = ClientV1WorkspacesReadClientCommand

--- Create a new ClientV1WorkspacesReadClientCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadClientCommand
function ClientV1WorkspacesReadClientCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients/{clientId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadClientCommand)
end

return ClientV1WorkspacesReadClientCommand
