-- Copyright (c) Amesio <support@amesio.com>

--- Read the history of a booking.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readBookingTimeline
-- @module amesio.v1.commands.client-v1-workspaces-read-booking-timeline

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadBookingTimelineCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadBookingTimelineCommand.__index = ClientV1WorkspacesReadBookingTimelineCommand

--- Create a new ClientV1WorkspacesReadBookingTimelineCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadBookingTimelineCommand
function ClientV1WorkspacesReadBookingTimelineCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/timeline",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadBookingTimelineCommand)
end

return ClientV1WorkspacesReadBookingTimelineCommand
