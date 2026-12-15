---@meta

--- A Group represents a syntax group
---@alias Group integer

--- A Def is a full syntax definition for a language
--- It has a filetype, information about how to detect the filetype based
--- on filename or header (the first line of the file)
--- Then it has the rules which define how to highlight the file
---@class Def
---@operator unm: Def
---@field FileType string
---@field FileNameRegex regexp.Regexp
---@field HeaderRegex regexp.Regexp
---@field SignatureRegex regexp.Regexp
local Def = {}

--- MatchFileName will check the given file name with the stored regex
---@param filename string
---@return boolean
function Def:MatchFileName(filename) end

---@param firstLine integer[]
---@return boolean
function Def:MatchFileHeader(firstLine) end

--- HasFileSignature checks the presence of a stored signature
---@return boolean
function Def:HasFileSignature() end

--- MatchFileSignature will check the given line with the stored regex
---@param line integer[]
---@return boolean
function Def:MatchFileSignature(line) end

---@class Header
---@operator unm: Header
---@field FileType string
---@field FileNameRegex regexp.Regexp
---@field HeaderRegex regexp.Regexp
---@field SignatureRegex regexp.Regexp
local Header = {}

---@class HeaderYaml
---@operator unm: HeaderYaml
---@field FileType string
---@field Detect any
local HeaderYaml = {}

---@class File
---@operator unm: File
---@field FileType string
local File = {}

--- MakeHeader takes a header (.hdr file) file and parses the header
--- Header files make parsing more efficient when you only want to compute
--- on the headers of syntax files
--- A yaml file might take ~400us to parse while a header file only takes ~20us
---@param data integer[]
---@return Header
---@return any
function MakeHeader(data) end

--- MakeHeaderYaml takes a yaml spec for a syntax file and parses the
--- header
---@param data integer[]
---@return Header
---@return any
function MakeHeaderYaml(data) end

--- MatchFileName will check the given file name with the stored regex
---@param filename string
---@return boolean
function Header:MatchFileName(filename) end

---@param firstLine integer[]
---@return boolean
function Header:MatchFileHeader(firstLine) end

--- HasFileSignature checks the presence of a stored signature
---@return boolean
function Header:HasFileSignature() end

--- MatchFileSignature will check the given line with the stored regex
---@param line integer[]
---@return boolean
function Header:MatchFileSignature(line) end

---@param input integer[]
---@return File f
---@return any err
function ParseFile(input) end

--- ParseDef parses an input syntax file into a highlight Def
---@param f File
---@param header Header
---@return Def s
---@return any err
function ParseDef(f, header) end

--- HasIncludes returns whether this syntax def has any include statements
---@param d Def
---@return boolean
function HasIncludes(d) end

--- GetIncludes returns a list of filetypes that are included by this syntax def
---@param d Def
---@return string[]
function GetIncludes(d) end

--- ResolveIncludes will sort out the rules for including other filetypes
--- You should call this after parsing all the Defs
---@param def Def
---@param files File[]
function ResolveIncludes(def, files) end
