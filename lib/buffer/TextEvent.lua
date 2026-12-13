---@meta

--- TextEvent holds data for a manipulation on some text that can be undone
---@class TextEvent
---@field C Cursor
---@field EventType integer
---@field Deltas Delta[]
---@field Time Time
local TextEvent = {}
