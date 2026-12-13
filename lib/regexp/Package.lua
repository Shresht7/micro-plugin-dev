---@meta

--- The table returned by `import("regexp")`.
---@class RegexpPackage
---@field Match fun(pattern: string, b: integer[]): boolean, any
---@field MatchReader fun(pattern: string, reader: any): boolean, any
---@field MatchString fun(pattern: string, s: string): boolean, any
---@field QuoteMeta fun(s: string): string
---@field Compile fun(expr: string): Regexp, any
---@field CompilePOSIX fun(expr: string): Regexp, any
---@field MustCompile fun(expr: string): Regexp
---@field MustCompilePOSIX fun(expr: string): Regexp
---@type RegexpPackage
---@diagnostic disable-next-line: missing-fields
regexp = {}
