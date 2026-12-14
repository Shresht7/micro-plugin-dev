---@meta

---@class net
---@field ErrWriteToConnected any
---@field FlagBroadcast net.Flags
---@field FlagLoopback net.Flags
---@field FlagMulticast net.Flags
---@field FlagPointToPoint net.Flags
---@field FlagUp net.Flags
---@field IPv4allrouter net.IP
---@field IPv4allsys net.IP
---@field IPv4bcast net.IP
---@field IPv4zero net.IP
---@field IPv6interfacelocalallnodes net.IP
---@field IPv6linklocalallnodes net.IP
---@field IPv6linklocalallrouters net.IP
---@field IPv6loopback net.IP
---@field IPv6unspecified net.IP
---@field IPv6zero net.IP
net = {}

---@class net.Dialer
local Dialer = {}
---@class net.ListenConfig
local ListenConfig = {}
---@class net.SRV
local SRV = {}
---@class net.MX
local MX = {}
---@class net.NS
local NS = {}
---@class net.Interface
local Interface = {}
---@class net.IPNet
local IPNet = {}
---@class net.IPAddr
local IPAddr = {}
---@class net.IPConn
local IPConn = {}
---@class net.Resolver
local Resolver = {}
---@class net.Addr
local Addr = {}
---@class net.Conn: io.Reader
local Conn = {}
---@class net.PacketConn
local PacketConn = {}
---@class net.Listener
local Listener = {}
---@class net.Error
local Error = {}
---@class net.OpError
local OpError = {}
---@class net.ParseError
local ParseError = {}
---@class net.AddrError
local AddrError = {}
---@class net.DNSConfigError
local DNSConfigError = {}
---@class net.DNSError
local DNSError = {}
---@class net.TCPAddr
local TCPAddr = {}
---@class net.TCPConn
local TCPConn = {}
---@class net.KeepAliveConfig
local KeepAliveConfig = {}
---@class net.TCPListener
local TCPListener = {}
---@class net.UDPAddr
local UDPAddr = {}
---@class net.UDPConn
local UDPConn = {}
---@class net.UnixAddr
local UnixAddr = {}
---@class net.UnixConn
local UnixConn = {}
---@class net.UnixListener
local UnixListener = {}

--- A Dialer contains options for connecting to an address.
---
--- The zero value for each field is equivalent to dialing
--- without that option. Dialing with the zero value of Dialer
--- is therefore equivalent to just calling the [Dial] function.
---
--- It is safe to call Dialer's methods concurrently.
---@class net.Dialer
---@field Timeout time.Duration Timeout is the maximum amount of time a dial will wait for a connect to complete. If Deadline is also set, it may fail earlier. The default is no timeout. When using TCP and dialing a host name with multiple IP addresses, the timeout may be divided between them. With or without a timeout, the operating system may impose its own earlier timeout. For instance, TCP timeouts are often around 3 minutes.
---@field Deadline time.Time Deadline is the absolute point in time after which dials will fail. If Timeout is set, it may fail earlier. Zero means no deadline, or dependent on the operating system as with the Timeout option.
---@field LocalAddr net.Addr LocalAddr is the local address to use when dialing an address. The address must be of a compatible type for the network being dialed. If nil, a local address is automatically chosen.
---@field DualStack boolean DualStack previously enabled RFC 6555 Fast Fallback support, also known as "Happy Eyeballs", in which IPv4 is tried soon if IPv6 appears to be misconfigured and hanging. Deprecated: Fast Fallback is enabled by default. To disable, set FallbackDelay to a negative value.
---@field FallbackDelay time.Duration FallbackDelay specifies the length of time to wait before spawning a RFC 6555 Fast Fallback connection. When dialing "tcp" and both IPv6 and IPv4 addresses are available, the address family of the first resolved address is treated as the primary. After FallbackDelay, a connection attempt to the other address family is started if the primary connection has not yet succeeded. If zero, a default delay of 300ms is used. A negative value disables Fast Fallback support.
---@field KeepAlive time.Duration KeepAlive specifies the interval between keep-alive probes for an active network connection. KeepAlive is ignored if KeepAliveConfig.Enable is true. If zero, keep-alive probes are sent with a default value (currently 15 seconds), if supported by the protocol and operating system. Network protocols or operating systems that do not support keep-alive ignore this field. If negative, keep-alive probes are disabled.
---@field KeepAliveConfig net.KeepAliveConfig KeepAliveConfig specifies the keep-alive probe configuration for an active network connection, when supported by the protocol and operating system. If KeepAliveConfig.Enable is true, keep-alive probes are enabled. If KeepAliveConfig.Enable is false and KeepAlive is negative, keep-alive probes are disabled.
---@field Resolver net.Resolver Resolver optionally specifies an alternate resolver to use.
---@field Cancel any Cancel is an optional channel whose closure indicates that the dial should be canceled. Not all types of dials support cancellation. Deprecated: Use DialContext instead.
---@field Control fun(network: string, address: string, c: syscall.RawConn): any If Control is not nil, it is called after creating the network connection but before actually dialing. Network and address parameters passed to Control function are not necessarily the ones passed to Dial. Calling Dial with TCP networks will cause the Control function to be called with "tcp4" or "tcp6", UDP networks become "udp4" or "udp6", IP networks become "ip4" or "ip6", and other known networks are passed as-is. Control is ignored if ControlContext is not nil.
---@field ControlContext fun(ctx: Context, network: string, address: string, c: syscall.RawConn): any If ControlContext is not nil, it is called after creating the network connection but before actually dialing. Network and address parameters passed to ControlContext function are not necessarily the ones passed to Dial. Calling Dial with TCP networks will cause the ControlContext function to be called with "tcp4" or "tcp6", UDP networks become "udp4" or "udp6", IP networks become "ip4" or "ip6", and other known networks are passed as-is. If ControlContext is not nil, Control is ignored.

--- MultipathTCP reports whether MPTCP will be used.
---
--- This method doesn't check if MPTCP is supported by the operating
--- system or not.
---@return boolean
function Dialer:MultipathTCP() end

--- SetMultipathTCP directs the [Dial] methods to use, or not use, MPTCP,
--- if supported by the operating system. This method overrides the
--- system default and the GODEBUG=multipathtcp=... setting if any.
---
--- If MPTCP is not available on the host or not supported by the server,
--- the Dial methods will fall back to TCP.
---@param use boolean
function Dialer:SetMultipathTCP(use) end

--- Dial connects to the address on the named network.
---
--- Known networks are "tcp", "tcp4" (IPv4-only), "tcp6" (IPv6-only),
--- "udp", "udp4" (IPv4-only), "udp6" (IPv6-only), "ip", "ip4"
--- (IPv4-only), "ip6" (IPv6-only), "unix", "unixgram" and
--- "unixpacket".
---
--- For TCP and UDP networks, the address has the form "host:port".
--- The host must be a literal IP address, or a host name that can be
--- resolved to IP addresses.
--- The port must be a literal port number or a service name.
--- If the host is a literal IPv6 address it must be enclosed in square
--- brackets, as in "[2001:db8::1]:80" or "[fe80::1%zone]:80".
--- The zone specifies the scope of the literal IPv6 address as defined
--- in RFC 4007.
--- The functions [JoinHostPort] and [SplitHostPort] manipulate a pair of
--- host and port in this form.
--- When using TCP, and the host resolves to multiple IP addresses,
--- Dial will try each IP address in order until one succeeds.
---
--- Examples:
---
--- 	Dial("tcp", "golang.org:http")
--- 	Dial("tcp", "192.0.2.1:http")
--- 	Dial("tcp", "198.51.100.1:80")
--- 	Dial("udp", "[2001:db8::1]:domain")
--- 	Dial("udp", "[fe80::1%lo0]:53")
--- 	Dial("tcp", ":80")
---
--- For IP networks, the network must be "ip", "ip4" or "ip6" followed
--- by a colon and a literal protocol number or a protocol name, and
--- the address has the form "host". The host must be a literal IP
--- address or a literal IPv6 address with zone.
--- It depends on each operating system how the operating system
--- behaves with a non-well known protocol number such as "0" or "255".
---
--- Examples:
---
--- 	Dial("ip4:1", "192.0.2.1")
--- 	Dial("ip6:ipv6-icmp", "2001:db8::1")
--- 	Dial("ip6:58", "fe80::1%lo0")
---
--- For TCP, UDP and IP networks, if the host is empty or a literal
--- unspecified IP address, as in ":80", "0.0.0.0:80" or "[::]:80" for
--- TCP and UDP, "", "0.0.0.0" or "::" for IP, the local system is
--- assumed.
---
--- For Unix networks, the address must be a file system path.
---@param network string
---@param address string
---@return net.Conn|nil
---@return any
function net.Dial(network, address) end

--- DialTimeout acts like [Dial] but takes a timeout.
---
--- The timeout includes name resolution, if required.
--- When using TCP, and the host in the address parameter resolves to
--- multiple IP addresses, the timeout is spread over each consecutive
--- dial, such that each is given an appropriate fraction of the time
--- to connect.
---
--- See func Dial for a description of the network and address
--- parameters.
---@param network string
---@param address string
---@param timeout time.Duration
---@return net.Conn|nil
---@return any
function net.DialTimeout(network, address, timeout) end

--- Dial connects to the address on the named network.
---
--- See func Dial for a description of the network and address
--- parameters.
---
--- Dial uses [context.Background] internally; to specify the context, use
--- [Dialer.DialContext].
---@param network string
---@param address string
---@return net.Conn|nil
---@return any
function Dialer:Dial(network, address) end

--- DialContext connects to the address on the named network using
--- the provided context.
---
--- The provided Context must be non-nil. If the context expires before
--- the connection is complete, an error is returned. Once successfully
--- connected, any expiration of the context will not affect the
--- connection.
---
--- When using TCP, and the host in the address parameter resolves to multiple
--- network addresses, any dial timeout (from d.Timeout or ctx) is spread
--- over each consecutive dial, such that each is given an appropriate
--- fraction of the time to connect.
--- For example, if a host has 4 IP addresses and the timeout is 1 minute,
--- the connect to each single address will be given 15 seconds to complete
--- before trying the next one.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---@param ctx Context
---@param network string
---@param address string
---@return net.Conn|nil
---@return any
function Dialer:DialContext(ctx, network, address) end

