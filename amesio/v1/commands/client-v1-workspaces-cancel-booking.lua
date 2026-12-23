-- Copyright (c) Amesio <support@amesio.com>

--- Cancel a booking of the workspace.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking
-- @module amesio.v1.commands.client-v1-workspaces-cancel-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesCancelBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesCancelBookingCommand.__index = ClientV1WorkspacesCancelBookingCommand

--- Create a new ClientV1WorkspacesCancelBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesCancelBookingCommand
function ClientV1WorkspacesCancelBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesCancelBookingCommand)
end

return ClientV1WorkspacesCancelBookingCommand
