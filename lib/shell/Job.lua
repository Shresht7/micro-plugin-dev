---@meta

--- Job stores the executing command for the job, and the stdin pipe
---@class Job
---@field Stdin WriteCloser
local Job = {}
