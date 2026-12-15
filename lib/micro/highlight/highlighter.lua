---@meta

--- An opaque syntax-highlighting state stored at the end of a line.
---@class State
---@operator unm: State
local State = {}

--- LineStates is an interface for a buffer-like object which can also store the states and matches for every line
---@class LineStates
---@operator unm: LineStates
local LineStates = {}

---@param n integer
---@return integer[]
function LineStates:LineBytes(n) end

---@return integer
function LineStates:LinesNum() end

---@param lineN integer
---@return State
function LineStates:State(lineN) end

---@param lineN integer
---@param s State
function LineStates:SetState(lineN, s) end

---@param lineN integer
---@param m LineMatch
function LineStates:SetMatch(lineN, m) end

function LineStates:Lock() end

function LineStates:Unlock() end

--- A Highlighter contains the information needed to highlight a string
---@class Highlighter
---@operator unm: Highlighter
---@field Def Def
local Highlighter = {}

--- NewHighlighter returns a new highlighter from the given syntax definition
---@param def Def
---@return Highlighter
function NewHighlighter(def) end

--- LineMatch represents the syntax highlighting matches for one line. Each index where the coloring is changed is marked with that
--- color's group (represented as one byte)
---@alias LineMatch table<integer,Group>

--- HighlightString syntax highlights a string
--- Use this function for simple syntax highlighting and use the other functions for
--- more advanced syntax highlighting. They are optimized for quick rehighlighting of the same
--- text with minor changes made
---@param input string
---@return LineMatch[]
function Highlighter:HighlightString(input) end

--- HighlightStates correctly sets all states for the buffer
---@param input LineStates
function Highlighter:HighlightStates(input) end

--- HighlightMatches sets the matches for each line from startline to endline
--- It sets all other matches in the buffer to nil to conserve memory
--- This assumes that all the states are set correctly
---@param input LineStates
---@param startline integer
---@param endline integer
function Highlighter:HighlightMatches(input, startline, endline) end

--- ReHighlightStates will scan down from `startline` and set the appropriate end of line state
--- for each line until it comes across a line whose state does not change
--- returns the number of the final line
---@param input LineStates
---@param startline integer
---@return integer
function Highlighter:ReHighlightStates(input, startline) end

--- ReHighlightLine will rehighlight the state and match for a single line
---@param input LineStates
---@param lineN integer
function Highlighter:ReHighlightLine(input, lineN) end
