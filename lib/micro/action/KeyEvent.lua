---@meta

--- KeyEvent is a key event containing a key code,
--- some possible modifiers (alt, ctrl, etc...) and
--- a rune if it was simply a character press
--- Note: to be compatible with tcell events,
--- for ctrl keys r=code
---@class KeyEvent
---@operator unm: KeyEvent
local KeyEvent = {}

---@return string
function KeyEvent:Name() end
