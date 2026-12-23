-- Copyright (c) Amesio <support@amesio.com>

--- Rotate the signing secret of a webhook subscription.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.rotateWebhookSecret
-- @module amesio.v1.commands.client-v1-webhooks-rotate-secret

local Command = require("amesio.v1.command")

local ClientV1WebhooksRotateSecretCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksRotateSecretCommand.__index = ClientV1WebhooksRotateSecretCommand

--- Create a new ClientV1WebhooksRotateSecretCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WebhooksRotateSecretCommand
function ClientV1WebhooksRotateSecretCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}/rotate-secret",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WebhooksRotateSecretCommand)
end

return ClientV1WebhooksRotateSecretCommand
