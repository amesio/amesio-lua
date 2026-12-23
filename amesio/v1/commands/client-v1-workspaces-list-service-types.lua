-- Copyright (c) Amesio <support@amesio.com>

--- List workspace service types.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listServiceTypes
-- @module amesio.v1.commands.client-v1-workspaces-list-service-types

local Command = require("amesio.v1.command")

local ClientV1WorkspacesListServiceTypesCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesListServiceTypesCommand.__index = ClientV1WorkspacesListServiceTypesCommand

--- Create a new ClientV1WorkspacesListServiceTypesCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesListServiceTypesCommand
function ClientV1WorkspacesListServiceTypesCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/service-types",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesListServiceTypesCommand)
end

return ClientV1WorkspacesListServiceTypesCommand
