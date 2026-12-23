-- Copyright (c) Amesio <support@amesio.com>

--- Send a past delivery to the subscription again.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.replayWebhookDelivery
-- @module amesio.v1.commands.client-v1-webhooks-replay-delivery

local Command = require("amesio.v1.command")

local ClientV1WebhooksReplayDeliveryCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksReplayDeliveryCommand.__index = ClientV1WebhooksReplayDeliveryCommand

--- Create a new ClientV1WebhooksReplayDeliveryCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksReplayDeliveryCommand
function ClientV1WebhooksReplayDeliveryCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks/{webhookId}/deliveries/{deliveryId}/replay",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksReplayDeliveryCommand)
end

return ClientV1WebhooksReplayDeliveryCommand
