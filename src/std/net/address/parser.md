# Address parsing

## Overview

The parsers distinguish numeric addresses, host names and local paths.
Parsing recognizes the notation without requiring a network lookup.

Parsing an endpoint tells you how the user spelled the destination. A name
such as `localhost` can remain a name until the caller asks the
[resolver](resolver.md) for a concrete address.

```scheme
(import :std/net/address/parser)
```

### Migration notes

As of v0.19, `dns-host-rx`, `ip4-address-rx`, `ip6-group-rx` and
`ip6-compression-rx` are compiled [rx patterns](../../text/rx.md).
Replace `pregexp-match` with `rx-match?` for a predicate or `rx-search`
for captures. `rx-match` reports byte offsets, even for string input.

```scheme
(import :std/text/rx)
(rx-match? dns-host-rx "example.org")   ; => #t
(rx-search ip4-address-rx "127.0.0.1")  ; => ("127.0.0.1" "127" "0" "0" "1")
```

The IPv4 pattern checks the shape of the four decimal fields.
Use `string->ip4-address` to check the numeric range of each octet.

## Exports

| Binding | Purpose |
| --- | --- |
| [`AddressParsers`](#addressparsers) | Maps address syntax names to procedures that parse a string into an `Address`. |
| [`dns-host-rx`](#dns-host-rx) | Recognize a DNS host name during address parsing. |
| [`ip4-address-rx`](#ip4-address-rx) | Recognize an IPv4 address during address parsing. |
| [`ip6-compression-rx`](#ip6-compression-rx) | Recognize the compressed part of an IPv6 address during address parsing. |
| [`ip6-group-rx`](#ip6-group-rx) | Recognize one group of an IPv6 address during address parsing. |
| [`domain-table`](#domain-table) | Character classification table for domain names. |
| [`inet-aton`](#inet-aton) | Read an IPv4 address in any of the forms that BSD's `inet_aton` accepts. |
| [`parse-ip4-address`](#parse-ip4-address) | Parse a dotted decimal IPv4 literal into a four-byte vector. |
| [`parse-ip6-address`](#parse-ip6-address) | Expand an IPv6 literal into sixteen address bytes, rejecting malformed forms. |
| [`string->address`](#string-address) | Parse a canonical address. |
| [`string->dns-address`](#string-dns-address) | Separate a DNS name from its port and build a `DNSAddress` without resolving the host. |
| [`string->inet4-address`](#string-inet4-address) | Parse an IPv4 address and port into an Internet endpoint. |
| [`string->inet6-address`](#string-inet6-address) | Parse an IPv6 endpoint, separating the host from its final port component. |
| [`string->ip4-address`](#string-ip4-address) | Parse a numeric IPv4 literal and wrap the four octets in an `IP4Address`. |
| [`string->ip6-address`](#string-ip6-address) | Parse a numeric IPv6 literal and wrap the sixteen octets in an `IP6Address`. |

See also [Network addresses](../address.md).

## Reference

### Types and templates

#### AddressParsers

```scheme def
(definstance AddressParsers (Table :string (Fn (:string) Address)))
```

Maps address syntax names to procedures that parse a string into an `Address`.

### Constants

#### dns-host-rx

```scheme def
dns-host-rx
```

Recognize a DNS host name during address parsing.

#### ip4-address-rx

```scheme def
ip4-address-rx
```

Recognize an IPv4 address during address parsing.

#### ip6-compression-rx

```scheme def
(def ip6-compression-rx (compile-rx "::"))
```

Recognize the compressed part of an IPv6 address during address parsing.

#### ip6-group-rx

```scheme def
(def ip6-group-rx (compile-rx "^[0-9a-fA-F]{1,4}$"))
```

Recognize one group of an IPv6 address during address parsing.

#### domain-table

```scheme def
domain-table
```

Character classification table for domain names.

### Procedures

#### inet-aton

```scheme def
(def (inet-aton (str : :string))
  => :u8vector)
```

Read an IPv4 address the way BSD's `inet_aton` does and return its four bytes. There are 1 to 4 parts between the dots. Each is decimal, octal after a leading `0`, or hexadecimal after `0x` or `0X`. The last part fills the bytes that the others leave: `a.b.c.d`, `a.b` and a 16-bit number, `a` and a 24-bit number, or one 32-bit number. Unlike `inet_aton`, text after the address is an error rather than ignored. A bad string raises a bad-argument error.

```scheme
> (import :std/net/address/parser)
> (inet-aton "127.1")
#u8(127 0 0 1)
> (inet-aton "0x7f000001")
#u8(127 0 0 1)
> (inet-aton "010.1.1.1")
#u8(8 1 1 1)
```

[`string->ip4-address`](#string-ip4-address) reads only four decimal octets, so `010.1.1.1` is 10.1.1.1 there. Use `inet-aton` for addresses written for the C library.

#### parse-ip4-address

```scheme def
(def (parse-ip4-address (str : :string))
  => :u8vector)
```

Parse a dotted decimal IPv4 literal into a four-byte vector.

#### parse-ip6-address

```scheme def
(def (parse-ip6-address (str : :string))
  => :u8vector)
```

Expand an IPv6 literal into sixteen address bytes, rejecting malformed forms.

#### string->address

```scheme def
(def (string->address (addr : :string))
  => Address)
```

See [`string->address`](../address.md#string-address) in the Network addresses reference.

#### string->dns-address

```scheme def
(def (string->dns-address (addr : :string))
  => DNSAddress)
```

Separate a DNS name from its port and build a `DNSAddress` without resolving the
host.

#### string->inet4-address

```scheme def
(def (string->inet4-address (addr : :string))
  => InetAddress)
```

Parse an IPv4 address and port into an Internet endpoint.

#### string->inet6-address

```scheme def
(def (string->inet6-address (addr : :string))
  => InetAddress)
```

Parse an IPv6 endpoint, separating the host from its final port component.

#### string->ip4-address

```scheme def
(def (string->ip4-address (addr : :string))
  => IP4Address)
```

Parse a numeric IPv4 literal and wrap the four octets in an `IP4Address`.

#### string->ip6-address

```scheme def
(def (string->ip6-address (addr : :string))
  => IP6Address)
```

Parse a numeric IPv6 literal and wrap the sixteen octets in an `IP6Address`.
