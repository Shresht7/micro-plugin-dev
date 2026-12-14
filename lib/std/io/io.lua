---@meta

---@class io
io = {}

io.Reader = {}
io.Writer = {}
io.Closer = {}
io.Seeker = {}
io.ReadWriter = {}
io.WriteCloser = {}
io.ReadWriteCloser = {}
io.ReadSeeker = {}
io.ReadSeekCloser = {}
io.WriteSeeker = {}
io.ReadWriteSeeker = {}
io.ReaderFrom = {}
io.WriterTo = {}
io.ReaderAt = {}
io.WriterAt = {}
io.ByteReader = {}
io.ByteScanner = {}
io.ByteWriter = {}
io.RuneReader = {}
io.RuneScanner = {}
io.StringWriter = {}
io.LimitedReader = {}
io.SectionReader = {}
io.OffsetWriter = {}
io.PipeReader = {}
io.PipeWriter = {}

--- Seek whence values.
---@type integer
io.SeekStart = 0

--- Seek whence values.
---@type integer
io.SeekCurrent = 1

--- Seek whence values.
---@type integer
io.SeekEnd = 2

--- Reader is the interface that wraps the basic Read method.
--- 
--- Read reads up to len(p) bytes into p. It returns the number of bytes
--- read (0 <= n <= len(p)) and any error encountered. Even if Read
--- returns n < len(p), it may use all of p as scratch space during the call.
--- If some data is available but not len(p) bytes, Read conventionally
--- returns what is available instead of waiting for more.
--- 
--- When Read encounters an error or end-of-file condition after
--- successfully reading n > 0 bytes, it returns the number of
--- bytes read. It may return the (non-nil) error from the same call
--- or return the error (and n == 0) from a subsequent call.
--- An instance of this general case is that a Reader returning
--- a non-zero number of bytes at the end of the input stream may
--- return either err == EOF or err == nil. The next Read should
--- return 0, EOF.
--- 
--- Callers should always process the n > 0 bytes returned before
--- considering the error err. Doing so correctly handles I/O errors
--- that happen after reading some bytes and also both of the
--- allowed EOF behaviors.
--- 
--- If len(p) == 0, Read should always return n == 0. It may return a
--- non-nil error if some error condition is known, such as EOF.
--- 
--- Implementations of Read are discouraged from returning a
--- zero byte count with a nil error, except when len(p) == 0.
--- Callers should treat a return of 0 and nil as indicating that
--- nothing happened; in particular it does not indicate EOF.
--- 
--- Implementations must not retain p.
---@class io.Reader

---@param p integer[]
---@return integer n
---@return any err
function io.Reader:Read(p) end

--- Writer is the interface that wraps the basic Write method.
--- 
--- Write writes len(p) bytes from p to the underlying data stream.
--- It returns the number of bytes written from p (0 <= n <= len(p))
--- and any error encountered that caused the write to stop early.
--- Write must return a non-nil error if it returns n < len(p).
--- Write must not modify the slice data, even temporarily.
--- 
--- Implementations must not retain p.
---@class io.Writer

---@param p integer[]
---@return integer n
---@return any err
function io.Writer:Write(p) end

--- Closer is the interface that wraps the basic Close method.
--- 
--- The behavior of Close after the first call is undefined.
--- Specific implementations may document their own behavior.
---@class io.Closer

---@return any
function io.Closer:Close() end

--- Seeker is the interface that wraps the basic Seek method.
--- 
--- Seek sets the offset for the next Read or Write to offset,
--- interpreted according to whence:
--- [SeekStart] means relative to the start of the file,
--- [SeekCurrent] means relative to the current offset, and
--- [SeekEnd] means relative to the end
--- (for example, offset = -2 specifies the penultimate byte of the file).
--- Seek returns the new offset relative to the start of the
--- file or an error, if any.
--- 
--- Seeking to an offset before the start of the file is an error.
--- Seeking to any positive offset may be allowed, but if the new offset exceeds
--- the size of the underlying object the behavior of subsequent I/O operations
--- is implementation-dependent.
---@class io.Seeker

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.Seeker:Seek(offset, whence) end

--- ReadWriter is the interface that groups the basic Read and Write methods.
---@class io.ReadWriter

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriter:Read(p) end

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriter:Write(p) end

