---@meta

---@class strings
strings = {}

strings.Builder = {}
strings.Reader = {}
strings.Replacer = {}

--- A Builder is used to efficiently build a string using [Builder.Write] methods.
--- It minimizes memory copying. The zero value is ready to use.
--- Do not copy a non-zero Builder.
---@class strings.Builder

--- String returns the accumulated string.
---@return string
function strings.Builder:String() end

--- Len returns the number of accumulated bytes; b.Len() == len(b.String()).
---@return integer
function strings.Builder:Len() end

--- Cap returns the capacity of the builder's underlying byte slice. It is the
--- total space allocated for the string being built and includes any bytes
--- already written.
---@return integer
function strings.Builder:Cap() end

--- Reset resets the [Builder] to be empty.
function strings.Builder:Reset() end

--- Grow grows b's capacity, if necessary, to guarantee space for
--- another n bytes. After Grow(n), at least n bytes can be written to b
--- without another allocation. If n is negative, Grow panics.
---@param n integer
function strings.Builder:Grow(n) end

--- Write appends the contents of p to b's buffer.
--- Write always returns len(p), nil.
---@param p integer[]
---@return integer
---@return any
function strings.Builder:Write(p) end

--- WriteByte appends the byte c to b's buffer.
--- The returned error is always nil.
---@param c integer
---@return any
function strings.Builder:WriteByte(c) end

--- WriteRune appends the UTF-8 encoding of Unicode code point r to b's buffer.
--- It returns the number of bytes written and a nil error.
---@param r integer
---@return integer
---@return any
function strings.Builder:WriteRune(r) end

--- WriteString appends the contents of s to b's buffer.
--- It returns the length of s and a nil error.
---@param s string
---@return integer
---@return any
function strings.Builder:WriteString(s) end

--- Clone returns a fresh copy of s.
--- It guarantees to make a copy of s into a new allocation,
--- which can be important when retaining only a small substring
--- of a much larger string. Using Clone can help such programs
--- use less memory. Of course, since using Clone makes a copy,
--- overuse of Clone can make programs use more memory.
--- Clone should typically be used only rarely, and only when
--- profiling indicates that it is needed.
--- For strings of length zero the string "" will be returned
--- and no allocation is made.
---@param s string
---@return string
function strings.Clone(s) end

--- Compare returns an integer comparing two strings lexicographically.
--- The result will be 0 if a == b, -1 if a < b, and +1 if a > b.
--- 
--- Use Compare when you need to perform a three-way comparison (with
--- [slices.SortFunc], for example). It is usually clearer and always faster
--- to use the built-in string comparison operators ==, <, >, and so on.
---@param a string
---@param b string
---@return integer
function strings.Compare(a, b) end

--- Lines returns an iterator over the newline-terminated lines in the string s.
--- The lines yielded by the iterator include their terminating newlines.
--- If s is empty, the iterator yields no lines at all.
--- If s does not end in a newline, the final yielded line will not end in a newline.
--- It returns a single-use iterator.
---@param s string
---@return any
function strings.Lines(s) end

--- SplitSeq returns an iterator over all substrings of s separated by sep.
--- The iterator yields the same strings that would be returned by [Split](s, sep),
--- but without constructing the slice.
--- It returns a single-use iterator.
---@param s string
---@param sep string
---@return any
function strings.SplitSeq(s, sep) end

--- SplitAfterSeq returns an iterator over substrings of s split after each instance of sep.
--- The iterator yields the same strings that would be returned by [SplitAfter](s, sep),
--- but without constructing the slice.
--- It returns a single-use iterator.
---@param s string
---@param sep string
---@return any
function strings.SplitAfterSeq(s, sep) end

--- FieldsSeq returns an iterator over substrings of s split around runs of
--- whitespace characters, as defined by [unicode.IsSpace].
--- The iterator yields the same strings that would be returned by [Fields](s),
--- but without constructing the slice.
---@param s string
---@return any
function strings.FieldsSeq(s) end

