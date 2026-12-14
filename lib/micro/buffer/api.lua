---@meta

--- Go buffer package bindings exposed to Micro Lua plugins (`import("micro/buffer")`).
---@class MicroBuffer
---@field BTDefault BufType
---@field BTHelp BufType
---@field BTLog BufType
---@field BTScratch BufType
---@field BTRaw BufType
---@field BTInfo BufType
---@field MTInfo MsgType
---@field MTWarning MsgType
---@field MTError MsgType
local M = {}

--- Create a new buffer from text.
---@param text string
---@param path string
---@return Buffer
function M.NewBuffer(text, path) end

--- Open a buffer from file.
---@param path string
---@return Buffer|nil
---@return any err
function M.NewBufferFromFile(path) end

--- Create a gutter message.
---@param owner string
---@param msg string
---@param start Loc
---@param _end Loc
---@param kind MsgType
---@return Message
function M.NewMessage(owner, msg, start, _end, kind) end

--- Create a gutter message at a line.
---@param owner string
---@param msg string
---@param line integer
---@param kind MsgType
---@return Message
function M.NewMessageAtLine(owner, msg, line, kind) end

--- Create a Loc.
---@param x integer
---@param y integer
---@return Loc
function M.Loc(x, y) end

--- Create a display SLoc.
---@param line integer
---@param row integer
---@return SLoc
function M.SLoc(line, row) end

--- Get byte offset of a location in a buffer.
---@param pos Loc
---@param buf Buffer
---@return integer
function M.ByteOffset(pos, buf) end

--- Write to the log buffer.
---@param ... any
function M.Log(...) end

--- Get the log buffer.
---@return Buffer
function M.LogBuf() end

return M
