---@meta

--- Go archive/zip package bindings exposed by Micro.
---@class zip
zip = {}

--- A io.Reader serves content from a ZIP archive.
---@class zip.Reader
---@field File zip.File[]
---@field Comment string
local Reader = {}

--- A io.ReadCloser is a [io.Reader] that must be closed when no longer needed.
---@class zip.ReadCloser
---@field File zip.File[]
---@field Comment string
local ReadCloser = {}

--- RegisterDecompressor registers or overrides a custom decompressor for a
--- specific method ID. If a decompressor for a given method is not found,
--- [io.Reader] will default to looking up the decompressor at the package level.
---@param method integer
---@param dcomp zip.Decompressor
function ReadCloser:RegisterDecompressor(method, dcomp) end

--- Open opens the named file in the ZIP archive,
--- using the semantics of fs.FS.Open:
--- paths are always slash separated, with no
--- leading / or ../ elements.
---@param name string
---@return fs.File
---@return any
function ReadCloser:Open(name) end

--- A File is a single file in a ZIP archive.
--- The file information is in the embedded [FileHeader].
--- The file content can be accessed by calling [File.Open].
---@class zip.File
---@field Name string Name is the name of the file. It must be a relative path, not start with a drive letter (such as "C:"), and must use forward slashes instead of back slashes. A trailing slash indicates that this file is a directory and should have no data.
---@field Comment string Comment is any arbitrary user-defined string shorter than 64KiB.
---@field NonUTF8 boolean NonUTF8 indicates that Name and Comment are not encoded in UTF-8. By specification, the only other encoding permitted should be CP-437, but historically many ZIP readers interpret Name and Comment as whatever the system's local character encoding happens to be. This flag should only be set if the user intends to encode a non-portable ZIP file for a specific localized region. Otherwise, the io.Writer automatically sets the ZIP format's UTF-8 flag for valid UTF-8 strings.
---@field CreatorVersion integer
---@field ReaderVersion integer
---@field Flags integer
---@field Method integer Method is the compression method. If zero, Store is used.
---@field Modified time.Time Modified is the modified time of the file. When reading, an extended timestamp is preferred over the legacy MS-DOS date field, and the offset between the times is used as the timezone. If only the MS-DOS date is present, the timezone is assumed to be UTC. When writing, an extended timestamp (which is timezone-agnostic) is always emitted. The legacy MS-DOS date field is encoded according to the location of the Modified time.
---@field ModifiedTime integer ModifiedTime is an MS-DOS-encoded time. Deprecated: Use Modified instead.
---@field ModifiedDate integer ModifiedDate is an MS-DOS-encoded date. Deprecated: Use Modified instead.
---@field CRC32 integer CRC32 is the CRC32 checksum of the file content.
---@field CompressedSize integer CompressedSize is the compressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, CompressedSize is set to ^uint32(0). Deprecated: Use CompressedSize64 instead.
---@field UncompressedSize integer UncompressedSize is the uncompressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, UncompressedSize is set to ^uint32(0). Deprecated: Use UncompressedSize64 instead.
---@field CompressedSize64 integer CompressedSize64 is the compressed size of the file in bytes.
---@field UncompressedSize64 integer UncompressedSize64 is the uncompressed size of the file in bytes.
---@field Extra integer[] Extra are the extensible data fields. The writer automatically includes the appropriate Zip64 field if necessary, and [io.Writer.Close] appends the Central Directory version of the Zip64 field to Extra.
---@field ExternalAttrs integer Meaning depends on CreatorVersion
local File = {}

--- FileInfo returns an fs.FileInfo for the [FileHeader].
---@return os.FileInfo
function File:FileInfo() end

--- ModTime returns the modification time in UTC using the legacy
--- [ModifiedDate] and [ModifiedTime] fields.
---
--- Deprecated: Use [Modified] instead.
---@return time.Time
function File:ModTime() end

