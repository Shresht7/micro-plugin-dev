---@meta

--- A Pane is a general interface for a window in the editor.
---@class Pane
---@operator unm: Pane
local Pane = {}

---@param arg1 Event
function Pane:HandleEvent(arg1) end

---@param arg1 string
function Pane:HandleCommand(arg1) end

---@return integer
function Pane:ID() end

---@param i integer
function Pane:SetID(i) end

---@return string
function Pane:Name() end

function Pane:Close() end

---@param t Tab
function Pane:SetTab(t) end

---@return Tab
function Pane:Tab() end
