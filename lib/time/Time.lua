---@meta

--- A Time represents an instant in time with nanosecond precision.
---
--- Programs using times should typically store and pass them as values,
--- not pointers. That is, time variables and struct fields should be of
--- type [time.Time], not *time.Time.
---
--- A Time value can be used by multiple goroutines simultaneously except
--- that the methods [Time.GobDecode], [Time.UnmarshalBinary], [Time.UnmarshalJSON] and
--- [Time.UnmarshalText] are not concurrency-safe.
---
--- Time instants can be compared using the [Time.Before], [Time.After], and [Time.Equal] methods.
--- The [Time.Sub] method subtracts two instants, producing a [Duration].
--- The [Time.Add] method adds a Time and a Duration, producing a Time.
---
--- The zero value of type Time is January 1, year 1, 00:00:00.000000000 UTC.
--- As this time is unlikely to come up in practice, the [Time.IsZero] method gives
--- a simple way of detecting a time that has not been initialized explicitly.
---
--- Each time has an associated [Location]. The methods [Time.Local], [Time.UTC], and Time.In return a
--- Time with a specific Location. Changing the Location of a Time value with
--- these methods does not change the actual instant it represents, only the time
--- zone in which to interpret it.
---
--- Representations of a Time value saved by the [Time.GobEncode], [Time.MarshalBinary], [Time.AppendBinary],
--- [Time.MarshalJSON], [Time.MarshalText] and [Time.AppendText] methods store the [Time.Location]'s offset,
--- but not the location name. They therefore lose information about Daylight Saving Time.
---
--- In addition to the required “wall clock” reading, a Time may contain an optional
--- reading of the current process's monotonic clock, to provide additional precision
--- for comparison or subtraction.
--- See the “Monotonic Clocks” section in the package documentation for details.
---
--- Note that the Go == operator compares not just the time instant but also the
--- Location and the monotonic clock reading. Therefore, Time values should not
--- be used as map or database keys without first guaranteeing that the
--- identical Location has been set for all values, which can be achieved
--- through use of the UTC or Local method, and that the monotonic clock reading
--- has been stripped by setting t = t.Round(0). In general, prefer t.Equal(u)
--- to t == u, since t.Equal uses the most accurate comparison available and
--- correctly handles the case when only one of its arguments has a monotonic
--- clock reading.
---@class Time
local Time = {}

---@param year integer
---@param month Month
---@param day integer
---@param hour integer
---@param min integer
---@param sec integer
---@param nsec integer
---@param loc Location
---@return Time
function Date(year, month, day, hour, min, sec, nsec, loc) end

---@return Time
function Now() end

---@param layout string
---@param value string
---@return Time
---@return any
function Parse(layout, value) end

---@param layout string
---@param value string
---@param loc Location
---@return Time
---@return any
function ParseInLocation(layout, value, loc) end

---@param sec integer
---@param nsec integer
---@return Time
function Unix(sec, nsec) end

---@param usec integer
---@return Time
function UnixMicro(usec) end

---@param msec integer
---@return Time
function UnixMilli(msec) end

---@param d Duration
---@return Time
function Time:Add(d) end

---@param years integer
---@param months integer
---@param days integer
---@return Time
function Time:AddDate(years, months, days) end

---@param u Time
---@return boolean
function Time:After(u) end

---@param b integer[]
---@return integer[]
---@return any
function Time:AppendBinary(b) end

---@param b integer[]
---@param layout string
---@return integer[]
function Time:AppendFormat(b, layout) end

---@param b integer[]
---@return integer[]
---@return any
function Time:AppendText(b) end

---@param u Time
---@return boolean
function Time:Before(u) end

---@return integer hour
---@return integer min
---@return integer sec
function Time:Clock() end

---@param u Time
---@return integer
function Time:Compare(u) end

---@return integer year
---@return Month month
---@return integer day
function Time:Date() end

---@return integer
function Time:Day() end

---@param u Time
---@return boolean
function Time:Equal(u) end

---@param layout string
---@return string
function Time:Format(layout) end

---@return string
function Time:GoString() end

---@param data integer[]
---@return any
function Time:GobDecode(data) end

---@return integer[]
---@return any
function Time:GobEncode() end

---@return integer
function Time:Hour() end

---@return integer year
---@return integer week
function Time:ISOWeek() end

---@param loc Location
---@return Time
function Time:In(loc) end

---@return boolean
function Time:IsDST() end

---@return boolean
function Time:IsZero() end

---@return Time
function Time:Local() end

---@return Location
function Time:Location() end

---@return integer[]
---@return any
function Time:MarshalBinary() end

---@return integer[]
---@return any
function Time:MarshalJSON() end

---@return integer[]
---@return any
function Time:MarshalText() end

---@return integer
function Time:Minute() end

---@return Month
function Time:Month() end

---@return integer
function Time:Nanosecond() end

---@param d Duration
---@return Time
function Time:Round(d) end

---@return integer
function Time:Second() end

---@return string
function Time:String() end

---@param u Time
---@return Duration
function Time:Sub(u) end

---@param d Duration
---@return Time
function Time:Truncate(d) end

---@return Time
function Time:UTC() end

---@return integer
function Time:Unix() end

---@return integer
function Time:UnixMicro() end

---@return integer
function Time:UnixMilli() end

---@return integer
function Time:UnixNano() end

---@param data integer[]
---@return any
function Time:UnmarshalBinary(data) end

---@param data integer[]
---@return any
function Time:UnmarshalJSON(data) end

---@param data integer[]
---@return any
function Time:UnmarshalText(data) end

---@return Weekday
function Time:Weekday() end

---@return integer
function Time:Year() end

---@return integer
function Time:YearDay() end

---@return string name
---@return integer offset
function Time:Zone() end

---@return Time start
---@return Time end
function Time:ZoneBounds() end