--- SetModTime sets the [Modified], [ModifiedTime], and [ModifiedDate] fields
--- to the given time in UTC.
---
--- Deprecated: Use [Modified] instead.
---@param t time.Time
function File:SetModTime(t) end

--- Mode returns the permission and mode bits for the [FileHeader].
---@return os.FileMode mode
function File:Mode() end

--- SetMode changes the permission and mode bits for the [FileHeader].
---@param mode os.FileMode
function File:SetMode(mode) end

--- OpenReader will open the Zip file specified by name and return a io.ReadCloser.
---
--- If any file inside the archive uses a non-local name
--- (as defined by [filepath.IsLocal]) or a name containing backslashes
--- and the GODEBUG environment variable contains `zipinsecurepath=0`,
--- OpenReader returns the reader with an ErrInsecurePath error.
--- A future version of Go may introduce this behavior by default.
--- Programs that want to accept non-local names can ignore
--- the ErrInsecurePath error and use the returned reader.
---@param name string
---@return zip.ReadCloser
---@return any
function zip.OpenReader(name) end

--- NewReader returns a new [io.Reader] reading from r, which is assumed to
--- have the given size in bytes.
---
--- If any file inside the archive uses a non-local name
--- (as defined by [filepath.IsLocal]) or a name containing backslashes
--- and the GODEBUG environment variable contains `zipinsecurepath=0`,
--- NewReader returns the reader with an [ErrInsecurePath] error.
--- A future version of Go may introduce this behavior by default.
--- Programs that want to accept non-local names can ignore
--- the [ErrInsecurePath] error and use the returned reader.
---@param r io.ReaderAt
---@param size integer
---@return zip.Reader
---@return any
function zip.NewReader(r, size) end

--- RegisterDecompressor registers or overrides a custom decompressor for a
--- specific method ID. If a decompressor for a given method is not found,
--- [io.Reader] will default to looking up the decompressor at the package level.
---@param method integer
---@param dcomp zip.Decompressor
function Reader:RegisterDecompressor(method, dcomp) end

--- Close closes the Zip file, rendering it unusable for I/O.
---@return any
function ReadCloser:Close() end

--- DataOffset returns the offset of the file's possibly-compressed
--- data, relative to the beginning of the zip file.
---
--- Most callers should instead use [File.Open], which transparently
--- decompresses data and verifies checksums.
---@return integer offset
---@return any err
function File:DataOffset() end

--- Open returns a [io.ReadCloser] that provides access to the [File]'s contents.
--- Multiple files may be read concurrently.
---@return io.ReadCloser
---@return any
function File:Open() end

--- OpenRaw returns a [io.Reader] that provides access to the [File]'s contents without
--- decompression.
---@return io.Reader
---@return any
function File:OpenRaw() end

--- Open opens the named file in the ZIP archive,
--- using the semantics of fs.FS.Open:
--- paths are always slash separated, with no
--- leading / or ../ elements.
---@param name string
---@return fs.File
---@return any
function Reader:Open(name) end

--- A Compressor returns a new compressing writer, writing to w.
--- The io.WriteCloser's Close method must be used to flush pending data to w.
--- The Compressor itself must be safe to invoke from multiple goroutines
--- simultaneously, but each returned writer will be used only by
--- one goroutine at a time.
---@alias zip.Compressor fun(w: io.Writer):(io.WriteCloser, any)

--- A Decompressor returns a new decompressing reader, reading from r.
--- The [io.ReadCloser]'s Close method must be used to release associated resources.
--- The Decompressor itself must be safe to invoke from multiple goroutines
--- simultaneously, but each returned reader will be used only by
--- one goroutine at a time.
---@alias zip.Decompressor fun(r: io.Reader): io.ReadCloser

