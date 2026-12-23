-- Copyright (c) Amesio <support@amesio.com>

--- Invite a user to an event.
-- See: https://amesio.com/business/docs/api/operation/client.v1.events.createEventInvite
-- @module amesio.v1.commands.client-v1-events-create-event-invite

local Command = require("amesio.v1.command")

local ClientV1EventsCreateEventInviteCommand = setmetatable({}, { __index = Command })
ClientV1EventsCreateEventInviteCommand.__index = ClientV1EventsCreateEventInviteCommand

--- Create a new ClientV1EventsCreateEventInviteCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1EventsCreateEventInviteCommand
function ClientV1EventsCreateEventInviteCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/events/{eventId}/invites",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1EventsCreateEventInviteCommand)
end

return ClientV1EventsCreateEventInviteCommand
