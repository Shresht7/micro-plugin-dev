---@meta

--- An error recording a failed operation and file path.
---@class os.PathError
---@field Op string
---@field Path string
---@field Err any
local PathError = {}

---@return string
function PathError:Error() end

---@return boolean
function PathError:Timeout() end

---@return any
function PathError:Unwrap() end
