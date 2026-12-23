-- Copyright (c) Amesio <support@amesio.com>

--- Approve a workspace booking.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.approveBooking
-- @module amesio.v1.commands.client-v1-workspaces-approve-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesApproveBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesApproveBookingCommand.__index = ClientV1WorkspacesApproveBookingCommand

--- Create a new ClientV1WorkspacesApproveBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesApproveBookingCommand
function ClientV1WorkspacesApproveBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/approve",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesApproveBookingCommand)
end

return ClientV1WorkspacesApproveBookingCommand
