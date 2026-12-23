-- Copyright (c) Amesio <support@amesio.com>

--- Read one booking of a workspace by ID.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceBooking
-- @module amesio.v1.commands.client-v1-workspaces-read-workspace-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadWorkspaceBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadWorkspaceBookingCommand.__index = ClientV1WorkspacesReadWorkspaceBookingCommand

--- Create a new ClientV1WorkspacesReadWorkspaceBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadWorkspaceBookingCommand
function ClientV1WorkspacesReadWorkspaceBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadWorkspaceBookingCommand)
end

return ClientV1WorkspacesReadWorkspaceBookingCommand
