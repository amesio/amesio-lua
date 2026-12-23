-- Copyright (c) Amesio <support@amesio.com>

--- List a workspace's payments (paginated).
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspacePayments
-- @module amesio.v1.commands.client-v1-finance-read-workspace-payments

local Command = require("amesio.v1.command")

local ClientV1FinanceReadWorkspacePaymentsCommand = setmetatable({}, { __index = Command })
ClientV1FinanceReadWorkspacePaymentsCommand.__index = ClientV1FinanceReadWorkspacePaymentsCommand

--- Create a new ClientV1FinanceReadWorkspacePaymentsCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1FinanceReadWorkspacePaymentsCommand
function ClientV1FinanceReadWorkspacePaymentsCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/payments",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1FinanceReadWorkspacePaymentsCommand)
end

return ClientV1FinanceReadWorkspacePaymentsCommand