--- DialTCP acts like Dial for TCP networks using the provided context.
---
--- The provided Context must be non-nil. If the context expires before
--- the connection is complete, an error is returned. Once successfully
--- connected, any expiration of the context will not affect the
--- connection.
---
--- The network must be a TCP network name; see func Dial for details.
---@param ctx Context
---@param network string
---@param laddr netip.AddrPort
---@param raddr netip.AddrPort
---@return net.TCPConn|nil
---@return any
function Dialer:DialTCP(ctx, network, laddr, raddr) end

--- DialUDP acts like Dial for UDP networks using the provided context.
---
--- The provided Context must be non-nil. If the context expires before
--- the connection is complete, an error is returned. Once successfully
--- connected, any expiration of the context will not affect the
--- connection.
---
--- The network must be a UDP network name; see func Dial for details.
---@param ctx Context
---@param network string
---@param laddr netip.AddrPort
---@param raddr netip.AddrPort
---@return net.UDPConn|nil
---@return any
function Dialer:DialUDP(ctx, network, laddr, raddr) end

--- DialIP acts like Dial for IP networks using the provided context.
---
--- The provided Context must be non-nil. If the context expires before
--- the connection is complete, an error is returned. Once successfully
--- connected, any expiration of the context will not affect the
--- connection.
---
--- The network must be an IP network name; see func Dial for details.
---@param ctx Context
---@param network string
---@param laddr netip.Addr
---@param raddr netip.Addr
---@return net.IPConn|nil
---@return any
function Dialer:DialIP(ctx, network, laddr, raddr) end

--- DialUnix acts like Dial for Unix networks using the provided context.
---
--- The provided Context must be non-nil. If the context expires before
--- the connection is complete, an error is returned. Once successfully
--- connected, any expiration of the context will not affect the
--- connection.
---
--- The network must be a Unix network name; see func Dial for details.
---@param ctx Context
---@param network string
---@param laddr net.UnixAddr|nil
---@param raddr net.UnixAddr
---@return net.UnixConn|nil
---@return any
function Dialer:DialUnix(ctx, network, laddr, raddr) end

--- ListenConfig contains options for listening to an address.
---@class net.ListenConfig
---@field Control fun(network: string, address: string, c: syscall.RawConn): any If Control is not nil, it is called after creating the network connection but before binding it to the operating system. Network and address parameters passed to Control function are not necessarily the ones passed to Listen. Calling Listen with TCP networks will cause the Control function to be called with "tcp4" or "tcp6", UDP networks become "udp4" or "udp6", IP networks become "ip4" or "ip6", and other known networks are passed as-is.
---@field KeepAlive time.Duration KeepAlive specifies the keep-alive period for network connections accepted by this listener. KeepAlive is ignored if KeepAliveConfig.Enable is true. If zero, keep-alive are enabled if supported by the protocol and operating system. Network protocols or operating systems that do not support keep-alive ignore this field. If negative, keep-alive are disabled.
---@field KeepAliveConfig net.KeepAliveConfig KeepAliveConfig specifies the keep-alive probe configuration for an active network connection, when supported by the protocol and operating system. If KeepAliveConfig.Enable is true, keep-alive probes are enabled. If KeepAliveConfig.Enable is false and KeepAlive is negative, keep-alive probes are disabled.

--- MultipathTCP reports whether MPTCP will be used.
---
--- This method doesn't check if MPTCP is supported by the operating
--- system or not.
---@return boolean
function ListenConfig:MultipathTCP() end

--- SetMultipathTCP directs the [Listen] method to use, or not use, MPTCP,
--- if supported by the operating system. This method overrides the
--- system default and the GODEBUG=multipathtcp=... setting if any.
---
--- If MPTCP is not available on the host or not supported by the client,
--- the Listen method will fall back to TCP.
---@param use boolean
function ListenConfig:SetMultipathTCP(use) end

--- Listen announces on the local network address.
---
--- See func Listen for a description of the network and address
--- parameters.
---
--- The ctx argument is used while resolving the address on which to listen;
--- it does not affect the returned Listener.
---@param ctx Context
---@param network string
---@param address string
---@return net.Listener|nil
---@return any
function ListenConfig:Listen(ctx, network, address) end

--- ListenPacket announces on the local network address.
---
--- See func ListenPacket for a description of the network and address
--- parameters.
---
--- The ctx argument is used while resolving the address on which to listen;
--- it does not affect the returned PacketConn.
---@param ctx Context
---@param network string
---@param address string
---@return net.PacketConn|nil
---@return any
function ListenConfig:ListenPacket(ctx, network, address) end

--- Listen announces on the local network address.
---
--- The network must be "tcp", "tcp4", "tcp6", "unix" or "unixpacket".
---
--- For TCP networks, if the host in the address parameter is empty or
--- a literal unspecified IP address, Listen listens on all available
--- unicast and anycast IP addresses of the local system.
--- To only use IPv4, use network "tcp4".
--- The address can use a host name, but this is not recommended,
--- because it will create a listener for at most one of the host's IP
--- addresses.
--- If the port in the address parameter is empty or "0", as in
--- "127.0.0.1:" or "[::1]:0", a port number is automatically chosen.
--- The [Addr] method of [Listener] can be used to discover the chosen
--- port.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---
--- Listen uses context.Background internally; to specify the context, use
--- [ListenConfig.Listen].
---@param network string
---@param address string
---@return net.Listener|nil
---@return any
function net.Listen(network, address) end

--- ListenPacket announces on the local network address.
---
--- The network must be "udp", "udp4", "udp6", "unixgram", or an IP
--- transport. The IP transports are "ip", "ip4", or "ip6" followed by
--- a colon and a literal protocol number or a protocol name, as in
--- "ip:1" or "ip:icmp".
---
--- For UDP and IP networks, if the host in the address parameter is
--- empty or a literal unspecified IP address, ListenPacket listens on
--- all available IP addresses of the local system except multicast IP
--- addresses.
--- To only use IPv4, use network "udp4" or "ip4:proto".
--- The address can use a host name, but this is not recommended,
--- because it will create a listener for at most one of the host's IP
--- addresses.
--- If the port in the address parameter is empty or "0", as in
--- "127.0.0.1:" or "[::1]:0", a port number is automatically chosen.
--- The LocalAddr method of [PacketConn] can be used to discover the
--- chosen port.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---
--- ListenPacket uses context.Background internally; to specify the context, use
--- [ListenConfig.ListenPacket].
---@param network string
---@param address string
---@return net.PacketConn|nil
---@return any
function net.ListenPacket(network, address) end

--- An SRV represents a single DNS SRV record.
---@class net.SRV
---@field Target string
---@field Port integer
---@field Priority integer
---@field Weight integer

--- An MX represents a single DNS MX record.
---@class net.MX
---@field Host string
---@field Pref integer

--- An NS represents a single DNS NS record.
---@class net.NS
---@field Host string

--- FileConn returns a copy of the network connection corresponding to
--- the open file f.
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---@param f os.File
---@return net.Conn|nil c
---@return any err
function net.FileConn(f) end

--- FileListener returns a copy of the network listener corresponding
--- to the open file f.
--- It is the caller's responsibility to close ln when finished.
--- Closing ln does not affect f, and closing f does not affect ln.
---@param f os.File
---@return net.Listener|nil ln
---@return any err
function net.FileListener(f) end

--- FilePacketConn returns a copy of the packet network connection
--- corresponding to the open file f.
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---@param f os.File
---@return net.PacketConn|nil c
---@return any err
function net.FilePacketConn(f) end

--- Interface represents a mapping between network interface name
--- and index. It also represents network interface facility
--- information.
---@class net.Interface
---@field Index integer positive integer that starts at one, zero is never used
---@field MTU integer maximum transmission unit
---@field Name string e.g., "en0", "lo0", "eth0.100"; may be the empty string
---@field HardwareAddr net.HardwareAddr IEEE MAC-48, EUI-48 and EUI-64 form
---@field Flags net.Flags e.g., FlagUp, FlagLoopback, FlagMulticast

---@alias net.Flags integer

--- Addrs returns a list of unicast interface addresses for a specific
--- interface.
---@return net.Addr[]
---@return any
function Interface:Addrs() end

--- MulticastAddrs returns a list of multicast, joined group addresses
--- for a specific interface.
---@return net.Addr[]
---@return any
function Interface:MulticastAddrs() end

--- Interfaces returns a list of the system's network interfaces.
---@return net.Interface[]
---@return any
function net.Interfaces() end

--- InterfaceAddrs returns a list of the system's unicast interface
--- addresses.
---
--- The returned list does not identify the associated interface; use
--- Interfaces and [Interface.Addrs] for more detail.
---@return net.Addr[]
---@return any
function net.InterfaceAddrs() end

--- InterfaceByIndex returns the interface specified by index.
---
--- On Solaris, it returns one of the logical network interfaces
--- sharing the logical data link; for more precision use
--- [InterfaceByName].
---@param index integer
---@return net.Interface|nil
---@return any
function net.InterfaceByIndex(index) end

--- InterfaceByName returns the interface specified by name.
---@param name string
---@return net.Interface|nil
---@return any
function net.InterfaceByName(name) end

--- IP address lengths (bytes).
---@type integer
net.IPv4len = 4

--- IP address lengths (bytes).
---@type integer
net.IPv6len = 16

--- An IP is a single IP address, a slice of bytes.
--- Functions in this package accept either 4-byte (IPv4)
--- or 16-byte (IPv6) slices as input.
---
--- Note that in this documentation, referring to an
--- IP address as an IPv4 address or an IPv6 address
--- is a semantic property of the address, not just the
--- length of the byte slice: a 16-byte slice can still
--- be an IPv4 address.
---@class net.IP
---@field [integer] integer
local IP = {}

--- An IPMask is a bitmask that can be used to manipulate
--- IP addresses for IP addressing and routing.
---
--- See type [IPNet] and func [ParseCIDR] for details.
---@class net.IPMask
---@field [integer] integer
local IPMask = {}

