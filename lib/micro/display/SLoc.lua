---@meta

--- SLoc represents a vertical scrolling location, i.e. a location of a visual line
--- in the buffer. When softwrap is enabled, a buffer line may be displayed as
--- multiple visual lines (rows). So SLoc stores a number of a line in the buffer
--- and a number of a row within this line.
---@class SLoc
---@operator unm: SLoc
---@field Line integer
---@field Row integer
local SLoc = {}

--- LessThan returns true if s is less b
---@param b SLoc
---@return boolean
function SLoc:LessThan(b) end

--- GreaterThan returns true if s is bigger than b
---@param b SLoc
---@return boolean
function SLoc:GreaterThan(b) end

--- LessEqual returns true if s is less than or equal to b
---@param b SLoc
---@return boolean
function SLoc:LessEqual(b) end

--- GreaterEqual returns true if s is bigger than or equal to b
---@param b SLoc
---@return boolean
function SLoc:GreaterEqual(b) end

