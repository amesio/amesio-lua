-- Copyright (c) Amesio <support@amesio.com>

--- List a client's bookings.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClientBookings
-- @module amesio.v1.commands.client-v1-workspaces-read-client-bookings

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadClientBookingsCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadClientBookingsCommand.__index = ClientV1WorkspacesReadClientBookingsCommand

--- Create a new ClientV1WorkspacesReadClientBookingsCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadClientBookingsCommand
function ClientV1WorkspacesReadClientBookingsCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients/{clientId}/bookings",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadClientBookingsCommand)
end

return ClientV1WorkspacesReadClientBookingsCommand
