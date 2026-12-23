-- Copyright (c) Amesio <support@amesio.com>

--- Check a booking in at the front desk.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.checkInBooking
-- @module amesio.v1.commands.client-v1-workspaces-check-in-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesCheckInBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesCheckInBookingCommand.__index = ClientV1WorkspacesCheckInBookingCommand

--- Create a new ClientV1WorkspacesCheckInBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesCheckInBookingCommand
function ClientV1WorkspacesCheckInBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/check-in",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesCheckInBookingCommand)
end

return ClientV1WorkspacesCheckInBookingCommand
