---@meta

---@class fmt
fmt = {}

fmt.State = {}
fmt.Formatter = {}
fmt.Stringer = {}
fmt.GoStringer = {}
fmt.ScanState = {}
fmt.Scanner = {}

--- Errorf formats according to a format specifier and returns the string as a
--- value that satisfies error.
---
--- If the format specifier includes a %w verb with an error operand,
--- the returned error will implement an Unwrap method returning the operand.
--- If there is more than one %w verb, the returned error will implement an
--- Unwrap method returning a []error containing all the %w operands in the
--- order they appear in the arguments.
--- It is invalid to supply the %w verb with an operand that does not implement
--- the error interface. The %w verb is otherwise a synonym for %v.
---@param format string
---@param ... any
---@return any err
function fmt.Errorf(format, ...) end

--- State represents the printer state passed to custom formatters.
--- It provides access to the [io.Writer] interface plus information about
--- the flags and options for the operand's format specifier.
---@class fmt.State

--- Write is the function to call to emit formatted output to be printed.
---@param b integer[]
---@return integer n
---@return any err
function fmt.State:Write(b) end

--- Width returns the value of the width option and whether it has been set.
---@return integer wid
---@return boolean ok
function fmt.State:Width() end

--- Precision returns the value of the precision option and whether it has been set.
---@return integer prec
---@return boolean ok
function fmt.State:Precision() end

--- Flag reports whether the flag c, a character, has been set.
---@param c integer
---@return boolean
function fmt.State:Flag(c) end

--- Formatter is implemented by any value that has a Format method.
--- The implementation controls how [State] and rune are interpreted,
--- and may call [Sprint] or [Fprint](f) etc. to generate its output.
---@class fmt.Formatter

---@param f fmt.State
---@param verb integer
function fmt.Formatter:Format(f, verb) end

--- Stringer is implemented by any value that has a String method,
--- which defines the “native” format for that value.
--- The String method is used to print values passed as an operand
--- to any format that accepts a string or to an unformatted printer
--- such as [Print].
---@class fmt.Stringer

---@return string
function fmt.Stringer:String() end

--- GoStringer is implemented by any value that has a GoString method,
--- which defines the Go syntax for that value.
--- The GoString method is used to print values passed as an operand
--- to a %#v format.
---@class fmt.GoStringer

---@return string
function fmt.GoStringer:GoString() end

--- FormatString returns a string representing the fully qualified formatting
--- directive captured by the [State], followed by the argument verb. ([State] does not
--- itself contain the verb.) The result has a leading percent sign followed by any
--- flags, the width, and the precision. Missing flags, width, and precision are
--- omitted. This function allows a [Formatter] to reconstruct the original
--- directive triggering the call to Format.
---@param state fmt.State
---@param verb integer
---@return string
function fmt.FormatString(state, verb) end

--- Fprintf formats according to a format specifier and writes to w.
--- It returns the number of bytes written and any write error encountered.
---@param w Writer
---@param format string
---@param ... any
---@return integer n
---@return any err
function fmt.Fprintf(w, format, ...) end

--- Printf formats according to a format specifier and writes to standard output.
--- It returns the number of bytes written and any write error encountered.
---@param format string
---@param ... any
---@return integer n
---@return any err
function fmt.Printf(format, ...) end

--- Sprintf formats according to a format specifier and returns the resulting string.
---@param format string
---@param ... any
---@return string
function fmt.Sprintf(format, ...) end

--- Appendf formats according to a format specifier, appends the result to the byte
--- slice, and returns the updated slice.
---@param b integer[]
---@param format string
---@param ... any
---@return integer[]
function fmt.Appendf(b, format, ...) end

--- Fprint formats using the default formats for its operands and writes to w.
--- Spaces are added between operands when neither is a string.
--- It returns the number of bytes written and any write error encountered.
---@param w Writer
---@param ... any
---@return integer n
---@return any err
function fmt.Fprint(w, ...) end

--- Print formats using the default formats for its operands and writes to standard output.
--- Spaces are added between operands when neither is a string.
--- It returns the number of bytes written and any write error encountered.
---@param ... any
---@return integer n
---@return any err
function fmt.Print(...) end

--- Sprint formats using the default formats for its operands and returns the resulting string.
--- Spaces are added between operands when neither is a string.
---@param ... any
---@return string
function fmt.Sprint(...) end

--- Append formats using the default formats for its operands, appends the result to
--- the byte slice, and returns the updated slice.
--- Spaces are added between operands when neither is a string.
---@param b integer[]
---@param ... any
---@return integer[]
function fmt.Append(b, ...) end

--- Fprintln formats using the default formats for its operands and writes to w.
--- Spaces are always added between operands and a newline is appended.
--- It returns the number of bytes written and any write error encountered.
---@param w Writer
---@param ... any
---@return integer n
---@return any err
function fmt.Fprintln(w, ...) end

--- Println formats using the default formats for its operands and writes to standard output.
--- Spaces are always added between operands and a newline is appended.
--- It returns the number of bytes written and any write error encountered.
---@param ... any
---@return integer n
---@return any err
function fmt.Println(...) end

--- Sprintln formats using the default formats for its operands and returns the resulting string.
--- Spaces are always added between operands and a newline is appended.
---@param ... any
---@return string
function fmt.Sprintln(...) end

