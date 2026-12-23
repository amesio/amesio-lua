-- Copyright (c) Amesio <support@amesio.com>

--- List a workspace's invoices without the payer (paginated).
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspaceInvoiceSummaries
-- @module amesio.v1.commands.client-v1-finance-read-invoice-summaries

local Command = require("amesio.v1.command")

local ClientV1FinanceReadInvoiceSummariesCommand = setmetatable({}, { __index = Command })
ClientV1FinanceReadInvoiceSummariesCommand.__index = ClientV1FinanceReadInvoiceSummariesCommand

--- Create a new ClientV1FinanceReadInvoiceSummariesCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1FinanceReadInvoiceSummariesCommand
function ClientV1FinanceReadInvoiceSummariesCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/invoice-summaries",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1FinanceReadInvoiceSummariesCommand)
end

return ClientV1FinanceReadInvoiceSummariesCommand
