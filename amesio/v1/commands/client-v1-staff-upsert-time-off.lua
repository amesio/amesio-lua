-- Copyright (c) Amesio <support@amesio.com>

--- Write a staff member's time off under the app's own reference.
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff
-- @module amesio.v1.commands.client-v1-staff-upsert-time-off

local Command = require("amesio.v1.command")

local ClientV1StaffUpsertTimeOffCommand = setmetatable({}, { __index = Command })
ClientV1StaffUpsertTimeOffCommand.__index = ClientV1StaffUpsertTimeOffCommand

--- Create a new ClientV1StaffUpsertTimeOffCommand.
-- @param options table Command options.
-- @param options.headers table Extra request headers (optional).
-- @param options.params table Path parameters.
-- @param options.query table Query string parameters (optional).
-- @param options.body table Request body (optional).
-- @return ClientV1StaffUpsertTimeOffCommand
function ClientV1StaffUpsertTimeOffCommand.new(options)
  options = options or {}

  local self = Command.new({
    path = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}",
    method = "put",
    headers = options.headers,
    params = options.params,
    query = options.query,
    body = options.body,
  })
  return setmetatable(self, ClientV1StaffUpsertTimeOffCommand)
end

return ClientV1StaffUpsertTimeOffCommand
