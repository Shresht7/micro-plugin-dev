---@meta

--- The BufType defines what kind of buffer this is
---@class BufType
---@field Kind integer
---@field Readonly boolean The buffer cannot be edited
---@field Scratch boolean The buffer cannot be saved
---@field Syntax boolean Syntax highlighting is enabled
local BufType = {}

