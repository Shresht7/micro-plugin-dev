---@meta

---@alias Color integer
---@alias AttrMask integer

--- A text style value returned by Micro APIs such as `Message:Style()`.
--- Style represents a complete text style, including both foreground color,
--- background color, and additional attributes such as "bold" or "underline".
---
--- Note that not all terminals can display all colors or attributes, and
--- many might have specific incompatibilities between specific attributes
--- and color combinations.
---
---@class Style
local Style = {}

--- Foreground returns a new style based on s, with the foreground color set
--- as requested.
---@param c Color
---@return Style
function Style:Foreground(c) end

--- Background returns a new style based on s, with the background color set
--- as requested.
---@param c Color
---@return Style
function Style:Background(c) end

--- Decompose breaks a style up, returning the foreground, background,
--- and other attributes.
---@return Color fg
---@return Color bg
---@return AttrMask attr
function Style:Decompose() end

--- Normal returns the style with all attributes disabled.
---@return Style
function Style:Normal() end

--- Bold returns a new style based on s, with the bold attribute set
--- as requested.
---@param on boolean
---@return Style
function Style:Bold(on) end

--- Blink returns a new style based on s, with the blink attribute set
--- as requested.
---@param on boolean
---@return Style
function Style:Blink(on) end

--- Dim returns a new style based on s, with the dim attribute set
--- as requested.
---@param on boolean
---@return Style
function Style:Dim(on) end

--- Italic returns a new style based on s, with the italic attribute set
--- as requested.
---@param on boolean
---@return Style
function Style:Italic(on) end

--- Reverse returns a new style based on s, with the reverse attribute set
--- as requested.  (Reverse usually changes the foreground and background
--- colors.)
---@param on boolean
---@return Style
function Style:Reverse(on) end

--- Underline returns a new style based on s, with the underline attribute set
--- as requested.
---@param on boolean
---@return Style
function Style:Underline(on) end

--- StrikeThrough sets strikethrough mode.
---@param on boolean
---@return Style
function Style:StrikeThrough(on) end
