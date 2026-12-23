package = "amesio"
version = "1.0.8-1"

source = {
  url = "https://github.com/amesio/amesio-lua/archive/refs/tags/v1.0.8.tar.gz",
  dir = "amesio-lua-1.0.8",
}

description = {
  summary = "Lua SDK for the Amesio API",
  detailed = "Lua SDK for the Amesio public API.",
  homepage = "https://github.com/amesio/amesio-lua",
  license = "Apache-2.0",
}

-- The HTTP client is the LuaRocks rock `http` (daurnimator's lua-http): no rock
-- named `lua-http` exists, so a dependency on that name cannot install and is
-- free for anyone to register. luasocket backs the retry delay (`socket.sleep`).
-- lua-cjson: LuaRocks serves nothing newer than 2.1.0.10, which predates the
-- upstream CVE-2022-24834 fix (openresty 2.1.0.13); move the pin when a fixed
-- build is published there (review DEPX-9). Each rock is pinned to one
-- version; only the Lua runtime takes a range.
dependencies = {
  "lua >= 5.1, < 5.5",
  "lua-cjson == 2.1.0.10",
  "http == 0.4",
  "luasocket == 3.1.0",
}

build = {
  type = "builtin",
  modules = {
    -- The latest API version under the bare name (amesio.lua).
    ["amesio"] = "amesio.lua",
    ["amesio.v1.client"] = "amesio/v1/client.lua",
    ["amesio.v1.command"] = "amesio/v1/command.lua",
    ["amesio.v1.errors"] = "amesio/v1/errors.lua",
    ["amesio.v1.commands.client-v1-apps-cancel-added-event"] = "amesio/v1/commands/client-v1-apps-cancel-added-event.lua",
    ["amesio.v1.commands.client-v1-apps-update-added-event"] = "amesio/v1/commands/client-v1-apps-update-added-event.lua",
    ["amesio.v1.commands.client-v1-events-create-event"] = "amesio/v1/commands/client-v1-events-create-event.lua",
    ["amesio.v1.commands.client-v1-events-create-event-invite"] = "amesio/v1/commands/client-v1-events-create-event-invite.lua",
    ["amesio.v1.commands.client-v1-finance-read-invoice-summary"] = "amesio/v1/commands/client-v1-finance-read-invoice-summary.lua",
    ["amesio.v1.commands.client-v1-finance-read-invoice-summaries"] = "amesio/v1/commands/client-v1-finance-read-invoice-summaries.lua",
    ["amesio.v1.commands.client-v1-finance-read-workspace-payments"] = "amesio/v1/commands/client-v1-finance-read-workspace-payments.lua",
    ["amesio.v1.commands.client-v1-staff-read-time-off"] = "amesio/v1/commands/client-v1-staff-read-time-off.lua",
    ["amesio.v1.commands.client-v1-staff-remove-time-off"] = "amesio/v1/commands/client-v1-staff-remove-time-off.lua",
    ["amesio.v1.commands.client-v1-staff-upsert-time-off"] = "amesio/v1/commands/client-v1-staff-upsert-time-off.lua",
    ["amesio.v1.commands.client-v1-users-whoami"] = "amesio/v1/commands/client-v1-users-whoami.lua",
    ["amesio.v1.commands.client-v1-webhooks-create-one"] = "amesio/v1/commands/client-v1-webhooks-create-one.lua",
    ["amesio.v1.commands.client-v1-webhooks-delete-one"] = "amesio/v1/commands/client-v1-webhooks-delete-one.lua",
    ["amesio.v1.commands.client-v1-webhooks-read-one"] = "amesio/v1/commands/client-v1-webhooks-read-one.lua",
    ["amesio.v1.commands.client-v1-webhooks-read-deliveries"] = "amesio/v1/commands/client-v1-webhooks-read-deliveries.lua",
    ["amesio.v1.commands.client-v1-webhooks-read-many"] = "amesio/v1/commands/client-v1-webhooks-read-many.lua",
    ["amesio.v1.commands.client-v1-webhooks-replay-delivery"] = "amesio/v1/commands/client-v1-webhooks-replay-delivery.lua",
    ["amesio.v1.commands.client-v1-webhooks-rotate-secret"] = "amesio/v1/commands/client-v1-webhooks-rotate-secret.lua",
    ["amesio.v1.commands.client-v1-webhooks-test-one"] = "amesio/v1/commands/client-v1-webhooks-test-one.lua",
    ["amesio.v1.commands.client-v1-webhooks-update-one"] = "amesio/v1/commands/client-v1-webhooks-update-one.lua",
    ["amesio.v1.commands.client-v1-workspaces-approve-booking"] = "amesio/v1/commands/client-v1-workspaces-approve-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-archive-client"] = "amesio/v1/commands/client-v1-workspaces-archive-client.lua",
    ["amesio.v1.commands.client-v1-workspaces-cancel-booking"] = "amesio/v1/commands/client-v1-workspaces-cancel-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-check-in-booking"] = "amesio/v1/commands/client-v1-workspaces-check-in-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-create-booking"] = "amesio/v1/commands/client-v1-workspaces-create-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-create-client"] = "amesio/v1/commands/client-v1-workspaces-create-client.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-one"] = "amesio/v1/commands/client-v1-workspaces-read-one.lua",
    ["amesio.v1.commands.client-v1-workspaces-list-service-types"] = "amesio/v1/commands/client-v1-workspaces-list-service-types.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-workspace-bookings"] = "amesio/v1/commands/client-v1-workspaces-read-workspace-bookings.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-client-bookings"] = "amesio/v1/commands/client-v1-workspaces-read-client-bookings.lua",
    ["amesio.v1.commands.client-v1-workspaces-list-clients"] = "amesio/v1/commands/client-v1-workspaces-list-clients.lua",
    ["amesio.v1.commands.client-v1-workspaces-list-slots"] = "amesio/v1/commands/client-v1-workspaces-list-slots.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-workspace-staff"] = "amesio/v1/commands/client-v1-workspaces-read-workspace-staff.lua",
    ["amesio.v1.commands.client-v1-workspaces-mark-no-show"] = "amesio/v1/commands/client-v1-workspaces-mark-no-show.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-booking-timeline"] = "amesio/v1/commands/client-v1-workspaces-read-booking-timeline.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-service-type"] = "amesio/v1/commands/client-v1-workspaces-read-service-type.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-workspace-booking"] = "amesio/v1/commands/client-v1-workspaces-read-workspace-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-read-client"] = "amesio/v1/commands/client-v1-workspaces-read-client.lua",
    ["amesio.v1.commands.client-v1-workspaces-reject-booking"] = "amesio/v1/commands/client-v1-workspaces-reject-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-reschedule-booking"] = "amesio/v1/commands/client-v1-workspaces-reschedule-booking.lua",
    ["amesio.v1.commands.client-v1-workspaces-update-client"] = "amesio/v1/commands/client-v1-workspaces-update-client.lua",
    ["amesio.v1.commands.client-v1-workspaces-upsert-client"] = "amesio/v1/commands/client-v1-workspaces-upsert-client.lua",
  },
}
