---@meta

--- The Cursor struct stores the location of the cursor in the buffer
--- as well as the selection
---@class Cursor
---@operator unm: Cursor
---@field X integer
---@field Y integer
---@field LastVisualX integer Last visual x position of the cursor. Used in cursor up/down movements for remembering the original x position when moving to a line that is shorter than current x position.
---@field LastWrappedVisualX integer Similar to LastVisualX but takes softwrapping into account, i.e. last visual x position in a visual (wrapped) line on the screen, which may be different from the line in the buffer.
---@field CurSelection Loc[] The current selection as a range of character numbers (inclusive)
---@field OrigSelection Loc[] The original selection as a range of character numbers This is used for line and word selection where it is necessary to know what the original selection was
---@field NewTrailingWsY integer The line number where a new trailing whitespace has been added or -1 if there is no new trailing whitespace at this cursor. This is used for checking if a trailing whitespace should be highlighted
---@field Num integer Which cursor index is this (for multiple cursors)
local Cursor = {}

--- LessThan returns true if l is smaller than b
---@param b Loc
---@return boolean
function Cursor:LessThan(b) end

--- GreaterThan returns true if l is bigger than b
---@param b Loc
---@return boolean
function Cursor:GreaterThan(b) end

--- GreaterEqual returns true if l is greater than or equal to b
---@param b Loc
---@return boolean
function Cursor:GreaterEqual(b) end

--- LessEqual returns true if l is less than or equal to b
---@param b Loc
---@return boolean
function Cursor:LessEqual(b) end

--- Clamp clamps a loc between start and end
---@param start Loc
---@param stop Loc
---@return Loc
function Cursor:Clamp(start, stop) end

--- MoveLA moves the cursor n characters to the left or right
--- It moves the cursor left if n is negative
---@param n integer
---@param buf LineArray
---@return Loc
function Cursor:MoveLA(n, buf) end

--- Diff returns the difference between two locs
---@param b Loc
---@param buf Buffer
---@return integer
function Cursor:Diff(b, buf) end

--- Move moves a loc n characters
---@param n integer
---@param buf Buffer
---@return Loc
function Cursor:Move(n, buf) end

--- GetWord gets the most recent word separated by any separator
--- (whitespace, punctuation, any non alphanumeric character)
---@return integer[]
---@return integer
function Cursor:GetWord() end

---@param b Buffer
function Cursor:SetBuf(b) end

---@return Buffer
function Cursor:Buf() end

--- Goto puts the cursor at the given cursor's location and gives
--- the current cursor its selection too
---@param b Cursor
function Cursor:Goto(b) end

--- GotoLoc puts the cursor at the given cursor's location and gives
--- the current cursor its selection too
---@param l Loc
function Cursor:GotoLoc(l) end

--- GetVisualX returns the x value of the cursor in visual spaces
---@param wrap boolean
---@return integer
function Cursor:GetVisualX(wrap) end

--- GetCharPosInLine gets the char position of a visual x y
--- coordinate (this is necessary because tabs are 1 char but
--- 4 visual spaces)
---@param b integer[]
---@param visualPos integer
---@return integer
function Cursor:GetCharPosInLine(b, visualPos) end

--- Start moves the cursor to the start of the line it is on
function Cursor:Start() end

--- StartOfText moves the cursor to the first non-whitespace rune of
--- the line it is on
function Cursor:StartOfText() end

--- IsStartOfText returns whether the cursor is at the first
--- non-whitespace rune of the line it is on
---@return boolean
function Cursor:IsStartOfText() end

--- End moves the cursor to the end of the line it is on
function Cursor:End() end

--- CopySelection copies the user's selection to either "primary"
--- or "clipboard"
---@param target Register
function Cursor:CopySelection(target) end

--- ResetSelection resets the user's selection
function Cursor:ResetSelection() end

--- SetSelectionStart sets the start of the selection
---@param pos Loc
function Cursor:SetSelectionStart(pos) end

--- SetSelectionEnd sets the end of the selection
---@param pos Loc
function Cursor:SetSelectionEnd(pos) end

--- HasSelection returns whether or not the user has selected anything
---@return boolean
function Cursor:HasSelection() end

--- DeleteSelection deletes the currently selected text
function Cursor:DeleteSelection() end

--- Deselect closes the cursor's current selection
--- Start indicates whether the cursor should be placed
--- at the start or end of the selection
---@param start boolean
function Cursor:Deselect(start) end

--- GetSelection returns the cursor's selection
---@return integer[]
function Cursor:GetSelection() end

--- SelectLine selects the current line
function Cursor:SelectLine() end

--- AddLineToSelection adds the current line to the selection
function Cursor:AddLineToSelection() end

--- UpN moves the cursor up N lines (if possible)
---@param amount integer
function Cursor:UpN(amount) end

--- DownN moves the cursor down N lines (if possible)
---@param amount integer
function Cursor:DownN(amount) end

--- Up moves the cursor up one line (if possible)
function Cursor:Up() end

--- Down moves the cursor down one line (if possible)
function Cursor:Down() end

--- Left moves the cursor left one cell (if possible) or to
--- the previous line if it is at the beginning
function Cursor:Left() end

--- Right moves the cursor right one cell (if possible) or
--- to the next line if it is at the end
function Cursor:Right() end

--- Relocate makes sure that the cursor is inside the bounds
--- of the buffer If it isn't, it moves it to be within the
--- buffer's lines
function Cursor:Relocate() end

--- SelectWord selects the word the cursor is currently on
function Cursor:SelectWord() end

--- AddWordToSelection adds the word the cursor is currently on
--- to the selection
function Cursor:AddWordToSelection() end

--- SelectTo selects from the current cursor location to the given
--- location
---@param loc Loc
function Cursor:SelectTo(loc) end

--- WordRight moves the cursor one word to the right
function Cursor:WordRight() end

--- WordLeft moves the cursor one word to the left
function Cursor:WordLeft() end

--- SubWordRight moves the cursor one sub-word to the right
function Cursor:SubWordRight() end

--- SubWordLeft moves the cursor one sub-word to the left
function Cursor:SubWordLeft() end

--- RuneUnder returns the rune under the given x position
---@param x integer
---@return integer
function Cursor:RuneUnder(x) end

function Cursor:StoreVisualX() end
