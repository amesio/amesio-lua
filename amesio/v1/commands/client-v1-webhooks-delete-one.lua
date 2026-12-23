-- Copyright (c) Amesio <support@amesio.com>

--- Delete a webhook subscription.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.deleteWebhookSubscription
-- @module amesio.v1.commands.client-v1-webhooks-delete-one

local Command = require("amesio.v1.command")

local ClientV1WebhooksDeleteOneCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksDeleteOneCommand.__index = ClientV1WebhooksDeleteOneCommand

--- Create a new ClientV1WebhooksDeleteOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksDeleteOneCommand
function ClientV1WebhooksDeleteOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}",
    method = "delete",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksDeleteOneCommand)
end

return ClientV1WebhooksDeleteOneCommand