--- FieldsFuncSeq returns an iterator over substrings of s split around runs of
--- Unicode code points satisfying f(c).
--- The iterator yields the same strings that would be returned by [FieldsFunc](s),
--- but without constructing the slice.
---@param s string
---@param f fun(arg1: integer): boolean
---@return any
function strings.FieldsFuncSeq(s, f) end

--- A Reader implements the [io.Reader], [io.ReaderAt], [io.ByteReader], [io.ByteScanner],
--- [io.RuneReader], [io.RuneScanner], [io.Seeker], and [io.WriterTo] interfaces by reading
--- from a string.
--- The zero value for Reader operates like a Reader of an empty string.
---@class strings.Reader

--- Len returns the number of bytes of the unread portion of the
--- string.
---@return integer
function strings.Reader:Len() end

--- Size returns the original length of the underlying string.
--- Size is the number of bytes available for reading via [Reader.ReadAt].
--- The returned value is always the same and is not affected by calls
--- to any other method.
---@return integer
function strings.Reader:Size() end

--- Read implements the [io.Reader] interface.
---@param b integer[]
---@return integer n
---@return any err
function strings.Reader:Read(b) end

--- ReadAt implements the [io.ReaderAt] interface.
---@param b integer[]
---@param off integer
---@return integer n
---@return any err
function strings.Reader:ReadAt(b, off) end

--- ReadByte implements the [io.ByteReader] interface.
---@return integer
---@return any
function strings.Reader:ReadByte() end

--- UnreadByte implements the [io.ByteScanner] interface.
---@return any
function strings.Reader:UnreadByte() end

--- ReadRune implements the [io.RuneReader] interface.
---@return integer ch
---@return integer size
---@return any err
function strings.Reader:ReadRune() end

--- UnreadRune implements the [io.RuneScanner] interface.
---@return any
function strings.Reader:UnreadRune() end

--- Seek implements the [io.Seeker] interface.
---@param offset integer
---@param whence integer
---@return integer
---@return any
function strings.Reader:Seek(offset, whence) end

--- WriteTo implements the [io.WriterTo] interface.
---@param w Writer
---@return integer n
---@return any err
function strings.Reader:WriteTo(w) end

--- Reset resets the [Reader] to be reading from s.
---@param s string
function strings.Reader:Reset(s) end

--- NewReader returns a new [Reader] reading from s.
--- It is similar to [bytes.NewBufferString] but more efficient and non-writable.
---@param s string
---@return strings.Reader
function strings.NewReader(s) end

--- Replacer replaces a list of strings with replacements.
--- It is safe for concurrent use by multiple goroutines.
---@class strings.Replacer

--- NewReplacer returns a new [Replacer] from a list of old, new string
--- pairs. Replacements are performed in the order they appear in the
--- target string, without overlapping matches. The old string
--- comparisons are done in argument order.
--- 
--- NewReplacer panics if given an odd number of arguments.
---@param ... string
---@return strings.Replacer
function strings.NewReplacer(...) end

--- Replace returns a copy of s with all replacements performed.
---@param s string
---@return string
function strings.Replacer:Replace(s) end

--- WriteString writes s to w with all replacements performed.
---@param w Writer
---@param s string
---@return integer n
---@return any err
function strings.Replacer:WriteString(w, s) end

--- Count counts the number of non-overlapping instances of substr in s.
--- If substr is an empty string, Count returns 1 + the number of Unicode code points in s.
---@param s string
---@param substr string
---@return integer
function strings.Count(s, substr) end

--- Contains reports whether substr is within s.
---@param s string
---@param substr string
---@return boolean
function strings.Contains(s, substr) end

--- ContainsAny reports whether any Unicode code points in chars are within s.
---@param s string
---@param chars string
---@return boolean
function strings.ContainsAny(s, chars) end

--- ContainsRune reports whether the Unicode code point r is within s.
---@param s string
---@param r integer
---@return boolean
function strings.ContainsRune(s, r) end

--- ContainsFunc reports whether any Unicode code points r within s satisfy f(r).
--- It stops as soon as a call to f returns true.
---@param s string
---@param f fun(arg1: integer): boolean
---@return boolean
function strings.ContainsFunc(s, f) end

