-- Copyright (c) Amesio <support@amesio.com>

--- Typed error types for the Amesio API.
-- @module amesio.v1.errors

local Errors = {}

--- Create a new error table.
-- @param error_type string The error type name.
-- @param message string Human-readable error message.
-- @param status_code number HTTP status code.
-- @param body any Raw response body.
-- @return table The error table.
local function create_error(error_type, message, status_code, body)
  return {
    type = error_type,
    message = message or "",
    status_code = status_code or 0,
    body = body,
  }
end

--- Base error for all Amesio API errors.
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.amesio_error(message, status_code, body)
  return create_error("AmesioError", message, status_code, body)
end

--- Raised when the request input is invalid (400).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.validation_error(message, status_code, body)
  return create_error("ValidationError", message, status_code or 400, body)
end

--- Raised when authentication fails (401).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.unauthorized_error(message, status_code, body)
  return create_error("UnauthorizedError", message, status_code or 401, body)
end

--- Raised when the user lacks permission (403).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.forbidden_error(message, status_code, body)
  return create_error("ForbiddenError", message, status_code or 403, body)
end

--- Raised when the resource is not found (404).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.not_found_error(message, status_code, body)
  return create_error("NotFoundError", message, status_code or 404, body)
end

--- Raised when a resource conflict occurs (409).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.conflict_error(message, status_code, body)
  return create_error("ConflictError", message, status_code or 409, body)
end

--- Raised when the rate limit is exceeded (429).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.rate_limit_error(message, status_code, body)
  return create_error("RateLimitError", message, status_code or 429, body)
end

--- Raised when the server encounters an error (5xx).
-- @param message string
-- @param status_code number
-- @param body any
-- @return table
function Errors.server_error(message, status_code, body)
  return create_error("ServerError", message, status_code or 500, body)
end

--- Create a typed error from a status code.
-- @param status_code number HTTP status code.
-- @param message string Error message.
-- @param body any Response body.
-- @return table The typed error.
function Errors.from_status(status_code, message, body)
  if status_code == 400 then return Errors.validation_error(message, status_code, body) end
  if status_code == 401 then return Errors.unauthorized_error(message, status_code, body) end
  if status_code == 403 then return Errors.forbidden_error(message, status_code, body) end
  if status_code == 404 then return Errors.not_found_error(message, status_code, body) end
  if status_code == 409 then return Errors.conflict_error(message, status_code, body) end
  if status_code == 429 then return Errors.rate_limit_error(message, status_code, body) end
  if status_code >= 500 then return Errors.server_error(message, status_code, body) end
  return Errors.amesio_error(message, status_code, body)
end

return Errors
