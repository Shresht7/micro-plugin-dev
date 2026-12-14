---@meta

---@class regexp
regexp = {}

--- Regexp is the representation of a compiled regular expression.
--- A Regexp is safe for concurrent use by multiple goroutines,
--- except for configuration methods, such as [Regexp.Longest].
--- Returned Go slices use Lua's one-based indexing, but match positions are
--- zero-based byte offsets into the input.
---@class regexp.Regexp
local Regexp = {}

--- String returns the source text used to compile the regular expression.
---@return string
function Regexp:String() end

--- Copy returns a new [Regexp] object copied from re.
--- Calling [Regexp.Longest] on one copy does not affect another.
---
--- Deprecated: In earlier releases, when using a [Regexp] in multiple goroutines,
--- giving each goroutine its own copy helped to avoid lock contention.
--- As of Go 1.12, using Copy is no longer necessary to avoid lock contention.
--- Copy may still be appropriate if the reason for its use is to make
--- two copies with different [Regexp.Longest] settings.
---@return regexp.Regexp
function Regexp:Copy() end

--- Compile parses a regular expression and returns, if successful,
--- a [Regexp] object that can be used to match against text.
---
--- When matching against text, the regexp returns a match that
--- begins as early as possible in the input (leftmost), and among those
--- it chooses the one that a backtracking search would have found first.
--- This so-called leftmost-first matching is the same semantics
--- that Perl, Python, and other implementations use, although this
--- package implements it without the expense of backtracking.
--- For POSIX leftmost-longest matching, see [CompilePOSIX].
---@param expr string
---@return regexp.Regexp|nil
---@return any
function regexp.Compile(expr) end

--- CompilePOSIX is like [Compile] but restricts the regular expression
--- to POSIX ERE (egrep) syntax and changes the match semantics to
--- leftmost-longest.
---
--- That is, when matching against text, the regexp returns a match that
--- begins as early as possible in the input (leftmost), and among those
--- it chooses a match that is as long as possible.
--- This so-called leftmost-longest matching is the same semantics
--- that early regular expression implementations used and that POSIX
--- specifies.
---
--- However, there can be multiple leftmost-longest matches, with different
--- submatch choices, and here this package diverges from POSIX.
--- Among the possible leftmost-longest matches, this package chooses
--- the one that a backtracking search would have found first, while POSIX
--- specifies that the match be chosen to maximize the length of the first
--- subexpression, then the second, and so on from left to right.
--- The POSIX rule is computationally prohibitive and not even well-defined.
--- See https://swtch.com/~rsc/regexp/regexp2.html#posix for details.
---@param expr string
---@return regexp.Regexp|nil
---@return any
function regexp.CompilePOSIX(expr) end

--- Longest makes future searches prefer the leftmost-longest match.
--- That is, when matching against text, the regexp returns a match that
--- begins as early as possible in the input (leftmost), and among those
--- it chooses a match that is as long as possible.
--- This method modifies the [Regexp] and may not be called concurrently
--- with any other methods.
function Regexp:Longest() end

--- MustCompile is like [Compile] but panics if the expression cannot be parsed.
--- It simplifies safe initialization of global variables holding compiled regular
--- expressions.
---@param str string
---@return regexp.Regexp
function regexp.MustCompile(str) end

--- MustCompilePOSIX is like [CompilePOSIX] but panics if the expression cannot be parsed.
--- It simplifies safe initialization of global variables holding compiled regular
--- expressions.
---@param str string
---@return regexp.Regexp
function regexp.MustCompilePOSIX(str) end

--- NumSubexp returns the number of parenthesized subexpressions in this [Regexp].
---@return integer
function Regexp:NumSubexp() end

--- SubexpNames returns the names of the parenthesized subexpressions
--- in this [Regexp]. The name for the first sub-expression is names[2],
--- so that if m is a match slice, the name for m[i] is SubexpNames()[i].
--- Since the Regexp as a whole cannot be named, names[1] is always
--- the empty string. The slice should not be modified.
---@return string[]
function Regexp:SubexpNames() end

--- SubexpIndex returns the index of the first subexpression with the given name,
--- or -1 if there is no subexpression with that name.
--- The returned index is zero-based; add 1 to use it with a Lua slice.
---
--- Note that multiple subexpressions can be written using the same name, as in
--- (?P<bob>a+)(?P<bob>b+), which declares two subexpressions named "bob".
--- In this case, SubexpIndex returns the index of the leftmost such subexpression
--- in the regular expression.
---@param name string
---@return integer
function Regexp:SubexpIndex(name) end

