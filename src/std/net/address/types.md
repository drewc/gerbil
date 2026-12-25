# Network address types

The address hierarchy distinguishes names from numeric addresses and
transport endpoints. A local socket path and an Internet endpoint can both
be passed to operations on the common Address type.

A configuration record may carry a name for later resolution. A connected
socket can report the concrete endpoint it reached. Keeping those values
distinct lets diagnostics show both when a host has several addresses.

```scheme
(import :std/net/address/types)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Address`](#address) | Inspect the address domain. |
| [`DNSAddress`](#dnsaddress) | Name a host and port. |
| [`EndpointAddress`](#endpointaddress) | Recognize a resolved endpoint. |
| [`InetAddress`](#inetaddress) | Pair an IP address with a port. |
| [`IP4Address`](#ip4address) | Represent an IP address. |
| [`IP6Address`](#ip6address) | Represent an IP address. |
| [`IPAddress`](#ipaddress) | Represent an IP address. |
| [`NullAddress`](#nulladdress-binding) | Recognize a null address. |
| [`UnixAddress`](#unixaddress) | Name a Unix domain socket. |
| [`!NullAddress`](#nulladdress) | The null address value. |
| [`inaddr-any4`](#inaddr-any4) | Bind on all local interfaces. |
| [`inaddr-any6`](#inaddr-any6) | Bind on all local interfaces. |
| [`localhost4`](#localhost4) | Select the local loopback host. |
| [`localhost6`](#localhost6) | Select the local loopback host. |
| [`inet-port?`](#inet-port) | Accept a fixnum from 0 through 65535, including port zero. |
| [`ip4-u8vector?`](#ip4-u8vector) | Check for a byte vector containing exactly four octets. |
| [`ip6-u8vector?`](#ip6-u8vector) | Check for a byte vector containing exactly sixteen octets. |
| [`unix-path?`](#unix-path) | Check that the path is a string whose UTF-8 encoding fits in 108 bytes. |

See also [Network addresses](../address.md).

## Reference

### Types and templates

#### Address

```scheme def
(defstruct Address ((domain :- :symbol))
  transparent: #t
  acyclic: #t)
```

See [`Address`](../address.md#address) in the Network addresses reference.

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

See [`DNSAddress`](../address.md#dnsaddress) in the Network addresses reference.

#### EndpointAddress

```scheme def
(defstruct (EndpointAddress Address) ()
  transparent: #t
  acyclic: #t)
```

See [`EndpointAddress`](../address.md#endpointaddress) in the Network addresses reference.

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

See [`InetAddress`](../address.md#inetaddress) in the Network addresses reference.

#### IP4Address

```scheme def
(defstruct (IP4Address IPAddress) ()
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

See [`IP4Address`](../address.md#ipaddress) in the Network addresses reference.

#### IP6Address

```scheme def
(defstruct (IP6Address IPAddress) ()
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

See [`IP6Address`](../address.md#ipaddress) in the Network addresses reference.

#### IPAddress

```scheme def
(defstruct (IPAddress Address)
  ((bytes  :- :u8vector))
  transparent: #t
  acyclic: #t)
```

See [`IPAddress`](../address.md#ipaddress) in the Network addresses reference.

#### NullAddress {#nulladdress-binding}

```scheme def
(defstruct (NullAddress Address) ()
  transparent: #t
  acyclic: #t
  final: #t)
```

See [`NullAddress`](../address.md#nulladdress) in the Network addresses reference.

#### UnixAddress

```scheme def
(defstruct (UnixAddress EndpointAddress)
  ((path :- :string))
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)
```

See [`UnixAddress`](../address.md#unixaddress) in the Network addresses reference.

### Constants

#### !NullAddress

```scheme def
(def !NullAddress
  (NullAddress 'NULL))
```

The null address value.

#### inaddr-any4

See [`inaddr-any4`](../address.md#inaddr-any4) in the Network addresses reference.

#### inaddr-any6

See [`inaddr-any6`](../address.md#inaddr-any4) in the Network addresses reference.

#### localhost4

See [`localhost4`](../address.md#localhost4) in the Network addresses reference.

#### localhost6

See [`localhost6`](../address.md#localhost4) in the Network addresses reference.

### Macros

#### inet-port?

```scheme def
(inet-port? o)
```

Accept a fixnum from 0 through 65535, including port zero.

#### ip4-u8vector?

```scheme def
(ip4-u8vector? o)
```

Check for a byte vector containing exactly four octets.

#### ip6-u8vector?

```scheme def
(ip6-u8vector? o)
```

Check for a byte vector containing exactly sixteen octets.

#### unix-path?

```scheme def
(unix-path? o)
```

Check that the path is a string whose UTF-8 encoding fits in 108 bytes.
