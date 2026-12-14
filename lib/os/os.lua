---@meta

---@class os
os = {}

os.SyscallError = {}
os.Process = {}
os.ProcAttr = {}
os.Signal = {}
os.ProcessState = {}
os.LinkError = {}
os.Root = {}
os.File = {}

--- Readdir reads the contents of the directory associated with file and
--- returns a slice of up to n [FileInfo] values, as would be returned
--- by [Lstat], in directory order. Subsequent calls on the same file will yield
--- further FileInfos.
--- 
--- If n > 0, Readdir returns at most n FileInfo structures. In this case, if
--- Readdir returns an empty slice, it will return a non-nil error
--- explaining why. At the end of a directory, the error is [io.EOF].
--- 
--- If n <= 0, Readdir returns all the FileInfo from the directory in
--- a single slice. In this case, if Readdir succeeds (reads all
--- the way to the end of the directory), it returns the slice and a
--- nil error. If it encounters an error before the end of the
--- directory, Readdir returns the FileInfo read until that point
--- and a non-nil error.
--- 
--- Most clients are better served by the more efficient ReadDir method.
---@param n integer
---@return os.FileInfo[]
---@return any
function os.File:Readdir(n) end

--- Readdirnames reads the contents of the directory associated with file
--- and returns a slice of up to n names of files in the directory,
--- in directory order. Subsequent calls on the same file will yield
--- further names.
--- 
--- If n > 0, Readdirnames returns at most n names. In this case, if
--- Readdirnames returns an empty slice, it will return a non-nil error
--- explaining why. At the end of a directory, the error is [io.EOF].
--- 
--- If n <= 0, Readdirnames returns all the names from the directory in
--- a single slice. In this case, if Readdirnames succeeds (reads all
--- the way to the end of the directory), it returns the slice and a
--- nil error. If it encounters an error before the end of the
--- directory, Readdirnames returns the names read until that point and
--- a non-nil error.
---@param n integer
---@return string[] names
---@return any err
function os.File:Readdirnames(n) end

--- A DirEntry is an entry read from a directory
--- (using the [ReadDir] function or a [File.ReadDir] method).
---@alias os.DirEntry DirEntry

--- ReadDir reads the contents of the directory associated with the file f
--- and returns a slice of [DirEntry] values in directory order.
--- Subsequent calls on the same file will yield later DirEntry records in the directory.
--- 
--- If n > 0, ReadDir returns at most n DirEntry records.
--- In this case, if ReadDir returns an empty slice, it will return an error explaining why.
--- At the end of a directory, the error is [io.EOF].
--- 
--- If n <= 0, ReadDir returns all the DirEntry records remaining in the directory.
--- When it succeeds, it returns a nil error (not io.EOF).
---@param n integer
---@return os.DirEntry[]
---@return any
function os.File:ReadDir(n) end

--- ReadDir reads the named directory,
--- returning all its directory entries sorted by filename.
--- If an error occurs reading the directory,
--- ReadDir returns the entries it was able to read before the error,
--- along with the error.
---@param name string
---@return os.DirEntry[]
---@return any
function os.ReadDir(name) end

--- CopyFS copies the file system fsys into the directory dir,
--- creating dir if necessary.
--- 
--- Files are created with mode 0o666 plus any execute permissions
--- from the source, and directories are created with mode 0o777
--- (before umask).
--- 
--- CopyFS will not overwrite existing files. If a file name in fsys
--- already exists in the destination, CopyFS will return an error
--- such that errors.Is(err, fs.ErrExist) will be true.
--- 
--- Symbolic links in dir are followed.
--- 
--- New files added to fsys (including if dir is a subdirectory of fsys)
--- while CopyFS is running are not guaranteed to be copied.
--- 
--- Copying stops at and returns the first error encountered.
---@param dir string
---@param fsys FS
---@return any
function os.CopyFS(dir, fsys) end

--- Expand replaces ${var} or $var in the string based on the mapping function.
--- For example, [os.ExpandEnv](s) is equivalent to [os.Expand](s, [os.Getenv]).
---@param s string
---@param mapping fun(arg1: string): string
---@return string
function os.Expand(s, mapping) end

--- ExpandEnv replaces ${var} or $var in the string according to the values
--- of the current environment variables. References to undefined
--- variables are replaced by the empty string.
---@param s string
---@return string
function os.ExpandEnv(s) end

--- Getenv retrieves the value of the environment variable named by the key.
--- It returns the value, which will be empty if the variable is not present.
--- To distinguish between an empty value and an unset value, use [LookupEnv].
---@param key string
---@return string
function os.Getenv(key) end

--- LookupEnv retrieves the value of the environment variable named
--- by the key. If the variable is present in the environment the
--- value (which may be empty) is returned and the boolean is true.
--- Otherwise the returned value will be empty and the boolean will
--- be false.
---@param key string
---@return string
---@return boolean
function os.LookupEnv(key) end

--- Setenv sets the value of the environment variable named by the key.
--- It returns an error, if any.
---@param key string
---@param value string
---@return any
function os.Setenv(key, value) end

--- Unsetenv unsets a single environment variable.
---@param key string
---@return any
function os.Unsetenv(key) end

--- Clearenv deletes all environment variables.
function os.Clearenv() end

--- Environ returns a copy of strings representing the environment,
--- in the form "key=value".
---@return string[]
function os.Environ() end

--- PathError records an error and the operation and file path that caused it.
---@alias os.PathError PathError

--- SyscallError records an error from a specific system call.
---@class os.SyscallError
---@field Syscall string
---@field Err any

