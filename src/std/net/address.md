# Network addresses

An address carries a domain and the data needed by that domain. Use an IP address for a host, an Internet or Unix address for an endpoint, and a DNS address to defer name resolution.

A command-line client can parse the user's endpoint once and pass the
resulting address to the transport. Keeping the host and service separate also
makes it easy to print an IPv6 endpoint unambiguously.

```scheme
(import :std/net/address)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Address`](#address) | Inspect the address domain. |
| [`DNSAddress`](#dnsaddress) | Name a host and port. |
| [`EndpointAddress`](#endpointaddress) | Recognize a resolved endpoint. |
| [`InetAddress`](#inetaddress) | Pair an IP address with a port. |
| [`IPAddress`](#ipaddress), [`IP4Address`](#ipaddress), [`IP6Address`](#ipaddress) | Represent an IP address. |
| [`NullAddress`](#nulladdress) | Recognize a null address. |
| [`ResolverError`](#resolvererror) | Report a lookup failure. |
| [`UnixAddress`](#unixaddress) | Name a Unix domain socket. |
| [`inaddr-any4`](#inaddr-any4), [`inaddr-any6`](#inaddr-any4) | Bind on all local interfaces. |
| [`localhost4`](#localhost4), [`localhost6`](#localhost4) | Select the local loopback host. |
| [`address->string`](#address-string) | Print the canonical form. |
| [`resolve->endpoint`](#resolve-endpoint) | Obtain a concrete endpoint. |
| [`resolve->host`](#resolve-host) | Extract the host string. |
| [`string->address`](#string-address) | Parse a canonical address. |

## Reference

### Types and templates

#### Address

```scheme def
(defstruct Address ((domain :- :symbol))
  transparent: #t
  acyclic: #t)
```

`Address-domain` returns a symbol such as `'inet4` or `'dns`. Use the concrete constructors below to supply the domain-specific fields.

#### DNSAddress

```scheme def
(defstruct (DNSAddress Address)
  ((host     :- :string)
   (port     :- :fixnum)
   (resolved :- (List InetAddress)))
  transparent: #t
  equal: (host port)
  acyclic: #t
  constructor: :init!
  final: #t)
```

`(DNSAddress host port)` keeps the hostname and port. Its list of resolved addresses starts empty. Constructing the value performs no DNS lookup. Filling the resolver cache leaves equality and hash table lookups unchanged.

#### EndpointAddress

```scheme def
(defstruct (EndpointAddress Address) ()
  transparent: #t
  acyclic: #t)
```

`EndpointAddress?` accepts `InetAddress` and `UnixAddress` instances. Pass a DNS address through `resolve->endpoint` before passing it to a procedure that requires an endpoint.

#### InetAddress

```scheme def
(defstruct (InetAddress EndpointAddress)
  ((net  :- IPAddress)
   (port :- :fixnum))
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

`(InetAddress net port)` accepts an `IPAddress` and a fixnum from 0 through 65535. Its domain follows the IP version. Use `InetAddress-net` and `InetAddress-port` to recover the components.

#### IPAddress

```scheme def
(defstruct (IP4Address IPAddress) ()
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
(defstruct (IP6Address IPAddress) ()
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
(defstruct (IPAddress Address)
  ((bytes  :- :u8vector))
  transparent: #t
  acyclic: #t)
```

`(IP4Address bytes)` takes four octets and `(IP6Address bytes)` takes sixteen. `IPAddress-bytes` returns the underlying u8vector. Treat shared address bytes as immutable.

#### NullAddress

```scheme def
(defstruct (NullAddress Address) ()
  transparent: #t
  acyclic: #t
  final: #t)
```

`NullAddress?` identifies the placeholder for a missing address.

#### ResolverError

```scheme def
(deferror-class (ResolverError IOError) ())
```

The resolver raises this subtype of `IOError` when lookup fails or returns no usable addresses.

#### UnixAddress

```scheme def
(defstruct (UnixAddress EndpointAddress)
  ((path :- :string))
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

`(UnixAddress path)` takes a string of at most 108 UTF-8 bytes. The operating system can impose a smaller limit.

### Implemented interfaces

The concrete IP, Internet, DNS and Unix address types implement [`Stringer`](../string/stringer.md#stringer). Its `to-string` method omits the domain prefix.

```scheme
(def endpoint (string->address "inet4:127.0.0.1:8080"))
(InetAddress-port endpoint)              ; => 8080
(resolve->host endpoint)                 ; => "127.0.0.1"
(address->string (InetAddress localhost4 8080)) ; => "inet4:127.0.0.1:8080"
```

### Constants

#### inaddr-any4

```scheme def
(def inaddr-any4
  (IP4Address #u8(0 0 0 0)))
(def inaddr-any6
  (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)))
```

The IPv4 and IPv6 wildcard host addresses. Supply the desired port separately to `InetAddress`.

#### localhost4

```scheme def
(def localhost4
  (IP4Address #u8(127 0 0 1)))
(def localhost6
  (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1)))
```

These are the IPv4 and IPv6 loopback addresses. For example, `(InetAddress localhost4 8080)` names port 8080 on the IPv4 loopback interface.

### Procedures

#### address->string

```scheme def
(def (address->string (addr : Address))
  => :string)
```

The result includes the domain and a colon. Use `to-string` when the consumer already knows the domain.

#### resolve->endpoint

```scheme def
(defcall-interface-method EndpointAddressResolver resolve
  (resolve->endpoint addr)
  :- EndpointAddress)
```

`(resolve->endpoint address)` returns an existing endpoint unchanged. On the first successful DNS lookup it caches the resulting Internet addresses on the DNS object. Each call chooses a random entry from that list.

#### resolve->host

```scheme def
(defcall-interface-method HostAddressResolver resolve
  (resolve->host addr)
  :- :string)
```

`(resolve->host address)` returns the original DNS hostname or the numeric IP text of an Internet endpoint, without a port.

#### string->address

```scheme def
(def (string->address (addr : :string))
  => Address)
```

The recognized prefixes are `ip4:`, `ip6:`, `inet4:`, `inet6:`, `dns:` and `unix:`. An absent or unknown prefix raises an argument error. See also [IP prefixes](netip.md).