--- An IPNet represents an IP network.
---@class net.IPNet
---@field IP net.IP network number
---@field Mask net.IPMask network mask

--- IPv4 returns the IP address (in 16-byte form) of the
--- IPv4 address a.b.c.d.
---@param a integer
---@param b integer
---@param c integer
---@param d integer
---@return net.IP
function net.IPv4(a, b, c, d) end

--- IPv4Mask returns the IP mask (in 4-byte form) of the
--- IPv4 mask a.b.c.d.
---@param a integer
---@param b integer
---@param c integer
---@param d integer
---@return net.IPMask
function net.IPv4Mask(a, b, c, d) end

--- CIDRMask returns an [IPMask] consisting of 'ones' 1 bits
--- followed by 0s up to a total length of 'bits' bits.
--- For a mask of this form, CIDRMask is the inverse of [IPMask.Size].
---@param ones integer
---@param bits integer
---@return net.IPMask|nil
function net.CIDRMask(ones, bits) end

--- IsUnspecified reports whether ip is an unspecified address, either
--- the IPv4 address "0.0.0.0" or the IPv6 address "::".
---@return boolean
function IP:IsUnspecified() end

--- IsLoopback reports whether ip is a loopback address.
---@return boolean
function IP:IsLoopback() end

--- IsPrivate reports whether ip is a private address, according to
--- RFC 1918 (IPv4 addresses) and RFC 4193 (IPv6 addresses).
--- That is, it reports whether ip is in 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16, or fc00::/7.
---
--- IsPrivate does not describe a security property of addresses,
--- and should not be used for access control.
---@return boolean
function IP:IsPrivate() end

--- IsMulticast reports whether ip is a multicast address.
---@return boolean
function IP:IsMulticast() end

--- IsInterfaceLocalMulticast reports whether ip is
--- an interface-local multicast address.
---@return boolean
function IP:IsInterfaceLocalMulticast() end

--- IsLinkLocalMulticast reports whether ip is a link-local
--- multicast address.
---@return boolean
function IP:IsLinkLocalMulticast() end

--- IsLinkLocalUnicast reports whether ip is a link-local
--- unicast address.
---@return boolean
function IP:IsLinkLocalUnicast() end

--- IsGlobalUnicast reports whether ip is a global unicast
--- address.
---
--- The identification of global unicast addresses uses address type
--- identification as defined in RFC 1122, RFC 4632 and RFC 4291 with
--- the exception of IPv4 directed broadcast addresses.
--- It returns true even if ip is in IPv4 private address space or
--- local IPv6 unicast address space.
---@return boolean
function IP:IsGlobalUnicast() end

--- To4 converts the IPv4 address ip to a 4-byte representation.
--- If ip is not an IPv4 address, To4 returns nil.
---@return net.IP|nil
function IP:To4() end

--- To16 converts the IP address ip to a 16-byte representation.
--- If ip is not an IP address (it is the wrong length), To16 returns nil.
---@return net.IP|nil
function IP:To16() end

--- DefaultMask returns the default IP mask for the IP address ip.
--- Only IPv4 addresses have default masks; DefaultMask returns
--- nil if ip is not a valid IPv4 address.
---@return net.IPMask|nil
function IP:DefaultMask() end

--- Mask returns the result of masking the IP address ip with mask.
---@param mask net.IPMask|integer[]
---@return net.IP|nil
function IP:Mask(mask) end

--- String returns the string form of the IP address ip.
--- It returns one of 4 forms:
---   - "<nil>", if ip has length 0
---   - dotted decimal ("192.0.2.1"), if ip is an IPv4 or IP4-mapped IPv6 address
---   - IPv6 conforming to RFC 5952 ("2001:db8::1"), if ip is a valid IPv6 address
---   - the hexadecimal form of ip, without punctuation, if no other cases apply
---@return string
function IP:String() end

--- AppendText implements the [encoding.TextAppender] interface.
--- The encoding is the same as returned by [IP.String], with one exception:
--- When len(ip) is zero, it appends nothing.
---@param b integer[]
---@return integer[]
---@return any
function IP:AppendText(b) end

--- MarshalText implements the [encoding.TextMarshaler] interface.
--- The encoding is the same as returned by [IP.String], with one exception:
--- When len(ip) is zero, it returns an empty slice.
---@return integer[]
---@return any
function IP:MarshalText() end

--- Equal reports whether ip and x are the same IP address.
--- An IPv4 address and that same address in IPv6 form are
--- considered to be equal.
---@param x net.IP|integer[]
---@return boolean
function IP:Equal(x) end

--- Size returns the number of leading ones and total bits in the mask.
--- If the mask is not in the canonical form--ones followed by zeros--then
--- Size returns 0, 0.
---@return integer ones
---@return integer bits
function IPMask:Size() end

--- String returns the hexadecimal form of m, with no punctuation.
---@return string
function IPMask:String() end

--- Contains reports whether the network includes ip.
---@param ip net.IP|integer[]
---@return boolean
function IPNet:Contains(ip) end

--- Network returns the address's network name, "ip+net".
---@return string
function IPNet:Network() end

--- String returns the CIDR notation of n like "192.0.2.0/24"
--- or "2001:db8::/48" as defined in RFC 4632 and RFC 4291.
--- If the mask is not in the canonical form, it returns the
--- string which consists of an IP address, followed by a slash
--- character and a mask expressed as hexadecimal form with no
--- punctuation like "198.51.100.0/c000ff00".
---@return string
function IPNet:String() end

--- ParseIP parses s as an IP address, returning the result.
--- The string s can be in IPv4 dotted decimal ("192.0.2.1"), IPv6
--- ("2001:db8::68"), or IPv4-mapped IPv6 ("::ffff:192.0.2.1") form.
--- If s is not a valid textual representation of an IP address,
--- ParseIP returns nil. The returned address is always 16 bytes,
--- IPv4 addresses are returned in IPv4-mapped IPv6 form.
---@param s string
---@return net.IP|nil
function net.ParseIP(s) end

--- ParseCIDR parses s as a CIDR notation IP address and prefix length,
--- like "192.0.2.0/24" or "2001:db8::/32", as defined in
--- RFC 4632 and RFC 4291.
---
--- It returns the IP address and the network implied by the IP and
--- prefix length.
--- For example, ParseCIDR("192.0.2.1/24") returns the IP address
--- 192.0.2.1 and the network 192.0.2.0/24.
---@param s string
---@return net.IP|nil
---@return net.IPNet|nil
---@return any
function net.ParseCIDR(s) end

--- IPAddr represents the address of an IP end point.
---@class net.IPAddr
---@field IP net.IP
---@field Zone string IPv6 scoped addressing zone

--- Network returns the address's network name, "ip".
---@return string
function IPAddr:Network() end

---@return string
function IPAddr:String() end

--- ResolveIPAddr returns an address of IP end point.
---
--- The network must be an IP network name.
---
--- If the host in the address parameter is not a literal IP address,
--- ResolveIPAddr resolves the address to an address of IP end point.
--- Otherwise, it parses the address as a literal IP address.
--- The address parameter can use a host name, but this is not
--- recommended, because it will return at most one of the host name's
--- IP addresses.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---@param network string
---@param address string
---@return net.IPAddr|nil
---@return any
function net.ResolveIPAddr(network, address) end

--- IPConn is the implementation of the [Conn] and [PacketConn] interfaces
--- for IP network connections.
---@class net.IPConn

--- Read implements the Conn Read method.
---@param b integer[]
---@return integer
---@return any
function IPConn:Read(b) end

--- Write implements the Conn Write method.
---@param b integer[]
---@return integer
---@return any
function IPConn:Write(b) end

--- Close closes the connection.
---@return any
function IPConn:Close() end

--- LocalAddr returns the local network address.
--- The Addr returned is shared by all invocations of LocalAddr, so
--- do not modify it.
---@return net.Addr
function IPConn:LocalAddr() end

--- RemoteAddr returns the remote network address.
--- The Addr returned is shared by all invocations of RemoteAddr, so
--- do not modify it.
---@return net.Addr
function IPConn:RemoteAddr() end

--- SetDeadline implements the Conn SetDeadline method.
---@param t time.Time
---@return any
function IPConn:SetDeadline(t) end

--- SetReadDeadline implements the Conn SetReadDeadline method.
---@param t time.Time
---@return any
function IPConn:SetReadDeadline(t) end

--- SetWriteDeadline implements the Conn SetWriteDeadline method.
---@param t time.Time
---@return any
function IPConn:SetWriteDeadline(t) end

--- SetReadBuffer sets the size of the operating system's
--- receive buffer associated with the connection.
---@param bytes integer
---@return any
function IPConn:SetReadBuffer(bytes) end

--- SetWriteBuffer sets the size of the operating system's
--- transmit buffer associated with the connection.
---@param bytes integer
---@return any
function IPConn:SetWriteBuffer(bytes) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---
--- The returned os.File's file descriptor is different from the connection's.
--- Attempting to change properties of the original using this duplicate
--- may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not usable
--- on other processes.
---@return os.File|nil f
---@return any err
function IPConn:File() end

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---@return syscall.RawConn|nil
---@return any
function IPConn:SyscallConn() end

--- ReadFromIP acts like ReadFrom but returns an IPAddr.
---@param b integer[]
---@return integer
---@return net.IPAddr|nil
---@return any
function IPConn:ReadFromIP(b) end

--- ReadFrom implements the [PacketConn] ReadFrom method.
---@param b integer[]
---@return integer
---@return net.Addr|nil
---@return any
function IPConn:ReadFrom(b) end

--- ReadMsgIP reads a message from c, copying the payload into b and
--- the associated out-of-band data into oob. It returns the number of
--- bytes copied into b, the number of bytes copied into oob, the flags
--- that were set on the message and the source address of the message.
---
--- The packages golang.org/x/net/ipv4 and golang.org/x/net/ipv6 can be
--- used to manipulate IP-level socket options in oob.
---@param b integer[]
---@param oob integer[]
---@return integer n
---@return integer oobn
---@return integer flags
---@return net.IPAddr|nil addr
---@return any err
function IPConn:ReadMsgIP(b, oob) end

