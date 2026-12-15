---@meta

--- TEStack is a simple implementation of a LIFO stack for text events
---@class TEStack
---@operator unm: TEStack
---@field Top Element
---@field Size integer
local TEStack = {}

--- Len returns the stack's length
---@return integer
function TEStack:Len() end

--- Push a new element onto the stack
---@param value TextEvent
function TEStack:Push(value) end

--- Pop removes the top element from the stack and returns its value
--- If the stack is empty, return nil
---@return TextEvent value
function TEStack:Pop() end

--- Peek returns the top element of the stack without removing it
---@return TextEvent
function TEStack:Peek() end
