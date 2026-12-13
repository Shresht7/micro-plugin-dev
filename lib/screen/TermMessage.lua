---@meta

--- TermMessage sends a message to the user in the terminal. This usually occurs before
--- micro has been fully initialized -- ie if there is an error in the syntax highlighting
--- regular expressions
--- The function must be called when the Screen is not initialized
--- This will write the message, and wait for the user
--- to press and key to continue
---@param ... any
function TermMessage(...) end

