---@meta

--- A LineArray simply stores and array of lines and makes it easy to insert
--- and delete in it
---@class LineArray
---@operator unm: LineArray
---@field Endings FileFormat
local LineArray = {}

--- Bytes returns the string that should be written to disk when
--- the line array is saved
---@return integer[]
function LineArray:Bytes() end

--- Substr returns the string representation between two locations
---@param start Loc
---@param stop Loc
---@return integer[]
function LineArray:Substr(start, stop) end

--- LinesNum returns the number of lines in the buffer
---@return integer
function LineArray:LinesNum() end

--- Start returns the start of the buffer
---@return Loc
function LineArray:Start() end

--- End returns the location of the last character in the buffer
---@return Loc
function LineArray:End() end

--- LineBytes returns line n as an array of bytes
---@param lineN integer
---@return integer[]
function LineArray:LineBytes(lineN) end

--- State gets the highlight state for the given line number
---@param lineN integer
---@return State
function LineArray:State(lineN) end

--- SetState sets the highlight state at the given line number
---@param lineN integer
---@param s State
function LineArray:SetState(lineN, s) end

--- SetMatch sets the match at the given line number
---@param lineN integer
---@param m LineMatch
function LineArray:SetMatch(lineN, m) end

--- Match retrieves the match for the given line number
---@param lineN integer
---@return LineMatch
function LineArray:Match(lineN) end

--- Locks the whole LineArray
function LineArray:Lock() end

--- Unlocks the whole LineArray
function LineArray:Unlock() end

--- SearchMatch returns true if the location `pos` is within a match
--- of the last search for the buffer `b`.
--- It is used for efficient highlighting of search matches (separately
--- from the syntax highlighting).
--- SearchMatch searches for the matches if it is called first time
--- for the given line or if the line was modified. Otherwise the
--- previously found matches are used.
---
--- The buffer `b` needs to be passed because the line array may be shared
--- between multiple buffers (multiple instances of the same file opened
--- in different edit panes) which have distinct searches, so SearchMatch
--- needs to know which search to match against.
---@param b Buffer
---@param pos Loc
---@return boolean
function LineArray:SearchMatch(b, pos) end