---@return string
function os.SyscallError:Error() end

---@return any
function os.SyscallError:Unwrap() end

--- Timeout reports whether this error represents a timeout.
---@return boolean
function os.SyscallError:Timeout() end

--- NewSyscallError returns, as an error, a new [SyscallError]
--- with the given system call name and error details.
--- As a convenience, if err is nil, NewSyscallError returns nil.
---@param syscall string
---@param err any
---@return any
function os.NewSyscallError(syscall, err) end

--- IsExist returns a boolean indicating whether its argument is known to report
--- that a file or directory already exists. It is satisfied by [ErrExist] as
--- well as some syscall errors.
--- 
--- This function predates [errors.Is]. It only supports errors returned by
--- the os package. New code should use errors.Is(err, fs.ErrExist).
---@param err any
---@return boolean
function os.IsExist(err) end

--- IsNotExist returns a boolean indicating whether its argument is known to
--- report that a file or directory does not exist. It is satisfied by
--- [ErrNotExist] as well as some syscall errors.
--- 
--- This function predates [errors.Is]. It only supports errors returned by
--- the os package. New code should use errors.Is(err, fs.ErrNotExist).
---@param err any
---@return boolean
function os.IsNotExist(err) end

--- IsPermission returns a boolean indicating whether its argument is known to
--- report that permission is denied. It is satisfied by [ErrPermission] as well
--- as some syscall errors.
--- 
--- This function predates [errors.Is]. It only supports errors returned by
--- the os package. New code should use errors.Is(err, fs.ErrPermission).
---@param err any
---@return boolean
function os.IsPermission(err) end

--- IsTimeout returns a boolean indicating whether its argument is known
--- to report that a timeout occurred.
--- 
--- This function predates [errors.Is], and the notion of whether an
--- error indicates a timeout can be ambiguous. For example, the Unix
--- error EWOULDBLOCK sometimes indicates a timeout and sometimes does not.
--- New code should use errors.Is with a value appropriate to the call
--- returning the error, such as [os.ErrDeadlineExceeded].
---@param err any
---@return boolean
function os.IsTimeout(err) end

--- Process stores the information about a process created by [StartProcess].
---@class os.Process
---@field Pid integer Pid is the operating system process ID.

--- ProcAttr holds the attributes that will be applied to a new process
--- started by StartProcess.
---@class os.ProcAttr
---@field Dir string If Dir is non-empty, the child changes into the directory before creating the process.
---@field Env string[] If Env is non-nil, it gives the environment variables for the new process in the form returned by Environ. If it is nil, the result of Environ will be used.
---@field Files os.File[] Files specifies the open files inherited by the new process. The first three entries correspond to standard input, standard output, and standard error. An implementation may support additional entries, depending on the underlying operating system. A nil entry corresponds to that file being closed when the process starts. On Unix systems, StartProcess will change these File values to blocking mode, which means that SetDeadline will stop working and calling Close will not interrupt a Read or Write.
---@field Sys SysProcAttr Operating system-specific process creation attributes. Note that setting this field means that your program may not execute properly or even compile on some operating systems.

--- A Signal represents an operating system signal.
--- The usual underlying implementation is operating system-dependent:
--- on Unix it is syscall.Signal.
---@class os.Signal

---@return string
function os.Signal:String() end

--- to distinguish from other Stringers
function os.Signal:Signal() end

--- Getpid returns the process id of the caller.
---@return integer
function os.Getpid() end

--- Getppid returns the process id of the caller's parent.
---@return integer
function os.Getppid() end

--- FindProcess looks for a running process by its pid.
--- 
--- The [Process] it returns can be used to obtain information
--- about the underlying operating system process.
--- 
--- On Unix systems, FindProcess always succeeds and returns a Process
--- for the given pid, regardless of whether the process exists. To test whether
--- the process actually exists, see whether p.Signal(syscall.Signal(0)) reports
--- an error.
---@param pid integer
---@return os.Process
---@return any
function os.FindProcess(pid) end

--- StartProcess starts a new process with the program, arguments and attributes
--- specified by name, argv and attr. The argv slice will become [os.Args] in the
--- new process, so it normally starts with the program name.
--- 
--- If the calling goroutine has locked the operating system thread
--- with [runtime.LockOSThread] and modified any inheritable OS-level
--- thread state (for example, Linux or Plan 9 name spaces), the new
--- process will inherit the caller's thread state.
--- 
--- StartProcess is a low-level interface. The [os/exec] package provides
--- higher-level interfaces.
--- 
--- If there is an error, it will be of type [*PathError].
---@param name string
---@param argv string[]
---@param attr os.ProcAttr
---@return os.Process
---@return any
function os.StartProcess(name, argv, attr) end

--- Release releases any resources associated with the [Process] p,
--- rendering it unusable in the future.
--- Release only needs to be called if [Process.Wait] is not.
---@return any
function os.Process:Release() end

--- Kill causes the [Process] to exit immediately. Kill does not wait until
--- the Process has actually exited. This only kills the Process itself,
--- not any other processes it may have started.
---@return any
function os.Process:Kill() end

--- Wait waits for the [Process] to exit, and then returns a
--- ProcessState describing its status and an error, if any.
--- Wait releases any resources associated with the Process.
--- On most operating systems, the Process must be a child
--- of the current process or an error will be returned.
---@return os.ProcessState
---@return any
function os.Process:Wait() end

--- Signal sends a signal to the [Process].
--- Sending [Interrupt] on Windows is not implemented.
---@param sig os.Signal
---@return any
function os.Process:Signal(sig) end

