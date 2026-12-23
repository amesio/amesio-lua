-- Copyright (c) Amesio <support@amesio.com>

--- Send a test delivery to a webhook subscription.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.testWebhookSubscription
-- @module amesio.v1.commands.client-v1-webhooks-test-one

local Command = require("amesio.v1.command")

local ClientV1WebhooksTestOneCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksTestOneCommand.__index = ClientV1WebhooksTestOneCommand

--- Create a new ClientV1WebhooksTestOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksTestOneCommand
function ClientV1WebhooksTestOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}/test",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksTestOneCommand)
end

return ClientV1WebhooksTestOneCommand
