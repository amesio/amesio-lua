-- Copyright (c) Amesio <support@amesio.com>

--- Find a client by email, phone or external reference, and fill it or create it.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.upsertWorkspaceClient
-- @module amesio.v1.commands.client-v1-workspaces-upsert-client

local Command = require("amesio.v1.command")

local ClientV1WorkspacesUpsertClientCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesUpsertClientCommand.__index = ClientV1WorkspacesUpsertClientCommand

--- Create a new ClientV1WorkspacesUpsertClientCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1WorkspacesUpsertClientCommand
function ClientV1WorkspacesUpsertClientCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/clients/upsert",
    method = "post",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1WorkspacesUpsertClientCommand)
end

return ClientV1WorkspacesUpsertClientCommand
