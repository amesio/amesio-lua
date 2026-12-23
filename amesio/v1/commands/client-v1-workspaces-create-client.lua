-- Copyright (c) Amesio <support@amesio.com>

--- Create a workspace client.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceClient
-- @module amesio.v1.commands.client-v1-workspaces-create-client

local Command = require("amesio.v1.command")

local ClientV1WorkspacesCreateClientCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesCreateClientCommand.__index = ClientV1WorkspacesCreateClientCommand

--- Create a new ClientV1WorkspacesCreateClientCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesCreateClientCommand
function ClientV1WorkspacesCreateClientCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesCreateClientCommand)
end

return ClientV1WorkspacesCreateClientCommand
