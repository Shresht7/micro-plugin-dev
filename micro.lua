---@meta

-- Micro Plugins API Definitions
--
-- Micro plugins are folders containg Lua scripts and other source files
-- in the `~/.config/micro/plug/` directory. Every plugin folder in the `plug`
-- directory should contain at least one `.lua` file and a `repo.json` file.
--
-- The `repo.json` file provides information like the name of the plugin,
-- the plugin's website, dependencies etc. A basic plugin's file structure looks like:
-- ```
-- ~/.config/micro/plug/go-plugin/
--   - go.lua
--   - repo.json
--   - help/
--     - go-plugin.md
-- ```
--
-- A plugin may also have additional files like:
-- - Colorschemes
-- - Syntax files
-- - Help files
-- - Plugin files
-- - Syntax Header Files

-- -----
-- MICRO
-- -----

---@class Micro
micro = {}

-- ------
-- IMPORT
-- ------

---@param module string
---@return any
function import(module)
    -- NOTE: Add more modules here as needed
    if module == "micro" then
        return micro
    elseif module == "micro/config" then
        return config
    end
end

-- -------------
-- LUA CALLBACKS
-- -------------

--- Initialization function called before the buffers have been initialized
function preinit() end

--- Called when the plugin is initialized after all the buffers are ready
function init() end

--- Called after the `init()` functions of *all* plugins have been called
function postinit() end

--- Cleanup function called when the plugin is unloaded, reloaded or micro exits
function deinit() end

--- Runs when a buffer is opened.
--- @param buf Buffer The buffer being opened
function onBufferOpen(buf) end

--- Runs when an option of the buffer has changed.
--- @param buf Buffer The buffer being changed
--- @param option string The name of the option
--- @param old any The old value
--- @param new any The new value
function onOptionChange(buf, option, old, new) end

--- Runs when a `bufpane` is opened
--- @param bufpane BufPane The pane being opened
function onBufPaneOpen(bufpane) end

--- Runs when changing the currently active bufpane
--- @param bufpane BufPane The new active pane
function onSetActive(bufpane) end

--- Runs when an `Action` is trigged by the user.
--- `Action` refers to a bindable object (see `> help keybindings`)
--- @param bufpane BufPane The pane with the action
--- @return boolean success Whether the action was successful
function onAction(bufpane) end

--- Runs immediately before an `Action` is triggered by the user
--- @param bufpane BufPane The pane with the action
--- @return boolean cancel Whether the action should be cancelled
function preAction(bufpane) end

--- Runs when the composed rune has been inserted
--- @param bufpane BufPane The pane where the rune was inserted
--- @param rune string The inserted rune
function onRune(bufpane, rune) end

--- Runs before the composed rune will be inserted
--- @param bufpane BufPane The pane where the rune will be inserted
--- @param rune string The rune to be inserted
function preRune(bufpane, rune) end

--- Runs when *literally* anything happens.
--- Useful for detecting various changes of micro's state
--- that cannot be detected using other callbacks
function onAnyEvent() end
