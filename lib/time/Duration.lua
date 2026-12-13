---@meta

--- A Duration represents the elapsed time between two instants
--- as an int64 nanosecond count. The representation limits the
--- largest representable duration to approximately 290 years.
---@alias Duration integer

Time.Nanosecond = 1
Time.Microsecond = 1000 * Time.Nanosecond
Time.Millisecond = 1000 * Time.Microsecond
Time.Second = 1000 * Time.Millisecond
Time.Minute = 60 * Time.Second
Time.Hour = 60 * Time.Minute

---@alias Month integer
Time.Month = 1

---@alias Weekday integer
Time.Weekday = 1
