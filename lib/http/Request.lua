---@meta

--- A Request represents an HTTP request received by a server
--- or to be sent by a client.
---
--- The field semantics differ slightly between client and server
--- usage. In addition to the notes on the fields below, see the
--- documentation for [Request.Write] and [RoundTripper].
---@class Request
---@field Method string Method specifies the HTTP method (GET, POST, PUT, etc.). For client requests, an empty string means GET.
---@field URL URL URL specifies either the URI being requested (for server requests) or the URL to access (for client requests). For server requests, the URL is parsed from the URI supplied on the Request-Line as stored in RequestURI. For most requests, fields other than Path and RawQuery will be empty. (See RFC 7230, Section 5.3) For client requests, the URL's Host specifies the server to connect to, while the Request's Host field optionally specifies the Host header value to send in the HTTP request.
---@field Proto string The protocol version for incoming server requests. For client requests, these fields are ignored. The HTTP client code always uses either HTTP/1.1 or HTTP/2. See the docs on Transport for details.
---@field ProtoMajor integer 1
---@field ProtoMinor integer 0
---@field Header Header Header contains the request header fields either received by the server or to be sent by the client. If a server received a request with header lines, Host: example.com accept-encoding: gzip, deflate Accept-Language: en-us fOO: Bar foo: two then Header = map[string][]string{ "Accept-Encoding": {"gzip, deflate"}, "Accept-Language": {"en-us"}, "Foo": {"Bar", "two"}, } For incoming requests, the Host header is promoted to the Request.Host field and removed from the Header map. HTTP defines that header names are case-insensitive. The request parser implements this by using CanonicalHeaderKey, making the first character and any characters following a hyphen uppercase and the rest lowercase. For client requests, certain headers such as Content-Length and Connection are automatically written when needed and values in Header may be ignored. See the documentation for the Request.Write method.
---@field Body ReadCloser Body is the request's body. For client requests, a nil body means the request has no body, such as a GET request. The HTTP Client's Transport is responsible for calling the Close method. For server requests, the Request Body is always non-nil but will return EOF immediately when no body is present. The Server will close the request body. The ServeHTTP Handler does not need to. Body must allow Read to be called concurrently with Close. In particular, calling Close should unblock a Read waiting for input.
---@field GetBody fun():(ReadCloser, any) GetBody defines an optional func to return a new copy of Body. It is used for client requests when a redirect requires reading the body more than once. Use of GetBody still requires setting Body. For server requests, it is unused.
---@field ContentLength integer ContentLength records the length of the associated content. The value -1 indicates that the length is unknown. Values >= 0 indicate that the given number of bytes may be read from Body. For client requests, a value of 0 with a non-nil Body is also treated as unknown.
---@field TransferEncoding string[] TransferEncoding lists the transfer encodings from outermost to innermost. An empty list denotes the "identity" encoding. TransferEncoding can usually be ignored; chunked encoding is automatically added and removed as necessary when sending and receiving requests.
---@field Close boolean Close indicates whether to close the connection after replying to this request (for servers) or after sending this request and reading its response (for clients). For server requests, the HTTP server handles this automatically and this field is not needed by Handlers. For client requests, setting this field prevents re-use of TCP connections between requests to the same hosts, as if Transport.DisableKeepAlives were set.
---@field Host string For server requests, Host specifies the host on which the URL is sought. For HTTP/1 (per RFC 7230, section 5.4), this is either the value of the "Host" header or the host name given in the URL itself. For HTTP/2, it is the value of the ":authority" pseudo-header field. It may be of the form "host:port". For international domain names, Host may be in Punycode or Unicode form. Use golang.org/x/net/idna to convert it to either format if needed. To prevent DNS rebinding attacks, server Handlers should validate that the Host header has a value for which the Handler considers itself authoritative. The included ServeMux supports patterns registered to particular host names and thus protects its registered Handlers. For client requests, Host optionally overrides the Host header to send. If empty, the Request.Write method uses the value of URL.Host. Host may contain an international domain name.
---@field Form Values Form contains the parsed form data, including both the URL field's query parameters and the PATCH, POST, or PUT form data. This field is only available after ParseForm is called. The HTTP client ignores Form and uses Body instead.
---@field PostForm Values PostForm contains the parsed form data from PATCH, POST or PUT body parameters. This field is only available after ParseForm is called. The HTTP client ignores PostForm and uses Body instead.
---@field MultipartForm Form MultipartForm is the parsed multipart form, including file uploads. This field is only available after ParseMultipartForm is called. The HTTP client ignores MultipartForm and uses Body instead.
---@field Trailer Header Trailer specifies additional headers that are sent after the request body. For server requests, the Trailer map initially contains only the trailer keys, with nil values. (The client declares which trailers it will later send.) While the handler is reading from Body, it must not reference Trailer. After reading from Body returns EOF, Trailer can be read again and will contain non-nil values, if they were sent by the client. For client requests, Trailer must be initialized to a map containing the trailer keys to later send. The values may be nil or their final values. The ContentLength must be 0 or -1, to send a chunked request. After the HTTP request is sent the map values can be updated while the request body is read. Once the body returns EOF, the caller must not mutate Trailer. Writing a request whose Trailer contains a key with invalid bytes (such as CR or LF), or such a value present when Write begins, returns an error. Few HTTP clients, servers, or proxies support HTTP trailers.
---@field RemoteAddr string RemoteAddr allows HTTP servers and other software to record the network address that sent the request, usually for logging. This field is not filled in by ReadRequest and has no defined format. The HTTP server in this package sets RemoteAddr to an "IP:port" address before invoking a handler. This field is ignored by the HTTP client.
---@field RequestURI string RequestURI is the unmodified request-target of the Request-Line (RFC 7230, Section 3.1.1) as sent by the client to a server. Usually the URL field should be used instead. It is an error to set this field in an HTTP client request.
---@field TLS ConnectionState TLS allows HTTP servers and other software to record information about the TLS connection on which the request was received. This field is not filled in by ReadRequest. The HTTP server in this package sets the field for TLS-enabled connections before invoking a handler; otherwise it leaves the field nil. This field is ignored by the HTTP client.
---@field Cancel any Cancel is an optional channel whose closure indicates that the client request should be regarded as canceled. Not all implementations of RoundTripper may support Cancel. For server requests, this field is not applicable. Deprecated: Set the Request's context with NewRequestWithContext instead. If a Request's Cancel field and context are both set, it is undefined whether Cancel is respected.
---@field Response Response Response is the redirect response which caused this request to be created. This field is only populated during client redirects.
---@field Pattern string Pattern is the [ServeMux] pattern that matched the request. It is empty if the request was not matched against a pattern.
local Request = {}

