---@meta

--- A directory entry returned by `os.ReadDir` or `os.File:ReadDir`.
---@class os.DirEntry
local DirEntry = {}

--- Returns the entry's base name.
---@return string
function DirEntry:Name() end

--- Reports whether the entry describes a directory.
---@return boolean
function DirEntry:IsDir() end

--- Returns the entry's file type bits.
---@return os.FileMode
function DirEntry:Type() end

--- Returns file information for the entry and any error.
---@return os.FileInfo|nil
---@return any
function DirEntry:Info() end
