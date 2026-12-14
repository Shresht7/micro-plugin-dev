---@meta

---@class utf8
utf8 = {}

--- Numbers fundamental to the encoding.
---@type integer
utf8.RuneSelf = 128

--- Numbers fundamental to the encoding.
---@type integer
utf8.UTFMax = 4

--- FullRune reports whether the bytes in p begin with a full UTF-8 encoding of a rune.
--- An invalid encoding is considered a full Rune since it will convert as a width-1 error rune.
---@param p integer[]
---@return boolean
function utf8.FullRune(p) end

--- FullRuneInString is like FullRune but its input is a string.
---@param s string
---@return boolean
function utf8.FullRuneInString(s) end

--- DecodeRune unpacks the first UTF-8 encoding in p and returns the rune and
--- its width in bytes. If p is empty it returns ([RuneError], 0). Otherwise, if
--- the encoding is invalid, it returns (RuneError, 1). Both are impossible
--- results for correct, non-empty UTF-8.
--- 
--- An encoding is invalid if it is incorrect UTF-8, encodes a rune that is
--- out of range, or is not the shortest possible UTF-8 encoding for the
--- value. No other validation is performed.
---@param p integer[]
---@return integer r
---@return integer size
function utf8.DecodeRune(p) end

--- DecodeRuneInString is like [DecodeRune] but its input is a string. If s is
--- empty it returns ([RuneError], 0). Otherwise, if the encoding is invalid, it
--- returns (RuneError, 1). Both are impossible results for correct, non-empty
--- UTF-8.
--- 
--- An encoding is invalid if it is incorrect UTF-8, encodes a rune that is
--- out of range, or is not the shortest possible UTF-8 encoding for the
--- value. No other validation is performed.
---@param s string
---@return integer r
---@return integer size
function utf8.DecodeRuneInString(s) end

--- DecodeLastRune unpacks the last UTF-8 encoding in p and returns the rune and
--- its width in bytes. If p is empty it returns ([RuneError], 0). Otherwise, if
--- the encoding is invalid, it returns (RuneError, 1). Both are impossible
--- results for correct, non-empty UTF-8.
--- 
--- An encoding is invalid if it is incorrect UTF-8, encodes a rune that is
--- out of range, or is not the shortest possible UTF-8 encoding for the
--- value. No other validation is performed.
---@param p integer[]
---@return integer r
---@return integer size
function utf8.DecodeLastRune(p) end

--- DecodeLastRuneInString is like [DecodeLastRune] but its input is a string. If
--- s is empty it returns ([RuneError], 0). Otherwise, if the encoding is invalid,
--- it returns (RuneError, 1). Both are impossible results for correct,
--- non-empty UTF-8.
--- 
--- An encoding is invalid if it is incorrect UTF-8, encodes a rune that is
--- out of range, or is not the shortest possible UTF-8 encoding for the
--- value. No other validation is performed.
---@param s string
---@return integer r
---@return integer size
function utf8.DecodeLastRuneInString(s) end

--- RuneLen returns the number of bytes in the UTF-8 encoding of the rune.
--- It returns -1 if the rune is not a valid value to encode in UTF-8.
---@param r integer
---@return integer
function utf8.RuneLen(r) end

--- EncodeRune writes into p (which must be large enough) the UTF-8 encoding of the rune.
--- If the rune is out of range, it writes the encoding of [RuneError].
--- It returns the number of bytes written.
---@param p integer[]
---@param r integer
---@return integer
function utf8.EncodeRune(p, r) end

--- AppendRune appends the UTF-8 encoding of r to the end of p and
--- returns the extended buffer. If the rune is out of range,
--- it appends the encoding of [RuneError].
---@param p integer[]
---@param r integer
---@return integer[]
function utf8.AppendRune(p, r) end

--- RuneCount returns the number of runes in p. Erroneous and short
--- encodings are treated as single runes of width 1 byte.
---@param p integer[]
---@return integer
function utf8.RuneCount(p) end

--- RuneCountInString is like [RuneCount] but its input is a string.
---@param s string
---@return integer n
function utf8.RuneCountInString(s) end

--- RuneStart reports whether the byte could be the first byte of an encoded,
--- possibly invalid rune. Second and subsequent bytes always have the top two
--- bits set to 10.
---@param b integer
---@return boolean
function utf8.RuneStart(b) end

--- Valid reports whether p consists entirely of valid UTF-8-encoded runes.
---@param p integer[]
---@return boolean
function utf8.Valid(p) end

--- ValidString reports whether s consists entirely of valid UTF-8-encoded runes.
---@param s string
---@return boolean
function utf8.ValidString(s) end

--- ValidRune reports whether r can be legally encoded as UTF-8.
--- Code points that are out of range or a surrogate half are illegal.
---@param r integer
---@return boolean
function utf8.ValidRune(r) end

