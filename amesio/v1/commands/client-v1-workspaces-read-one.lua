-- Copyright (c) Amesio <support@amesio.com>

--- Read a single workspace.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.getWorkspace
-- @module amesio.v1.commands.client-v1-workspaces-read-one

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadOneCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadOneCommand.__index = ClientV1WorkspacesReadOneCommand

--- Create a new ClientV1WorkspacesReadOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadOneCommand
function ClientV1WorkspacesReadOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadOneCommand)
end

return ClientV1WorkspacesReadOneCommand
