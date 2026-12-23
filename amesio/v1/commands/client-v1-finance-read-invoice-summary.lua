-- Copyright (c) Amesio <support@amesio.com>

--- Get one workspace invoice without the payer.
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.getWorkspaceInvoiceSummary
-- @module amesio.v1.commands.client-v1-finance-read-invoice-summary

local Command = require("amesio.v1.command")

local ClientV1FinanceReadInvoiceSummaryCommand = setmetatable({}, { __index = Command })
ClientV1FinanceReadInvoiceSummaryCommand.__index = ClientV1FinanceReadInvoiceSummaryCommand

--- Create a new ClientV1FinanceReadInvoiceSummaryCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1FinanceReadInvoiceSummaryCommand
function ClientV1FinanceReadInvoiceSummaryCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/invoice-summaries/{invoiceId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1FinanceReadInvoiceSummaryCommand)
end

return ClientV1FinanceReadInvoiceSummaryCommand