--- WithHandle calls a supplied function f with a valid process handle
--- as an argument. The handle is guaranteed to refer to process p
--- until f returns, even if p terminates. This function cannot be used
--- after [Process.Release] or [Process.Wait].
--- 
--- If process handles are not supported or a handle is not available,
--- it returns [ErrNoHandle]. Currently, process handles are supported
--- on Linux 5.4 or later (pidfd) and Windows.
---@param f fun(handle: uintptr)
---@return any
function os.Process:WithHandle(f) end

--- UserTime returns the user CPU time of the exited process and its children.
---@return Duration
function os.ProcessState:UserTime() end

--- SystemTime returns the system CPU time of the exited process and its children.
---@return Duration
function os.ProcessState:SystemTime() end

--- Exited reports whether the program has exited.
--- On Unix systems this reports true if the program exited due to calling exit,
--- but false if the program terminated due to a signal.
---@return boolean
function os.ProcessState:Exited() end

--- Success reports whether the program exited successfully,
--- such as with exit status 0 on Unix.
---@return boolean
function os.ProcessState:Success() end

--- Sys returns system-dependent exit information about
--- the process. Convert it to the appropriate underlying
--- type, such as [syscall.WaitStatus] on Unix, to access its contents.
---@return any
function os.ProcessState:Sys() end

--- SysUsage returns system-dependent resource usage information about
--- the exited process. Convert it to the appropriate underlying
--- type, such as [*syscall.Rusage] on Unix, to access its contents.
--- (On Unix, *syscall.Rusage matches struct rusage as defined in the
--- getrusage(2) manual page.)
---@return any
function os.ProcessState:SysUsage() end

--- ProcessState stores information about a process, as reported by Wait.
---@class os.ProcessState

--- Pid returns the process id of the exited process.
---@return integer
function os.ProcessState:Pid() end

---@return string
function os.ProcessState:String() end

--- ExitCode returns the exit code of the exited process, or -1
--- if the process hasn't exited or was terminated by a signal.
---@return integer
function os.ProcessState:ExitCode() end

--- Executable returns the path name for the executable that started
--- the current process. There is no guarantee that the path is still
--- pointing to the correct executable. If a symlink was used to start
--- the process, depending on the operating system, the result might
--- be the symlink or the path it pointed to. If a stable result is
--- needed, [path/filepath.EvalSymlinks] might help.
--- 
--- Executable returns an absolute path unless an error occurred.
--- 
--- The main use case is finding resources located relative to an
--- executable.
---@return string
---@return any
function os.Executable() end

--- Name returns the name of the file as presented to Open.
--- 
--- It is safe to call Name after [Close].
---@return string
function os.File:Name() end

--- Seek whence values.
--- 
--- Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
---@type integer
os.SEEK_SET = 0

--- Seek whence values.
--- 
--- Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
---@type integer
os.SEEK_CUR = 1

--- Seek whence values.
--- 
--- Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
---@type integer
os.SEEK_END = 2

--- LinkError records an error during a link or symlink or rename
--- system call and the paths that caused it.
---@class os.LinkError
---@field Op string
---@field Old string
---@field New string
---@field Err any

---@return string
function os.LinkError:Error() end

---@return any
function os.LinkError:Unwrap() end

--- NewFile returns a new [File] with the given file descriptor and name.
--- The returned value will be nil if fd is not a valid file descriptor.
--- 
--- NewFile's behavior differs on some platforms:
--- 
---   - On Unix, if fd is in non-blocking mode, NewFile will attempt to return a pollable file.
---   - On Windows, if fd is opened for asynchronous I/O (that is, [syscall.FILE_FLAG_OVERLAPPED]
---     has been specified in the [syscall.CreateFile] call), NewFile will attempt to return a pollable
---     file by associating fd with the Go runtime I/O completion port.
---     The I/O operations will be performed synchronously if the association fails.
--- 
--- Only pollable files support [File.SetDeadline], [File.SetReadDeadline], and [File.SetWriteDeadline].
--- 
--- After passing it to NewFile, fd may become invalid under the same conditions described
--- in the comments of [File.Fd], and the same constraints apply.
---@param fd uintptr
---@param name string
---@return os.File
function os.NewFile(fd, name) end

--- Read reads up to len(b) bytes from the File and stores them in b.
--- It returns the number of bytes read and any error encountered.
--- At end of file, Read returns 0, io.EOF.
---@param b integer[]
---@return integer n
---@return any err
function os.File:Read(b) end

--- ReadAt reads len(b) bytes from the File starting at byte offset off.
--- It returns the number of bytes read and the error, if any.
--- ReadAt always returns a non-nil error when n < len(b).
--- At end of file, that error is io.EOF.
---@param b integer[]
---@param off integer
---@return integer n
---@return any err
function os.File:ReadAt(b, off) end

--- ReadFrom implements io.ReaderFrom.
---@param r Reader
---@return integer n
---@return any err
function os.File:ReadFrom(r) end

--- Write writes len(b) bytes from b to the File.
--- It returns the number of bytes written and an error, if any.
--- Write returns a non-nil error when n != len(b).
---@param b integer[]
---@return integer n
---@return any err
function os.File:Write(b) end

--- WriteAt writes len(b) bytes to the File starting at byte offset off.
--- It returns the number of bytes written and an error, if any.
--- WriteAt returns a non-nil error when n != len(b).
--- 
--- If file was opened with the [O_APPEND] flag, WriteAt returns an error.
---@param b integer[]
---@param off integer
---@return integer n
---@return any err
function os.File:WriteAt(b, off) end

