---@meta

--- A raw connection returned by a network connection's `SyscallConn` method.
---@class syscall.RawConn
local RawConn = {}

--- Calls f with the underlying descriptor or handle.
---@param f fun(fd: any)
---@return any
function RawConn:Control(f) end

--- Calls f until it reports that reading is complete.
---@param f fun(fd: any): boolean
---@return any
function RawConn:Read(f) end

--- Calls f until it reports that writing is complete.
---@param f fun(fd: any): boolean
---@return any
function RawConn:Write(f) end
