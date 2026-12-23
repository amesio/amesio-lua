-- Copyright (c) Amesio <support@amesio.com>

--- List the time off the calling app wrote.
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.listStaffTimeOff
-- @module amesio.v1.commands.client-v1-staff-read-time-off

local Command = require("amesio.v1.command")

local ClientV1StaffReadTimeOffCommand = setmetatable({}, { __index = Command })
ClientV1StaffReadTimeOffCommand.__index = ClientV1StaffReadTimeOffCommand

--- Create a new ClientV1StaffReadTimeOffCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @return ClientV1StaffReadTimeOffCommand
function ClientV1StaffReadTimeOffCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/staff/time-off",
    method = "get",
    headers = options.headers,
    params = options.params,
    query = options.query,
  })
  return setmetatable(self, ClientV1StaffReadTimeOffCommand)
end

return ClientV1StaffReadTimeOffCommand
