---@meta

---@class MicroUtil
util = {}

--- Returns the UTF8 rune at the given index within a string
---@param str string
---@param idx integer
---@return string
function util.RuneAt(str, idx) end

--- Returns the leading whitespace of a string
---@param s string
---@return string
function util.GetLeadingWhitespace(s) end

---@param s string The string to check
---@return boolean isWordChar Returns true if the first rune in a string is a word character
function util.IsWordChar(s) end

--- Converts a byte array to a string
---@param b integer[]
---@return string
function util.String(b) end

--- Unzips a file to a given folder
---@param src string
---@param dest string
---@return any err
function util.Unzip(src, dest) end

--- micro's version number or commit hash
util.Version = ""

--- micro's semantic version
util.SemVersion = ""

--- Makes an HTTP Request
---@param method string
---@param url string
---@param headers string[]
---@return http.Response
---@return any err
function util.HttpRequest(method, url, headers) end

---@param str string The string to count the characters in
---@return integer count Returns the number of characters in the string
function util.CharacterCountInString(str) end

---@alias Rune integer

--- Converts a rune to a string
---@param r Rune
---@return string
function util.RuneStr(r) end
