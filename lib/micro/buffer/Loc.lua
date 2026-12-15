---@meta

--- Loc stores a location
---@class Loc
---@operator unm: Loc
---@field X integer
---@field Y integer
local Loc = {}

--- LessThan returns true if l is smaller than b
---@param b Loc
---@return boolean
function Loc:LessThan(b) end

--- GreaterThan returns true if l is bigger than b
---@param b Loc
---@return boolean
function Loc:GreaterThan(b) end

--- GreaterEqual returns true if l is greater than or equal to b
---@param b Loc
---@return boolean
function Loc:GreaterEqual(b) end

--- LessEqual returns true if l is less than or equal to b
---@param b Loc
---@return boolean
function Loc:LessEqual(b) end

--- Clamp clamps a loc between start and end
---@param start Loc
---@param stop Loc
---@return Loc
function Loc:Clamp(start, stop) end

--- MoveLA moves the cursor n characters to the left or right
--- It moves the cursor left if n is negative
---@param n integer
---@param buf LineArray
---@return Loc
function Loc:MoveLA(n, buf) end

--- Diff returns the difference between two locs
---@param b Loc
---@param buf Buffer
---@return integer
function Loc:Diff(b, buf) end

--- Move moves a loc n characters
---@param n integer
---@param buf Buffer
---@return Loc
function Loc:Move(n, buf) end
