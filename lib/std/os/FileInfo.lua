---@meta

--- File information returned by `os.Stat`, `os.Lstat`, and file methods.
---@class os.FileInfo
local FileInfo = {}

--- Returns the file's base name.
---@return string
function FileInfo:Name() end

--- Returns the file's size in bytes.
---@return integer
function FileInfo:Size() end

--- Returns the file's mode and permission bits.
---@return os.FileMode
function FileInfo:Mode() end

--- Returns the file's modification time.
---@return time.Time
function FileInfo:ModTime() end

--- Reports whether the file is a directory.
---@return boolean
function FileInfo:IsDir() end

--- Returns underlying system-dependent data, if available.
---@return any
function FileInfo:Sys() end
