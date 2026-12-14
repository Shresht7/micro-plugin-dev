---@meta

--- A URL represents a parsed URL (technically, a URI reference).
--- 
--- The general form represented is:
--- 
--- 	[scheme:][//[userinfo@]host][/]path[?query][#fragment]
--- 
--- URLs that do not start with a slash after the scheme are interpreted as:
--- 
--- 	scheme:opaque[?query][#fragment]
--- 
--- The Host field contains the host and port subcomponents of the URL.
--- When the port is present, it is separated from the host with a colon.
--- When the host is an IPv6 address, it must be enclosed in square brackets:
--- "[fe80::1]:80". The [net.JoinHostPort] function combines a host and port
--- into a string suitable for the Host field, adding square brackets to
--- the host when necessary.
--- 
--- Note that the Path field is stored in decoded form: /%47%6f%2f becomes /Go/.
--- A consequence is that it is impossible to tell which slashes in the Path were
--- slashes in the raw URL and which were %2f. This distinction is rarely important,
--- but when it is, the code should use the [URL.EscapedPath] method, which preserves
--- the original encoding of Path. The Fragment field is also stored in decoded form,
--- use [URL.EscapedFragment] to retrieve the original encoding.
--- 
--- The [URL.String] method uses the [URL.EscapedPath] method to obtain the path.
---@class URL
---@field Scheme string
---@field Opaque string encoded opaque data
---@field User Userinfo username and password information
---@field Host string "host" or "host:port" (see Hostname and Port methods)
---@field Path string path (relative paths may omit leading slash)
---@field Fragment string fragment for references (without '#')
---@field RawQuery string RawQuery contains the encoded query values, without the initial '?'. Use URL.Query to decode the query.
---@field RawPath string RawPath is an optional field containing an encoded path hint. See the EscapedPath method for more details. In general, code should call EscapedPath instead of reading RawPath.
---@field RawFragment string RawFragment is an optional field containing an encoded fragment hint. See the EscapedFragment method for more details. In general, code should call EscapedFragment instead of reading RawFragment.
---@field ForceQuery boolean ForceQuery indicates whether the original URL contained a query ('?') character. When set, the String method will include a trailing '?', even when RawQuery is empty.
---@field OmitHost boolean OmitHost indicates the URL has an empty host (authority). When set, the String method will not include the host when it is empty.
local URL = {}

---@param rawURL string
---@return URL
---@return any
function Parse(rawURL) end

---@param rawURL string
---@return URL
---@return any
function ParseRequestURI(rawURL) end

---@param b integer[]
---@return integer[]
---@return any
function URL:AppendBinary(b) end

---@return URL
function URL:Clone() end

---@return string
function URL:EscapedFragment() end

---@return string
function URL:EscapedPath() end

---@return string
function URL:Hostname() end

---@return boolean
function URL:IsAbs() end

---@param ... string
---@return URL
function URL:JoinPath(...) end

---@return integer[] text
---@return any err
function URL:MarshalBinary() end

---@param ref string
---@return URL
---@return any
function URL:Parse(ref) end

---@return string
function URL:Port() end

---@return Values
function URL:Query() end

---@return string
function URL:Redacted() end

---@return string
function URL:RequestURI() end

---@param ref URL
---@return URL
function URL:ResolveReference(ref) end

---@return string
function URL:String() end

---@param text integer[]
---@return any
function URL:UnmarshalBinary(text) end

