---@meta

---@class runtime
runtime = {}

--- GOOS is the operating system target of the running program.
---@type string
runtime.GOOS = ""

--- GOARCH is the architecture target of the running program.
---@type string
runtime.GOARCH = ""

--- GOMAXPROCS sets the maximum number of CPUs that can be executing
--- simultaneously and returns the previous setting. If n < 1, it does not change
--- the current setting.
--- 
--- # Default
--- 
--- If the GOMAXPROCS environment variable is set to a positive whole number,
--- GOMAXPROCS defaults to that value.
--- 
--- Otherwise, the Go runtime selects an appropriate default value from a combination of
---   - the number of logical CPUs on the machine,
---   - the process’s CPU affinity mask,
---   - and, on Linux, the process’s average CPU throughput limit based on cgroup CPU
---     quota, if any.
--- 
--- If GODEBUG=containermaxprocs=0 is set and GOMAXPROCS is not set by the
--- environment variable, then GOMAXPROCS instead defaults to the value of
--- Go's runtime.NumCPU (not exposed to plugins). Note that GODEBUG=containermaxprocs=0 is [default] for
--- language version 1.24 and below.
--- 
--- # Updates
--- 
--- The Go runtime periodically updates the default value based on changes to
--- the total logical CPU count, the CPU affinity mask, or cgroup quota. Setting
--- a custom value with the GOMAXPROCS environment variable or by calling
--- GOMAXPROCS disables automatic updates. The default value and automatic
--- updates can be restored in Go by calling SetDefaultGOMAXPROCS, which Micro does not expose.
--- 
--- If GODEBUG=updatemaxprocs=0 is set, the Go runtime does not perform
--- automatic GOMAXPROCS updating. Note that GODEBUG=updatemaxprocs=0 is
--- [default] for language version 1.24 and below.
--- 
--- # Compatibility
--- 
--- Note that the default GOMAXPROCS behavior may change as the scheduler
--- improves, especially the implementation detail below.
--- 
--- # Implementation details
--- 
--- When computing default GOMAXPROCS via cgroups, the Go runtime computes the
--- "average CPU throughput limit" as the cgroup CPU quota / period. In cgroup
--- v2, these values come from the cpu.max file. In cgroup v1, they come from
--- cpu.cfs_quota_us and cpu.cfs_period_us, respectively. In container runtimes
--- that allow configuring CPU limits, this value usually corresponds to the
--- "CPU limit" option, not "CPU request".
--- 
--- The Go runtime typically selects the default GOMAXPROCS as the minimum of
--- the logical CPU count, the CPU affinity mask count, or the cgroup CPU
--- throughput limit. However, it will never set GOMAXPROCS less than 2 unless
--- the logical CPU count or CPU affinity mask count are below 2.
--- 
--- If the cgroup CPU throughput limit is not a whole number, the Go runtime
--- rounds up to the next whole number.
--- 
--- GOMAXPROCS updates are performed up to once per second, or less if the
--- application is idle.
--- 
--- [default]: https://go.dev/doc/godebug#default
---@param n integer
---@return integer
function runtime.GOMAXPROCS(n) end

--- GOROOT returns the root of the Go tree. It uses the
--- GOROOT environment variable, if set at process start,
--- or else the root used during the Go build.
--- 
--- Deprecated: The root used during the Go build will not be
--- meaningful if the binary is copied to another machine.
--- Use the system path to locate the “go” binary, and use
--- “go env GOROOT” to find its GOROOT.
---@return string
function runtime.GOROOT() end

--- GC runs a garbage collection and blocks the caller until the
--- garbage collection is complete. It may also block the entire
--- program.
function runtime.GC() end
