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

-- ------
-- BUFFER
-- ------

--- The Buffer contains the actual text data and file metadata
--- @class Buffer
--- @field Path string The absolute path to the file on disk
--- @field Name string The name of the file
--- @field Size integer The size of the buffer in bytes
--- @field StartCursor Loc The starting cursor location
local Buffer = {}

--- Inserts a string at the specified location
--- @param loc Loc The location to insert at
--- @param text string The text to insert
function Buffer:Insert(loc, text) end

--- Removes text between the start and end locations
--- @param startLoc Loc The starting location
--- @param endLoc Loc The ending location
function Buffer:Remove(startLoc, endLoc) end

--- Returns the rune (character) at the specified location
--- @param loc Loc The location to get the rune from
--- @return string rune The rune at the location
function Buffer:RuneAt(loc) end

--- Returns the word at the specified location
--- @param loc Loc The location to get the word from
--- @return string word The word at the location
function Buffer:WordAt(loc) end

--- Returns the string contents of the specified line number
--- @param y integer The row index
--- @return string line The line contents
function Buffer:Line(y) end

--- Returns the total number of lines in the buffer
--- @return integer num The number of lines
function Buffer:LinesNum() end

--- Returns the byte index of the given position in a buffer
--- @param pos Loc The position to get the byte offset for
--- @return integer offset The byte offset
function Buffer:ByteOffset(pos) end

--- Saves the buffer to disk
function Buffer:Save() end

--- Returns true if the buffer has been modified since the last save
--- @return boolean modified Whether the buffer is modified
function Buffer:IsModified() end

-- -------
-- BUFPANE
-- -------

--- Source: https://pkg.go.dev/github.com/micro-editor/micro/v2/internal/action#BufPane

--- The BufPane connects the buffer and the window viewport
--- It provides a cursor (or multiple) and defines a set of actions
--- that can be taken on the buffer
---@class BufPane
---@field Buf Buffer The buffer this BufPane views
---@field Cursor Cursor The currently active cursor (primary)
---@field DoubleClick boolean Was the last mouse event actually a double click?
---@field TripleClick boolean Was the last mouse event a triple click?
local BufPane = {}

--- Adds a new tab with an empty buffer
--- @returns boolean
function BufPane:AddTab() end

--- Cycles the suggestions and performs autocompletion if there are suggestions
--- @returns boolean
function BufPane:Autocomplete() end

--- Deletes the previous character
--- @returns boolean
function BufPane:Backspace() end

--- Creates a new keybinding
--- @param args string[] The keys for the binding
function BufPane:BindCmd(args) end

--- Returns the current bindings tree for this buffer
--- @returns table KeyTree TODO: describe structure for KeyTree
function BufPane:Bindings() end

--- Changes the current working directory
--- @param args string[]
function BufPane:CdCmd(args) end

--- Centers the view on the cursor
--- @returns boolean
function BufPane:Center() end

--- Clears the InfoBar
--- @returns boolean
function BufPane:ClearInfo() end

--- Clears the InfoBar. An alias for ClearInfo
--- @returns boolean
function BufPane:ClearStatus() end

--- Closes this pane
function BufPane:Close() end

--- CommandMode lets the user enter a command
--- @returns boolean
function BufPane:CommandMode() end

--- Copy the selection to the system clipboard
--- @returns boolean
function BufPane:Copy() end

--- Copies the current line to the clipboard.
--- If there is a selection, it copies all lines that are (fully or partially) selected
--- @returns boolean
function BufPane:CopyLine() end

--- Moves the cursor down
--- @return boolean success Whether the cursor was moved
function BufPane:CursorDown() end

--- Moves the cursor to the end of the buffer
--- @return boolean success Whether the cursor was moved
function BufPane:CursorEnd() end

--- Moves the cursor left
--- @return boolean success Whether the cursor was moved
function BufPane:CursorLeft() end

--- Places the cursor a page down,
--- moving the view to keep the cursor at the same relative position
--- @return boolean success Whether the cursor was moved
function BufPane:CursorPageDown() end

--- Places the cursor a page up,
--- moving the view to keep the cursor at the same relative position
--- @return boolean success Whether the cursor was moved
function BufPane:CursorPageUp() end

--- Moves the cursor right
--- @return boolean success Whether the cursor was moved
function BufPane:CursorRight() end

--- Moves the cursor to the start of the buffer
--- @return boolean success Whether the cursor was moved
function BufPane:CursorStart() end

--- Moves the cursor to the bottom of the view,
--- offset by scroll margin unless at the beginning or end of the file
--- @return boolean success Whether the cursor was moved
function BufPane:CursorToViewBottom() end

--- Moves the cursor to the center of the view
--- @return boolean success Whether the cursor was moved
function BufPane:CursorToViewCenter() end

--- Moves the cursor to the top of the view,
--- offset by scroll margin unless at the beginning or end of the file
--- @return boolean success Whether the cursor was moved
function BufPane:CursorToViewTop() end

--- Moves the cursor up
--- @return boolean success Whether the cursor was moved
function BufPane:CursorUp() end

--- Cut the selction to the system clipboard
--- @returns boolean
function BufPane:Cut() end

--- Cuts the current line to the clipboard
--- If there is a selection, it cuts all lines that are (fully or partially) in the selection
--- @returns boolean
function BufPane:CutLine() end

--- Cycles back in the autocomplete suggestion list
--- @returns boolean
function BufPane:CycleAutocompleteBack() end

--- Deletes the next character
--- @returns boolean
function BufPane:Delete() end

--- Deletes the current line.
--- If there is a selection, deletes all lines that are (fully or partially) in the selection
--- @returns boolean
function BufPane:DeleteLine() end

--- Deletes the sub-word to the left of the cursor
--- @returns boolean
function BufPane:DeleteSubWordLeft() end

--- Deletes the sub-word to the right of the cursor
--- @returns boolean
function BufPane:DeleteSubWordRight() end

--- Deletes the word to the left of the cursor
--- @returns boolean
function BufPane:DeleteWordLeft() end

--- Deletes the word to the right of the cursor
--- @returns boolean
function BufPane:DeleteWordRight() end

--- Deselects on the current cursor
--- @returns boolean
function BufPane:Deselect() end
