---@meta

--- MIME header values. Map entries take precedence over methods of the same name.
---@class textproto.MIMEHeader
---@field [string] string[]
local MIMEHeader = {}

---@param key string
---@return string
function MIMEHeader:Get(key) end

---@param key string
---@param value string
function MIMEHeader:Set(key, value) end

---@param key string
---@param value string
function MIMEHeader:Add(key, value) end

---@param key string
---@return string[]|nil
function MIMEHeader:Values(key) end

---@param key string
function MIMEHeader:Del(key) end

--- A parsed multipart form.
---@class multipart.Form
---@field Value table<string,string[]>
---@field File table<string,multipart.FileHeader[]>
local Form = {}

---@return any
function Form:RemoveAll() end

--- A multipart file header.
---@class multipart.FileHeader
---@field Filename string
---@field Header textproto.MIMEHeader
---@field Size integer
local FileHeader = {}

---@return multipart.File|nil
---@return any
function FileHeader:Open() end

--- An open multipart file.
---@class multipart.File: io.Reader
local File = {}

---@param p integer[]
---@return integer
---@return any
function File:Read(p) end

---@param p integer[]
---@param off integer
---@return integer
---@return any
function File:ReadAt(p, off) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function File:Seek(offset, whence) end

---@return any
function File:Close() end

--- A part of a multipart body.
---@class multipart.Part: io.Reader
---@field Header textproto.MIMEHeader
local Part = {}

---@param p integer[]
---@return integer
---@return any
function Part:Read(p) end

---@return string
function Part:FormName() end

---@return string
function Part:FileName() end

---@return any
function Part:Close() end

--- A reader over multipart body parts.
---@class multipart.Reader
local Reader = {}

---@return multipart.Part|nil
---@return any
function Reader:NextPart() end

---@return multipart.Part|nil
---@return any
function Reader:NextRawPart() end

---@param maxMemory integer
---@return multipart.Form|nil
---@return any
function Reader:ReadForm(maxMemory) end