--- WriteToIP acts like [IPConn.WriteTo] but takes an [IPAddr].
---@param b integer[]
---@param addr net.IPAddr
---@return integer
---@return any
function IPConn:WriteToIP(b, addr) end

--- WriteTo implements the [PacketConn] WriteTo method.
---@param b integer[]
---@param addr net.Addr
---@return integer
---@return any
function IPConn:WriteTo(b, addr) end

--- WriteMsgIP writes a message to addr via c, copying the payload from
--- b and the associated out-of-band data from oob. It returns the
--- number of payload and out-of-band bytes written.
---
--- The packages golang.org/x/net/ipv4 and golang.org/x/net/ipv6 can be
--- used to manipulate IP-level socket options in oob.
---@param b integer[]
---@param oob integer[]
---@param addr net.IPAddr
---@return integer n
---@return integer oobn
---@return any err
function IPConn:WriteMsgIP(b, oob, addr) end

--- DialIP acts like [Dial] for IP networks.
---
--- The network must be an IP network name; see func Dial for details.
---
--- If laddr is nil, a local address is automatically chosen.
--- If the IP field of raddr is nil or an unspecified IP address, the
--- local system is assumed.
---@param network string
---@param laddr net.IPAddr|nil
---@param raddr net.IPAddr
---@return net.IPConn|nil
---@return any
function net.DialIP(network, laddr, raddr) end

--- ListenIP acts like [ListenPacket] for IP networks.
---
--- The network must be an IP network name; see func Dial for details.
---
--- If the IP field of laddr is nil or an unspecified IP address,
--- ListenIP listens on all available IP addresses of the local system
--- except multicast IP addresses.
---@param network string
---@param laddr net.IPAddr
---@return net.IPConn|nil
---@return any
function net.ListenIP(network, laddr) end

--- SplitHostPort splits a network address of the form "host:port",
--- "host%zone:port", "[host]:port" or "[host%zone]:port" into host or
--- host%zone and port.
---
--- A literal IPv6 address in hostport must be enclosed in square
--- brackets, as in "[::1]:80", "[::1%lo0]:80".
---
--- See func Dial for a description of the hostport parameter, and host
--- and port results.
---@param hostport string
---@return string host
---@return string port
---@return any err
function net.SplitHostPort(hostport) end

--- JoinHostPort combines host and port into a network address of the
--- form "host:port". If host contains a colon, as found in literal
--- IPv6 addresses, then JoinHostPort returns "[host]:port".
---
--- See func Dial for a description of the host and port parameters.
---@param host string
---@param port string
---@return string
function net.JoinHostPort(host, port) end

--- A Resolver looks up names and numbers.
---
--- A nil *Resolver is equivalent to a zero Resolver.
---@class net.Resolver
---@field PreferGo boolean PreferGo controls whether Go's built-in DNS resolver is preferred on platforms where it's available. It is equivalent to setting GODEBUG=netdns=go, but scoped to just this resolver.
---@field StrictErrors boolean StrictErrors controls the behavior of temporary errors (including timeout, socket errors, and SERVFAIL) when using Go's built-in resolver. For a query composed of multiple sub-queries (such as an A+AAAA address lookup, or walking the DNS search list), this option causes such errors to abort the whole query instead of returning a partial result. This is not enabled by default because it may affect compatibility with resolvers that process AAAA queries incorrectly.
---@field Dial fun(ctx: Context, network: string, address: string):(net.Conn, any) Dial optionally specifies an alternate dialer for use by Go's built-in DNS resolver to make TCP and UDP connections to DNS services. The host in the address parameter will always be a literal IP address and not a host name, and the port in the address parameter will be a literal port number and not a service name. If the Conn returned is also a PacketConn, sent and received DNS messages must adhere to RFC 1035 section 4.2.1, "UDP usage". Otherwise, DNS messages transmitted over Conn must adhere to RFC 7766 section 5, "Transport Protocol Selection". If nil, the default dialer is used.

--- LookupHost looks up the given host using the local resolver.
--- It returns a slice of that host's addresses.
---
--- LookupHost uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupHost].
---@param host string
---@return string[] addrs
---@return any err
function net.LookupHost(host) end

--- LookupHost looks up the given host using the local resolver.
--- It returns a slice of that host's addresses.
---@param ctx Context
---@param host string
---@return string[] addrs
---@return any err
function Resolver:LookupHost(ctx, host) end

--- LookupIP looks up host using the local resolver.
--- It returns a slice of that host's IPv4 and IPv6 addresses.
---@param host string
---@return net.IP[]
---@return any
function net.LookupIP(host) end

--- LookupIPAddr looks up host using the local resolver.
--- It returns a slice of that host's IPv4 and IPv6 addresses.
---@param ctx Context
---@param host string
---@return net.IPAddr[]
---@return any
function Resolver:LookupIPAddr(ctx, host) end

--- LookupIP looks up host for the given network using the local resolver.
--- It returns a slice of that host's IP addresses of the type specified by
--- network.
--- network must be one of "ip", "ip4" or "ip6".
---@param ctx Context
---@param network string
---@param host string
---@return net.IP[]
---@return any
function Resolver:LookupIP(ctx, network, host) end

--- LookupNetIP looks up host using the local resolver.
--- It returns a slice of that host's IP addresses of the type specified by
--- network.
--- The network must be one of "ip", "ip4" or "ip6".
---@param ctx Context
---@param network string
---@param host string
---@return netip.Addr[]
---@return any
function Resolver:LookupNetIP(ctx, network, host) end

--- LookupPort looks up the port for the given network and service.
---
--- LookupPort uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupPort].
---@param network string
---@param service string
---@return integer port
---@return any err
function net.LookupPort(network, service) end

--- LookupPort looks up the port for the given network and service.
---
--- The network must be one of "tcp", "tcp4", "tcp6", "udp", "udp4", "udp6" or "ip".
---@param ctx Context
---@param network string
---@param service string
---@return integer port
---@return any err
function Resolver:LookupPort(ctx, network, service) end

--- LookupCNAME returns the canonical name for the given host.
--- Callers that do not care about the canonical name can call
--- [LookupHost] or [LookupIP] directly; both take care of resolving
--- the canonical name as part of the lookup.
---
--- A canonical name is the final name after following zero
--- or more CNAME records.
--- LookupCNAME does not return an error if host does not
--- contain DNS "CNAME" records, as long as host resolves to
--- address records.
---
--- The returned canonical name is validated to be a properly
--- formatted presentation-format domain name.
---
--- LookupCNAME uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupCNAME].
---@param host string
---@return string cname
---@return any err
function net.LookupCNAME(host) end

--- LookupCNAME returns the canonical name for the given host.
--- Callers that do not care about the canonical name can call
--- [LookupHost] or [LookupIP] directly; both take care of resolving
--- the canonical name as part of the lookup.
---
--- A canonical name is the final name after following zero
--- or more CNAME records.
--- LookupCNAME does not return an error if host does not
--- contain DNS "CNAME" records, as long as host resolves to
--- address records.
---
--- The returned canonical name is validated to be a properly
--- formatted presentation-format domain name.
---@param ctx Context
---@param host string
---@return string
---@return any
function Resolver:LookupCNAME(ctx, host) end

--- LookupSRV tries to resolve an [SRV] query of the given service,
--- protocol, and domain name. The proto is "tcp" or "udp".
--- The returned records are sorted by priority and randomized
--- by weight within a priority.
---
--- LookupSRV constructs the DNS name to look up following RFC 2782.
--- That is, it looks up _service._proto.name. To accommodate services
--- publishing SRV records under non-standard names, if both service
--- and proto are empty strings, LookupSRV looks up name directly.
---
--- The returned cname is the owner name from the first SRV answer
--- record, which is typically the constructed DNS name
--- (_service._proto.name) but may differ if CNAME records redirect
--- the query to another name.
---
--- The returned service names are validated to be properly
--- formatted presentation-format domain names. If the response contains
--- invalid names, those records are filtered out and an error
--- will be returned alongside the remaining results, if any.
---@param service string
---@param proto string
---@param name string
---@return string cname
---@return net.SRV[] addrs
---@return any err
function net.LookupSRV(service, proto, name) end

--- LookupSRV tries to resolve an [SRV] query of the given service,
--- protocol, and domain name. The proto is "tcp" or "udp".
--- The returned records are sorted by priority and randomized
--- by weight within a priority.
---
--- LookupSRV constructs the DNS name to look up following RFC 2782.
--- That is, it looks up _service._proto.name. To accommodate services
--- publishing SRV records under non-standard names, if both service
--- and proto are empty strings, LookupSRV looks up name directly.
---
--- The returned cname is the owner name from the first SRV answer
--- record, which is typically the constructed DNS name
--- (_service._proto.name) but may differ if CNAME records redirect
--- the query to another name.
---
--- The returned service names are validated to be properly
--- formatted presentation-format domain names. If the response contains
--- invalid names, those records are filtered out and an error
--- will be returned alongside the remaining results, if any.
---@param ctx Context
---@param service string
---@param proto string
---@param name string
---@return string
---@return net.SRV[]
---@return any
function Resolver:LookupSRV(ctx, service, proto, name) end

--- LookupMX returns the DNS MX records for the given domain name sorted by preference.
---
--- The returned mail server names are validated to be properly
--- formatted presentation-format domain names, or numeric IP addresses.
--- If the response contains invalid names, those records are filtered out
--- and an error will be returned alongside the remaining results, if any.
---
--- LookupMX uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupMX].
---@param name string
---@return net.MX[]
---@return any
function net.LookupMX(name) end

--- LookupMX returns the DNS MX records for the given domain name sorted by preference.
---
--- The returned mail server names are validated to be properly
--- formatted presentation-format domain names, or numeric IP addresses.
--- If the response contains invalid names, those records are filtered out
--- and an error will be returned alongside the remaining results, if any.
---@param ctx Context
---@param name string
---@return net.MX[]
---@return any
function Resolver:LookupMX(ctx, name) end

--- LookupNS returns the DNS NS records for the given domain name.
---
--- The returned name server names are validated to be properly
--- formatted presentation-format domain names. If the response contains
--- invalid names, those records are filtered out and an error
--- will be returned alongside the remaining results, if any.
---
--- LookupNS uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupNS].
---@param name string
---@return net.NS[]
---@return any
function net.LookupNS(name) end