--- ReadCloser is the interface that groups the basic Read and Close methods.
---@class io.ReadCloser: io.Reader
local ReadCloser = {}

---@param p integer[]
---@return integer n
---@return any err
function ReadCloser:Read(p) end

---@return any
function ReadCloser:Close() end

--- WriteCloser is the interface that groups the basic Write and Close methods.
---@class io.WriteCloser

---@param p integer[]
---@return integer n
---@return any err
function io.WriteCloser:Write(p) end

---@return any
function io.WriteCloser:Close() end

--- ReadWriteCloser is the interface that groups the basic Read, Write and Close methods.
---@class io.ReadWriteCloser

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriteCloser:Read(p) end

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriteCloser:Write(p) end

---@return any
function io.ReadWriteCloser:Close() end

--- ReadSeeker is the interface that groups the basic Read and Seek methods.
---@class io.ReadSeeker

---@param p integer[]
---@return integer n
---@return any err
function io.ReadSeeker:Read(p) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.ReadSeeker:Seek(offset, whence) end

--- ReadSeekCloser is the interface that groups the basic Read, Seek and Close
--- methods.
---@class io.ReadSeekCloser

---@param p integer[]
---@return integer n
---@return any err
function io.ReadSeekCloser:Read(p) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.ReadSeekCloser:Seek(offset, whence) end

---@return any
function io.ReadSeekCloser:Close() end

--- WriteSeeker is the interface that groups the basic Write and Seek methods.
---@class io.WriteSeeker

---@param p integer[]
---@return integer n
---@return any err
function io.WriteSeeker:Write(p) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.WriteSeeker:Seek(offset, whence) end

--- ReadWriteSeeker is the interface that groups the basic Read, Write and Seek methods.
---@class io.ReadWriteSeeker

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriteSeeker:Read(p) end

---@param p integer[]
---@return integer n
---@return any err
function io.ReadWriteSeeker:Write(p) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.ReadWriteSeeker:Seek(offset, whence) end

--- ReaderFrom is the interface that wraps the ReadFrom method.
--- 
--- ReadFrom reads data from r until EOF or error.
--- The return value n is the number of bytes read.
--- Any error except EOF encountered during the read is also returned.
--- 
--- The [Copy] function uses [ReaderFrom] if available.
---@class io.ReaderFrom

---@param r io.Reader
---@return integer n
---@return any err
function io.ReaderFrom:ReadFrom(r) end

--- WriterTo is the interface that wraps the WriteTo method.
--- 
--- WriteTo writes data to w until there's no more data to write or
--- when an error occurs. The return value n is the number of bytes
--- written. Any error encountered during the write is also returned.
--- 
--- The Copy function uses WriterTo if available.
---@class io.WriterTo

---@param w io.Writer
---@return integer n
---@return any err
function io.WriterTo:WriteTo(w) end

--- ReaderAt is the interface that wraps the basic ReadAt method.
--- 
--- ReadAt reads len(p) bytes into p starting at offset off in the
--- underlying input source. It returns the number of bytes
--- read (0 <= n <= len(p)) and any error encountered.
--- 
--- When ReadAt returns n < len(p), it returns a non-nil error
--- explaining why more bytes were not returned. In this respect,
--- ReadAt is stricter than Read.
--- 
--- Even if ReadAt returns n < len(p), it may use all of p as scratch
--- space during the call. If some data is available but not len(p) bytes,
--- ReadAt blocks until either all the data is available or an error occurs.
--- In this respect ReadAt is different from Read.
--- 
--- If the n = len(p) bytes returned by ReadAt are at the end of the
--- input source, ReadAt may return either err == EOF or err == nil.
--- 
--- If ReadAt is reading from an input source with a seek offset,
--- ReadAt should not affect nor be affected by the underlying
--- seek offset.
--- 
--- Clients of ReadAt can execute parallel ReadAt calls on the
--- same input source.
--- 
--- Implementations must not retain p.
---@class io.ReaderAt

---@param p integer[]
---@param off integer
---@return integer n
---@return any err
function io.ReaderAt:ReadAt(p, off) end