--- LastIndex returns the index of the last instance of substr in s, or -1 if substr is not present in s.
---@param s string
---@param substr string
---@return integer
function strings.LastIndex(s, substr) end

--- IndexByte returns the index of the first instance of c in s, or -1 if c is not present in s.
---@param s string
---@param c integer
---@return integer
function strings.IndexByte(s, c) end

--- IndexRune returns the index of the first instance of the Unicode code point
--- r, or -1 if rune is not present in s.
--- If r is [utf8.RuneError], it returns the first instance of any
--- invalid UTF-8 byte sequence.
---@param s string
---@param r integer
---@return integer
function strings.IndexRune(s, r) end

--- IndexAny returns the index of the first instance of any Unicode code point
--- from chars in s, or -1 if no Unicode code point from chars is present in s.
---@param s string
---@param chars string
---@return integer
function strings.IndexAny(s, chars) end

--- LastIndexAny returns the index of the last instance of any Unicode code
--- point from chars in s, or -1 if no Unicode code point from chars is
--- present in s.
---@param s string
---@param chars string
---@return integer
function strings.LastIndexAny(s, chars) end

--- LastIndexByte returns the index of the last instance of c in s, or -1 if c is not present in s.
---@param s string
---@param c integer
---@return integer
function strings.LastIndexByte(s, c) end

--- SplitN slices s into substrings separated by sep and returns a slice of
--- the substrings between those separators.
--- 
--- The count determines the number of substrings to return:
---   - n > 0: at most n substrings; the last substring will be the unsplit remainder;
---   - n == 0: the result is nil (zero substrings);
---   - n < 0: all substrings.
--- 
--- Edge cases for s and sep (for example, empty strings) are handled
--- as described in the documentation for [Split].
--- 
--- To split around the first instance of a separator, see [Cut].
---@param s string
---@param sep string
---@param n integer
---@return string[]
function strings.SplitN(s, sep, n) end

--- SplitAfterN slices s into substrings after each instance of sep and
--- returns a slice of those substrings.
--- 
--- The count determines the number of substrings to return:
---   - n > 0: at most n substrings; the last substring will be the unsplit remainder;
---   - n == 0: the result is nil (zero substrings);
---   - n < 0: all substrings.
--- 
--- Edge cases for s and sep (for example, empty strings) are handled
--- as described in the documentation for [SplitAfter].
---@param s string
---@param sep string
---@param n integer
---@return string[]
function strings.SplitAfterN(s, sep, n) end

--- Split slices s into all substrings separated by sep and returns a slice of
--- the substrings between those separators.
--- 
--- If s does not contain sep and sep is not empty, Split returns a
--- slice of length 1 whose only element is s.
--- 
--- If sep is empty, Split splits after each UTF-8 sequence. If both s
--- and sep are empty, Split returns an empty slice.
--- 
--- It is equivalent to [SplitN] with a count of -1.
--- 
--- To split around the first instance of a separator, see [Cut].
---@param s string
---@param sep string
---@return string[]
function strings.Split(s, sep) end

--- SplitAfter slices s into all substrings after each instance of sep and
--- returns a slice of those substrings.
--- 
--- If s does not contain sep and sep is not empty, SplitAfter returns
--- a slice of length 1 whose only element is s.
--- 
--- If sep is empty, SplitAfter splits after each UTF-8 sequence. If
--- both s and sep are empty, SplitAfter returns an empty slice.
--- 
--- It is equivalent to [SplitAfterN] with a count of -1.
---@param s string
---@param sep string
---@return string[]
function strings.SplitAfter(s, sep) end

--- Fields splits the string s around each instance of one or more consecutive white space
--- characters, as defined by [unicode.IsSpace], returning a slice of substrings of s or an
--- empty slice if s contains only white space. Every element of the returned slice is
--- non-empty. Unlike [Split], leading and trailing runs of white space characters
--- are discarded.
---@param s string
---@return string[]
function strings.Fields(s) end

