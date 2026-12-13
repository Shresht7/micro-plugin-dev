---@meta

--- A Location maps time instants to the zone in use at that time.
--- Typically, the Location represents the collection of time offsets
--- in use in a geographical area. For many Locations the time offset varies
--- depending on whether daylight savings time is in use at the time instant.
---
--- Location is used to provide a time zone in a printed Time value and for
--- calculations involving intervals that may cross daylight savings time
--- boundaries.
---@class Location
local Location = {}

---@param name string
---@param offset integer
---@return Location
function FixedZone(name, offset) end

---@param name string
---@return Location
---@return any
function LoadLocation(name) end

---@param name string
---@param data integer[]
---@return Location
---@return any
function LoadLocationFromTZData(name, data) end

---@return string
function Location:String() end
