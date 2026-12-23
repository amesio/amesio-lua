-- Copyright (c) Amesio <support@amesio.com>

--- Cancel an event the app added.
-- See: https://amesio.com/business/docs/api/operation/client.v1.apps.cancelAddedEvent
-- @module amesio.v1.commands.client-v1-apps-cancel-added-event

local Command = require("amesio.v1.command")

local ClientV1AppsCancelAddedEventCommand = setmetatable({}, { __index = Command })
ClientV1AppsCancelAddedEventCommand.__index = ClientV1AppsCancelAddedEventCommand

--- Create a new ClientV1AppsCancelAddedEventCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1AppsCancelAddedEventCommand
function ClientV1AppsCancelAddedEventCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/apps/added-events/{externalRef}",
    method = "delete",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1AppsCancelAddedEventCommand)
end

return ClientV1AppsCancelAddedEventCommand
