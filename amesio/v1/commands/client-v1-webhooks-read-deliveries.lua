-- Copyright (c) Amesio <support@amesio.com>

--- List the delivery history of a webhook subscription (paginated).
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookDeliveries
-- @module amesio.v1.commands.client-v1-webhooks-read-deliveries

local Command = require("amesio.v1.command")

local ClientV1WebhooksReadDeliveriesCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksReadDeliveriesCommand.__index = ClientV1WebhooksReadDeliveriesCommand

--- Create a new ClientV1WebhooksReadDeliveriesCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksReadDeliveriesCommand
function ClientV1WebhooksReadDeliveriesCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}/deliveries",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksReadDeliveriesCommand)
end

return ClientV1WebhooksReadDeliveriesCommand
