---@meta

--- ReadCloser is the interface that groups the basic Read and Close methods.
---@class ReadCloser
local ReadCloser = {}

---@param r Reader
---@return ReadCloser
function NopCloser(r) end

