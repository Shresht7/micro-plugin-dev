---@meta

---@class MicroBuffer
buffer = {}

--- Creates a new message wtih an owner over a range defined by the start and end locations
---@param owner string
---@param msg string
---@param startPos Loc
---@param endPos Loc
---@param kind MsgType
---@return Message
function buffer.NewMessage(owner, msg, startPos, endPos, kind) end

--- Creates a new message with owner, type, and text at a given linedefined
---@param owner string
---@param msg string
---@param line integer
---@param kind MsgType
---@return Message
function buffer.NewMessageAtLine(owner, msg, line, kind) end

--- Message Type: Info
buffer.MTInfo = 0

--- Message Type: Warning
buffer.MTWarning = 1

--- Message Type: Error
buffer.MTError = 2

--- Creates a new location struct
---@param x integer
---@param y integer
---@return Loc
function buffer.Loc(x, y) end

--- Creates a new scrolling location struct
---@param line integer
---@param row integer
---@return SLoc
function buffer.SLoc(line, row) end

--- Buffer Type: Default Buffer Type
buffer.BTDefault = 0

--- Buffer Type: Help Buffer Type
buffer.BTHelp = 1

--- Buffer Type: Log Buffer Type
buffer.BTLog = 2

--- Buffer Type: Scratch Buffer Type (cannot be saved)
buffer.BTScratch = 3

--- Buffer Type: Raw Buffer Type
buffer.BTRaw = 4

--- Buffer Type: Info Buffer Type
buffer.BTInfo = 5

--- Creates a new buffer with the given text at a certain path
---@param text string
---@param path string
---@return Buffer
function buffer.NewBuffer(text, path) end

--- Creates a new buffer by reading the file at the given path from disk.
---@param path string
---@return Buffer
---@return any err Returns an error if the read operation fails (e.g., file not found)
function buffer.NewBufferFromFile(path) end

--- Returns the byte index of the given position in the buffer
---@param pos Loc
---@param buf Buffer
---@return integer
function buffer.BytesOffset(pos, buf) end

--- Writes a string to the log buffer
---@param s string
function buffer.Log(s) end

--- Returns the log buffer
---@return Buffer
function buffer.LogBuf() end
