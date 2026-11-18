---@meta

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

-- TODO: Add the remaining callbacks
