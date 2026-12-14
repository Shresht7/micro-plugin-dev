---@meta

--- A range of Unicode code points with case-mapping deltas.
---@class unicode.CaseRange
---@field Lo integer First code point in the range, inclusive
---@field Hi integer Last code point in the range, inclusive
---@field Delta integer[] Exactly three deltas: uppercase, lowercase, and titlecase
local CaseRange = {}

--- Language-specific case mappings, sorted by code point and non-overlapping.
---@alias unicode.SpecialCase unicode.CaseRange[]
