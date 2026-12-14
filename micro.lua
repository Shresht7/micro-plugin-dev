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

-- -------------
-- LUA CALLBACKS
-- -------------

-- Source: https://github.com/micro-editor/micro/blob/master/runtime/help/plugins.md#lua-callbacks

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
function onBufferOptionChanged(buf, option, old, new) end

--- Runs when a `bufpane` is opened
--- @param bufpane BufPane The pane being opened
function onBufPaneOpen(bufpane) end

--- Runs when changing the currently active bufpane
--- @param bufpane BufPane The new active pane
function onSetActive(bufpane) end

--- Runs when an `Action` is trigged by the user.
--- `Action` refers to a bindable object (see `> help keybindings`)
--- @param bufpane BufPane The pane with the action
--- @param mouseEvent? EventMouse Mouse event info for mouse actions
--- @return boolean success Whether the action was successful
function onAction(bufpane, mouseEvent) end

--- Runs immediately before an `Action` is triggered by the user
--- @param bufpane BufPane The pane with the action
--- @param mouseEvent? EventMouse Mouse event info for mouse actions
--- @return boolean cancel Whether the action should be cancelled
function preAction(bufpane, mouseEvent) end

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

-- -----
-- MICRO
-- -----

-- Source: https://github.com/micro-editor/micro/blob/master/runtime/help/plugins.md#lua-callbacks

---@class Micro
micro = {}

--- Temporarily close micro and print a message
--- @param ... any The message to display
function micro.TermMessage(...) end

--- Temporarily close micro and print an error formatted as
--- `filename, lineNum: err`
--- @param filename string The name of the file
--- @param lineNum integer The line number
--- @param err string The error message
function micro.TermError(filename, lineNum, err) end

--- Returns the infobar BufPane object
--- @return InfoPane
function micro.InfoBar() end

--- Write a message to `log.txt`
--- requires `-debug` flag or binary built with `build-dbg`
--- @param ... any The message to log
function micro.Log(...) end

-- Register the given lua function as accessible from the statusline formatting options
--- @param fn string The function name
function micro.SetStatusInfoFn(fn) end

--- Returns the current BufPane, or nil if the current pane is not a BufPane
--- @return BufPane|nil
function micro.CurPane() end

--- Returns the current tab
--- @return Tab
function micro.CurTab() end

--- Returns the global tab list
--- @return TabList
function micro.Tabs() end

--- Run function `f` in the background after time `t` elapses
--- See https://pkg.go.dev/time#Duration for the usage of `time.Duration`
--- @param t time.Duration The time.Duration
--- @param f function The function to run
function micro.After(t, f) end

-- ------
-- IMPORT
-- ------

-- https://github.com/micro-editor/micro/blob/master/cmd/micro/initlua.go#L26

---@param module string
---@return any
---@overload fun(module: "micro"): Micro
---@overload fun(module: "micro/config"): MicroConfig
---@overload fun(module: "micro/shell"): MicroShell
---@overload fun(module: "micro/buffer"): MicroBuffer
---@overload fun(module: "micro/util"): MicroUtil
---@overload fun(module: "archive/zip"): zip
---@overload fun(module: "errors"): errors
---@overload fun(module: "fmt"): fmt
---@overload fun(module: "humanize"): humanize
---@overload fun(module: "io"): io
---@overload fun(module: "io/ioutil"): ioutil
---@overload fun(module: "ioutil"): ioutil
---@overload fun(module: "math"): math
---@overload fun(module: "math/rand"): rand
---@overload fun(module: "net"): net
---@overload fun(module: "net/http"): http
---@overload fun(module: "http"): http
---@overload fun(module: "os"): os
---@overload fun(module: "path"): path
---@overload fun(module: "path/filepath"): filepath
---@overload fun(module: "filepath"): filepath
---@overload fun(module: "regexp"): regexp
---@overload fun(module: "runtime"): runtime
---@overload fun(module: "strings"): strings
---@overload fun(module: "time"): time
---@overload fun(module: "unicode/utf8"): utf8
---@overload fun(module: "utf8"): utf8
function import(module) end
