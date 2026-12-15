---@meta

--- Job stores the executing command for the job, and the stdin pipe
---@class Job
---@operator unm: Job
---@field Stdin io.WriteCloser
local Job = {}