--- WriteTo implements io.WriterTo.
---@param w Writer
---@return integer n
---@return any err
function os.File:WriteTo(w) end

--- Seek sets the offset for the next Read or Write on file to offset, interpreted
--- according to whence: 0 means relative to the origin of the file, 1 means
--- relative to the current offset, and 2 means relative to the end.
--- It returns the new offset and an error, if any.
--- The behavior of Seek on a file opened with [O_APPEND] is not specified.
---@param offset integer
---@param whence integer
---@return integer ret
---@return any err
function os.File:Seek(offset, whence) end

--- WriteString is like Write, but writes the contents of string s rather than
--- a slice of bytes.
---@param s string
---@return integer n
---@return any err
function os.File:WriteString(s) end

--- Mkdir creates a new directory with the specified name and permission
--- bits (before umask).
--- If there is an error, it will be of type [*PathError].
---@param name string
---@param perm os.FileMode
---@return any
function os.Mkdir(name, perm) end

--- Chdir changes the current working directory to the named directory.
--- If there is an error, it will be of type [*PathError].
---@param dir string
---@return any
function os.Chdir(dir) end

--- Open opens the named file for reading. If successful, methods on
--- the returned file can be used for reading; the associated file
--- descriptor has mode [O_RDONLY].
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return os.File
---@return any
function os.Open(name) end

--- Create creates or truncates the named file. If the file already exists,
--- it is truncated. If the file does not exist, it is created with mode 0o666
--- (before umask). If successful, methods on the returned File can
--- be used for I/O; the associated file descriptor has mode [O_RDWR].
--- The directory containing the file must already exist.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return os.File
---@return any
function os.Create(name) end

--- OpenFile is the generalized open call; most users will use Open
--- or Create instead. It opens the named file with specified flag
--- ([O_RDONLY] etc.). If the file does not exist, and the [O_CREATE] flag
--- is passed, it is created with mode perm (before umask);
--- the containing directory must exist. If successful,
--- methods on the returned File can be used for I/O.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@param flag integer
---@param perm os.FileMode
---@return os.File
---@return any
function os.OpenFile(name, flag, perm) end

--- Rename renames (moves) oldpath to newpath.
--- If newpath already exists and is not a directory, Rename replaces it.
--- If newpath already exists and is a directory, Rename returns an error.
--- OS-specific restrictions may apply when oldpath and newpath are in different directories.
--- Even within the same directory, on non-Unix platforms Rename is not an atomic operation.
--- If there is an error, it will be of type *LinkError.
---@param oldpath string
---@param newpath string
---@return any
function os.Rename(oldpath, newpath) end

--- Readlink returns the destination of the named symbolic link.
--- If there is an error, it will be of type [*PathError].
--- 
--- If the link destination is relative, Readlink returns the relative path
--- without resolving it to an absolute one.
---@param name string
---@return string
---@return any
function os.Readlink(name) end

--- TempDir returns the default directory to use for temporary files.
--- 
--- On Unix systems, it returns $TMPDIR if non-empty, else /tmp.
--- On Windows, it uses GetTempPath, returning the first non-empty
--- value from %TMP%, %TEMP%, %USERPROFILE%, or the Windows directory.
--- On Plan 9, it returns /tmp.
--- 
--- The directory is neither guaranteed to exist nor have accessible
--- permissions.
---@return string
function os.TempDir() end

--- UserCacheDir returns the default root directory to use for user-specific
--- cached data. Users should create their own application-specific subdirectory
--- within this one and use that.
--- 
--- On Unix systems, it returns $XDG_CACHE_HOME as specified by
--- https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html if
--- non-empty, else $HOME/.cache.
--- On Darwin, it returns $HOME/Library/Caches.
--- On Windows, it returns %LocalAppData%.
--- On Plan 9, it returns $home/lib/cache.
--- 
--- If the location cannot be determined (for example, $HOME is not defined) or
--- the path in $XDG_CACHE_HOME is relative, then it will return an error.
---@return string
---@return any
function os.UserCacheDir() end

--- UserConfigDir returns the default root directory to use for user-specific
--- configuration data. Users should create their own application-specific
--- subdirectory within this one and use that.
--- 
--- On Unix systems, it returns $XDG_CONFIG_HOME as specified by
--- https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html if
--- non-empty, else $HOME/.config.
--- On Darwin, it returns $HOME/Library/Application Support.
--- On Windows, it returns %AppData%.
--- On Plan 9, it returns $home/lib.
--- 
--- If the location cannot be determined (for example, $HOME is not defined) or
--- the path in $XDG_CONFIG_HOME is relative, then it will return an error.
---@return string
---@return any
function os.UserConfigDir() end

--- UserHomeDir returns the current user's home directory.
--- 
--- On Unix, including macOS, it returns the $HOME environment variable.
--- On Windows, it returns %USERPROFILE%.
--- On Plan 9, it returns the $home environment variable.
--- 
--- If the expected variable is not set in the environment, UserHomeDir
--- returns either a platform-specific default value or a non-nil error.
---@return string
---@return any
function os.UserHomeDir() end

