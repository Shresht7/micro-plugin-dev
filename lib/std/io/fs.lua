---@meta

--- A read-only filesystem.
---@class fs.FS
local FS = {}

---@param name string
---@return fs.File|nil
---@return any
function FS:Open(name) end

--- An open file in a filesystem.
---@class fs.File: io.Reader
local File = {}

---@return os.FileInfo|nil
---@return any
function File:Stat() end

---@param p integer[]
---@return integer
---@return any
function File:Read(p) end

---@return any
function File:Close() end
