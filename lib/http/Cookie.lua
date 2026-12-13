---@meta

---@alias SameSite integer

--- A Cookie represents an HTTP cookie as sent in the Set-Cookie header of an
--- HTTP response or the Cookie header of an HTTP request.
---
--- See https://tools.ietf.org/html/rfc6265 for details.
---@class Cookie
---@field Name string
---@field Value string
---@field Quoted boolean indicates whether the Value was originally quoted
---@field Path string optional
---@field Domain string optional
---@field Expires Time optional
---@field RawExpires string for reading cookies only
---@field MaxAge integer MaxAge=0 means no 'Max-Age' attribute specified. MaxAge<0 means delete cookie now, equivalently 'Max-Age: 0' MaxAge>0 means Max-Age attribute present and given in seconds
---@field Secure boolean
---@field HttpOnly boolean
---@field SameSite SameSite
---@field Partitioned boolean
---@field Raw string
---@field Unparsed string[] Raw text of unparsed attribute-value pairs
local Cookie = {}

---@return string
function Cookie:String() end

---@return any
function Cookie:Valid() end
