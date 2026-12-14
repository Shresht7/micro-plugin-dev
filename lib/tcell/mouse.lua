---@meta

--- EventMouse is a mouse event.  It is sent on either mouse up or mouse down
--- events.  It is also sent on mouse motion events - if the terminal supports
--- it.  We make every effort to ensure that mouse release events are delivered.
--- Hence, click drag can be identified by a motion event with the mouse down,
--- without any intervening button release.  On some terminals only the initiating
--- press and terminating release event will be delivered.
---
--- Mouse wheel events, when reported, may appear on their own as individual
--- impulses; that is, there will normally not be a release event delivered
--- for mouse wheel movements.
---
--- Most terminals cannot report the state of more than one button at a time --
--- and some cannot report motion events unless a button is pressed.
---
--- Applications can inspect the time between events to resolve double or
--- triple clicks.
---@class EventMouse
local EventMouse = {}

--- When returns the time when this EventMouse was created.
---@return time.Time
function EventMouse:When() end

--- Buttons returns the list of buttons that were pressed or wheel motions.
---@return ButtonMask
function EventMouse:Buttons() end

--- Modifiers returns a list of keyboard modifiers that were pressed
--- with the mouse button(s).
---@return ModMask
function EventMouse:Modifiers() end

--- Position returns the mouse position in character cells.  The origin
--- 0, 0 is at the upper left corner.
---@return integer
---@return integer
function EventMouse:Position() end

--- EscSeq returns the escape sequence that was parsed for this event.
---@return string
function EventMouse:EscSeq() end

--- ButtonMask is a mask of mouse buttons and wheel events.  Mouse button presses
--- are normally delivered as both press and release events.  Mouse wheel events
--- are normally just single impulse events.  Windows supports up to eight
--- separate buttons plus all four wheel directions, but XTerm can only support
--- mouse buttons 1-3 and wheel up/down.  Its not unheard of for terminals
--- to support only one or two buttons (think Macs).  Old terminals, and true
--- emulations (such as vt100) won't support mice at all, of course.
---@alias ButtonMask integer

---@alias ModMask integer
