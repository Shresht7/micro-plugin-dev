---@meta

--- The TabList is a list of tabs and a window to display the tab bar
--- at the top of the screen
---@class TabList
---@operator unm: TabList
---@field List Tab[]
local TabList = {}

--- UpdateNames makes sure that the list of names the tab window has access to is
--- correct
function TabList:UpdateNames() end

--- AddTab adds a new tab to this TabList
---@param p Tab
function TabList:AddTab(p) end

--- RemoveTab removes a tab with the given id from the TabList
---@param id integer
function TabList:RemoveTab(id) end

--- Resize resizes all elements within the tab list
--- One thing to note is that when the tab bar is hidden (only 1 tab open and
--- tabalways off) the panes occupy the full height, so resizing must take
--- that into account
function TabList:Resize() end

--- HandleEvent checks for a resize event or a mouse event on the tab bar
--- otherwise it will forward the event to the currently active tab
---@param event Event
function TabList:HandleEvent(event) end

--- Display updates the names and then displays the tab bar
function TabList:Display() end

---@param a integer
function TabList:SetActive(a) end

--- ResetMouse resets the mouse release state after the screen was stopped
--- or the pane changed.
--- This prevents situations in which mouse releases are received at the wrong place
--- and the mouse state is still pressed.
function TabList:ResetMouse() end

--- CloseTerms notifies term panes that a terminal job has finished.
function TabList:CloseTerms() end
