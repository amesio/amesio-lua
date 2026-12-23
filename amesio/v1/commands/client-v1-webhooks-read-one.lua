-- Copyright (c) Amesio <support@amesio.com>

--- Get a webhook subscription by ID.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.getWebhookSubscription
-- @module amesio.v1.commands.client-v1-webhooks-read-one

local Command = require("amesio.v1.command")

local ClientV1WebhooksReadOneCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksReadOneCommand.__index = ClientV1WebhooksReadOneCommand

--- Create a new ClientV1WebhooksReadOneCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksReadOneCommand
function ClientV1WebhooksReadOneCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksReadOneCommand)
end

return ClientV1WebhooksReadOneCommand
