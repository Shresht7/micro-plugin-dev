---@meta

--- Details of a TLS connection. Certificate-related fields are Go values.
---@class tls.ConnectionState
---@field Version integer
---@field HandshakeComplete boolean
---@field DidResume boolean
---@field CipherSuite integer
---@field NegotiatedProtocol string
---@field NegotiatedProtocolIsMutual boolean
---@field ServerName string
---@field PeerCertificates any[]|nil
---@field VerifiedChains any[][]|nil
---@field SignedCertificateTimestamps integer[][]|nil
---@field OCSPResponse integer[]|nil
---@field TLSUnique integer[]|nil
local ConnectionState = {}

---@param label string
---@param context integer[]|nil
---@param length integer
---@return integer[]|nil
---@return any
function ConnectionState:ExportKeyingMaterial(label, context, length) end

--- TLS configuration; additional fields depend on the Go version.
---@class tls.Config
local Config = {}

--- A TLS connection.
---@class tls.Conn: net.Conn
local Conn = {}
