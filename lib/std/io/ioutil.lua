---@meta

--- Go io/ioutil package bindings exposed by Micro.
--- (Also available as "io/ioutil" / "ioutil" import name.)
---@class ioutil
ioutil = {}

--- ReadAll reads from r until an error or EOF and returns the data it read.
--- A successful call returns err == nil, not err == EOF.
---@param r io.Reader
---@return integer[]
---@return any
function ioutil.ReadAll(r) end

--- ReadDir reads the directory named by dirname and returns
--- a list of directory entries sorted by filename.
---@param dirname string
---@return os.FileInfo[]|nil
---@return any
function ioutil.ReadDir(dirname) end

--- ReadFile reads the named file and returns the contents.
--- A successful call returns err == nil, not err == EOF.
---@param filename string
---@return integer[]|string
---@return any
function ioutil.ReadFile(filename) end

--- WriteFile writes data to a file named by filename.
--- If the file does not exist, WriteFile creates it with permissions perm
--- (before umask); otherwise WriteFile truncates it before writing.
---@param filename string
---@param data string|integer[]
---@param perm os.FileMode|integer
---@return any
function ioutil.WriteFile(filename, data, perm) end
