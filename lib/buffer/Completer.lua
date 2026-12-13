---@meta

--- A Completer is a function that takes a buffer and returns info
--- describing what autocompletions should be inserted at the current
--- cursor location
--- It returns a list of string suggestions which will be inserted at
--- the current cursor location if selected as well as a list of
--- suggestion names which can be displayed in an autocomplete box or
--- other UI element
---@alias Completer fun(arg1: Buffer):(string[], string[])

