-- Copyright (c) Amesio <support@amesio.com>

--- Archive a client.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.archiveClient
-- @module amesio.v1.commands.client-v1-workspaces-archive-client

local Command = require("amesio.v1.command")

local ClientV1WorkspacesArchiveClientCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesArchiveClientCommand.__index = ClientV1WorkspacesArchiveClientCommand

--- Create a new ClientV1WorkspacesArchiveClientCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesArchiveClientCommand
function ClientV1WorkspacesArchiveClientCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients/{clientId}",
    method = "delete",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesArchiveClientCommand)
end

return ClientV1WorkspacesArchiveClientCommand
