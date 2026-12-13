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

--- Reload configuration files
function config.Reload() end

--- Add a runtime file to the `filetype` runtime filetype, with name `filename` and data `data`.
---@param filetype RTFiletype
---@param filename string
---@param data string
function config.AddRuntimeFileFromMemory(filetype, filename, data) end

--- Add Runtime files for the given plugin with the given RTFiletype from a directory within the plugin root.
--- Only adds files that match the pattern using Go's `filepath.Match`
---@param plugin string
---@param filetype RTFiletype
---@param directory string
---@param pattern string
function config.AddRuntimeFilesFromDirectory(plugin, filetype, directory, pattern) end

--- Add a given file inside the plugin root directory as a runtime file to the given RTFiletype category
---@param plugin string
---@param filetype RTFiletype
---@param filepath string
function config.AddRuntimeFile(plugin, filetype, filepath) end

--- Returns a list of names of runtime files of the given type
---@param filetype RTFiletype
---@returns string[]
function config.ListRuntimeFiles(filetype) end

--- Returns the contents of a given runtime file
---@param filetype RTFiletype
---@param name string
---@return string content The file content
function config.ReadRuntimeFile(filetype, name) end

--- Creates a new RTFiletype, and returns its value
---@return RTFiletype
function config.NewRTFiletype() end

--- Runtime filetypes for various resources
---@alias RTFiletype integer

--- Runtime filetype for colorschemes
config.RTColorscheme = 0

--- Runtime filetype for syntax files
config.RTSyntax = 1

--- Runtime filetype for help documents
config.RTHelp = 2

--- Runtime filetype for plugin source code
config.RTPlugin = 3

--- Registers a new option for the given plugin.
--- The name of the option will be `pl.name`, and will have the given default value
--- Since this registers a common option, the option will be modifiable on a per-buffer basis,
--- while also having a global value (in the GlobalSettings map)
---@param pl string The plugin name
---@param name string The option name
---@param defaultvalue any The default value
function config.RegisterCommonOption(pl, name, defaultvalue) end

--- Registers a global option
--- The option cannot be modified locally to each buffer
---@param pl string The plugin name
---@param name string The option name
---@param defaultvalue any The default value
function config.RegisterGlobalOption(pl, name, defaultvalue) end

--- Returns the value of a give plugin's option in the GlobalSettings map
--- @param name string The option name
--- @return any
function config.GetGlobalOption(name) end

--- Sets an option to a given value.
--- Where the type of the value is the actual type of the value internally.
--- Can return an error if the provided value is not valid for the given option.
---@param option string
---@param value any
---@return any error An error if the value is invalid
function config.SetGlobalOption(option, value) end

--- Sets an option to a given value
--- Where the type of the value is the actual type of the value internally.
---@param option string
---@param value any
---@return any error An error if the value is invalid
function config.SetGlobalOptionNative(option, value) end

--- Path to micro's currently active config directory
--- @return string path The path to the config directory
function config.ConfigDir() end
