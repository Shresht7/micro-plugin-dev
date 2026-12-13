---@meta

--- A Duration represents the elapsed time between two instants
--- as an int64 nanosecond count. The representation limits the
--- largest representable duration to approximately 290 years.
---@alias Duration integer

---@param s string
---@return Duration
---@return any
function ParseDuration(s) end

---@param t Time
---@return Duration
function Since(t) end

---@param t Time
---@return Duration
function Until(t) end

---@return Duration
function Duration:Abs() end

---@return number
function Duration:Hours() end

---@return integer
function Duration:Microseconds() end

---@return integer
function Duration:Milliseconds() end

---@return number
function Duration:Minutes() end

---@return integer
function Duration:Nanoseconds() end

---@param m Duration
---@return Duration
function Duration:Round(m) end

---@return number
function Duration:Seconds() end

---@return string
function Duration:String() end

---@param m Duration
---@return Duration
function Duration:Truncate(m) end