--- WriterAt is the interface that wraps the basic WriteAt method.
--- 
--- WriteAt writes len(p) bytes from p to the underlying data stream
--- at offset off. It returns the number of bytes written from p (0 <= n <= len(p))
--- and any error encountered that caused the write to stop early.
--- WriteAt must return a non-nil error if it returns n < len(p).
--- 
--- If WriteAt is writing to a destination with a seek offset,
--- WriteAt should not affect nor be affected by the underlying
--- seek offset.
--- 
--- Clients of WriteAt can execute parallel WriteAt calls on the same
--- destination if the ranges do not overlap.
--- 
--- Implementations must not retain p.
---@class io.WriterAt

---@param p integer[]
---@param off integer
---@return integer n
---@return any err
function io.WriterAt:WriteAt(p, off) end

--- ByteReader is the interface that wraps the ReadByte method.
--- 
--- ReadByte reads and returns the next byte from the input or
--- any error encountered. If ReadByte returns an error, no input
--- byte was consumed, and the returned byte value is undefined.
--- 
--- ReadByte provides an efficient interface for byte-at-time
--- processing. A [Reader] that does not implement  ByteReader
--- can be wrapped using bufio.NewReader to add this method.
---@class io.ByteReader

---@return integer
---@return any
function io.ByteReader:ReadByte() end

--- ByteScanner is the interface that adds the UnreadByte method to the
--- basic ReadByte method.
--- 
--- UnreadByte causes the next call to ReadByte to return the last byte read.
--- If the last operation was not a successful call to ReadByte, UnreadByte may
--- return an error, unread the last byte read (or the byte prior to the
--- last-unread byte), or (in implementations that support the [Seeker] interface)
--- seek to one byte before the current offset.
---@class io.ByteScanner

---@return integer
---@return any
function io.ByteScanner:ReadByte() end

---@return any
function io.ByteScanner:UnreadByte() end

--- ByteWriter is the interface that wraps the WriteByte method.
---@class io.ByteWriter

---@param c integer
---@return any
function io.ByteWriter:WriteByte(c) end

--- RuneReader is the interface that wraps the ReadRune method.
--- 
--- ReadRune reads a single encoded Unicode character
--- and returns the rune and its size in bytes. If no character is
--- available, err will be set.
---@class io.RuneReader

---@return integer r
---@return integer size
---@return any err
function io.RuneReader:ReadRune() end

--- RuneScanner is the interface that adds the UnreadRune method to the
--- basic ReadRune method.
--- 
--- UnreadRune causes the next call to ReadRune to return the last rune read.
--- If the last operation was not a successful call to ReadRune, UnreadRune may
--- return an error, unread the last rune read (or the rune prior to the
--- last-unread rune), or (in implementations that support the [Seeker] interface)
--- seek to the start of the rune before the current offset.
---@class io.RuneScanner

---@return integer r
---@return integer size
---@return any err
function io.RuneScanner:ReadRune() end

---@return any
function io.RuneScanner:UnreadRune() end

--- StringWriter is the interface that wraps the WriteString method.
---@class io.StringWriter

---@param s string
---@return integer n
---@return any err
function io.StringWriter:WriteString(s) end

--- WriteString writes the contents of the string s to w, which accepts a slice of bytes.
--- If w implements [StringWriter], [StringWriter.WriteString] is invoked directly.
--- Otherwise, [Writer.Write] is called exactly once.
---@param w io.Writer
---@param s string
---@return integer n
---@return any err
function io.WriteString(w, s) end

--- ReadAtLeast reads from r into buf until it has read at least min bytes.
--- It returns the number of bytes copied and an error if fewer bytes were read.
--- The error is EOF only if no bytes were read.
--- If an EOF happens after reading fewer than min bytes,
--- ReadAtLeast returns [ErrUnexpectedEOF].
--- If min is greater than the length of buf, ReadAtLeast returns [ErrShortBuffer].
--- On return, n >= min if and only if err == nil.
--- If r returns an error having read at least min bytes, the error is dropped.
---@param r io.Reader
---@param buf integer[]
---@param min integer
---@return integer n
---@return any err
function io.ReadAtLeast(r, buf, min) end