--- Chmod changes the mode of the named file to mode.
--- If the file is a symbolic link, it changes the mode of the link's target.
--- If there is an error, it will be of type [*PathError].
--- 
--- A different subset of the mode bits are used, depending on the
--- operating system.
--- 
--- On Unix, the mode's permission bits, [ModeSetuid], [ModeSetgid], and
--- [ModeSticky] are used.
--- 
--- On Windows, only the 0o200 bit (owner writable) of mode is used; it
--- controls whether the file's read-only attribute is set or cleared.
--- The other bits are currently unused. For compatibility with Go 1.12
--- and earlier, use a non-zero mode. Use mode 0o400 for a read-only
--- file and 0o600 for a readable+writable file.
--- 
--- On Plan 9, the mode's permission bits, [ModeAppend], [ModeExclusive],
--- and [ModeTemporary] are used.
---@param name string
---@param mode os.FileMode
---@return any
function os.Chmod(name, mode) end

--- Chmod changes the mode of the file to mode.
--- If there is an error, it will be of type [*PathError].
---@param mode os.FileMode
---@return any
function os.File:Chmod(mode) end

--- SetDeadline sets the read and write deadlines for a File.
--- It is equivalent to calling both SetReadDeadline and SetWriteDeadline.
--- 
--- Only some kinds of files support setting a deadline. Calls to SetDeadline
--- for files that do not support deadlines will return ErrNoDeadline.
--- On most systems ordinary files do not support deadlines, but pipes do.
--- 
--- A deadline is an absolute time after which I/O operations fail with an
--- error instead of blocking. The deadline applies to all future and pending
--- I/O, not just the immediately following call to Read or Write.
--- After a deadline has been exceeded, the connection can be refreshed
--- by setting a deadline in the future.
--- 
--- If the deadline is exceeded a call to Read or Write or to other I/O
--- methods will return an error that wraps ErrDeadlineExceeded.
--- This can be tested using errors.Is(err, os.ErrDeadlineExceeded).
--- That error implements the Timeout method, and calling the Timeout
--- method will return true, but there are other possible errors for which
--- the Timeout will return true even if the deadline has not been exceeded.
--- 
--- An idle timeout can be implemented by repeatedly extending
--- the deadline after successful Read or Write calls.
--- 
--- A zero value for t means I/O operations will not time out.
---@param t Time
---@return any
function os.File:SetDeadline(t) end

--- SetReadDeadline sets the deadline for future Read calls and any
--- currently-blocked Read call.
--- A zero value for t means Read will not time out.
--- Not all files support setting deadlines; see SetDeadline.
---@param t Time
---@return any
function os.File:SetReadDeadline(t) end

--- SetWriteDeadline sets the deadline for any future Write calls and any
--- currently-blocked Write call.
--- Even if Write times out, it may return n > 0, indicating that
--- some of the data was successfully written.
--- A zero value for t means Write will not time out.
--- Not all files support setting deadlines; see SetDeadline.
---@param t Time
---@return any
function os.File:SetWriteDeadline(t) end

--- SyscallConn returns a raw file.
--- This implements the syscall.Conn interface.
---@return RawConn
---@return any
function os.File:SyscallConn() end

--- Fd returns the system file descriptor or handle referencing the open file.
--- If f is closed, the descriptor becomes invalid.
--- If f is garbage collected, a finalizer may close the descriptor,
--- making it invalid; see [runtime.SetFinalizer] for more information on when
--- a finalizer might be run.
--- 
--- Do not close the returned descriptor; that could cause a later
--- close of f to close an unrelated descriptor.
--- 
--- Fd's behavior differs on some platforms:
--- 
---   - On Unix and Windows, [File.SetDeadline] methods will stop working.
---   - On Windows, the file descriptor will be disassociated from the
---     Go runtime I/O completion port if there are no concurrent I/O
---     operations on the file.
--- 
--- For most uses prefer the f.SyscallConn method.
---@return uintptr
function os.File:Fd() end

--- DirFS returns a file system (an fs.FS) for the tree of files rooted at the directory dir.
--- 
--- Note that DirFS("/prefix") only guarantees that the Open calls it makes to the
--- operating system will begin with "/prefix": DirFS("/prefix").Open("file") is the
--- same as os.Open("/prefix/file"). So if /prefix/file is a symbolic link pointing outside
--- the /prefix tree, then using DirFS does not stop the access any more than using
--- os.Open does. Additionally, the root of the fs.FS returned for a relative path,
--- DirFS("prefix"), will be affected by later calls to Chdir. DirFS is therefore not
--- a general substitute for a chroot-style security mechanism when the directory tree
--- contains arbitrary content.
--- 
--- Use [Root.FS] to obtain a fs.FS that prevents escapes from the tree via symbolic links.
--- 
--- The directory dir must not be "".
--- 
--- The result implements [io/fs.StatFS], [io/fs.ReadFileFS], [io/fs.ReadDirFS], and
--- [io/fs.ReadLinkFS].
---@param dir string
---@return FS
function os.DirFS(dir) end

--- ReadFile reads the named file and returns the contents.
--- A successful call returns err == nil, not err == EOF.
--- Because ReadFile reads the whole file, it does not treat an EOF from Read
--- as an error to be reported.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return integer[]
---@return any
function os.ReadFile(name) end

--- WriteFile writes data to the named file, creating it if necessary.
--- If the file does not exist, WriteFile creates it with permissions perm (before umask);
--- otherwise WriteFile truncates it before writing, without changing permissions.
--- Since WriteFile requires multiple system calls to complete, a failure mid-operation
--- can leave the file in a partially written state.
---@param name string
---@param data integer[]
---@param perm os.FileMode
---@return any
function os.WriteFile(name, data, perm) end

