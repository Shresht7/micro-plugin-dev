---@meta

-- -------
-- STRUCTS
-- -------

-- TODO: Very Incomplete. Needs a lot of work.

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

--- Cursor stores the location of the cursor in the buffer as well as the selection
---@class Cursor
---@field Loc Loc The location of the cursor
---@field CurSelection Loc[] The current selection as a range of character numbers (inclusive)
---@field OrigSelection Loc[] The original selection as a range of characters numbers. Used for line and word selection where it is necessary to know what the original selection was
---@field Num integer Which cursor index is this (for multiple cursors)

--- Stores a location
---@class Loc
---@field X integer column
---@field Y integer row
