---@meta

--- The table returned by `import("time")`.
---@class TimePackage
---@field Sleep fun(d: Duration)
---@field Since fun(t: Time): Duration
---@field FixedZone fun(name: string, offset: integer): Location
---@field LoadLocation fun(name: string): Location, any
---@field Date fun(year: integer, month: Month, day: integer, hour: integer, min: integer, sec: integer, nsec: integer, loc: Location): Time
---@field Now fun(): Time
---@field Parse fun(layout: string, value: string): Time, any
---@field ParseDuration fun(s: string): Duration, any
---@field ParseInLocation fun(layout: string, value: string, loc: Location): Time, any
---@field Unix fun(sec: integer, nsec: integer): Time
---@field Nanosecond Duration
---@field Microsecond Duration
---@field Millisecond Duration
---@field Second Duration
---@field Minute Duration
---@field Hour Duration
---@field After fun(d: Duration): any
---@field AfterFunc fun(d: Duration, f: fun()): any
---@field NewTicker fun(d: Duration): any
---@field NewTimer fun(d: Duration): any
---@field Tick fun(d: Duration): any
---@type TimePackage
---@diagnostic disable-next-line: missing-fields
time = {}

time.Nanosecond = 1
time.Microsecond = 1000 * time.Nanosecond
time.Millisecond = 1000 * time.Microsecond
time.Second = 1000 * time.Millisecond
time.Minute = 60 * time.Second
time.Hour = 60 * time.Minute
