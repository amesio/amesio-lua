-- Copyright (c) Amesio <support@amesio.com>

--- List workspace clients.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClients
-- @module amesio.v1.commands.client-v1-workspaces-list-clients

local Command = require("amesio.v1.command")

local ClientV1WorkspacesListClientsCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesListClientsCommand.__index = ClientV1WorkspacesListClientsCommand

--- Create a new ClientV1WorkspacesListClientsCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesListClientsCommand
function ClientV1WorkspacesListClientsCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesListClientsCommand)
end

return ClientV1WorkspacesListClientsCommand
