---@meta

--- Immutable username and optional password information for a URL.
---@class url.Userinfo
local Userinfo = {}

--- Returns the username.
---@return string
function Userinfo:Username() end

--- Returns the password and whether it is set.
---@return string
---@return boolean
function Userinfo:Password() end

--- Returns the encoded userinfo in the form "username[:password]".
---@return string
function Userinfo:String() end