--- LiteralPrefix returns a literal string that must begin any match
--- of the regular expression re. It returns the boolean true if the
--- literal string comprises the entire regular expression.
---@return string prefix
---@return boolean complete
function Regexp:LiteralPrefix() end

--- MatchReader reports whether the text returned by the [io.RuneReader]
--- contains any match of the regular expression re.
---@param r io.RuneReader
---@return boolean
function Regexp:MatchReader(r) end

--- MatchString reports whether the string s
--- contains any match of the regular expression re.
---@param s string
---@return boolean
function Regexp:MatchString(s) end

--- Match reports whether the byte slice b
--- contains any match of the regular expression re.
---@param b integer[]
---@return boolean
function Regexp:Match(b) end

--- MatchReader reports whether the text returned by the [io.RuneReader]
--- contains any match of the regular expression pattern.
--- More complicated queries need to use [Compile] and the full [Regexp] interface.
---@param pattern string
---@param r io.RuneReader
---@return boolean matched
---@return any err
function regexp.MatchReader(pattern, r) end

--- MatchString reports whether the string s
--- contains any match of the regular expression pattern.
--- More complicated queries need to use [Compile] and the full [Regexp] interface.
---@param pattern string
---@param s string
---@return boolean matched
---@return any err
function regexp.MatchString(pattern, s) end

--- Match reports whether the byte slice b
--- contains any match of the regular expression pattern.
--- More complicated queries need to use [Compile] and the full [Regexp] interface.
---@param pattern string
---@param b integer[]
---@return boolean matched
---@return any err
function regexp.Match(pattern, b) end

--- ReplaceAllString returns a copy of src, replacing matches of the [Regexp]
--- with the replacement string repl.
--- Inside repl, $ signs are interpreted as in [Regexp.Expand].
---@param src string
---@param repl string
---@return string
function Regexp:ReplaceAllString(src, repl) end

--- ReplaceAllLiteralString returns a copy of src, replacing matches of the [Regexp]
--- with the replacement string repl. The replacement repl is substituted directly,
--- without using [Regexp.Expand].
---@param src string
---@param repl string
---@return string
function Regexp:ReplaceAllLiteralString(src, repl) end

--- ReplaceAllStringFunc returns a copy of src in which all matches of the
--- [Regexp] have been replaced by the return value of function repl applied
--- to the matched substring. The replacement returned by repl is substituted
--- directly, without using [Regexp.Expand].
---@param src string
---@param repl fun(arg1: string): string
---@return string
function Regexp:ReplaceAllStringFunc(src, repl) end

--- ReplaceAll returns a copy of src, replacing matches of the [Regexp]
--- with the replacement text repl.
--- Inside repl, $ signs are interpreted as in [Regexp.Expand].
---@param src integer[]
---@param repl integer[]
---@return integer[]
function Regexp:ReplaceAll(src, repl) end

--- ReplaceAllLiteral returns a copy of src, replacing matches of the [Regexp]
--- with the replacement bytes repl. The replacement repl is substituted directly,
--- without using [Regexp.Expand].
---@param src integer[]
---@param repl integer[]
---@return integer[]
function Regexp:ReplaceAllLiteral(src, repl) end

--- ReplaceAllFunc returns a copy of src in which all matches of the
--- [Regexp] have been replaced by the return value of function repl applied
--- to the matched byte slice. The replacement returned by repl is substituted
--- directly, without using [Regexp.Expand].
---@param src integer[]
---@param repl fun(arg1: integer[]): integer[]
---@return integer[]
function Regexp:ReplaceAllFunc(src, repl) end

--- QuoteMeta returns a string that escapes all regular expression metacharacters
--- inside the argument text; the returned string is a regular expression matching
--- the literal text.
---@param s string
---@return string
function regexp.QuoteMeta(s) end

--- Find returns the text of the leftmost match for re in b.
--- The return value is nil for no match.
---@param b integer[]
---@return integer[]|nil
function Regexp:Find(b) end

--- FindString returns the text of the leftmost match for re in s.
--- The return value is the empty string both for an empty match and for no match.
--- To distinguish those two cases, use [Regexp.FindStringIndex] or [Regexp.FindStringSubmatch].
---@param s string
---@return string
function Regexp:FindString(s) end

