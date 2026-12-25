# Native TLS bindings

The adapter connects Gerbil's TLS sockets to libssl. A context holds settings
that can be shared across connections. Each connection has its own native
state for the handshake and subsequent I/O.

For applications opening a connection, start with the [client](client.md) or
[server](server.md) constructors.

```scheme
(import :std/net/ssl/libssl)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Native constants](#native-constants) | Identify TLS versions and requests for further I/O. |
| [`make-actor-tls-context`](#make-actor-tls-context) | Compatibility alias for mutual TLS. |
| [`make-client-ssl-context`](#make-client-ssl-context) | Configure client TLS. |
| [`make-client-ssl-context/v`](#make-client-ssl-contextv) | Create a client context with the specified minimum protocol version. |
| [`make-insecure-client-ssl-context`](#make-insecure-client-ssl-context) | Create a client context that skips peer certificate verification. |
| [`make-mutual-tls-context`](#make-mutual-tls-context) | Require certificates from both peers. |
| [`make-self-signed-tls-context`](#make-self-signed-tls-context) | Create a context with a self-signed certificate using the supplied key and name. |
| [`make-server-ssl-context`](#make-server-ssl-context) | Configure server TLS. |
| [`make-server-ssl-context/v`](#make-server-ssl-contextv) | Load server credentials and set the minimum TLS version. |
| [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer) | Allocate storage for the diagnostics of a native TLS operation. |
| [`ssl-context-add-server-name!`](#ssl-context-add-server-name) | Answer a server name with another context. |
| [`ssl-context-certificate-names`](#ssl-context-certificate-names) | The names a context's certificate is for. |
| [`SSL?`](#ssl) | Test whether the value wraps a native TLS connection. |
| [`SSL_accept`](#ssl_accept) | Advance the server side of the handshake and return its native result. |
| [`SSL_connect`](#ssl_connect) | Advance the client side of the handshake and return its native result. |
| [`SSL_CTX?`](#ssl_ctx) | Test whether the value wraps a TLS configuration context. |
| [`SSL_error_is_local`](#ssl_error_is_local) | Classify the reported failure using the operation's error code and the last backend error. |
| [`SSL_get_peer_certificate`](#ssl_get_peer_certificate) | Return the certificate presented by the peer when available. |
| [`SSL_METHOD?`](#ssl_method) | Test whether the value wraps a TLS protocol method descriptor. |
| [`SSL_new`](#ssl_new) | Create per-connection TLS state from a reusable context. |
| [`SSL_read`](#ssl_read) | Read application data into the specified output range and report the backend result. |
| [`SSL_set_fd`](#ssl_set_fd) | Associate the connection with an open socket descriptor. |
| [`SSL_set_host`](#ssl_set_host) | Set the expected host name on the client connection. |
| [`SSL_shutdown`](#ssl_shutdown) | Advance the TLS shutdown exchange. |
| [`SSL_write`](#ssl_write) | Send application data from the specified input range and report the backend result. |
| [`X509?`](#x509) | Test whether the value represents an X.509 certificate. |
| [`X509_get_common_name`](#x509_get_common_name) | Read the common name from the certificate subject. |
| [`X509_get_pubkey`](#x509_get_pubkey) | Extract the certificate's public key. |
| [`X509_get_san_uris`](#x509_get_san_uris) | Collect URI entries from the certificate's subject alternative names. |
| [`X509_read`](#x509_read) | Read an X.509 certificate from its external representation. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Constants

#### Native constants

`SSL_ERROR_WANT_READ`, `SSL_ERROR_WANT_WRITE`, `TLS1_1_VERSION`,
`TLS1_2_VERSION`, `TLS1_3_VERSION`, `TLS1_VERSION`.

### Procedures

#### make-actor-tls-context

```scheme def
(make-actor-tls-context caroot ca-file ca-path cert-chain-path key-path)
```

Alias for [make-mutual-tls-context](#make-mutual-tls-context).

#### make-client-ssl-context

```scheme def
(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION)))
```

See [`make-client-ssl-context`](../ssl.md#make-client-ssl-context) in the SSL/TLS Sockets reference.

#### make-client-ssl-context/v

```scheme def
(def-C-lambda make-client-ssl-context/v (int) SSL_CTX*)
```

Create a client context with the specified minimum protocol version.

#### make-insecure-client-ssl-context

```scheme def
(def-C-lambda make-insecure-client-ssl-context () SSL_CTX*)
```

Create a client context that skips peer certificate verification.

#### make-mutual-tls-context

```scheme def
(def-C-lambda make-mutual-tls-context (char-string char-string char-string char-string char-string) SSL_CTX*)
```

See [make-mutual-tls-context](../ssl.md#make-mutual-tls-context) for the trust and identity files.

#### make-self-signed-tls-context

```scheme def
(def-C-lambda make-self-signed-tls-context (EVP_PKEY* char-string) SSL_CTX*)
```

Create a context with a self-signed certificate using the supplied key and name.

#### make-server-ssl-context

```scheme def
(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION)))
```

See [`make-server-ssl-context`](../ssl.md#make-server-ssl-context) in the SSL/TLS Sockets reference.

#### make-server-ssl-context/v

```scheme def
(def-C-lambda make-server-ssl-context/v (char-string char-string int) SSL_CTX*)
```

Load a server certificate and private key into a context with the specified
minimum protocol version.

#### make-ssl-diagnostic-buffer

```scheme def
(def (make-ssl-diagnostic-buffer)
  => :s64vector)
