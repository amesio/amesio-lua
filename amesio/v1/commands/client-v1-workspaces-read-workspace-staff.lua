-- Copyright (c) Amesio <support@amesio.com>

--- List the members of a workspace.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceStaff
-- @module amesio.v1.commands.client-v1-workspaces-read-workspace-staff

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadWorkspaceStaffCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadWorkspaceStaffCommand.__index = ClientV1WorkspacesReadWorkspaceStaffCommand

--- Create a new ClientV1WorkspacesReadWorkspaceStaffCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadWorkspaceStaffCommand
function ClientV1WorkspacesReadWorkspaceStaffCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/staff",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadWorkspaceStaffCommand)
end

return ClientV1WorkspacesReadWorkspaceStaffCommand