--- LookupNS returns the DNS NS records for the given domain name.
---
--- The returned name server names are validated to be properly
--- formatted presentation-format domain names. If the response contains
--- invalid names, those records are filtered out and an error
--- will be returned alongside the remaining results, if any.
---@param ctx Context
---@param name string
---@return net.NS[]
---@return any
function Resolver:LookupNS(ctx, name) end

--- LookupTXT returns the DNS TXT records for the given domain name.
---
--- If a DNS TXT record holds multiple strings, they are concatenated as a
--- single string.
---
--- LookupTXT uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupTXT].
---@param name string
---@return string[]
---@return any
function net.LookupTXT(name) end

--- LookupTXT returns the DNS TXT records for the given domain name.
---
--- If a DNS TXT record holds multiple strings, they are concatenated as a
--- single string.
---@param ctx Context
---@param name string
---@return string[]
---@return any
function Resolver:LookupTXT(ctx, name) end

--- LookupAddr performs a reverse lookup for the given address, returning a list
--- of names mapping to that address.
---
--- The returned names are validated to be properly formatted presentation-format
--- domain names. If the response contains invalid names, those records are filtered
--- out and an error will be returned alongside the remaining results, if any.
---
--- When using the host C library resolver, at most one result will be
--- returned. To bypass the host resolver, use a custom [Resolver].
---
--- LookupAddr uses [context.Background] internally; to specify the context, use
--- [Resolver.LookupAddr].
---@param addr string
---@return string[] names
---@return any err
function net.LookupAddr(addr) end

--- LookupAddr performs a reverse lookup for the given address, returning a list
--- of names mapping to that address.
---
--- The returned names are validated to be properly formatted presentation-format
--- domain names. If the response contains invalid names, those records are filtered
--- out and an error will be returned alongside the remaining results, if any.
---@param ctx Context
---@param addr string
---@return string[]
---@return any
function Resolver:LookupAddr(ctx, addr) end

--- A HardwareAddr represents a physical hardware address.
---@class net.HardwareAddr
---@field [integer] integer
local HardwareAddr = {}

---@return string
function HardwareAddr:String() end

--- ParseMAC parses s as an IEEE 802 MAC-48, EUI-48, EUI-64, or a 20-octet
--- IP over InfiniBand link-layer address using one of the following formats:
---
--- 	00:00:5e:00:53:01
--- 	02:00:5e:10:00:00:00:01
--- 	00:00:00:00:fe:80:00:00:00:00:00:00:02:00:5e:10:00:00:00:01
--- 	00-00-5e-00-53-01
--- 	02-00-5e-10-00-00-00-01
--- 	00-00-00-00-fe-80-00-00-00-00-00-00-02-00-5e-10-00-00-00-01
--- 	0000.5e00.5301
--- 	0200.5e10.0000.0001
--- 	0000.0000.fe80.0000.0000.0000.0200.5e10.0000.0001
--- 	00005e005301
---@param s string
---@return net.HardwareAddr|nil hw
---@return any err
function net.ParseMAC(s) end

--- Addr represents a network end point address.
---
--- The two methods [Addr.Network] and [Addr.String] conventionally return strings
--- that can be passed as the arguments to [Dial], but the exact form
--- and meaning of the strings is up to the implementation.
---@class net.Addr

--- name of the network (for example, "tcp", "udp")
---@return string
function Addr:Network() end

--- string form of address (for example, "192.0.2.1:25", "[2001:db8::1]:80")
---@return string
function Addr:String() end

--- Conn is a generic stream-oriented network connection.
---
--- Multiple goroutines may invoke methods on a Conn simultaneously.
---@class net.Conn

--- Read reads data from the connection.
--- Read can be made to time out and return an error after a fixed
--- time limit; see SetDeadline and SetReadDeadline.
---@param b integer[]
---@return integer n
---@return any err
function Conn:Read(b) end

--- Write writes data to the connection.
--- Write can be made to time out and return an error after a fixed
--- time limit; see SetDeadline and SetWriteDeadline.
---@param b integer[]
---@return integer n
---@return any err
function Conn:Write(b) end

--- Close closes the connection.
--- Any blocked Read or Write operations will be unblocked and return errors.
--- Close may or may not block until any buffered data is sent;
--- for TCP connections see [*TCPConn.SetLinger].
---@return any
function Conn:Close() end

--- LocalAddr returns the local network address, if known.
---@return net.Addr
function Conn:LocalAddr() end

--- RemoteAddr returns the remote network address, if known.
---@return net.Addr
function Conn:RemoteAddr() end

--- SetDeadline sets the read and write deadlines associated
--- with the connection. It is equivalent to calling both
--- SetReadDeadline and SetWriteDeadline.
---
--- A deadline is an absolute time after which I/O operations
--- fail instead of blocking. The deadline applies to all future
--- and pending I/O, not just the immediately following call to
--- Read or Write. After a deadline has been exceeded, the
--- connection can be refreshed by setting a deadline in the future.
---
--- If the deadline is exceeded a call to Read or Write or to other
--- I/O methods will return an error that wraps os.ErrDeadlineExceeded.
--- This can be tested using errors.Is(err, os.ErrDeadlineExceeded).
--- The error's Timeout method will return true, but note that there
--- are other possible errors for which the Timeout method will
--- return true even if the deadline has not been exceeded.
---
--- An idle timeout can be implemented by repeatedly extending
--- the deadline after successful Read or Write calls.
---
--- A zero value for t means I/O operations will not time out.
---@param t time.Time
---@return any
function Conn:SetDeadline(t) end

--- SetReadDeadline sets the deadline for future Read calls
--- and any currently-blocked Read call.
--- A zero value for t means Read will not time out.
---@param t time.Time
---@return any
function Conn:SetReadDeadline(t) end

--- SetWriteDeadline sets the deadline for future Write calls
--- and any currently-blocked Write call.
--- Even if write times out, it may return n > 0, indicating that
--- some of the data was successfully written.
--- A zero value for t means Write will not time out.
---@param t time.Time
---@return any
function Conn:SetWriteDeadline(t) end

--- PacketConn is a generic packet-oriented network connection.
---
--- Multiple goroutines may invoke methods on a PacketConn simultaneously.
---@class net.PacketConn

--- ReadFrom reads a packet from the connection,
--- copying the payload into p. It returns the number of
--- bytes copied into p and the return address that
--- was on the packet.
--- It returns the number of bytes read (0 <= n <= len(p))
--- and any error encountered. Callers should always process
--- the n > 0 bytes returned before considering the error err.
--- ReadFrom can be made to time out and return an error after a
--- fixed time limit; see SetDeadline and SetReadDeadline.
---@param p integer[]
---@return integer n
---@return net.Addr|nil addr
---@return any err
function PacketConn:ReadFrom(p) end

--- WriteTo writes a packet with payload p to addr.
--- WriteTo can be made to time out and return an Error after a
--- fixed time limit; see SetDeadline and SetWriteDeadline.
--- On packet-oriented connections, write timeouts are rare.
---@param p integer[]
---@param addr net.Addr
---@return integer n
---@return any err
function PacketConn:WriteTo(p, addr) end

--- Close closes the connection.
--- Any blocked ReadFrom or WriteTo operations will be unblocked and return errors.
---@return any
function PacketConn:Close() end

--- LocalAddr returns the local network address, if known.
---@return net.Addr
function PacketConn:LocalAddr() end

--- SetDeadline sets the read and write deadlines associated
--- with the connection. It is equivalent to calling both
--- SetReadDeadline and SetWriteDeadline.
---
--- A deadline is an absolute time after which I/O operations
--- fail instead of blocking. The deadline applies to all future
--- and pending I/O, not just the immediately following call to
--- Read or Write. After a deadline has been exceeded, the
--- connection can be refreshed by setting a deadline in the future.
---
--- If the deadline is exceeded a call to Read or Write or to other
--- I/O methods will return an error that wraps os.ErrDeadlineExceeded.
--- This can be tested using errors.Is(err, os.ErrDeadlineExceeded).
--- The error's Timeout method will return true, but note that there
--- are other possible errors for which the Timeout method will
--- return true even if the deadline has not been exceeded.
---
--- An idle timeout can be implemented by repeatedly extending
--- the deadline after successful ReadFrom or WriteTo calls.
---
--- A zero value for t means I/O operations will not time out.
---@param t time.Time
---@return any
function PacketConn:SetDeadline(t) end

--- SetReadDeadline sets the deadline for future ReadFrom calls
--- and any currently-blocked ReadFrom call.
--- A zero value for t means ReadFrom will not time out.
---@param t time.Time
---@return any
function PacketConn:SetReadDeadline(t) end

--- SetWriteDeadline sets the deadline for future WriteTo calls
--- and any currently-blocked WriteTo call.
--- Even if write times out, it may return n > 0, indicating that
--- some of the data was successfully written.
--- A zero value for t means WriteTo will not time out.
---@param t time.Time
---@return any
function PacketConn:SetWriteDeadline(t) end

--- A Listener is a generic network listener for stream-oriented protocols.
---
--- Multiple goroutines may invoke methods on a Listener simultaneously.
---@class net.Listener

--- Accept waits for and returns the next connection to the listener.
---@return net.Conn|nil
---@return any
function Listener:Accept() end

--- Close closes the listener.
--- Any blocked Accept operations will be unblocked and return errors.
---@return any
function Listener:Close() end

--- Addr returns the listener's network address.
---@return net.Addr
function Listener:Addr() end

--- An Error represents a network error.
---@class net.Error

--- Is the error a timeout?
---@return boolean
function Error:Timeout() end

--- Deprecated: Temporary errors are not well-defined.
--- Most "temporary" errors are timeouts, and the few exceptions are surprising.
--- Do not use this method.
---@return boolean
function Error:Temporary() end

