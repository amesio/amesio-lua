-- Copyright (c) Amesio <support@amesio.com>

--- Read one service.
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readServiceType
-- @module amesio.v1.commands.client-v1-workspaces-read-service-type

local Command = require("amesio.v1.command")

local ClientV1WorkspacesReadServiceTypeCommand = setmetatable({}, { __index = Command })
ClientV1WorkspacesReadServiceTypeCommand.__index = ClientV1WorkspacesReadServiceTypeCommand

--- Create a new ClientV1WorkspacesReadServiceTypeCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1WorkspacesReadServiceTypeCommand
function ClientV1WorkspacesReadServiceTypeCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/service-types/{serviceTypeId}",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1WorkspacesReadServiceTypeCommand)
end

return ClientV1WorkspacesReadServiceTypeCommand
