---@meta

---@class filepath
filepath = {}

--- Match reports whether name matches the shell file name pattern.
--- The pattern syntax is:
---
--- 	pattern:
--- 		{ term }
--- 	term:
--- 		'*'         matches any sequence of non-Separator characters
--- 		'?'         matches any single non-Separator character
--- 		'[' [ '^' ] { character-range } ']'
--- 		            character class (must be non-empty)
--- 		c           matches character c (c != '*', '?', '\\', '[')
--- 		'\\' c      matches character c (except on Windows)
---
--- 	character-range:
--- 		c           matches character c (c != '\\', '-', ']')
--- 		'\\' c      matches character c (except on Windows)
--- 		lo '-' hi   matches character c for lo <= c <= hi
---
--- Path segments in the pattern must be separated by [Separator].
---
--- Match requires pattern to match all of name, not just a substring.
--- The only possible returned error is [ErrBadPattern], when pattern
--- is malformed.
---
--- On Windows, escaping is disabled. Instead, '\\' is treated as
--- path separator.
---@param pattern string
---@param name string
---@return boolean matched
---@return any err
function filepath.Match(pattern, name) end

--- Glob returns the names of all files matching pattern or nil
--- if there is no matching file. The syntax of patterns is the same
--- as in [Match]. The pattern may describe hierarchical names such as
--- /usr/*/bin/ed (assuming the [Separator] is '/').
---
--- Glob ignores file system errors such as I/O errors reading directories.
--- The only possible returned error is [ErrBadPattern], when pattern
--- is malformed.
---@param pattern string
---@return string[] matches
---@return any err
function filepath.Glob(pattern) end

--- Clean returns the shortest path name equivalent to path
--- by purely lexical processing. It applies the following rules
--- iteratively until no further processing can be done:
---
---  1. Replace multiple [Separator] elements with a single one.
---  2. Eliminate each . path name element (the current directory).
---  3. Eliminate each inner .. path name element (the parent directory)
---     along with the non-.. element that precedes it.
---  4. Eliminate .. elements that begin a rooted path:
---     that is, replace "/.." by "/" at the beginning of a path,
---     assuming Separator is '/'.
---
--- The returned path ends in a slash only if it represents a root directory,
--- such as "/" on Unix or `C:\` on Windows.
---
--- Finally, any occurrences of slash are replaced by Separator.
---
--- If the result of this process is an empty string, Clean
--- returns the string ".".
---
--- On Windows, Clean does not modify the volume name other than to replace
--- occurrences of "/" with `\`.
--- For example, Clean("//host/share/../x") returns `\\host\share\x`.
---
--- See also Rob Pike, “Lexical File Names in Plan 9 or
--- Getting Dot-Dot Right,”
--- https://9p.io/sys/doc/lexnames.html
---@param path string
---@return string
function filepath.Clean(path) end

--- ToSlash returns the result of replacing each separator character
--- in path with a slash ('/') character. Multiple separators are
--- replaced by multiple slashes.
---@param path string
---@return string
function filepath.ToSlash(path) end

--- FromSlash returns the result of replacing each slash ('/') character
--- in path with a separator character. Multiple slashes are replaced
--- by multiple separators.
---
--- See also the Localize function, which converts a slash-separated path
--- as used by the io/fs package to an operating system path.
---@param path string
---@return string
function filepath.FromSlash(path) end

--- SplitList splits a list of paths joined by the OS-specific [ListSeparator],
--- usually found in PATH or GOPATH environment variables.
--- Unlike strings.Split, SplitList returns an empty slice when passed an empty
--- string.
---@param path string
---@return string[]
function filepath.SplitList(path) end

--- Split splits path immediately following the final [Separator],
--- separating it into a directory and file name component.
--- If there is no Separator in path, Split returns an empty dir
--- and file set to path.
--- The returned values have the property that path = dir+file.
---@param path string
---@return string dir
---@return string file
function filepath.Split(path) end

--- Join joins any number of path elements into a single path,
--- separating them with an OS specific [Separator]. Empty elements
--- are ignored. The result is Cleaned. However, if the argument
--- list is empty or all its elements are empty, Join returns
--- an empty string.
--- On Windows, the result will only be a UNC path if the first
--- non-empty element is a UNC path.
---@param ... string
---@return string
function filepath.Join(...) end

--- Ext returns the file name extension used by path.
--- The extension is the suffix beginning at the final dot
--- in the final element of path; it is empty if there is
--- no dot.
---@param path string
---@return string
function filepath.Ext(path) end

--- EvalSymlinks returns the path name after the evaluation of any symbolic
--- links.
--- If path is relative the result will be relative to the current directory,
--- unless one of the components is an absolute symbolic link.
--- EvalSymlinks calls [Clean] on the result.
---@param path string
---@return string
---@return any
function filepath.EvalSymlinks(path) end

--- IsAbs reports whether the path is absolute.
---@param path string
---@return boolean
function filepath.IsAbs(path) end

--- Abs returns an absolute representation of path.
--- If the path is not absolute it will be joined with the current
--- working directory to turn it into an absolute path. The absolute
--- path name for a given file is not guaranteed to be unique.
--- Abs calls [Clean] on the result.
---@param path string
---@return string
---@return any
function filepath.Abs(path) end

--- Rel returns a relative path that is lexically equivalent to targPath when
--- joined to basePath with an intervening separator. That is,
--- [Join](basePath, Rel(basePath, targPath)) is equivalent to targPath itself.
---
--- The returned path will always be relative to basePath, even if basePath and
--- targPath share no elements. Rel calls [Clean] on the result.
---
--- An error is returned if targPath can't be made relative to basePath
--- or if knowing the current working directory would be necessary to compute it.
---@param basePath string
---@param targPath string
---@return string
---@return any
function filepath.Rel(basePath, targPath) end

--- Base returns the last element of path.
--- Trailing path separators are removed before extracting the last element.
--- If the path is empty, Base returns ".".
--- If the path consists entirely of separators, Base returns a single separator.
---@param path string
---@return string
function filepath.Base(path) end

--- Dir returns all but the last element of path, typically the path's directory.
--- After dropping the final element, Dir calls [Clean] on the path and trailing
--- slashes are removed.
--- If the path is empty, Dir returns ".".
--- If the path consists entirely of separators, Dir returns a single separator.
--- The returned path does not end in a separator unless it is the root directory.
---
--- On Windows, given a volume-only name such as "C:", Dir returns "C:.",
--- the current directory on drive C. To obtain the drive's root "C:\",
--- use [VolumeName] combined with a separator.
---@param path string
---@return string
function filepath.Dir(path) end

--- VolumeName returns leading volume name.
--- Given "C:\foo\bar" it returns "C:" on Windows.
--- Given "\\host\share\foo" it returns "\\host\share".
--- On other platforms it returns "".
---@param path string
---@return string
function filepath.VolumeName(path) end

--- HasPrefix exists for historical compatibility and should not be used.
---
--- Deprecated: HasPrefix does not respect path boundaries and
--- does not ignore case when required.
---@param p string
---@param prefix string
---@return boolean
function filepath.HasPrefix(p, prefix) end