---@param c Cookie
function Request:AddCookie(c) end

---@return string username
---@return string password
---@return boolean ok
function Request:BasicAuth() end

---@param ctx Context
---@return Request
function Request:Clone(ctx) end

---@return Context
function Request:Context() end

---@param name string
---@return Cookie
---@return any
function Request:Cookie(name) end

---@return Cookie[]
function Request:Cookies() end

---@param name string
---@return Cookie[]
function Request:CookiesNamed(name) end

---@param key string
---@return File
---@return FileHeader
---@return any
function Request:FormFile(key) end

---@param key string
---@return string
function Request:FormValue(key) end

---@return Reader
---@return any
function Request:MultipartReader() end

---@return any
function Request:ParseForm() end

---@param maxMemory integer
---@return any
function Request:ParseMultipartForm(maxMemory) end

---@param name string
---@return string
function Request:PathValue(name) end

---@param key string
---@return string
function Request:PostFormValue(key) end

---@param major integer
---@param minor integer
---@return boolean
function Request:ProtoAtLeast(major, minor) end

---@return string
function Request:Referer() end

---@param username string
---@param password string
function Request:SetBasicAuth(username, password) end

---@param name string
---@param value string
function Request:SetPathValue(name, value) end

---@return string
function Request:UserAgent() end

---@param ctx Context
---@return Request
function Request:WithContext(ctx) end

---@param w Writer
---@return any
function Request:Write(w) end

---@param w Writer
---@return any
function Request:WriteProxy(w) end