--- FieldsFunc splits the string s at each run of Unicode code points c satisfying f(c)
--- and returns an array of slices of s. If all code points in s satisfy f(c) or the
--- string is empty, an empty slice is returned. Every element of the returned slice is
--- non-empty. Unlike [Split], leading and trailing runs of code points satisfying f(c)
--- are discarded.
--- 
--- FieldsFunc makes no guarantees about the order in which it calls f(c)
--- and assumes that f always returns the same value for a given c.
---@param s string
---@param f fun(arg1: integer): boolean
---@return string[]
function strings.FieldsFunc(s, f) end

--- Join concatenates the elements of its first argument to create a single string. The separator
--- string sep is placed between elements in the resulting string.
---@param elems string[]
---@param sep string
---@return string
function strings.Join(elems, sep) end

--- HasPrefix reports whether the string s begins with prefix.
---@param s string
---@param prefix string
---@return boolean
function strings.HasPrefix(s, prefix) end

--- HasSuffix reports whether the string s ends with suffix.
---@param s string
---@param suffix string
---@return boolean
function strings.HasSuffix(s, suffix) end

--- Map returns a copy of the string s with all its characters modified
--- according to the mapping function. If mapping returns a negative value, the character is
--- dropped from the string with no replacement.
---@param mapping fun(arg1: integer): integer
---@param s string
---@return string
function strings.Map(mapping, s) end

--- Repeat returns a new string consisting of count copies of the string s.
--- 
--- It panics if count is negative or if the result of (len(s) * count)
--- overflows.
---@param s string
---@param count integer
---@return string
function strings.Repeat(s, count) end

--- ToUpper returns s with all Unicode letters mapped to their upper case.
---@param s string
---@return string
function strings.ToUpper(s) end

--- ToLower returns s with all Unicode letters mapped to their lower case.
---@param s string
---@return string
function strings.ToLower(s) end

--- ToTitle returns a copy of the string s with all Unicode letters mapped to
--- their Unicode title case.
---@param s string
---@return string
function strings.ToTitle(s) end

--- ToUpperSpecial returns a copy of the string s with all Unicode letters mapped to their
--- upper case using the case mapping specified by c.
---@param c SpecialCase
---@param s string
---@return string
function strings.ToUpperSpecial(c, s) end

--- ToLowerSpecial returns a copy of the string s with all Unicode letters mapped to their
--- lower case using the case mapping specified by c.
---@param c SpecialCase
---@param s string
---@return string
function strings.ToLowerSpecial(c, s) end

--- ToTitleSpecial returns a copy of the string s with all Unicode letters mapped to their
--- Unicode title case, giving priority to the special casing rules.
---@param c SpecialCase
---@param s string
---@return string
function strings.ToTitleSpecial(c, s) end

--- ToValidUTF8 returns a copy of the string s with each run of invalid UTF-8 byte sequences
--- replaced by the replacement string, which may be empty.
---@param s string
---@param replacement string
---@return string
function strings.ToValidUTF8(s, replacement) end

--- Title returns a copy of the string s with all Unicode letters that begin words
--- mapped to their Unicode title case.
--- 
--- Deprecated: The rule Title uses for word boundaries does not handle Unicode
--- punctuation properly. Use golang.org/x/text/cases instead.
---@param s string
---@return string
function strings.Title(s) end

--- TrimLeftFunc returns a slice of the string s with all leading
--- Unicode code points c satisfying f(c) removed.
---@param s string
---@param f fun(arg1: integer): boolean
---@return string
function strings.TrimLeftFunc(s, f) end

--- TrimRightFunc returns a slice of the string s with all trailing
--- Unicode code points c satisfying f(c) removed.
---@param s string
---@param f fun(arg1: integer): boolean
---@return string
function strings.TrimRightFunc(s, f) end

--- TrimFunc returns a slice of the string s with all leading
--- and trailing Unicode code points c satisfying f(c) removed.
---@param s string
---@param f fun(arg1: integer): boolean
---@return string
function strings.TrimFunc(s, f) end

--- IndexFunc returns the index into s of the first Unicode
--- code point satisfying f(c), or -1 if none do.
---@param s string
---@param f fun(arg1: integer): boolean
---@return integer
function strings.IndexFunc(s, f) end

