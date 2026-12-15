---@meta

--- TextEvent holds data for a manipulation on some text that can be undone
---@class TextEvent
---@operator unm: TextEvent
---@field C Cursor
---@field EventType integer
---@field Deltas Delta[]
---@field time.Time time.Time
local TextEvent = {}