--- OpError is the error type usually returned by functions in the net
--- package. It describes the operation, network type, and address of
--- an error.
---@class net.OpError
---@field Op string Op is the operation which caused the error, such as "read" or "write".
---@field Net string Net is the network type on which this error occurred, such as "tcp" or "udp6".
---@field Source net.Addr For operations involving a remote network connection, like Dial, Read, or Write, Source is the corresponding local network address.
---@field Addr net.Addr Addr is the network address for which this error occurred. For local operations, like Listen or SetDeadline, Addr is the address of the local endpoint being manipulated. For operations involving a remote network connection, like Dial, Read, or Write, Addr is the remote address of that connection.
---@field Err any Err is the error that occurred during the operation. The Error method panics if the error is nil.

---@return any
function OpError:Unwrap() end

---@return string
function OpError:Error() end

---@return boolean
function OpError:Timeout() end

---@return boolean
function OpError:Temporary() end

--- A ParseError is the error type of literal network address parsers.
---@class net.ParseError
---@field Type string Type is the type of string that was expected, such as "IP address", "CIDR address".
---@field Text string Text is the malformed text string.

---@return string
function ParseError:Error() end

---@return boolean
function ParseError:Timeout() end

---@return boolean
function ParseError:Temporary() end

---@class net.AddrError
---@field Err string
---@field Addr string

---@return string
function AddrError:Error() end

---@return boolean
function AddrError:Timeout() end

---@return boolean
function AddrError:Temporary() end

---@alias net.UnknownNetworkError string

---@alias net.InvalidAddrError string

--- DNSConfigError represents an error reading the machine's DNS configuration.
--- (No longer used; kept for compatibility.)
---@class net.DNSConfigError
---@field Err any

---@return any
function DNSConfigError:Unwrap() end

---@return string
function DNSConfigError:Error() end

---@return boolean
function DNSConfigError:Timeout() end

---@return boolean
function DNSConfigError:Temporary() end

--- DNSError represents a DNS lookup error.
---@class net.DNSError
---@field UnwrapErr any error returned by the [DNSError.Unwrap] method, might be nil
---@field Err string description of the error
---@field Name string name looked for
---@field Server string server used
---@field IsTimeout boolean if true, timed out; not all timeouts set this
---@field IsTemporary boolean if true, error is temporary; not all errors set this
---@field IsNotFound boolean IsNotFound is set to true when the requested name does not contain any records of the requested type (data not found), or the name itself was not found (NXDOMAIN).

--- Unwrap returns e.UnwrapErr.
---@return any
function DNSError:Unwrap() end

---@return string
function DNSError:Error() end

--- Timeout reports whether the DNS lookup is known to have timed out.
--- This is not always known; a DNS lookup may fail due to a timeout
--- and return a [DNSError] for which Timeout returns false.
---@return boolean
function DNSError:Timeout() end

--- Temporary reports whether the DNS error is known to be temporary.
--- This is not always known; a DNS lookup may fail due to a temporary
--- error and return a [DNSError] for which Temporary returns false.
---@return boolean
function DNSError:Temporary() end

--- Buffers contains zero or more runs of bytes to write.
---
--- On certain machines, for certain types of connections, this is
--- optimized into an OS-specific batch write operation (such as
--- "writev").
---@class net.Buffers
---@field [integer] integer[]
local Buffers = {}

--- WriteTo writes contents of the buffers to w.
---
--- WriteTo implements [io.WriterTo] for [Buffers].
---
--- WriteTo modifies the slice v as well as v[i] for 0 <= i < len(v),
--- but does not modify v[i][j] for any i, j.
---@param w io.Writer
---@return integer n
---@return any err
function Buffers:WriteTo(w) end

--- Read from the buffers.
---
--- Read implements [io.Reader] for [Buffers].
---
--- Read modifies the slice v as well as v[i] for 0 <= i < len(v),
--- but does not modify v[i][j] for any i, j.
---@param p integer[]
---@return integer n
---@return any err
function Buffers:Read(p) end

--- Pipe creates a synchronous, in-memory, full duplex
--- network connection; both ends implement the [Conn] interface.
--- Reads on one end are matched with writes on the other,
--- copying data directly between the two; there is no internal
--- buffering.
---@return net.Conn
---@return net.Conn
function net.Pipe() end

--- TCPAddr represents the address of a TCP end point.
---@class net.TCPAddr
---@field IP net.IP
---@field Port integer
---@field Zone string IPv6 scoped addressing zone

--- AddrPort returns the [TCPAddr] a as a [netip.AddrPort].
---
--- If a.Port does not fit in a uint16, it's silently truncated.
---
--- If a is nil, a zero value is returned.
---@return netip.AddrPort
function TCPAddr:AddrPort() end

--- Network returns the address's network name, "tcp".
---@return string
function TCPAddr:Network() end

---@return string
function TCPAddr:String() end

--- ResolveTCPAddr returns an address of TCP end point.
---
--- The network must be a TCP network name.
---
--- If the host in the address parameter is not a literal IP address or
--- the port is not a literal port number, ResolveTCPAddr resolves the
--- address to an address of TCP end point.
--- Otherwise, it parses the address as a pair of literal IP address
--- and port number.
--- The address parameter can use a host name, but this is not
--- recommended, because it will return at most one of the host name's
--- IP addresses.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---@param network string
---@param address string
---@return net.TCPAddr|nil
---@return any
function net.ResolveTCPAddr(network, address) end

--- TCPConn is an implementation of the [Conn] interface for TCP network
--- connections.
---@class net.TCPConn

--- Read implements the Conn Read method.
---@param b integer[]
---@return integer
---@return any
function TCPConn:Read(b) end

--- Write implements the Conn Write method.
---@param b integer[]
---@return integer
---@return any
function TCPConn:Write(b) end

--- Close closes the connection.
---@return any
function TCPConn:Close() end

--- LocalAddr returns the local network address.
--- The Addr returned is shared by all invocations of LocalAddr, so
--- do not modify it.
---@return net.Addr
function TCPConn:LocalAddr() end

--- RemoteAddr returns the remote network address.
--- The Addr returned is shared by all invocations of RemoteAddr, so
--- do not modify it.
---@return net.Addr
function TCPConn:RemoteAddr() end

--- SetDeadline implements the Conn SetDeadline method.
---@param t time.Time
---@return any
function TCPConn:SetDeadline(t) end

--- SetReadDeadline implements the Conn SetReadDeadline method.
---@param t time.Time
---@return any
function TCPConn:SetReadDeadline(t) end

--- SetWriteDeadline implements the Conn SetWriteDeadline method.
---@param t time.Time
---@return any
function TCPConn:SetWriteDeadline(t) end

--- SetReadBuffer sets the size of the operating system's
--- receive buffer associated with the connection.
---@param bytes integer
---@return any
function TCPConn:SetReadBuffer(bytes) end

--- SetWriteBuffer sets the size of the operating system's
--- transmit buffer associated with the connection.
---@param bytes integer
---@return any
function TCPConn:SetWriteBuffer(bytes) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---
--- The returned os.File's file descriptor is different from the connection's.
--- Attempting to change properties of the original using this duplicate
--- may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not usable
--- on other processes.
---@return os.File|nil f
---@return any err
function TCPConn:File() end

--- KeepAliveConfig contains TCP keep-alive options.
---
--- If the Idle, Interval, or Count fields are zero, a default value is chosen.
--- If a field is negative, the corresponding socket-level option will be left unchanged.
---
--- Note that prior to Windows 10 version 1709, neither setting Idle and Interval
--- separately nor changing Count (which is usually 10) is supported.
--- Therefore, it's recommended to set both Idle and Interval to non-negative values
--- in conjunction with a -1 for Count on those old Windows if you intend to customize
--- the TCP keep-alive settings.
--- By contrast, if only one of Idle and Interval is set to a non-negative value,
--- the other will be set to the system default value, and ultimately,
--- set both Idle and Interval to negative values if you want to leave them unchanged.
---
--- Note that Solaris and its derivatives do not support setting Interval to a non-negative value
--- and Count to a negative value, or vice-versa.
---@class net.KeepAliveConfig
---@field Enable boolean If Enable is true, keep-alive probes are enabled.
---@field Idle time.Duration Idle is the time that the connection must be idle before the first keep-alive probe is sent. If zero, a default value of 15 seconds is used.
---@field Interval time.Duration Interval is the time between keep-alive probes. If zero, a default value of 15 seconds is used.
---@field Count integer Count is the maximum number of keep-alive probes that can go unanswered before dropping a connection. If zero, a default value of 9 is used.

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---@return syscall.RawConn|nil
---@return any
function TCPConn:SyscallConn() end

--- ReadFrom implements the [io.ReaderFrom] ReadFrom method.
---@param r io.Reader
---@return integer
---@return any
function TCPConn:ReadFrom(r) end

--- WriteTo implements the io.WriterTo WriteTo method.
---@param w io.Writer
---@return integer
---@return any
function TCPConn:WriteTo(w) end

--- CloseRead shuts down the reading side of the TCP connection.
--- Most callers should just use Close.
---@return any
function TCPConn:CloseRead() end

--- CloseWrite shuts down the writing side of the TCP connection.
--- Most callers should just use Close.
---@return any
function TCPConn:CloseWrite() end

--- SetLinger sets the behavior of Close on a connection which still
--- has data waiting to be sent or to be acknowledged.
---
--- If sec < 0 (the default), the operating system finishes sending the
--- data in the background.
---
--- If sec == 0, the operating system discards any unsent or
--- unacknowledged data.
---
--- If sec > 0, the data is sent in the background as with sec < 0.
--- On some operating systems including Linux, this may cause Close to block
--- until all data has been sent or discarded.
--- On some operating systems after sec seconds have elapsed any remaining
--- unsent data may be discarded.
---@param sec integer
---@return any
function TCPConn:SetLinger(sec) end

--- SetKeepAlive sets whether the operating system should send
--- keep-alive messages on the connection.
---@param keepalive boolean
---@return any
function TCPConn:SetKeepAlive(keepalive) end

--- SetKeepAlivePeriod sets the duration the connection needs to
--- remain idle before TCP starts sending keepalive probes.
---
--- Note that calling this method on Windows prior to Windows 10 version 1709
--- will reset the KeepAliveInterval to the default system value, which is normally 1 second.
---@param d time.Duration
---@return any
function TCPConn:SetKeepAlivePeriod(d) end