--- ReadFull reads exactly len(buf) bytes from r into buf.
--- It returns the number of bytes copied and an error if fewer bytes were read.
--- The error is EOF only if no bytes were read.
--- If an EOF happens after reading some but not all the bytes,
--- ReadFull returns [ErrUnexpectedEOF].
--- On return, n == len(buf) if and only if err == nil.
--- If r returns an error having read at least len(buf) bytes, the error is dropped.
---@param r io.Reader
---@param buf integer[]
---@return integer n
---@return any err
function io.ReadFull(r, buf) end

--- CopyN copies n bytes (or until an error) from src to dst.
--- It returns the number of bytes copied and the earliest
--- error encountered while copying.
--- On return, written == n if and only if err == nil.
--- 
--- If dst implements [ReaderFrom], the copy is implemented using it.
---@param dst io.Writer
---@param src io.Reader
---@param n integer
---@return integer written
---@return any err
function io.CopyN(dst, src, n) end

--- Copy copies from src to dst until either EOF is reached
--- on src or an error occurs. It returns the number of bytes
--- copied and the first error encountered while copying, if any.
--- 
--- A successful Copy returns err == nil, not err == EOF.
--- Because Copy is defined to read from src until EOF, it does
--- not treat an EOF from Read as an error to be reported.
--- 
--- If src implements [WriterTo],
--- the copy is implemented by calling src.WriteTo(dst).
--- Otherwise, if dst implements [ReaderFrom],
--- the copy is implemented by calling dst.ReadFrom(src).
---@param dst io.Writer
---@param src io.Reader
---@return integer written
---@return any err
function io.Copy(dst, src) end

--- CopyBuffer is identical to Copy except that it stages through the
--- provided buffer (if one is required) rather than allocating a
--- temporary one. If buf is nil, one is allocated; otherwise if it has
--- zero length, CopyBuffer panics.
--- 
--- If either src implements [WriterTo] or dst implements [ReaderFrom],
--- buf will not be used to perform the copy.
---@param dst io.Writer
---@param src io.Reader
---@param buf integer[]
---@return integer written
---@return any err
function io.CopyBuffer(dst, src, buf) end

--- LimitReader returns a Reader that reads from r
--- but stops with EOF after n bytes.
--- The underlying implementation is a *LimitedReader.
---@param r io.Reader
---@param n integer
---@return io.Reader
function io.LimitReader(r, n) end

--- A LimitedReader reads from R but limits the amount of
--- data returned to just N bytes. Each call to Read
--- updates N to reflect the new amount remaining.
--- Read returns EOF when N <= 0 or when the underlying R returns EOF.
---@class io.LimitedReader
---@field R io.Reader underlying reader
---@field N integer max bytes remaining

---@param p integer[]
---@return integer n
---@return any err
function io.LimitedReader:Read(p) end

--- NewSectionReader returns a [SectionReader] that reads from r
--- starting at offset off and stops with EOF after n bytes.
---@param r io.ReaderAt
---@param off integer
---@param n integer
---@return io.SectionReader
function io.NewSectionReader(r, off, n) end

--- SectionReader implements Read, Seek, and ReadAt on a section
--- of an underlying [ReaderAt].
---@class io.SectionReader

---@param p integer[]
---@return integer n
---@return any err
function io.SectionReader:Read(p) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.SectionReader:Seek(offset, whence) end

---@param p integer[]
---@param off integer
---@return integer n
---@return any err
function io.SectionReader:ReadAt(p, off) end

--- Size returns the size of the section in bytes.
---@return integer
function io.SectionReader:Size() end

--- Outer returns the underlying [ReaderAt] and offsets for the section.
--- 
--- The returned values are the same that were passed to [NewSectionReader]
--- when the [SectionReader] was created.
---@return io.ReaderAt r
---@return integer off
---@return integer n
function io.SectionReader:Outer() end

--- An OffsetWriter maps writes at offset base to offset base+off in the underlying writer.
---@class io.OffsetWriter

--- NewOffsetWriter returns an [OffsetWriter] that writes to w
--- starting at offset off.
---@param w io.WriterAt
---@param off integer
---@return io.OffsetWriter
function io.NewOffsetWriter(w, off) end

---@param p integer[]
---@return integer n
---@return any err
function io.OffsetWriter:Write(p) end

---@param p integer[]
---@param off integer
---@return integer n
---@return any err
function io.OffsetWriter:WriteAt(p, off) end

