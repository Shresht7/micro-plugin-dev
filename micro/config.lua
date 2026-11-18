---@meta

---@class MicroConfig
config = {}

--- Registers a new command that can be executed from micro's command bar
--- @param name string The name of the command
--- @param action function The function to execute for the command
--- @param completer? function An optional autocomplete function for arguments
function config.MakeCommand(name, action, completer) end

--- Binds a key to an action
--- @param key string The key combination (e.g. Ctrl-r)
--- @param action string The action to bind to the given key
--- @param global boolean Whether the binding is global or local to the current buffer
function config.TryBindKey(key, action, global) end

--- An empty autocomplete function to indicate that a command takes no arguments
function config.NoComplete() end