--- SetNoDelay controls whether the operating system should delay
--- packet transmission in hopes of sending fewer packets (Nagle's
--- algorithm).  The default is true (no delay), meaning that data is
--- sent as soon as possible after a Write.
---@param noDelay boolean
---@return any
function TCPConn:SetNoDelay(noDelay) end

--- MultipathTCP reports whether the ongoing connection is using MPTCP.
---
--- If Multipath TCP is not supported by the host, by the other peer or
--- intentionally / accidentally filtered out by a device in between, a
--- fallback to TCP will be done. This method does its best to check if
--- MPTCP is still being used or not.
---
--- On Linux, more conditions are verified on kernels >= v5.16, improving
--- the results.
---@return boolean
---@return any
function TCPConn:MultipathTCP() end

--- DialTCP acts like [Dial] for TCP networks.
---
--- The network must be a TCP network name; see func Dial for details.
---
--- If laddr is nil, a local address is automatically chosen.
--- If the IP field of raddr is nil or an unspecified IP address, the
--- local system is assumed.
---@param network string
---@param laddr net.TCPAddr|nil
---@param raddr net.TCPAddr
---@return net.TCPConn|nil
---@return any
function net.DialTCP(network, laddr, raddr) end

--- TCPListener is a TCP network listener. Clients should typically
--- use variables of type [Listener] instead of assuming TCP.
---@class net.TCPListener

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---
--- The returned RawConn only supports calling Control. Read and
--- Write return an error.
---@return syscall.RawConn|nil
---@return any
function TCPListener:SyscallConn() end

--- AcceptTCP accepts the next incoming call and returns the new
--- connection.
---@return net.TCPConn|nil
---@return any
function TCPListener:AcceptTCP() end

--- Accept implements the Accept method in the [Listener] interface; it
--- waits for the next call and returns a generic [Conn].
---@return net.Conn|nil
---@return any
function TCPListener:Accept() end

--- Close stops listening on the TCP address.
--- Already Accepted connections are not closed.
---@return any
function TCPListener:Close() end

--- Addr returns the listener's network address, a [*TCPAddr].
--- The Addr returned is shared by all invocations of Addr, so
--- do not modify it.
---@return net.Addr
function TCPListener:Addr() end

--- SetDeadline sets the deadline associated with the listener.
--- A zero time value disables the deadline.
---@param t time.Time
---@return any
function TCPListener:SetDeadline(t) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing l does not affect f, and closing f does not affect l.
---
--- The returned os.File's file descriptor is different from the
--- connection's. Attempting to change properties of the original
--- using this duplicate may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not
--- usable on other processes.
---@return os.File|nil f
---@return any err
function TCPListener:File() end

--- ListenTCP acts like [Listen] for TCP networks.
---
--- The network must be a TCP network name; see func Dial for details.
---
--- If the IP field of laddr is nil or an unspecified IP address,
--- ListenTCP listens on all available unicast and anycast IP addresses
--- of the local system.
--- If the Port field of laddr is 0, a port number is automatically
--- chosen.
---@param network string
---@param laddr net.TCPAddr
---@return net.TCPListener|nil
---@return any
function net.ListenTCP(network, laddr) end

--- SetKeepAliveConfig configures keep-alive messages sent by the operating system.
---@param config net.KeepAliveConfig
---@return any
function TCPConn:SetKeepAliveConfig(config) end

--- UDPAddr represents the address of a UDP end point.
---@class net.UDPAddr
---@field IP net.IP
---@field Port integer
---@field Zone string IPv6 scoped addressing zone

--- AddrPort returns the [UDPAddr] a as a [netip.AddrPort].
---
--- If a.Port does not fit in a uint16, it's silently truncated.
---
--- If a is nil, a zero value is returned.
---@return netip.AddrPort
function UDPAddr:AddrPort() end

--- Network returns the address's network name, "udp".
---@return string
function UDPAddr:Network() end

---@return string
function UDPAddr:String() end

--- ResolveUDPAddr returns an address of UDP end point.
---
--- The network must be a UDP network name.
---
--- If the host in the address parameter is not a literal IP address or
--- the port is not a literal port number, ResolveUDPAddr resolves the
--- address to an address of UDP end point.
--- Otherwise, it parses the address as a pair of literal IP address
--- and port number.
--- The address parameter can use a host name, but this is not
--- recommended, because it will return at most one of the host name's
--- IP addresses.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---@param network string
---@param address string
---@return net.UDPAddr|nil
---@return any
function net.ResolveUDPAddr(network, address) end

--- UDPConn is the implementation of the [Conn] and [PacketConn] interfaces
--- for UDP network connections.
---@class net.UDPConn

--- Read implements the Conn Read method.
---@param b integer[]
---@return integer
---@return any
function UDPConn:Read(b) end

--- Write implements the Conn Write method.
---@param b integer[]
---@return integer
---@return any
function UDPConn:Write(b) end

--- Close closes the connection.
---@return any
function UDPConn:Close() end

--- LocalAddr returns the local network address.
--- The Addr returned is shared by all invocations of LocalAddr, so
--- do not modify it.
---@return net.Addr
function UDPConn:LocalAddr() end

--- RemoteAddr returns the remote network address.
--- The Addr returned is shared by all invocations of RemoteAddr, so
--- do not modify it.
---@return net.Addr
function UDPConn:RemoteAddr() end

--- SetDeadline implements the Conn SetDeadline method.
---@param t time.Time
---@return any
function UDPConn:SetDeadline(t) end

--- SetReadDeadline implements the Conn SetReadDeadline method.
---@param t time.Time
---@return any
function UDPConn:SetReadDeadline(t) end

--- SetWriteDeadline implements the Conn SetWriteDeadline method.
---@param t time.Time
---@return any
function UDPConn:SetWriteDeadline(t) end

--- SetReadBuffer sets the size of the operating system's
--- receive buffer associated with the connection.
---@param bytes integer
---@return any
function UDPConn:SetReadBuffer(bytes) end

--- SetWriteBuffer sets the size of the operating system's
--- transmit buffer associated with the connection.
---@param bytes integer
---@return any
function UDPConn:SetWriteBuffer(bytes) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---
--- The returned os.File's file descriptor is different from the connection's.
--- Attempting to change properties of the original using this duplicate
--- may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not usable
--- on other processes.
---@return os.File|nil f
---@return any err
function UDPConn:File() end

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---@return syscall.RawConn|nil
---@return any
function UDPConn:SyscallConn() end

--- ReadFromUDP acts like [UDPConn.ReadFrom] but returns a UDPAddr.
---@param b integer[]
---@return integer n
---@return net.UDPAddr|nil addr
---@return any err
function UDPConn:ReadFromUDP(b) end

--- ReadFrom implements the [PacketConn] ReadFrom method.
---@param b integer[]
---@return integer
---@return net.Addr|nil
---@return any
function UDPConn:ReadFrom(b) end

--- ReadFromUDPAddrPort acts like ReadFrom but returns a [netip.AddrPort].
---
--- If c is bound to an unspecified address, the returned
--- netip.AddrPort's address might be an IPv4-mapped IPv6 address.
--- Use [netip.Addr.Unmap] to get the address without the IPv6 prefix.
---@param b integer[]
---@return integer n
---@return netip.AddrPort addr
---@return any err
function UDPConn:ReadFromUDPAddrPort(b) end

--- ReadMsgUDP reads a message from c, copying the payload into b and
--- the associated out-of-band data into oob. It returns the number of
--- bytes copied into b, the number of bytes copied into oob, the flags
--- that were set on the message and the source address of the message.
---
--- The packages [golang.org/x/net/ipv4] and [golang.org/x/net/ipv6] can be
--- used to manipulate IP-level socket options in oob.
---@param b integer[]
---@param oob integer[]
---@return integer n
---@return integer oobn
---@return integer flags
---@return net.UDPAddr|nil addr
---@return any err
function UDPConn:ReadMsgUDP(b, oob) end

--- ReadMsgUDPAddrPort is like [UDPConn.ReadMsgUDP] but returns an [netip.AddrPort] instead of a [UDPAddr].
---@param b integer[]
---@param oob integer[]
---@return integer n
---@return integer oobn
---@return integer flags
---@return netip.AddrPort addr
---@return any err
function UDPConn:ReadMsgUDPAddrPort(b, oob) end

--- WriteToUDP acts like [UDPConn.WriteTo] but takes a [UDPAddr].
---@param b integer[]
---@param addr net.UDPAddr
---@return integer
---@return any
function UDPConn:WriteToUDP(b, addr) end

--- WriteToUDPAddrPort acts like [UDPConn.WriteTo] but takes a [netip.AddrPort].
---@param b integer[]
---@param addr netip.AddrPort
---@return integer
---@return any
function UDPConn:WriteToUDPAddrPort(b, addr) end

--- WriteTo implements the [PacketConn] WriteTo method.
---@param b integer[]
---@param addr net.Addr
---@return integer
---@return any
function UDPConn:WriteTo(b, addr) end

--- WriteMsgUDP writes a message to addr via c if c isn't connected, or
--- to c's remote address if c is connected (in which case addr must be
--- nil). The payload is copied from b and the associated out-of-band
--- data is copied from oob. It returns the number of payload and
--- out-of-band bytes written.
---
--- The packages [golang.org/x/net/ipv4] and [golang.org/x/net/ipv6] can be
--- used to manipulate IP-level socket options in oob.
---@param b integer[]
---@param oob integer[]
---@param addr net.UDPAddr
---@return integer n
---@return integer oobn
---@return any err
function UDPConn:WriteMsgUDP(b, oob, addr) end

--- WriteMsgUDPAddrPort is like [UDPConn.WriteMsgUDP] but takes a [netip.AddrPort] instead of a [UDPAddr].
---@param b integer[]
---@param oob integer[]
---@param addr netip.AddrPort
---@return integer n
---@return integer oobn
---@return any err
function UDPConn:WriteMsgUDPAddrPort(b, oob, addr) end

--- DialUDP acts like [Dial] for UDP networks.
---
--- The network must be a UDP network name; see func [Dial] for details.
---
--- If laddr is nil, a local address is automatically chosen.
--- If the IP field of raddr is nil or an unspecified IP address, the
--- local system is assumed.
---@param network string
---@param laddr net.UDPAddr|nil
---@param raddr net.UDPAddr
---@return net.UDPConn|nil
---@return any
function net.DialUDP(network, laddr, raddr) end

