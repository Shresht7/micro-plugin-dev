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

--- The BufPane connects the buffer and the window viewport
--- It provides a cursor (or multiple) and defines a set of actions
--- that can be taken on the buffer
---@class BufPane
---@field Buf Buffer The buffer this BufPane views
---@field Cursor Cursor The currently active cursor (primary)
local BufPane = {}

--- Returns the internal ID of this BufPane
--- @returns integer id The internal ID
function BufPane:ID() end

--- Closes this pane. If this is the last pane viewing a modified buffer,
--- it will prompt the user to save
function BufPane:Quit() end

--- Force closes the pane without saving
function BufPane:ForceQuit() end

--- Saves the buffer attached to this pane
function BufPane:Save() end

--- Opens a terminal running the specified command in this panel
--- @param args string[] The command and its arguments (e.g. {"bash", "-c", "ls"})
function BufPane:TermCmd(args) end

--- Executes a command exactly as if the user typed it into the command bar
--- @param cmd string The command string
function BufPane:HandleCommand(cmd) end

--- Spawns a new tab executing the specified command (usually opening a file)
--- @param args string[]
function BufPane:NewTabCmd(args) end

--- Searches the buffer for the given string
--- @param searchStr string The string to search for
--- @param regex boolean Whether the search string should be evaluated as a regular expression
--- @param ignoreCase boolean Whether to ignore case
function BufPane:Search(searchStr, regex, ignoreCase) end

--- Jumps the cursor to the next occurrence of the active search
function BufPane:FindNext() end

--- Jumps the cursor to the previous occurrence of the active search
function BufPane:FindPrevious() end

--- Centers the viewport on the primary cursor
function BufPane:Center() end

--- Scrolls the pane viewport up by one page
function BufPane:PageUp() end

--- Scrolls the pane viewport down by one page
function BufPane:PageDown() end
