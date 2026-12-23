-- Copyright (c) Amesio <support@amesio.com>

--- Mark a booking as no-show.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.markNoShow
-- @module amesio.v1.commands.client-v1-workspaces-mark-no-show

local Command = require("amesio.v1.command")

local ClientV1WorkspacesMarkNoShowCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesMarkNoShowCommand.__index = ClientV1WorkspacesMarkNoShowCommand

--- Create a new ClientV1WorkspacesMarkNoShowCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesMarkNoShowCommand
function ClientV1WorkspacesMarkNoShowCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/no-show",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesMarkNoShowCommand)
end

return ClientV1WorkspacesMarkNoShowCommand
