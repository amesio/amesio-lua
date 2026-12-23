-- Copyright (c) Amesio <support@amesio.com>

--- Change an event the app added.
-- See: https://amesio.com/business/docs/api/operation/client.v1.apps.updateAddedEvent
-- @module amesio.v1.commands.client-v1-apps-update-added-event

local Command = require("amesio.v1.command")

local ClientV1AppsUpdateAddedEventCommand = setmetatable({}, { __index = Command })
ClientV1AppsUpdateAddedEventCommand.__index = ClientV1AppsUpdateAddedEventCommand

--- Create a new ClientV1AppsUpdateAddedEventCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1AppsUpdateAddedEventCommand
function ClientV1AppsUpdateAddedEventCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/apps/added-events/{externalRef}",
    method = "patch",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1AppsUpdateAddedEventCommand)
end

return ClientV1AppsUpdateAddedEventCommand
