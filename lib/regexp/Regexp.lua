---@meta

--- Regexp is the representation of a compiled regular expression.
--- A Regexp is safe for concurrent use by multiple goroutines,
--- except for configuration methods, such as [Regexp.Longest].
---@class Regexp
local Regexp = {}

---@alias RuneReader any

---@param b integer[]
---@return integer[]
---@return any
function Regexp:AppendText(b) end

---@return Regexp
function Regexp:Copy() end

---@param dst integer[]
---@param template integer[]
---@param src integer[]
---@param match integer[]
---@return integer[]
function Regexp:Expand(dst, template, src, match) end

---@param dst integer[]
---@param template string
---@param src string
---@param match integer[]
---@return integer[]
function Regexp:ExpandString(dst, template, src, match) end

---@param b integer[]
---@return integer[]
function Regexp:Find(b) end

---@param b integer[]
---@param n integer
---@return integer[][]
function Regexp:FindAll(b, n) end

---@param b integer[]
---@param n integer
---@return integer[][]
function Regexp:FindAllIndex(b, n) end

---@param s string
---@param n integer
---@return string[]
function Regexp:FindAllString(s, n) end

---@param s string
---@param n integer
---@return integer[][]
function Regexp:FindAllStringIndex(s, n) end

---@param s string
---@param n integer
---@return string[][]
function Regexp:FindAllStringSubmatch(s, n) end

---@param s string
---@param n integer
---@return integer[][]
function Regexp:FindAllStringSubmatchIndex(s, n) end

---@param b integer[]
---@param n integer
---@return integer[][][]
function Regexp:FindAllSubmatch(b, n) end

---@param b integer[]
---@param n integer
---@return integer[][]
function Regexp:FindAllSubmatchIndex(b, n) end

---@param b integer[]
---@return integer[] m
function Regexp:FindIndex(b) end

---@param r RuneReader
---@return integer[] m
function Regexp:FindReaderIndex(r) end

---@param r RuneReader
---@return integer[]
function Regexp:FindReaderSubmatchIndex(r) end

---@param s string
---@return string
function Regexp:FindString(s) end

---@param s string
---@return integer[] m
function Regexp:FindStringIndex(s) end

---@param s string
---@return string[]
function Regexp:FindStringSubmatch(s) end

---@param s string
---@return integer[]
function Regexp:FindStringSubmatchIndex(s) end

---@param b integer[]
---@return integer[][]
function Regexp:FindSubmatch(b) end

---@param b integer[]
---@return integer[]
function Regexp:FindSubmatchIndex(b) end

---@return string prefix
---@return boolean complete
function Regexp:LiteralPrefix() end

function Regexp:Longest() end

---@return integer[]
---@return any
function Regexp:MarshalText() end

---@param b integer[]
---@return boolean
function Regexp:Match(b) end

---@param r RuneReader
---@return boolean
function Regexp:MatchReader(r) end

---@param s string
---@return boolean
function Regexp:MatchString(s) end

---@return integer
function Regexp:NumSubexp() end

---@param src integer[]
---@param repl integer[]
---@return integer[]
function Regexp:ReplaceAll(src, repl) end

---@param src integer[]
---@param repl fun(arg1: integer[]): integer[]
---@return integer[]
function Regexp:ReplaceAllFunc(src, repl) end

---@param src integer[]
---@param repl integer[]
---@return integer[]
function Regexp:ReplaceAllLiteral(src, repl) end

---@param src string
---@param repl string
---@return string
function Regexp:ReplaceAllLiteralString(src, repl) end

---@param src string
---@param repl string
---@return string
function Regexp:ReplaceAllString(src, repl) end

---@param src string
---@param repl fun(arg1: string): string
---@return string
function Regexp:ReplaceAllStringFunc(src, repl) end

---@param s string
---@param n integer
---@return string[]
function Regexp:Split(s, n) end

---@return string
function Regexp:String() end

---@param name string
---@return integer
function Regexp:SubexpIndex(name) end

---@return string[]
function Regexp:SubexpNames() end

---@param text integer[]
---@return any
function Regexp:UnmarshalText(text) end

