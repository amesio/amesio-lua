-- Copyright (c) Amesio <support@amesio.com>

--- Partial update of a webhook subscription.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.updateWebhookSubscription
-- @module amesio.v1.commands.client-v1-webhooks-update-one

local Command = require("amesio.v1.command")

local ClientV1WebhooksUpdateOneCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksUpdateOneCommand.__index = ClientV1WebhooksUpdateOneCommand

--- Create a new ClientV1WebhooksUpdateOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WebhooksUpdateOneCommand
function ClientV1WebhooksUpdateOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}",
    method = "patch",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WebhooksUpdateOneCommand)
end

return ClientV1WebhooksUpdateOneCommand
