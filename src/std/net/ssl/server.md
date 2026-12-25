# TLS listeners

The server side accepts connections and performs the TLS handshake before
exposing the resulting stream. Listener lifetime is independent of each
connection.

For a dedicated TLS service, start with `ssl-listen`. A protocol that
exchanges commands in clear text before negotiating TLS can upgrade an
accepted socket with `ssl-server-upgrade`.

```scheme
(import :std/net/ssl/server)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ssl-listen`](#ssl-listen) | Listen for TLS connections. |
| [`ssl-server-handshake`](#ssl-server-handshake) | Drive the server side of the TLS handshake for an accepted socket. |
| [`ssl-server-upgrade`](#ssl-server-upgrade) | Upgrade an accepted connection. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `ssl-server-socket` | [`ServerSocket`](../../io/interface/socket.md#serversocket) |

### Procedures

#### ssl-listen

```scheme def
(def (ssl-listen (addr :  InetAddress)
                 (ctx  :~ SSL_CTX? :- :foreign)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

See [`ssl-listen`](../ssl.md#ssl-listen) in the SSL/TLS Sockets reference.

#### ssl-server-handshake

```scheme def
(def (ssl-server-handshake (sock : ssl-socket)))
```

Drive the server side of the TLS handshake for an accepted socket.

#### ssl-server-upgrade

```scheme def
(def (ssl-server-upgrade (clisock : StreamSocket)
                         ctx
                         timeout: (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

See [`ssl-server-upgrade`](../ssl.md#ssl-server-upgrade) in the SSL/TLS Sockets reference.
