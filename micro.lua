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
