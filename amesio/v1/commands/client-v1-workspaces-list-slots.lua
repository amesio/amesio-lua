-- Copyright (c) Amesio <support@amesio.com>

--- List the times a service can be booked.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceSlots
-- @module amesio.v1.commands.client-v1-workspaces-list-slots

local Command = require("amesio.v1.command")

local ClientV1WorkspacesListSlotsCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesListSlotsCommand.__index = ClientV1WorkspacesListSlotsCommand

--- Create a new ClientV1WorkspacesListSlotsCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesListSlotsCommand
function ClientV1WorkspacesListSlotsCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/slots",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesListSlotsCommand)
end

return ClientV1WorkspacesListSlotsCommand
