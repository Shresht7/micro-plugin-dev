---@meta

--- Message represents the information for a gutter message
---@class Message
---@operator unm: Message
---@field Msg string The Msg iteslf
---@field Start Loc Start and End locations for the message
---@field End Loc Start and End locations for the message
---@field Kind MsgType The Kind stores the message type
---@field Owner string The Owner of the message
local Message = {}

---@return Style
function Message:Style() end
