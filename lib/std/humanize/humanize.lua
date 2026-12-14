---@meta

--- go-humanize package bindings exposed by Micro.
---@class humanize
humanize = {}

--- Bytes produces a human readable representation of an SI size.
---@param v integer|number
---@return string
function humanize.Bytes(v) end

--- Ordinal gives you the input number in a rank/ordinal format.
---@param x integer
---@return string
function humanize.Ordinal(x) end