```

Allocate storage for the diagnostics of a native TLS operation.

#### ssl-context-add-server-name!

```scheme def
(def (ssl-context-add-server-name! (ctx :~ SSL_CTX?) name (named :~ SSL_CTX?)))
```

See [`ssl-context-add-server-name!`](../ssl.md#ssl-context-add-server-name) in the SSL/TLS Sockets reference.

#### ssl-context-certificate-names

```scheme def
(def (ssl-context-certificate-names (ctx :~ SSL_CTX?)))
```

See [`ssl-context-certificate-names`](../ssl.md#ssl-context-certificate-names) in the SSL/TLS Sockets reference.

#### SSL?

```scheme def
(SSL? value)
```

Test whether the value wraps a native TLS connection.

#### SSL_accept

```scheme def
(def (SSL_accept ssl (detail :- :s64vector)))
```

Advance the server side of the handshake and return its native result.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_connect

```scheme def
(def (SSL_connect ssl (detail :- :s64vector)))
```

Advance the client side of the handshake and return its native result.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_CTX?

```scheme def
(SSL_CTX? value)
```

Test whether the value wraps a TLS configuration context.

#### SSL_error_is_local

```scheme def
(def-C-lambda (SSL_error_is_local (code : int) (last : unsigned-long))
  => bool)
```

Classify the reported failure using the operation's error code and the last
backend error.

#### SSL_get_peer_certificate

```scheme def
(def-C-lambda SSL_get_peer_certificate (SSL*) X509*)
```

Return the certificate presented by the peer when available.

#### SSL_METHOD?

```scheme def
(SSL_METHOD? value)
```

Test whether the value wraps a TLS protocol method descriptor.

#### SSL_new

```scheme def
(def-C-lambda SSL_new (SSL_CTX*) SSL*)
```

Create per-connection TLS state from a reusable context.

#### SSL_read

```scheme def
(def (SSL_read ssl buf start end (detail :- :s64vector)))
```

Read application data into the specified output range and report the backend
result.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_set_fd

```scheme def
(def (SSL_set_fd ssl fd (detail :- :s64vector)))
```

Associate the connection with an open socket descriptor.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_set_host

```scheme def
(def (SSL_set_host ssl host (detail :- :s64vector)))
```

Set the expected host name on the client connection.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_shutdown

```scheme def
(def (SSL_shutdown ssl (detail :- :s64vector)))
```

Advance the TLS shutdown exchange.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### SSL_write

```scheme def
(def (SSL_write ssl buf start end (detail :- :s64vector)))
```

Send application data from the specified input range and report the backend
result.

`detail` is a buffer from [`make-ssl-diagnostic-buffer`](#make-ssl-diagnostic-buffer), which the call fills with the diagnostics of a failure. In JavaScript it is optional and left unfilled.

#### X509?

```scheme def
(X509? value)
```

Test whether the value represents an X.509 certificate.

#### X509_get_common_name

```scheme def
(def-C-lambda X509_get_common_name (X509*) UTF-8-string)
```

Read the common name from the certificate subject.

#### X509_get_pubkey

```scheme def
(def-C-lambda X509_get_pubkey (X509*) EVP_PKEY*)
```

Extract the certificate's public key.

#### X509_get_san_uris

```scheme def
(def-C-lambda X509_get_san_uris (X509*) char-string)
```

Collect URI entries from the certificate's subject alternative names.

#### X509_read

```scheme def
(def-C-lambda X509_read (char-string) X509*)
```

Read an X.509 certificate from its external representation.
