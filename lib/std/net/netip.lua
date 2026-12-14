---@meta

--- An immutable IPv4 or IPv6 address.
---@class netip.Addr
local Addr = {}

---@return boolean
function Addr:IsValid() end

---@return boolean
function Addr:Is4() end

---@return boolean
function Addr:Is4In6() end

---@return boolean
function Addr:Is6() end

---@return boolean
function Addr:IsUnspecified() end

---@return boolean
function Addr:IsLoopback() end

---@return boolean
function Addr:IsPrivate() end

---@return boolean
function Addr:IsMulticast() end

---@return boolean
function Addr:IsInterfaceLocalMulticast() end

---@return boolean
function Addr:IsLinkLocalMulticast() end

---@return boolean
function Addr:IsLinkLocalUnicast() end

---@return boolean
function Addr:IsGlobalUnicast() end

---@return integer
function Addr:BitLen() end

---@return integer[]
function Addr:As4() end

---@return integer[]
function Addr:As16() end

---@return integer[]|nil
function Addr:AsSlice() end

---@return string
function Addr:Zone() end

---@param zone string
---@return netip.Addr
function Addr:WithZone(zone) end

---@return netip.Addr
function Addr:Unmap() end

---@return netip.Addr
function Addr:Next() end

---@return netip.Addr
function Addr:Prev() end

---@param other netip.Addr
---@return integer
function Addr:Compare(other) end

---@param other netip.Addr
---@return boolean
function Addr:Less(other) end

---@return string
function Addr:String() end

---@return string
function Addr:StringExpanded() end

--- An IP address and port returned by network address methods.
---@class netip.AddrPort
local AddrPort = {}

---@return netip.Addr
function AddrPort:Addr() end

---@return integer
function AddrPort:Port() end

---@return boolean
function AddrPort:IsValid() end

---@param other netip.AddrPort
---@return integer
function AddrPort:Compare(other) end

---@return string
function AddrPort:String() end
