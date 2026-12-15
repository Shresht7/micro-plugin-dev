---@meta

--- A Tab represents a single tab
--- It consists of a list of edit panes (the open buffers),
--- a split tree (stored as just the root node), and a uiwindow
--- to display the UI elements like the borders between splits
---@class Tab
---@operator unm: Tab
---@field Panes Pane[]
local Tab = {}

--- HandleEvent takes a tcell event and usually dispatches it to the current
--- active pane. However if the event is a resize or a mouse event where the user
--- is interacting with the UI (resizing splits) then the event is consumed here
--- If the event is a mouse press event in a pane, that pane will become active
--- and get the event
---@param event Event
function Tab:HandleEvent(event) end

--- SetActive changes the currently active pane to the specified index
---@param i integer
function Tab:SetActive(i) end

--- AddPane adds a pane at a given index
---@param pane Pane
---@param i integer
function Tab:AddPane(pane, i) end

--- GetPane returns the pane with the given split index
---@param splitid integer
---@return integer
function Tab:GetPane(splitid) end

--- Remove pane removes the pane with the given index
---@param i integer
function Tab:RemovePane(i) end

--- Resize resizes all panes according to their corresponding split nodes
function Tab:Resize() end

--- CurPane returns the currently active pane
---@return BufPane|nil
function Tab:CurPane() end
