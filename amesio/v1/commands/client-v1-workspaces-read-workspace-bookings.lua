-- Copyright (c) Amesio <support@amesio.com>

--- List bookings for a workspace (paginated).
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceBookings
-- @module amesio.v1.commands.client-v1-workspaces-read-workspace-bookings

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadWorkspaceBookingsCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadWorkspaceBookingsCommand.__index = ClientV1WorkspacesReadWorkspaceBookingsCommand

--- Create a new ClientV1WorkspacesReadWorkspaceBookingsCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadWorkspaceBookingsCommand
function ClientV1WorkspacesReadWorkspaceBookingsCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadWorkspaceBookingsCommand)
end

return ClientV1WorkspacesReadWorkspaceBookingsCommand