--- Close closes the [File], rendering it unusable for I/O.
--- On files that support [File.SetDeadline], any pending I/O operations will
--- be canceled and return immediately with an [ErrClosed] error.
--- Close will return an error if it has already been called.
---@return any
function os.File:Close() end

--- Chown changes the numeric uid and gid of the named file.
--- If the file is a symbolic link, it changes the uid and gid of the link's target.
--- A uid or gid of -1 means to not change that value.
--- If there is an error, it will be of type [*PathError].
--- 
--- On Windows or Plan 9, Chown always returns the [syscall.EWINDOWS] or
--- [syscall.EPLAN9] error, wrapped in [*PathError].
---@param name string
---@param uid integer
---@param gid integer
---@return any
function os.Chown(name, uid, gid) end

--- Lchown changes the numeric uid and gid of the named file.
--- If the file is a symbolic link, it changes the uid and gid of the link itself.
--- If there is an error, it will be of type [*PathError].
--- 
--- On Windows, it always returns the [syscall.EWINDOWS] error, wrapped
--- in [*PathError].
---@param name string
---@param uid integer
---@param gid integer
---@return any
function os.Lchown(name, uid, gid) end

--- Chown changes the numeric uid and gid of the named file.
--- If there is an error, it will be of type [*PathError].
--- 
--- On Windows, it always returns the [syscall.EWINDOWS] error, wrapped
--- in [*PathError].
---@param uid integer
---@param gid integer
---@return any
function os.File:Chown(uid, gid) end

--- Truncate changes the size of the file.
--- It does not change the I/O offset.
--- If there is an error, it will be of type [*PathError].
---@param size integer
---@return any
function os.File:Truncate(size) end

--- Sync commits the current contents of the file to stable storage.
--- Typically, this means flushing the file system's in-memory copy
--- of recently written data to disk.
---@return any
function os.File:Sync() end

--- Chtimes changes the access and modification times of the named
--- file, similar to the Unix utime() or utimes() functions.
--- A zero [time.Time] value will leave the corresponding file time unchanged.
--- 
--- The underlying filesystem may truncate or round the values to a
--- less precise time unit.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@param atime Time
---@param mtime Time
---@return any
function os.Chtimes(name, atime, mtime) end

--- Chdir changes the current working directory to the file,
--- which must be a directory.
--- If there is an error, it will be of type [*PathError].
---@return any
function os.File:Chdir() end

--- DevNull is the name of the operating system's “null device.”
--- On Unix-like systems, it is "/dev/null"; on Windows, "NUL".
---@type string
os.DevNull = "NUL"

--- Truncate changes the size of the named file.
--- If the file is a symbolic link, it changes the size of the link's target.
---@param name string
---@param size integer
---@return any
function os.Truncate(name, size) end

--- Remove removes the named file or directory.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return any
function os.Remove(name) end

--- Pipe returns a connected pair of Files; reads from r return bytes written to w.
--- It returns the files and an error, if any. The Windows handles underlying
--- the returned files are marked as inheritable by child processes.
---@return os.File r
---@return os.File w
---@return any err
function os.Pipe() end

--- Link creates newname as a hard link to the oldname file.
--- If there is an error, it will be of type *LinkError.
---@param oldname string
---@param newname string
---@return any
function os.Link(oldname, newname) end

--- Symlink creates newname as a symbolic link to oldname.
--- On Windows, a symlink to a non-existent oldname creates a file symlink;
--- if oldname is later created as a directory the symlink will not work.
--- If there is an error, it will be of type *LinkError.
---@param oldname string
---@param newname string
---@return any
function os.Symlink(oldname, newname) end

--- Getwd returns an absolute path name corresponding to the
--- current directory. If the current directory can be
--- reached via multiple paths (due to symbolic links),
--- Getwd may return any one of them.
--- 
--- On Unix platforms, if the environment variable PWD
--- provides an absolute name, and it is a name of the
--- current directory, it is returned.
---@return string dir
---@return any err
function os.Getwd() end

--- MkdirAll creates a directory named path,
--- along with any necessary parents, and returns nil,
--- or else returns an error.
--- The permission bits perm (before umask) are used for all
--- directories that MkdirAll creates.
--- If path is already a directory, MkdirAll does nothing
--- and returns nil.
---@param path string
---@param perm os.FileMode
---@return any
function os.MkdirAll(path, perm) end

--- RemoveAll removes path and any children it contains.
--- It removes everything it can but returns the first error
--- it encounters. If the path does not exist, RemoveAll
--- returns nil (no error).
--- If there is an error, it will be of type [*PathError].
---@param path string
---@return any
function os.RemoveAll(path) end

--- IsPathSeparator reports whether c is a directory separator character.
---@param c integer
---@return boolean
function os.IsPathSeparator(c) end

--- Getuid returns the numeric user id of the caller.
--- 
--- On Windows, it returns -1.
---@return integer
function os.Getuid() end

--- Geteuid returns the numeric effective user id of the caller.
--- 
--- On Windows, it returns -1.
---@return integer
function os.Geteuid() end

--- Getgid returns the numeric group id of the caller.
--- 
--- On Windows, it returns -1.
---@return integer
function os.Getgid() end

--- Getegid returns the numeric effective group id of the caller.
--- 
--- On Windows, it returns -1.
---@return integer
function os.Getegid() end

--- Getgroups returns a list of the numeric ids of groups that the caller belongs to.
--- 
--- On Windows, it returns [syscall.EWINDOWS]. See the [os/user] package
--- for a possible alternative.
---@return integer[]
---@return any
function os.Getgroups() end