--- ListenUDP acts like [ListenPacket] for UDP networks.
---
--- The network must be a UDP network name; see func [Dial] for details.
---
--- If the IP field of laddr is nil or an unspecified IP address,
--- ListenUDP listens on all available IP addresses of the local system
--- except multicast IP addresses.
--- If the Port field of laddr is 0, a port number is automatically
--- chosen.
---@param network string
---@param laddr net.UDPAddr
---@return net.UDPConn|nil
---@return any
function net.ListenUDP(network, laddr) end

--- ListenMulticastUDP acts like [ListenPacket] for UDP networks but
--- takes a group address on a specific network interface.
---
--- The network must be a UDP network name; see func [Dial] for details.
---
--- ListenMulticastUDP listens on all available IP addresses of the
--- local system including the group, multicast IP address.
--- If ifi is nil, ListenMulticastUDP uses the system-assigned
--- multicast interface, although this is not recommended because the
--- assignment depends on platforms and sometimes it might require
--- routing configuration.
--- If the Port field of gaddr is 0, a port number is automatically
--- chosen.
---
--- ListenMulticastUDP is just for convenience of simple, small
--- applications. There are [golang.org/x/net/ipv4] and
--- [golang.org/x/net/ipv6] packages for general purpose uses.
---
--- Note that ListenMulticastUDP will set the IP_MULTICAST_LOOP socket option
--- to 0 under IPPROTO_IP, to disable loopback of multicast packets.
---@param network string
---@param ifi net.Interface|nil
---@param gaddr net.UDPAddr
---@return net.UDPConn|nil
---@return any
function net.ListenMulticastUDP(network, ifi, gaddr) end

--- UnixAddr represents the address of a Unix domain socket end point.
---
--- On Linux, a Name beginning with "@" denotes an abstract socket address:
--- the "@" is translated to a NUL byte when the address is passed to the
--- kernel, placing the socket in the abstract namespace rather than the
--- filesystem. Abstract sockets are a Linux-specific feature; on other
--- platforms, a Name beginning with "@" is treated as a literal filesystem
--- path.
---@class net.UnixAddr
---@field Name string
---@field Net string

--- Network returns the address's network name, "unix", "unixgram" or
--- "unixpacket".
---@return string
function UnixAddr:Network() end

---@return string
function UnixAddr:String() end

--- ResolveUnixAddr returns an address of Unix domain socket end point.
---
--- The network must be a Unix network name.
---
--- See func [Dial] for a description of the network and address
--- parameters.
---@param network string
---@param address string
---@return net.UnixAddr|nil
---@return any
function net.ResolveUnixAddr(network, address) end

--- UnixConn is an implementation of the [Conn] interface for connections
--- to Unix domain sockets.
---@class net.UnixConn

--- Read implements the Conn Read method.
---@param b integer[]
---@return integer
---@return any
function UnixConn:Read(b) end

--- Write implements the Conn Write method.
---@param b integer[]
---@return integer
---@return any
function UnixConn:Write(b) end

--- Close closes the connection.
---@return any
function UnixConn:Close() end

--- LocalAddr returns the local network address.
--- The Addr returned is shared by all invocations of LocalAddr, so
--- do not modify it.
---@return net.Addr
function UnixConn:LocalAddr() end

--- RemoteAddr returns the remote network address.
--- The Addr returned is shared by all invocations of RemoteAddr, so
--- do not modify it.
---@return net.Addr
function UnixConn:RemoteAddr() end

--- SetDeadline implements the Conn SetDeadline method.
---@param t time.Time
---@return any
function UnixConn:SetDeadline(t) end

--- SetReadDeadline implements the Conn SetReadDeadline method.
---@param t time.Time
---@return any
function UnixConn:SetReadDeadline(t) end

--- SetWriteDeadline implements the Conn SetWriteDeadline method.
---@param t time.Time
---@return any
function UnixConn:SetWriteDeadline(t) end

--- SetReadBuffer sets the size of the operating system's
--- receive buffer associated with the connection.
---@param bytes integer
---@return any
function UnixConn:SetReadBuffer(bytes) end

--- SetWriteBuffer sets the size of the operating system's
--- transmit buffer associated with the connection.
---@param bytes integer
---@return any
function UnixConn:SetWriteBuffer(bytes) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing c does not affect f, and closing f does not affect c.
---
--- The returned os.File's file descriptor is different from the connection's.
--- Attempting to change properties of the original using this duplicate
--- may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not usable
--- on other processes.
---@return os.File|nil f
---@return any err
function UnixConn:File() end

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---@return syscall.RawConn|nil
---@return any
function UnixConn:SyscallConn() end

--- CloseRead shuts down the reading side of the Unix domain connection.
--- Most callers should just use [UnixConn.Close].
---@return any
function UnixConn:CloseRead() end

--- CloseWrite shuts down the writing side of the Unix domain connection.
--- Most callers should just use [UnixConn.Close].
---@return any
function UnixConn:CloseWrite() end

--- ReadFromUnix acts like [UnixConn.ReadFrom] but returns a [UnixAddr].
---@param b integer[]
---@return integer
---@return net.UnixAddr|nil
---@return any
function UnixConn:ReadFromUnix(b) end

--- ReadFrom implements the [PacketConn].ReadFrom method.
---@param b integer[]
---@return integer
---@return net.Addr|nil
---@return any
function UnixConn:ReadFrom(b) end

--- ReadMsgUnix reads a message from c, copying the payload into b and
--- the associated out-of-band data into oob. It returns the number of
--- bytes copied into b, the number of bytes copied into oob, the flags
--- that were set on the message and the source address of the message.
---
--- Note that if len(b) == 0 and len(oob) > 0, this function will still
--- read (and discard) 1 byte from the connection.
---@param b integer[]
---@param oob integer[]
---@return integer n
---@return integer oobn
---@return integer flags
---@return net.UnixAddr|nil addr
---@return any err
function UnixConn:ReadMsgUnix(b, oob) end

--- WriteToUnix acts like [UnixConn.WriteTo] but takes a [UnixAddr].
---@param b integer[]
---@param addr net.UnixAddr
---@return integer
---@return any
function UnixConn:WriteToUnix(b, addr) end

--- WriteTo implements the [PacketConn].WriteTo method.
---@param b integer[]
---@param addr net.Addr
---@return integer
---@return any
function UnixConn:WriteTo(b, addr) end

--- WriteMsgUnix writes a message to addr via c, copying the payload
--- from b and the associated out-of-band data from oob. It returns the
--- number of payload and out-of-band bytes written.
---
--- Note that if len(b) == 0 and len(oob) > 0, this function will still
--- write 1 byte to the connection.
---@param b integer[]
---@param oob integer[]
---@param addr net.UnixAddr
---@return integer n
---@return integer oobn
---@return any err
function UnixConn:WriteMsgUnix(b, oob, addr) end

--- DialUnix acts like [Dial] for Unix networks.
---
--- The network must be a Unix network name; see func [Dial] for details.
---
--- If laddr is non-nil, it is used as the local address for the
--- connection.
---@param network string
---@param laddr net.UnixAddr|nil
---@param raddr net.UnixAddr
---@return net.UnixConn|nil
---@return any
function net.DialUnix(network, laddr, raddr) end

--- UnixListener is a Unix domain socket listener. Clients should
--- typically use variables of type [Listener] instead of assuming Unix
--- domain sockets.
---@class net.UnixListener

--- SyscallConn returns a raw network connection.
--- This implements the [syscall.Conn] interface.
---
--- The returned [syscall.RawConn] only supports calling Control. Read and
--- Write return an error.
---@return syscall.RawConn|nil
---@return any
function UnixListener:SyscallConn() end

--- AcceptUnix accepts the next incoming call and returns the new
--- connection.
---@return net.UnixConn|nil
---@return any
function UnixListener:AcceptUnix() end

--- Accept implements the Accept method in the [Listener] interface.
--- Returned connections will be of type [*UnixConn].
---@return net.Conn|nil
---@return any
function UnixListener:Accept() end

--- Close stops listening on the Unix address. Already accepted
--- connections are not closed.
---@return any
function UnixListener:Close() end

--- Addr returns the listener's network address.
--- The [Addr] returned is shared by all invocations of Addr, so
--- do not modify it.
---@return net.Addr
function UnixListener:Addr() end

--- SetDeadline sets the deadline associated with the listener.
--- A zero time value disables the deadline.
---@param t time.Time
---@return any
function UnixListener:SetDeadline(t) end

--- File returns a copy of the underlying [os.File].
--- It is the caller's responsibility to close f when finished.
--- Closing l does not affect f, and closing f does not affect l.
---
--- The returned [os.File]'s file descriptor is different from the
--- connection's. Attempting to change properties of the original
--- using this duplicate may or may not have the desired effect.
---
--- On Windows, the returned os.File's file descriptor is not
--- usable on other processes.
---@return os.File|nil f
---@return any err
function UnixListener:File() end

--- ListenUnix acts like [Listen] for Unix networks.
---
--- The network must be "unix" or "unixpacket".
---@param network string
---@param laddr net.UnixAddr
---@return net.UnixListener|nil
---@return any
function net.ListenUnix(network, laddr) end

--- ListenUnixgram acts like [ListenPacket] for Unix networks.
---
--- The network must be "unixgram".
---@param network string
---@param laddr net.UnixAddr
---@return net.UnixConn|nil
---@return any
function net.ListenUnixgram(network, laddr) end

--- SetUnlinkOnClose sets whether the underlying socket file should be removed
--- from the file system when the listener is closed.
---
--- The default behavior is to unlink the socket file only when package net created it.
--- That is, when the listener and the underlying socket file were created by a call to
--- Listen or ListenUnix, then by default closing the listener will remove the socket file.
--- but if the listener was created by a call to FileListener to use an already existing
--- socket file, then by default closing the listener will not remove the socket file.
---@param unlink boolean
function UnixListener:SetUnlinkOnClose(unlink) end
