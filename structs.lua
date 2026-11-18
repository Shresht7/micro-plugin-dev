---@meta

-- =======
-- STRUCTS
-- =======

-- TODO: Very Incomplete. Needs a lot of work.

-- ---
-- LOC
-- ---

--- Stores a location
--- @class Loc
--- @field X integer column
--- @field Y integer row
local Loc = {}

-- ------
-- CURSOR
-- ------

--- Cursor stores the location of the cursor in the buffer as well as the selection
---@class Cursor
---@field Loc Loc The location of the cursor
---@field CurSelection Loc[] The current selection as a range of character numbers (inclusive)
---@field OrigSelection Loc[] The original selection as a range of characters numbers. Used for line and word selection where it is necessary to know what the original selection was
---@field Num integer Which cursor index is this (for multiple cursors)
local Cursor = {}

--- Moves the cursor up one line
function Cursor:Up() end

--- Moves the cursor down one line
function Cursor:Down() end

--- Moves the cursor left one character
function Cursor:Left() end

--- Moves the cursor right one character
function Cursor:Right() end

--- Moves the cursor to the exact specified absolute location
--- @param loc Loc The location to move to
function Cursor:GotoLoc(loc) end

--- Selects text from the current cursor to the given target location
--- @param loc Loc The location to select to
function Cursor:SelectTo(loc) end

--- Selects the word currently under the cursor
function Cursor:SelectWord() end

--- Selects the entire line the cursor is currently on
function Cursor:SelectLine() end

--- Returns true if the cursor currently has an active text selection
--- @return boolean hasSelection true if there is a selection, false otherwise
function Cursor:HasSelection() end

--- Gets the currently selected text as a string
--- @return string selected The selected text
function Cursor:GetSelection() end

--- Deletes the currently selected text
function Cursor:DeleteSelection() end

--- The BufPane connects the buffer and the window
--- It provides a cursor (or multiple) and defines a set of actions
--- that can be taken on the buffer
--- The `ActionHandler` can access the window for necessary info about
--- visual positions for mouse clicks and scrolling
---@class BufPane
---@field Buf Buffer The buffer this BufPane views
---@field Cursor Cursor The currently active buffer cursor

---@class Buffer
---@field StartCursor Loc The start cursor location