--- FindIndex returns the location of the leftmost match for re in b.
--- The match spans the zero-based byte offsets m[1] (inclusive) to m[2] (exclusive).
--- The return value is nil for no match.
---@param b integer[]
---@return integer[]|nil m
function Regexp:FindIndex(b) end

--- FindStringIndex returns the location of the leftmost match for re in s.
--- The match spans the zero-based byte offsets m[1] (inclusive) to m[2] (exclusive).
--- The return value is nil for no match.
---@param s string
---@return integer[]|nil m
function Regexp:FindStringIndex(s) end

--- FindReaderIndex returns the location of the leftmost match for re in r.
--- The match starts at zero-based byte offset m[1] and ends just before m[2].
--- The return value is nil for no match.
---
--- FindReaderIndex may read arbitrarily far from r,
--- including reading beyond the returned match.
---@param r io.RuneReader
---@return integer[]|nil m
function Regexp:FindReaderIndex(r) end

--- FindSubmatch returns the first match for re in b, including submatches.
--- The overall match is m[1], the first submatch is m[2], and so on.
--- The return value is nil for no match.
---@param b integer[]
---@return (integer[]|nil)[]|nil
function Regexp:FindSubmatch(b) end

--- FindStringSubmatch returns the first match for re in s, including submatches.
--- The overall match is the first returned element, the first submatch is the second, and so on.
--- The return value is nil for no match.
---@param s string
---@return string[]|nil
function Regexp:FindStringSubmatch(s) end

--- FindSubmatchIndex returns the first match for re in b, including submatches.
--- The overall match spans byte offsets m[1] to m[2], the first submatch
--- spans m[3] to m[4], and so on. End offsets are exclusive.
--- The return value is nil for no match.
---@param b integer[]
---@return integer[]|nil
function Regexp:FindSubmatchIndex(b) end

--- FindStringSubmatchIndex returns the first match for re in s, including submatches.
--- The overall match spans byte offsets m[1] to m[2], the first submatch
--- spans m[3] to m[4], and so on. End offsets are exclusive.
--- The return value is nil for no match.
---@param s string
---@return integer[]|nil
function Regexp:FindStringSubmatchIndex(s) end

--- FindReaderSubmatchIndex returns the first match for re in r, including submatches.
--- The overall match spans byte offsets m[1] to m[2],
--- the first submatch spans m[3] to m[4], and so on. End offsets are exclusive.
--- The return value is nil for no match.
---
--- FindReaderSubmatchIndex may read arbitrarily far from r,
--- including reading beyond the returned match.
---@param r io.RuneReader
---@return integer[]|nil
function Regexp:FindReaderSubmatchIndex(r) end

--- FindAll returns all the matches for re in b.
--- If n >= 0, FindAll returns no more than n matches.
--- See [Regexp.All] for the equivalent iterator form.
---@param b integer[]
---@param n integer
---@return (integer[]|nil)[]|nil
function Regexp:FindAll(b, n) end

--- FindAllString returns all the matches for re in s.
--- If n >= 0, FindAllString returns no more than n matches.
--- See [Regexp.AllString] for the equivalent iterator form.
---@param s string
---@param n integer
---@return string[]|nil
function Regexp:FindAllString(s, n) end

--- FindAllIndex returns the locations of all matches for re in b.
--- If n >= 0, FindAllIndex returns no more than n matches.
--- See [Regexp.AllIndex] for the equivalent iterator form.
---@param b integer[]
---@param n integer
---@return integer[][]|nil
function Regexp:FindAllIndex(b, n) end

--- FindAllStringIndex returns the locations of all matches for re in s.
--- If n >= 0, FindAllStringIndex returns no more than n matches.
--- See [Regexp.AllStringIndex] for the equivalent iterator form.
---@param s string
---@param n integer
---@return integer[][]|nil
function Regexp:FindAllStringIndex(s, n) end

--- FindAllSubmatch returns the locations of all matches for re in b,
--- including submatch locations.
--- In each returned match m, the overall match is m[1],
--- the first submatch is m[2], and so on.
--- If n >= 0, FindAllSubmatch returns no more than n matches.
--- See [Regexp.AllSubmatch] for the equivalent iterator form.
---@param b integer[]
---@param n integer
---@return (integer[]|nil)[][]|nil
function Regexp:FindAllSubmatch(b, n) end