--- Exit causes the current program to exit with the given status code.
--- Conventionally, code zero indicates success, non-zero an error.
--- The program terminates immediately; deferred functions are not run.
--- 
--- For portability, the status code should be in the range [0, 125].
---@param code integer
function os.Exit(code) end

--- OpenInRoot opens the file name in the directory dir.
--- It is equivalent to OpenRoot(dir) followed by opening the file in the root.
--- 
--- OpenInRoot returns an error if any component of the name
--- references a location outside of dir.
--- 
--- See [Root] for details and limitations.
---@param dir string
---@param name string
---@return os.File
---@return any
function os.OpenInRoot(dir, name) end

--- Root may be used to only access files within a single directory tree.
--- 
--- Methods on Root can only access files and directories beneath a root directory.
--- If any component of a file name passed to a method of Root references a location
--- outside the root, the method returns an error.
--- File names may reference the directory itself (.).
--- 
--- Methods on Root will follow symbolic links, but symbolic links may not
--- reference a location outside the root.
--- Symbolic links must not be absolute.
--- 
--- Methods on Root do not prohibit traversal of filesystem boundaries,
--- Linux bind mounts, /proc special files, or access to Unix device files.
--- 
--- Methods on Root are safe to be used from multiple goroutines simultaneously.
--- 
--- On most platforms, creating a Root opens a file descriptor or handle referencing
--- the directory. If the directory is moved, methods on Root reference the original
--- directory in its new location.
--- 
--- Root's behavior differs on some platforms:
--- 
---   - When GOOS=windows, file names may not reference Windows reserved device names
---     such as NUL and COM1.
---   - On Unix, [Root.Chmod], [Root.Chown], and [Root.Chtimes] are vulnerable to a race condition.
---     If the target of the operation is changed from a regular file to a symlink
---     while the operation is in progress, the operation may be performed on the link
---     rather than the link target.
---   - When GOOS=js, Root is vulnerable to TOCTOU (time-of-check-time-of-use)
---     attacks in symlink validation, and cannot ensure that operations will not
---     escape the root.
---   - When GOOS=plan9 or GOOS=js, Root does not track directories across renames.
---     On these platforms, a Root references a directory name, not a file descriptor.
---   - WASI preview 1 (GOOS=wasip1) does not support [Root.Chmod].
---@class os.Root

--- OpenRoot opens the named directory.
--- It follows symbolic links in the directory name.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return os.Root
---@return any
function os.OpenRoot(name) end

--- Name returns the name of the directory presented to OpenRoot.
--- 
--- It is safe to call Name after [Close].
---@return string
function os.Root:Name() end

--- Close closes the Root.
--- After Close is called, methods on Root return errors.
---@return any
function os.Root:Close() end

--- Open opens the named file in the root for reading.
--- See [Open] for more details.
---@param name string
---@return os.File
---@return any
function os.Root:Open(name) end

--- Create creates or truncates the named file in the root.
--- See [Create] for more details.
---@param name string
---@return os.File
---@return any
function os.Root:Create(name) end

--- OpenFile opens the named file in the root.
--- See [OpenFile] for more details.
--- 
--- If perm contains bits other than the nine least-significant bits (0o777),
--- OpenFile returns an error.
---@param name string
---@param flag integer
---@param perm os.FileMode
---@return os.File
---@return any
function os.Root:OpenFile(name, flag, perm) end

--- OpenRoot opens the named directory in the root.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return os.Root
---@return any
function os.Root:OpenRoot(name) end

--- Chmod changes the mode of the named file in the root to mode.
--- See [Chmod] for more details.
---@param name string
---@param mode os.FileMode
---@return any
function os.Root:Chmod(name, mode) end

--- Mkdir creates a new directory in the root
--- with the specified name and permission bits (before umask).
--- See [Mkdir] for more details.
--- 
--- If perm contains bits other than the nine least-significant bits (0o777),
--- Mkdir returns an error.
---@param name string
---@param perm os.FileMode
---@return any
function os.Root:Mkdir(name, perm) end

--- MkdirAll creates a new directory in the root, along with any necessary parents.
--- See [MkdirAll] for more details.
--- 
--- If perm contains bits other than the nine least-significant bits (0o777),
--- MkdirAll returns an error.
---@param name string
---@param perm os.FileMode
---@return any
function os.Root:MkdirAll(name, perm) end

--- Chown changes the numeric uid and gid of the named file in the root.
--- See [Chown] for more details.
---@param name string
---@param uid integer
---@param gid integer
---@return any
function os.Root:Chown(name, uid, gid) end

--- Lchown changes the numeric uid and gid of the named file in the root.
--- See [Lchown] for more details.
---@param name string
---@param uid integer
---@param gid integer
---@return any
function os.Root:Lchown(name, uid, gid) end

--- Chtimes changes the access and modification times of the named file in the root.
--- See [Chtimes] for more details.
---@param name string
---@param atime Time
---@param mtime Time
---@return any
function os.Root:Chtimes(name, atime, mtime) end

--- Remove removes the named file or (empty) directory in the root.
--- See [Remove] for more details.
---@param name string
---@return any
function os.Root:Remove(name) end

--- RemoveAll removes the named file or directory and any children that it contains.
--- See [RemoveAll] for more details.
---@param name string
---@return any
function os.Root:RemoveAll(name) end

--- Stat returns a [FileInfo] describing the named file in the root.
--- See [Stat] for more details.
---@param name string
---@return os.FileInfo
---@return any
function os.Root:Stat(name) end

