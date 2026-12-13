---@meta

-- https://github.com/micro-editor/micro/blob/8ceb2874bc76c906977a4ad418cad8a061c018dd/cmd/micro/initlua.go#L67

---@class MicroConfig
config = {}

--- Create a command with the given name, and lua callback function when the command is run.
--- A completer may also be given to specify how autocompletion should work with the custom command.
--- Any lua function that takes a Buffer argument and returns a pair of string arrays is a valid completer, as are the built-in completers:
--- - `FileComplete`: Autocomplete using files in the current directory
--- - `HelpComplete`: Autocomplete using names of help documents
--- - `OptionComplete`: Autocomplete using names of options
--- - `OptionValueComplte`: Autocomplete using names of options, and valid values afterwards
--- - `NoComplete`: No autocompletion suggestions
--- @param name string The name of the command
--- @param action fun(bp: BufPane, args: string[]) The function to execute for the command
--- @param completer? Completer An optional autocomplete function for arguments
function config.MakeCommand(name, action, completer) end

--- FileComplete autocompletes filenames
---@param b Buffer
---@return string[]
---@return string[]
function config.FileComplete(b) end

--- HelpComplete autocompletes help topics
---@param b Buffer
---@return string[]
---@return string[]
function config.HelpComplete(b) end

--- OptionComplete autocompletes options
---@param b Buffer
---@return string[]
---@return string[]
function config.OptionComplete(b) end

--- OptionValueComplete completes values for various options
---@param b Buffer
---@return string[]
---@return string[]
function config.OptionValueComplete(b) end

--- An empty autocomplete function to indicate that a command takes no arguments
function config.NoComplete() end

--- Binds a key to an action
--- @param key string The key combination (e.g. Ctrl-r)
--- @param action string The action to bind to the given key
--- @param overwrite boolean Whether to overwrite existing binding
--- @return boolean success Whether the binding was successful
function config.TryBindKey(key, action, overwrite) end
