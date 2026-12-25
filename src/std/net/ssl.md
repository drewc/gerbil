# SSL/TLS Sockets

Open a TLS connection, listen for clients or upgrade an existing stream
socket. A context selects the credentials and trust settings. Use
[mutual TLS](#make-mutual-tls-context) when both peers must present
certificates.

Some protocols begin with TLS as soon as the connection opens. Others exchange
a greeting and negotiate an upgrade. Choose the constructor according to which
bytes the peer expects first.

```scheme
(import :std/net/ssl)
```

### Several names on one listener

One TLS listener can serve several sites, each with its certificate: make a
context for each, and add each one to the listener's context under the names
it is for. A client's handshake names the site it wants (SNI), and gets
that site's certificate.

```scheme nocheck
(import :std/net/address :std/net/ssl)

(def (sites-context default-cert default-key others)
  ;; others: a list of (cert-path . key-path)
  (let (ctx (make-server-ssl-context default-cert default-key))
    (for-each (lambda (site)
                (let (named (make-server-ssl-context (car site) (cdr site)))
                  (for-each (cut ssl-context-add-server-name! ctx <> named)
                            (ssl-context-certificate-names named))))
              others)
    ctx))

(ssl-listen (string->address "inet4:0.0.0.0:443")
            (sites-context "default.pem" "default.key"
                           [["blog.pem" . "blog.key"] ["shop.pem" . "shop.key"]]))
```

### A certificate for any name

For development and internal networks, [`:std/net/ssl/authority`](ssl/authority.md)
makes a certificate authority of your own, and a server context that issues a
certificate for each name as a client asks for it.

## Migration notes

Use [make-mutual-tls-context](#make-mutual-tls-context) for mutual TLS.
The v0.18 name `make-actor-tls-context` remains an alias.

## Exports

| Binding | Purpose |
| --- | --- |
| [`SSLSocket`](#sslsocket) | Use TLS over a stream socket. |
| [`TLS`](#tls) | Inspect the TLS session. |
| [`default-client-ssl-context`](#default-client-ssl-context) | Obtain the default client context. |
| [`insecure-client-ssl-context`](#insecure-client-ssl-context) | Create a client context without peer verification. |
| [`make-client-ssl-context`](#make-client-ssl-context) | Configure client TLS. |
| [`make-mutual-tls-context`](#make-mutual-tls-context) | Require certificates from both peers. |
| [`make-server-ssl-context`](#make-server-ssl-context) | Configure server TLS. |
| [`ssl-client-upgrade`](#ssl-client-upgrade) | Upgrade a connected client. |
| [`ssl-connect`](#ssl-connect) | Connect a TLS client. |
| [`ssl-context-add-server-name!`](#ssl-context-add-server-name) | Answer a server name with another context. |
| [`ssl-context-certificate-names`](#ssl-context-certificate-names) | The names a context's certificate is for. |
| [`ssl-error?`](#ssl-error) | Recognize a TLS error. |
| [`ssl-listen`](#ssl-listen) | Listen for TLS connections. |
| [`ssl-server-upgrade`](#ssl-server-upgrade) | Upgrade an accepted connection. |

## Reference

### Types and templates

#### SSLSocket

```scheme def
(interface (SSLSocket StreamSocket TLS))
```

Combines stream socket operations with access to the peer certificate over a TLS
connection.

#### TLS

```scheme def
(interface TLS
  (peer-certificate))
```

Provides access to the certificate presented by the remote peer.

### Implemented interfaces

A connected `SSLSocket` exposes the [stream socket](../io.md#stream-sockets) operations
and the `TLS` peer certificate. A TLS listener implements `ServerSocket`.

### Procedures

#### default-client-ssl-context

```scheme def
(def (default-client-ssl-context))
```

Returns the default SSL client context, which uses the system's PKI certificates.

This context is appropriate for making http requests.

#### insecure-client-ssl-context

```scheme def
(def (insecure-client-ssl-context))
```

Returns a client SSL context that performs no validation.

This context is suitable for debugging and connecting to legacy
systems with broken SSL and systems with expired or self-signed
certificates.

#### make-client-ssl-context

```scheme def
(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION)))
```

Creates a client SSL context for some minimum supported TLS version.

#### make-mutual-tls-context

```scheme def
(make-mutual-tls-context caroot ca-file ca-path cert-chain-path key-path)
```

Create a context for either end of a mutual TLS connection. Both peers
must present a trusted certificate. The minimum protocol version is TLS 1.2.

Supply the root certificate in `caroot`, the CA bundle in `ca-file` and
the CA directory in `ca-path` (or `#f` for no directory). The last two
paths name the local certificate chain and its private key in PEM format.

#### make-server-ssl-context

```scheme def
(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION)))
```

Creates a server SSL context:
- `cert-path` is the path to the PEM encoded certificate, followed in the
  same file by the intermediate certificates that lead to a root, as a
  certificate authority issues them (`fullchain.pem` from Let's Encrypt).
  The whole chain is sent in the handshake: a client that trusts only the
  root needs the intermediates.
- `key-path` is the path to the PEM encoded private key.

To answer several server names with their own certificates, see
[several names on one listener](#several-names-on-one-listener).

It raises an `IOError` when either file is missing, or when OpenSSL cannot
load them, such as a file that isn't PEM or a key that isn't the
certificate's; OpenSSL's reasons are printed to the standard error.

Contexts created with this procedure are suitable for servers, for
example the [embedded HTTP server](http/server.md).

#### ssl-client-upgrade

```scheme def
(def (ssl-client-upgrade (ssock : StreamSocket)
                         timeout: (timeo : IOTimeout := default-connect-timeout)
                         context: (ctx   :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                         host:    (host  : :string))
  => StreamSocket)
```

Upgrades a client-side `StreamSocket`
(see the [Standard IO Interfaces](../io.md)
for details of this interface) to use SSL;
this is the programmatic equivalent of `STARTTLS`.

#### ssl-connect

```scheme def
(def (ssl-connect (addr : Address)
                  timeout: (timeo   : IOTimeout := default-connect-timeout)
                  context: (context :~ SSL_CTX? :- :foreign := (default-client-ssl-context))
                  host:    (host    : :string := (resolve->host addr)))
  => StreamSocket)
```

Connects to `address` using `context` for the SSL context.

The optional `host` parameter can be used to specify the expected
hostname for verification; useful if the address is an IP address.  If
it is not supplied, it defaults to he car of the address.

#### ssl-context-add-server-name!

```scheme def
(def (ssl-context-add-server-name! (ctx :~ SSL_CTX?) name (named :~ SSL_CTX?)))
```

A handshake on the server context `ctx` whose client asks for the server
name `name` (SNI) goes on with the certificate, chain and key of the context
`named` instead. `name` is exact, such as `"www.example.com"`, matched
without regard to case, or a wildcard for one label more: `"*.example.com"`
matches `a.example.com`, but neither `example.com` nor `a.b.example.com`. An
exact name wins over a wildcard; a handshake that asks for a name not
listed, or for none, keeps `ctx` and its certificate.

A name selects a certificate only: the connection keeps the listener's
policy, the protocol versions and the verification of clients of `ctx`, as
OpenSSL does not take them from the new context. So `named` must have the
same verify mode and the same minimum and maximum protocol versions as
`ctx`, and one that differs is refused: contexts made alike, such as by
[`make-server-ssl-context`](#make-server-ssl-context) with the same minimum
version, always agree. When OpenSSL fails to switch a connection to `named`,
the handshake ends with an `internal_error` alert rather than going on with
the default certificate.

The names are kept in C on `ctx`, so a handshake never calls back into
Scheme, and `ctx` holds a reference to each `named` context until it is
freed itself. Add every name before the context serves connections, as
OpenSSL's threading rules ask: the table is not locked against handshakes
in progress. Raises an error when `named` is `ctx` itself, when its policy
differs from `ctx`'s, when memory runs out, and always in JavaScript, where
server names are not supported.

#### ssl-context-certificate-names

```scheme def
(def (ssl-context-certificate-names (ctx :~ SSL_CTX?)))
```

The DNS names the certificate of `ctx` is for: all of its
`subjectAltName` DNS entries, in their order, or its common name when it has
none, as a list of strings; `[]` for a context without a certificate. A
certificate may carry thousands of names, and every one is returned; a name
that cannot be read (one holding a NUL byte) raises an error rather than
being left out. Use it to add a context under each of
its own names. `ctx` must be a context: anything else, such as `#f`,
raises a `ContractViolation`. Raises an error in JavaScript.

#### ssl-error?

```scheme def
(def ssl-error? SSLError?)
```

Recognize an error raised by the TLS implementation.

#### ssl-listen

```scheme def
(def (ssl-listen (addr :  InetAddress)
                 (ctx  :~ SSL_CTX? :- :foreign)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

Listens for incoming TLS connections in `addr`

#### ssl-server-upgrade

```scheme def
(def (ssl-server-upgrade (clisock : StreamSocket)
                         ctx
                         timeout: (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

Upgrades a server-side `StreamSocket` (see the [Standard IO
Interfaces](../io.md) for details of this interface) to
use SSL; this is the programmatic equivalent of responding of `STARTTLS`.

The upgrade owns `clisock`: if it fails, for whatever reason, `clisock` is
closed before the error is raised, whether the handshake failed or a step
before it, such as a `ctx` that isn't a context (a `ContractViolation`).
