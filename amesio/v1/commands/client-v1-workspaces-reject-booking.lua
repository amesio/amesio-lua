-- Copyright (c) Amesio <support@amesio.com>

--- Reject a workspace booking.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rejectBooking
-- @module amesio.v1.commands.client-v1-workspaces-reject-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesRejectBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesRejectBookingCommand.__index = ClientV1WorkspacesRejectBookingCommand

--- Create a new ClientV1WorkspacesRejectBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesRejectBookingCommand
function ClientV1WorkspacesRejectBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reject",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesRejectBookingCommand)
end

return ClientV1WorkspacesRejectBookingCommand