--- Lstat returns a [FileInfo] describing the named file in the root.
--- If the file is a symbolic link, the returned FileInfo
--- describes the symbolic link.
--- See [Lstat] for more details.
---@param name string
---@return os.FileInfo
---@return any
function os.Root:Lstat(name) end

--- Readlink returns the destination of the named symbolic link in the root.
--- See [Readlink] for more details.
---@param name string
---@return string
---@return any
function os.Root:Readlink(name) end

--- Rename renames (moves) oldname to newname.
--- Both paths are relative to the root.
--- See [Rename] for more details.
---@param oldname string
---@param newname string
---@return any
function os.Root:Rename(oldname, newname) end

--- Link creates newname as a hard link to the oldname file.
--- Both paths are relative to the root.
--- See [Link] for more details.
--- 
--- If oldname is a symbolic link, Link creates new link to oldname and not its target.
--- This behavior may differ from that of [Link] on some platforms.
--- 
--- When GOOS=js, Link returns an error if oldname is a symbolic link.
---@param oldname string
---@param newname string
---@return any
function os.Root:Link(oldname, newname) end

--- Symlink creates newname as a symbolic link to oldname.
--- See [Symlink] for more details.
--- 
--- Symlink does not validate oldname,
--- which may reference a location outside the root.
--- 
--- On Windows, a directory link is created if oldname references
--- a directory within the root. Otherwise a file link is created.
---@param oldname string
---@param newname string
---@return any
function os.Root:Symlink(oldname, newname) end

--- ReadFile reads the named file in the root and returns its contents.
--- See [ReadFile] for more details.
---@param name string
---@return integer[]
---@return any
function os.Root:ReadFile(name) end

--- WriteFile writes data to the named file in the root, creating it if necessary.
--- See [WriteFile] for more details.
---@param name string
---@param data integer[]
---@param perm os.FileMode
---@return any
function os.Root:WriteFile(name, data, perm) end

--- FS returns a file system (an fs.FS) for the tree of files in the root.
--- 
--- The result implements [io/fs.StatFS], [io/fs.ReadFileFS],
--- [io/fs.ReadDirFS], and [io/fs.ReadLinkFS].
---@return FS
function os.Root:FS() end

--- Stat returns a [FileInfo] describing the named file.
--- If there is an error, it will be of type [*PathError].
---@param name string
---@return os.FileInfo
---@return any
function os.Stat(name) end

--- Lstat returns a [FileInfo] describing the named file.
--- If the file is a symbolic link, the returned FileInfo
--- describes the symbolic link. Lstat makes no attempt to follow the link.
--- If there is an error, it will be of type [*PathError].
--- 
--- On Windows, if the file is a reparse point that is a surrogate for another
--- named entity (such as a symbolic link or mounted folder), the returned
--- FileInfo describes the reparse point, and makes no attempt to resolve it.
---@param name string
---@return os.FileInfo
---@return any
function os.Lstat(name) end

--- Stat returns the [FileInfo] structure describing file.
--- If there is an error, it will be of type [*PathError].
---@return os.FileInfo
---@return any
function os.File:Stat() end

--- Hostname returns the host name reported by the kernel.
---@return string name
---@return any err
function os.Hostname() end

--- CreateTemp creates a new temporary file in the directory dir,
--- opens the file for reading and writing, and returns the resulting file.
--- The filename is generated by taking pattern and adding a random string to the end.
--- If pattern includes a "*", the random string replaces the last "*".
--- The file is created with mode 0o600 (before umask).
--- If dir is the empty string, CreateTemp uses the default directory for temporary files, as returned by [TempDir].
--- Multiple programs or goroutines calling CreateTemp simultaneously will not choose the same file.
--- The caller can use the file's Name method to find the pathname of the file.
--- It is the caller's responsibility to remove the file when it is no longer needed.
---@param dir string
---@param pattern string
---@return os.File
---@return any
function os.CreateTemp(dir, pattern) end

--- MkdirTemp creates a new temporary directory in the directory dir
--- and returns the pathname of the new directory.
--- The new directory's name is generated by adding a random string to the end of pattern.
--- If pattern includes a "*", the random string replaces the last "*" instead.
--- The directory is created with mode 0o700 (before umask).
--- If dir is the empty string, MkdirTemp uses the default directory for temporary files, as returned by TempDir.
--- Multiple programs or goroutines calling MkdirTemp simultaneously will not choose the same directory.
--- It is the caller's responsibility to remove the directory when it is no longer needed.
---@param dir string
---@param pattern string
---@return string
---@return any
function os.MkdirTemp(dir, pattern) end

--- Getpagesize returns the underlying system's memory page size.
---@return integer
function os.Getpagesize() end

--- File represents an open file descriptor.
--- 
--- The methods of File are safe for concurrent use.
---@class os.File

--- A FileInfo describes a file and is returned by [Stat] and [Lstat].
---@alias os.FileInfo FileInfo

--- A FileMode represents a file's mode and permission bits.
--- The bits have the same definition on all systems, so that
--- information about files can be moved from one system
--- to another portably. Not all bits apply to all systems.
--- The only required bit is [ModeDir] for directories.
---@alias os.FileMode FileMode

--- SameFile reports whether fi1 and fi2 describe the same file.
--- For example, on Unix this means that the device and inode fields
--- of the two underlying structures are identical; on other systems
--- the decision may be based on the path names.
--- SameFile only applies to results returned by this package's [Stat].
--- It returns false in other cases.
---@param fi1 os.FileInfo
---@param fi2 os.FileInfo
---@return boolean
function os.SameFile(fi1, fi2) end