--- LastIndexFunc returns the index into s of the last
--- Unicode code point satisfying f(c), or -1 if none do.
---@param s string
---@param f fun(arg1: integer): boolean
---@return integer
function strings.LastIndexFunc(s, f) end

--- Trim returns a slice of the string s with all leading and
--- trailing Unicode code points contained in cutset removed.
---@param s string
---@param cutset string
---@return string
function strings.Trim(s, cutset) end

--- TrimLeft returns a slice of the string s with all leading
--- Unicode code points contained in cutset removed.
--- 
--- To remove a prefix, use [TrimPrefix] instead.
---@param s string
---@param cutset string
---@return string
function strings.TrimLeft(s, cutset) end

--- TrimRight returns a slice of the string s, with all trailing
--- Unicode code points contained in cutset removed.
--- 
--- To remove a suffix, use [TrimSuffix] instead.
---@param s string
---@param cutset string
---@return string
function strings.TrimRight(s, cutset) end

--- TrimSpace returns a slice (substring) of the string s,
--- with all leading and trailing white space removed,
--- as defined by Unicode.
---@param s string
---@return string
function strings.TrimSpace(s) end

--- TrimPrefix returns s without the provided leading prefix string.
--- If s doesn't start with prefix, s is returned unchanged.
---@param s string
---@param prefix string
---@return string
function strings.TrimPrefix(s, prefix) end

--- TrimSuffix returns s without the provided trailing suffix string.
--- If s doesn't end with suffix, s is returned unchanged.
---@param s string
---@param suffix string
---@return string
function strings.TrimSuffix(s, suffix) end

--- Replace returns a copy of the string s with the first n
--- non-overlapping instances of old replaced by new.
--- If old is empty, it matches at the beginning of the string
--- and after each UTF-8 sequence, yielding up to k+1 replacements
--- for a k-rune string.
--- If n < 0, there is no limit on the number of replacements.
---@param s string
---@param old string
---@param new string
---@param n integer
---@return string
function strings.Replace(s, old, new, n) end

--- ReplaceAll returns a copy of the string s with all
--- non-overlapping instances of old replaced by new.
--- If old is empty, it matches at the beginning of the string
--- and after each UTF-8 sequence, yielding up to k+1 replacements
--- for a k-rune string.
---@param s string
---@param old string
---@param new string
---@return string
function strings.ReplaceAll(s, old, new) end

--- EqualFold reports whether s and t, interpreted as UTF-8 strings,
--- are equal under simple Unicode case-folding, which is a more general
--- form of case-insensitivity.
---@param s string
---@param t string
---@return boolean
function strings.EqualFold(s, t) end

--- Index returns the index of the first instance of substr in s, or -1 if substr is not present in s.
---@param s string
---@param substr string
---@return integer
function strings.Index(s, substr) end

--- Cut slices s around the first instance of sep,
--- returning the text before and after sep.
--- The found result reports whether sep appears in s.
--- If sep does not appear in s, cut returns s, "", false.
---@param s string
---@param sep string
---@return string before
---@return string after
---@return boolean found
function strings.Cut(s, sep) end

--- CutPrefix returns s without the provided leading prefix string
--- and reports whether it found the prefix.
--- If s doesn't start with prefix, CutPrefix returns s, false.
--- If prefix is the empty string, CutPrefix returns s, true.
---@param s string
---@param prefix string
---@return string after
---@return boolean found
function strings.CutPrefix(s, prefix) end

--- CutSuffix returns s without the provided ending suffix string
--- and reports whether it found the suffix.
--- If s doesn't end with suffix, CutSuffix returns s, false.
--- If suffix is the empty string, CutSuffix returns s, true.
---@param s string
---@param suffix string
---@return string before
---@return boolean found
function strings.CutSuffix(s, suffix) end

--- CutLast slices s around the last instance of sep,
--- returning the text before and after sep.
--- The found result reports whether sep appears in s.
--- If sep does not appear in s, CutLast returns s, "", false.
---@param s string
---@param sep string
---@return string before
---@return string after
---@return boolean found
function strings.CutLast(s, sep) end

