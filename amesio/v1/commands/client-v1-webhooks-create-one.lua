-- Copyright (c) Amesio <support@amesio.com>

--- Create a webhook subscription.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.createWebhookSubscription
-- @module amesio.v1.commands.client-v1-webhooks-create-one

local Command = require("amesio.v1.command")

local ClientV1WebhooksCreateOneCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksCreateOneCommand.__index = ClientV1WebhooksCreateOneCommand

--- Create a new ClientV1WebhooksCreateOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WebhooksCreateOneCommand
function ClientV1WebhooksCreateOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WebhooksCreateOneCommand)
end

return ClientV1WebhooksCreateOneCommand