--- FindAllStringSubmatch returns the locations of all matches for re in s,
--- including submatch locations.
--- In each returned match m, m[1] is the overall match,
--- m[2] is the first submatch, and so on.
--- If n >= 0, FindAllStringSubmatch returns no more than n matches.
--- See [Regexp.AllStringSubmatch] for the equivalent iterator form.
---@param s string
---@param n integer
---@return string[][]|nil
function Regexp:FindAllStringSubmatch(s, n) end

--- FindAllSubmatchIndex returns the locations of all matches for re in b,
--- including submatch locations.
--- In each returned match m, the overall match spans byte offsets m[1] to m[2],
--- the first submatch spans m[3] to m[4], and so on. End offsets are exclusive.
--- If n >= 0, FindAllSubmatchIndex returns no more than n matches.
--- See [Regexp.AllSubmatchIndex] for the equivalent iterator form.
---@param b integer[]
---@param n integer
---@return integer[][]|nil
function Regexp:FindAllSubmatchIndex(b, n) end

--- FindAllStringSubmatchIndex returns the locations of all matches for re in s,
--- including submatch locations.
--- In each returned match m, the overall match spans byte offsets m[1] to m[2],
--- the first submatch spans m[3] to m[4], and so on. End offsets are exclusive.
--- If n >= 0, FindAllStringSubmatchIndex returns no more than n matches.
--- See [Regexp.AllStringSubmatchIndex] for the equivalent iterator form.
---@param s string
---@param n integer
---@return integer[][]|nil
function Regexp:FindAllStringSubmatchIndex(s, n) end

--- Expand appends template to dst and returns the result; during the
--- append, Expand replaces variables in the template with corresponding
--- matches drawn from src. The match slice should have been returned by
--- [Regexp.FindSubmatchIndex].
---
--- In the template, a variable is denoted by a substring of the form
--- $name or ${name}, where name is a non-empty sequence of letters,
--- digits, and underscores. A purely numeric name like $1 refers to
--- the submatch with the corresponding index; other names refer to
--- capturing parentheses named with the (?P<name>...) syntax. A
--- reference to an out of range or unmatched index or a name that is not
--- present in the regular expression is replaced with an empty slice.
---
--- In the $name form, name is taken to be as long as possible: $1x is
--- equivalent to ${1x}, not ${1}x, and, $10 is equivalent to ${10}, not ${1}0.
---
--- To insert a literal $ in the output, use $$ in the template.
---@param dst integer[]
---@param template integer[]
---@param src integer[]
---@param match integer[]
---@return integer[]
function Regexp:Expand(dst, template, src, match) end

--- ExpandString is like [Regexp.Expand] but the template and source are strings.
--- It appends to and returns a byte slice in order to give the calling
--- code control over allocation.
---@param dst integer[]
---@param template string
---@param src string
---@param match integer[]
---@return integer[]
function Regexp:ExpandString(dst, template, src, match) end

--- Split slices s into substrings separated by the expression and returns a slice of
--- the substrings between those expression matches.
---
--- The slice returned by this method consists of all the substrings of s
--- not contained in the slice returned by [Regexp.FindAllString]. When called on an expression
--- that contains no metacharacters, it is equivalent to [strings.SplitN].
---
--- Example:
---
--- 	s := regexp.MustCompile("a*").Split("abaabaccadaaae", 5)
--- 	// s: ["", "b", "b", "c", "cadaaae"]
---
--- The count determines the number of substrings to return:
---   - n > 0: at most n substrings; the last substring will be the unsplit remainder;
---   - n == 0: the result is nil (zero substrings);
---   - n < 0: all substrings.
---@param s string
---@param n integer
---@return string[]|nil
function Regexp:Split(s, n) end

--- AppendText implements [encoding.TextAppender]. The output
--- matches that of calling the [Regexp.String] method.
---
--- Note that the output is lossy in some cases: This method does not indicate
--- POSIX regular expressions (i.e. those compiled by calling [CompilePOSIX]), or
--- those for which the [Regexp.Longest] method has been called.
---@param b integer[]
---@return integer[]
---@return any
function Regexp:AppendText(b) end

--- MarshalText implements [encoding.TextMarshaler]. The output
--- matches that of calling the [Regexp.AppendText] method.
---
--- See [Regexp.AppendText] for more information.
---@return integer[]
---@return any
function Regexp:MarshalText() end

--- UnmarshalText implements [encoding.TextUnmarshaler] by calling
--- [Compile] on the encoded value.
---@param text integer[]
---@return any
function Regexp:UnmarshalText(text) end
