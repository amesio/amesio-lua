-- Copyright (c) Amesio <support@amesio.com>

--- List all webhook subscriptions.
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookSubscriptions
-- @module amesio.v1.commands.client-v1-webhooks-read-many

local Command = require("amesio.v1.command")

local ClientV1WebhooksReadManyCommand = setmetatable({}, { __index = Command })
ClientV1WebhooksReadManyCommand.__index = ClientV1WebhooksReadManyCommand

--- Create a new ClientV1WebhooksReadManyCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WebhooksReadManyCommand
function ClientV1WebhooksReadManyCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/integrations/webhooks",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WebhooksReadManyCommand)
end

return ClientV1WebhooksReadManyCommand