--- FileHeader describes a file within a ZIP file.
--- See the [ZIP specification] for details.
---
--- [ZIP specification]: https://support.pkware.com/pkzip/appnote
---@class zip.FileHeader
---@field Name string Name is the name of the file. It must be a relative path, not start with a drive letter (such as "C:"), and must use forward slashes instead of back slashes. A trailing slash indicates that this file is a directory and should have no data.
---@field Comment string Comment is any arbitrary user-defined string shorter than 64KiB.
---@field NonUTF8 boolean NonUTF8 indicates that Name and Comment are not encoded in UTF-8. By specification, the only other encoding permitted should be CP-437, but historically many ZIP readers interpret Name and Comment as whatever the system's local character encoding happens to be. This flag should only be set if the user intends to encode a non-portable ZIP file for a specific localized region. Otherwise, the io.Writer automatically sets the ZIP format's UTF-8 flag for valid UTF-8 strings.
---@field CreatorVersion integer
---@field ReaderVersion integer
---@field Flags integer
---@field Method integer Method is the compression method. If zero, Store is used.
---@field Modified time.Time Modified is the modified time of the file. When reading, an extended timestamp is preferred over the legacy MS-DOS date field, and the offset between the times is used as the timezone. If only the MS-DOS date is present, the timezone is assumed to be UTC. When writing, an extended timestamp (which is timezone-agnostic) is always emitted. The legacy MS-DOS date field is encoded according to the location of the Modified time.
---@field ModifiedTime integer ModifiedTime is an MS-DOS-encoded time. Deprecated: Use Modified instead.
---@field ModifiedDate integer ModifiedDate is an MS-DOS-encoded date. Deprecated: Use Modified instead.
---@field CRC32 integer CRC32 is the CRC32 checksum of the file content.
---@field CompressedSize integer CompressedSize is the compressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, CompressedSize is set to ^uint32(0). Deprecated: Use CompressedSize64 instead.
---@field UncompressedSize integer UncompressedSize is the uncompressed size of the file in bytes. If either the uncompressed or compressed size of the file does not fit in 32 bits, UncompressedSize is set to ^uint32(0). Deprecated: Use UncompressedSize64 instead.
---@field CompressedSize64 integer CompressedSize64 is the compressed size of the file in bytes.
---@field UncompressedSize64 integer UncompressedSize64 is the uncompressed size of the file in bytes.
---@field Extra integer[] Extra are the extensible data fields. The writer automatically includes the appropriate Zip64 field if necessary, and [io.Writer.Close] appends the Central Directory version of the Zip64 field to Extra.
---@field ExternalAttrs integer Meaning depends on CreatorVersion
local FileHeader = {}

--- FileInfo returns an fs.FileInfo for the [FileHeader].
---@return os.FileInfo
function FileHeader:FileInfo() end

--- FileInfoHeader creates a partially-populated [FileHeader] from an
--- fs.FileInfo.
--- Because fs.FileInfo's Name method returns only the base name of
--- the file it describes, it may be necessary to modify the Name field
--- of the returned header to provide the full path name of the file.
--- If compression is desired, callers should set the FileHeader.Method
--- field; it is unset by default.
---@param fi os.FileInfo
---@return zip.FileHeader
---@return any
function zip.FileInfoHeader(fi) end

--- ModTime returns the modification time in UTC using the legacy
--- [ModifiedDate] and [ModifiedTime] fields.
---
--- Deprecated: Use [Modified] instead.
---@return time.Time
function FileHeader:ModTime() end

--- SetModTime sets the [Modified], [ModifiedTime], and [ModifiedDate] fields
--- to the given time in UTC.
---
--- Deprecated: Use [Modified] instead.
---@param t time.Time
function FileHeader:SetModTime(t) end

--- Mode returns the permission and mode bits for the [FileHeader].
---@return os.FileMode mode
function FileHeader:Mode() end

--- SetMode changes the permission and mode bits for the [FileHeader].
---@param mode os.FileMode
function FileHeader:SetMode(mode) end