---@param offset integer
---@param whence integer
---@return integer
---@return any
function io.OffsetWriter:Seek(offset, whence) end

--- TeeReader returns a [Reader] that writes to w what it reads from r.
--- All reads from r performed through it are matched with
--- corresponding writes to w. There is no internal buffering -
--- the write must complete before the read completes.
--- Any error encountered while writing is reported as a read error.
---@param r io.Reader
---@param w io.Writer
---@return io.Reader
function io.TeeReader(r, w) end

--- NopCloser returns a [ReadCloser] with a no-op Close method wrapping
--- the provided [Reader] r.
--- If r implements [WriterTo], the returned [ReadCloser] will implement [WriterTo]
--- by forwarding calls to r.
---@param r io.Reader
---@return io.ReadCloser
function io.NopCloser(r) end

--- ReadAll reads from r until an error or EOF and returns the data it read.
--- A successful call returns err == nil, not err == EOF. Because ReadAll is
--- defined to read from src until EOF, it does not treat an EOF from Read
--- as an error to be reported.
---@param r io.Reader
---@return integer[]
---@return any
function io.ReadAll(r) end

--- MultiReader returns a Reader that's the logical concatenation of
--- the provided input readers. They're read sequentially. Once all
--- inputs have returned EOF, Read will return EOF.  If any of the readers
--- return a non-nil, non-EOF error, Read will return that error.
---@param ... io.Reader
---@return io.Reader
function io.MultiReader(...) end

--- MultiWriter creates a writer that duplicates its writes to all the
--- provided writers, similar to the Unix tee(1) command.
--- 
--- Each write is written to each listed writer, one at a time.
--- If a listed writer returns an error, that overall write operation
--- stops and returns the error; it does not continue down the list.
---@param ... io.Writer
---@return io.Writer
function io.MultiWriter(...) end

--- A PipeReader is the read half of a pipe.
---@class io.PipeReader

--- Read implements the standard Read interface:
--- it reads data from the pipe, blocking until a writer
--- arrives or the write end is closed.
--- If the write end is closed with an error, that error is
--- returned as err; otherwise err is EOF.
---@param data integer[]
---@return integer n
---@return any err
function io.PipeReader:Read(data) end

--- Close closes the reader; subsequent writes to the
--- write half of the pipe will return the error [ErrClosedPipe].
---@return any
function io.PipeReader:Close() end

--- CloseWithError closes the reader; subsequent writes
--- to the write half of the pipe will return the error err.
--- 
--- CloseWithError never overwrites the previous error if it exists
--- and always returns nil.
---@param err any
---@return any
function io.PipeReader:CloseWithError(err) end

--- A PipeWriter is the write half of a pipe.
---@class io.PipeWriter

--- Write implements the standard Write interface:
--- it writes data to the pipe, blocking until one or more readers
--- have consumed all the data or the read end is closed.
--- If the read end is closed with an error, that err is
--- returned as err; otherwise err is [ErrClosedPipe].
---@param data integer[]
---@return integer n
---@return any err
function io.PipeWriter:Write(data) end

--- Close closes the writer; subsequent reads from the
--- read half of the pipe will return no bytes and EOF.
---@return any
function io.PipeWriter:Close() end

--- CloseWithError closes the writer; subsequent reads from the
--- read half of the pipe will return no bytes and the error err,
--- or EOF if err is nil.
--- 
--- CloseWithError never overwrites the previous error if it exists
--- and always returns nil.
---@param err any
---@return any
function io.PipeWriter:CloseWithError(err) end

--- Pipe creates a synchronous in-memory pipe.
--- It can be used to connect code expecting an [io.Reader]
--- with code expecting an [io.Writer].
--- 
--- Reads and Writes on the pipe are matched one to one
--- except when multiple Reads are needed to consume a single Write.
--- That is, each Write to the [PipeWriter] blocks until it has satisfied
--- one or more Reads from the [PipeReader] that fully consume
--- the written data.
--- The data is copied directly from the Write to the corresponding
--- Read (or Reads); there is no internal buffering.
--- 
--- It is safe to call Read and Write in parallel with each other or with Close.
--- Parallel calls to Read and parallel calls to Write are also safe:
--- the individual calls will be gated sequentially.
---@return io.PipeReader
---@return io.PipeWriter
function io.Pipe() end

