# Resolving addresses

Resolution connects a host name or a service name to concrete endpoints.
Choose a resolver appropriate to the kind of address the next operation
accepts.

A hostname can designate several endpoints. Keep the name when recording a
configuration choice and the selected numeric address when recording which
machine a connection actually reached.

```scheme
(import :std/net/address/resolver)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`EndpointAddressResolver`](#endpointaddressresolver) | Resolves an address to a concrete endpoint suitable for a socket operation. |
| [`HostAddressResolver`](#hostaddressresolver) | Resolves an address to a host string. |
| [`ResolverError`](#resolvererror) | Report a lookup failure. |
| [`raise-resolver-error`](#raise-resolver-error) | Signal a resolution failure with the operation and details of the address lookup. |
| [`lookup-host`](#lookup-host) | Look up the host's network addresses and report lookup failures as resolver errors. |
| [`resolve->endpoint`](#resolve-endpoint) | Obtain a concrete endpoint. |
| [`resolve->host`](#resolve-host) | Extract the host string. |
| [`u8vector->ip-address`](#u8vector-ip-address) | Select IPv4 or IPv6 from the length of the address bytes and construct the corresponding address. |

See also [Network addresses](../address.md).

## Reference

### Types and templates

#### EndpointAddressResolver

```scheme def
(interface EndpointAddressResolver
  (resolve) =>  EndpointAddress)
```

Resolves an address to a concrete endpoint suitable for a socket operation.

#### HostAddressResolver

```scheme def
(interface HostAddressResolver
  (resolve) =>  :string)
```

Resolves an address to a host string.

#### ResolverError

```scheme def
(deferror-class (ResolverError IOError) ())
```

See [`ResolverError`](../address.md#resolvererror) in the Network addresses reference.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `DNSAddress` | [`EndpointAddressResolver`](#endpointaddressresolver), [`HostAddressResolver`](#hostaddressresolver) |
| `InetAddress` | [`EndpointAddressResolver`](#endpointaddressresolver), [`HostAddressResolver`](#hostaddressresolver) |
| `UnixAddress` | [`EndpointAddressResolver`](#endpointaddressresolver) |

### Macros

#### raise-resolver-error

```scheme def
(raise-resolver-error where message irritants ...)
```

Signal a resolution failure with the operation and details of the address lookup.

### Procedures

#### lookup-host

```scheme def
(lookup-host host)
```

Look up the host's network addresses and report lookup failures as resolver
errors.

#### resolve->endpoint

```scheme def
(def (resolve->endpoint addr) => EndpointAddress)
```

Calls the `resolve` method of the
[`EndpointAddressResolver`](#endpointaddressresolver) view of `addr`. An
`InetAddress` or `UnixAddress` is returned unchanged. For a `DNSAddress`, the
first call looks up the host with [`lookup-host`](#lookup-host), which blocks
the calling thread. It stores the resulting `InetAddress` endpoints, with the
DNS address's port, on the `DNSAddress` object. Each call then returns a
random entry from that list, so repeated calls can return different
endpoints. A failed lookup, or one with no addresses, raises a
[`ResolverError`](#resolvererror) and leaves nothing cached.

```scheme
> (import :std/net/address)
> (def a (string->address "inet4:127.0.0.1:8080"))
> (eq? a (resolve->endpoint a))
#t
> (address->string (resolve->endpoint (string->address "dns:localhost:8080")))
"inet4:127.0.0.1:8080"
```

See also [Network addresses](../address.md#resolve-endpoint).

#### resolve->host

```scheme def
(def (resolve->host addr) => :string)
```

Calls the `resolve` method of the [`HostAddressResolver`](#hostaddressresolver)
view of `addr`. For a `DNSAddress` it returns the hostname without looking it
up. For an `InetAddress` it returns the numeric IP text, without the port. A
`UnixAddress` has no host, so it raises a cast error for the missing method.

```scheme
> (resolve->host (string->address "inet4:127.0.0.1:8080"))
"127.0.0.1"
> (resolve->host (string->address "dns:localhost:8080"))
"localhost"
```

See also [Network addresses](../address.md#resolve-host).

#### u8vector->ip-address

```scheme def
(def (u8vector->ip-address (ip : :u8vector))
  => IPAddress)
```

Select IPv4 or IPv6 from the length of the address bytes and construct the
corresponding address.