--- io.Writer implements a zip file writer.
---@class zip.Writer
local Writer = {}

--- NewWriter returns a new [io.Writer] writing a zip file to w.
---
--- Note that the exact bytes written to w are not covered by the Go 1
--- compatibility promise. Callers, including tests, should not depend on the
--- exact written bytes.
---@param w io.Writer
---@return zip.Writer
function zip.NewWriter(w) end

--- SetOffset sets the offset of the beginning of the zip data within the
--- underlying writer. It should be used when the zip data is appended to an
--- existing file, such as a binary executable.
--- It must be called before any data is written.
---@param n integer
function Writer:SetOffset(n) end

--- Flush flushes any buffered data to the underlying writer.
--- Calling Flush is not normally necessary; calling Close is sufficient.
---@return any
function Writer:Flush() end

--- SetComment sets the end-of-central-directory comment field.
--- It can only be called before [io.Writer.Close].
---@param comment string
---@return any
function Writer:SetComment(comment) end

--- Close finishes writing the zip file by writing the central directory.
--- It does not close the underlying writer.
---@return any
function Writer:Close() end

--- Create adds a file to the zip file using the provided name.
--- It returns a [io.Writer] to which the file contents should be written.
--- The file contents will be compressed using the [Deflate] method.
--- The name must be a relative path: it must not start with a drive
--- letter (e.g. C:) or leading slash, and only forward slashes are
--- allowed. To create a directory instead of a file, add a trailing
--- slash to the name. Duplicate names will not overwrite previous entries
--- and are appended to the zip file.
--- The file's contents must be written to the [io.Writer] before the next
--- call to [io.Writer.Create], [io.Writer.CreateHeader], or [io.Writer.Close].
---@param name string
---@return io.Writer
---@return any
function Writer:Create(name) end

--- CreateHeader adds a file to the zip archive using the provided [FileHeader]
--- for the file metadata. [io.Writer] takes ownership of fh and may mutate
--- its fields. The caller must not modify fh after calling [io.Writer.CreateHeader].
---
--- This returns a [io.Writer] to which the file contents should be written.
--- The file's contents must be written to the io.Writer before the next
--- call to [io.Writer.Create], [io.Writer.CreateHeader], [io.Writer.CreateRaw], or [io.Writer.Close].
---@param fh zip.FileHeader
---@return io.Writer
---@return any
function Writer:CreateHeader(fh) end

--- CreateRaw adds a file to the zip archive using the provided [FileHeader] and
--- returns a [io.Writer] to which the file contents should be written. The file's
--- contents must be written to the io.Writer before the next call to [io.Writer.Create],
--- [io.Writer.CreateHeader], [io.Writer.CreateRaw], or [io.Writer.Close].
---
--- In contrast to [io.Writer.CreateHeader], the bytes passed to io.Writer are not compressed.
---
--- CreateRaw's argument is stored in w. If the argument is a pointer to the embedded
--- [FileHeader] in a [File] obtained from a [io.Reader] created from in-memory data,
--- then w will refer to all of that memory.
---@param fh zip.FileHeader
---@return io.Writer
---@return any
function Writer:CreateRaw(fh) end

--- Copy copies the file f (obtained from a [io.Reader]) into w. It copies the raw
--- form directly bypassing decompression, compression, and validation.
---@param f zip.File
---@return any
function Writer:Copy(f) end

--- RegisterCompressor registers or overrides a custom compressor for a specific
--- method ID. If a compressor for a given method is not found, [io.Writer] will
--- default to looking up the compressor at the package level.
---@param method integer
---@param comp zip.Compressor
function Writer:RegisterCompressor(method, comp) end

--- AddFS adds the files from fs.FS to the archive.
--- It walks the directory tree starting at the root of the filesystem
--- adding each file to the zip using deflate while maintaining the directory structure.
---@param fsys fs.FS
---@return any
function Writer:AddFS(fsys) end
