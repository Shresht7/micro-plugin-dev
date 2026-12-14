---@meta

--- A buffered reader.
---@class bufio.Reader: io.Reader
local Reader = {}

---@param p integer[]
---@return integer
---@return any
function Reader:Read(p) end

---@return integer
---@return any
function Reader:ReadByte() end

--- A combined buffered reader and writer.
---@class bufio.ReadWriter: io.Reader
---@field Reader bufio.Reader
---@field Writer any
local ReadWriter = {}

---@param p integer[]
---@return integer
---@return any
function ReadWriter:Read(p) end

---@param p integer[]
---@return integer
---@return any
function ReadWriter:Write(p) end

---@return any
function ReadWriter:Flush() end