--- Appendln formats using the default formats for its operands, appends the result
--- to the byte slice, and returns the updated slice. Spaces are always added
--- between operands and a newline is appended.
---@param b integer[]
---@param ... any
---@return integer[]
function fmt.Appendln(b, ...) end

--- ScanState represents the scanner state passed to custom scanners.
--- Scanners may do rune-at-a-time scanning or ask the ScanState
--- to discover the next space-delimited token.
---@class fmt.ScanState

--- ReadRune reads the next rune (Unicode code point) from the input.
--- If invoked during Scanln, Fscanln, or Sscanln, ReadRune() will
--- return EOF after returning the first '\n' or when reading beyond
--- the specified width.
---@return integer r
---@return integer size
---@return any err
function fmt.ScanState:ReadRune() end

--- UnreadRune causes the next call to ReadRune to return the same rune.
---@return any
function fmt.ScanState:UnreadRune() end

--- SkipSpace skips space in the input. Newlines are treated appropriately
--- for the operation being performed; see the package documentation
--- for more information.
function fmt.ScanState:SkipSpace() end

--- Token skips space in the input if skipSpace is true, then returns the
--- run of Unicode code points c satisfying f(c).  If f is nil,
--- !unicode.IsSpace(c) is used; that is, the token will hold non-space
--- characters. Newlines are treated appropriately for the operation being
--- performed; see the package documentation for more information.
--- The returned slice points to shared data that may be overwritten
--- by the next call to Token, a call to a Scan function using the ScanState
--- as input, or when the calling Scan method returns.
---@param skipSpace boolean
---@param f fun(arg1: integer): boolean
---@return integer[] token
---@return any err
function fmt.ScanState:Token(skipSpace, f) end

--- Width returns the value of the width option and whether it has been set.
--- The unit is Unicode code points.
---@return integer wid
---@return boolean ok
function fmt.ScanState:Width() end

--- Because ReadRune is implemented by the interface, Read should never be
--- called by the scanning routines and a valid implementation of
--- ScanState may choose always to return an error from Read.
---@param buf integer[]
---@return integer n
---@return any err
function fmt.ScanState:Read(buf) end

--- Scanner is implemented by any value that has a Scan method, which scans
--- the input for the representation of a value and stores the result in the
--- receiver, which must be a pointer to be useful. The Scan method is called
--- for any argument to [Scan], [Scanf], or [Scanln] that implements it.
---@class fmt.Scanner

---@param state fmt.ScanState
---@param verb integer
---@return any
function fmt.Scanner:Scan(state, verb) end

--- Scan scans text read from standard input, storing successive
--- space-separated values into successive arguments. Newlines count
--- as space. It returns the number of items successfully scanned.
--- If that is less than the number of arguments, err will report why.
---@param ... any
---@return integer n
---@return any err
function fmt.Scan(...) end

--- Scanln is similar to [Scan], but stops scanning at a newline and
--- after the final item there must be a newline or EOF.
---@param ... any
---@return integer n
---@return any err
function fmt.Scanln(...) end

--- Scanf scans text read from standard input, storing successive
--- space-separated values into successive arguments as determined by
--- the format. It returns the number of items successfully scanned.
--- If that is less than the number of arguments, err will report why.
--- Newlines in the input must match newlines in the format.
--- The one exception: the verb %c always scans the next rune in the
--- input, even if it is a space (or tab etc.) or newline.
---@param format string
---@param ... any
---@return integer n
---@return any err
function fmt.Scanf(format, ...) end

--- Sscan scans the argument string, storing successive space-separated
--- values into successive arguments. Newlines count as space. It
--- returns the number of items successfully scanned. If that is less
--- than the number of arguments, err will report why.
---@param str string
---@param ... any
---@return integer n
---@return any err
function fmt.Sscan(str, ...) end

--- Sscanln is similar to [Sscan], but stops scanning at a newline and
--- after the final item there must be a newline or EOF.
---@param str string
---@param ... any
---@return integer n
---@return any err
function fmt.Sscanln(str, ...) end

--- Sscanf scans the argument string, storing successive space-separated
--- values into successive arguments as determined by the format. It
--- returns the number of items successfully parsed.
--- Newlines in the input must match newlines in the format.
---@param str string
---@param format string
---@param ... any
---@return integer n
---@return any err
function fmt.Sscanf(str, format, ...) end

--- Fscan scans text read from r, storing successive space-separated
--- values into successive arguments. Newlines count as space. It
--- returns the number of items successfully scanned. If that is less
--- than the number of arguments, err will report why.
---@param r Reader
---@param ... any
---@return integer n
---@return any err
function fmt.Fscan(r, ...) end

--- Fscanln is similar to [Fscan], but stops scanning at a newline and
--- after the final item there must be a newline or EOF.
---@param r Reader
---@param ... any
---@return integer n
---@return any err
function fmt.Fscanln(r, ...) end

--- Fscanf scans text read from r, storing successive space-separated
--- values into successive arguments as determined by the format. It
--- returns the number of items successfully parsed.
--- Newlines in the input must match newlines in the format.
---@param r Reader
---@param format string
---@param ... any
---@return integer n
---@return any err
function fmt.Fscanf(r, format, ...) end
