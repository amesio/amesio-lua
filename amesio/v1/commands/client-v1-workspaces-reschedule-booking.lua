-- Copyright (c) Amesio <support@amesio.com>

--- Move a booking to a new range.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rescheduleBooking
-- @module amesio.v1.commands.client-v1-workspaces-reschedule-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesRescheduleBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesRescheduleBookingCommand.__index = ClientV1WorkspacesRescheduleBookingCommand

--- Create a new ClientV1WorkspacesRescheduleBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesRescheduleBookingCommand
function ClientV1WorkspacesRescheduleBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reschedule",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesRescheduleBookingCommand)
end

return ClientV1WorkspacesRescheduleBookingCommand
