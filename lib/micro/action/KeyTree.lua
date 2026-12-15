---@meta

--- A KeyTree is a data structure for storing keybindings. It maps
--- key events to actions, and maintains a set of currently enabled
--- modes, which affects the action that is returned for a key event.
--- The tree acts like a Trie for Events to handle sequence events.
---@class KeyTree
---@operator unm: KeyTree
local KeyTree = {}

--- RegisterKeyBinding registers a PaneKeyAction with an Event.
---@param e Event
---@param a PaneKeyAction
function KeyTree:RegisterKeyBinding(e, a) end

--- RegisterKeyAnyBinding registers a PaneKeyAnyAction with an Event.
--- The event should contain an "any" event.
---@param e Event
---@param a PaneKeyAnyAction
function KeyTree:RegisterKeyAnyBinding(e, a) end

--- RegisterMouseBinding registers a PaneMouseAction with an Event.
--- The event should contain a mouse event.
---@param e Event
---@param a PaneMouseAction
function KeyTree:RegisterMouseBinding(e, a) end

--- NextEvent returns the action for the current sequence where e is the next
--- event. Even if the action was registered as a PaneKeyAnyAction or PaneMouseAction,
--- it will be returned as a PaneKeyAction closure where the appropriate arguments
--- have been provided.
--- If no action is associated with the given Event, or mode constraints are not
--- met for that action, nil is returned.
--- A boolean is returned to indicate if there is a conflict with this action. A
--- conflict occurs when there is an active action for this event but there are
--- bindings associated with further sequences starting with this event. The
--- calling function can decide what to do about the conflict (e.g. use a
--- timeout).
---@param e Event
---@param mouse EventMouse
---@return PaneKeyAction
---@return boolean
function KeyTree:NextEvent(e, mouse) end

--- ResetEvents sets the current sequence back to the initial value.
function KeyTree:ResetEvents() end

--- RecordedEventsStr returns the list of recorded events as a string
---@return string
function KeyTree:RecordedEventsStr() end

--- DeleteBinding removes any currently active actions associated with the
--- given event.
---@param e Event
function KeyTree:DeleteBinding(e) end

--- DeleteAllBindings removes all actions associated with the given event,
--- regardless of whether they are active or not.
---@param e Event
function KeyTree:DeleteAllBindings(e) end

--- SetMode enables or disabled a given mode
---@param mode string
---@param en boolean
function KeyTree:SetMode(mode, en) end

--- HasMode returns if the given mode is currently active
---@param mode string
---@return boolean
function KeyTree:HasMode(mode) end
