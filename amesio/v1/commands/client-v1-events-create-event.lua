-- Copyright (c) Amesio <support@amesio.com>

--- Create a new calendar event.
-- See: https://amesio.com/business/docs/api/operation/client.v1.events.createEvent
-- @module amesio.v1.commands.client-v1-events-create-event

local Command = require("amesio.v1.command")

local ClientV1EventsCreateEventCommand = setmetatable({}, { __index = Command })
ClientV1EventsCreateEventCommand.__index = ClientV1EventsCreateEventCommand

--- Create a new ClientV1EventsCreateEventCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1EventsCreateEventCommand
function ClientV1EventsCreateEventCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/events",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1EventsCreateEventCommand)
end

return ClientV1EventsCreateEventCommand
