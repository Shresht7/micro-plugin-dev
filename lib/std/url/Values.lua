---@meta

--- Query or form values, mapping case-sensitive keys to lists of strings.
--- Map entries take precedence over methods when their names match.
---@class url.Values
---@field [string] string[]
local Values = {}

--- Returns the first value associated with key, or an empty string.
---@param key string
---@return string
function Values:Get(key) end

--- Replaces the values associated with key.
---@param key string
---@param value string
function Values:Set(key, value) end

--- Appends a value to key.
---@param key string
---@param value string
function Values:Add(key, value) end

--- Deletes the values associated with key.
---@param key string
function Values:Del(key) end

--- Reports whether key is present.
---@param key string
---@return boolean
function Values:Has(key) end

--- Encodes the values in URL-encoded form, sorted by key.
---@return string
function Values:Encode() end

--- Returns a copy of the values.
---@return url.Values
function Values:Clone() end
