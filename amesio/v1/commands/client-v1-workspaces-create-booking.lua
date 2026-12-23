-- Copyright (c) Amesio <support@amesio.com>

--- Book a service for a client.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceBooking
-- @module amesio.v1.commands.client-v1-workspaces-create-booking

local Command = require("amesio.v1.command")

local ClientV1WorkspacesCreateBookingCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesCreateBookingCommand.__index = ClientV1WorkspacesCreateBookingCommand

--- Create a new ClientV1WorkspacesCreateBookingCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesCreateBookingCommand
function ClientV1WorkspacesCreateBookingCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesCreateBookingCommand)
end

return ClientV1WorkspacesCreateBookingCommand
