-- Copyright (c) Amesio <support@amesio.com>

--- Withdraw time off the app wrote.
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.removeStaffTimeOff
-- @module amesio.v1.commands.client-v1-staff-remove-time-off

local Command = require("amesio.v1.command")

local ClientV1StaffRemoveTimeOffCommand = setmetatable({}, { __index = Command })
ClientV1StaffRemoveTimeOffCommand.__index = ClientV1StaffRemoveTimeOffCommand

--- Create a new ClientV1StaffRemoveTimeOffCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1StaffRemoveTimeOffCommand
function ClientV1StaffRemoveTimeOffCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}",
    method = "delete",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1StaffRemoveTimeOffCommand)
end

return ClientV1StaffRemoveTimeOffCommand
