# TLS exceptions

The error types distinguish a handshake failure from other errors during use
of the TLS connection. They integrate with the standard Gerbil error
hierarchy.

A connection can fail before the application has a usable stream or during a
later read or write. Recording which operation failed helps distinguish
connection setup from an interrupted transfer.

```scheme
(import :std/net/ssl/error)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SSLError`](#sslerror) | Base I/O exception for a failed TLS operation. |
| [`SSLHandshakeError`](#sslhandshakeerror) | Report a failure during TLS negotiation. |
| [`raise-ssl-error`](#raise-ssl-error) | Translate a failed backend result and its diagnostics into a Gerbil I/O exception. |
| [`raise-ssl-handshake-error`](#raise-ssl-handshake-error) | Negotiation failure is a stage distinction, not proof of peer fault. |
| [`with-ssl-result`](#with-ssl-result) | Handle TLS success or a request for further I/O. |
| [`ssl-connection-lost?`](#ssl-connection-lost) | Recognize a connection that the other end reset or closed. |
| [`ssl-error?`](#ssl-error) | Recognize a TLS error. |
| [`ssl-local-error?`](#ssl-local-error) | Recognize a failure in the local TLS implementation. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Types and templates

#### SSLError

```scheme def
(deferror-class (SSLError IOError) ())
```

Base I/O exception for a failed TLS operation. The diagnostic identifies the
operation that failed.

#### SSLHandshakeError

```scheme def
(deferror-class (SSLHandshakeError SSLError) ())
```

Identifies a failure during negotiation of the TLS session, before application
data can be exchanged.

### Macros

#### raise-ssl-error

```scheme def
(raise-ssl-error where result)
```

Translate a failed backend result and its diagnostics into a Gerbil I/O exception.

#### raise-ssl-handshake-error

```scheme def
(raise-ssl-handshake-error where result)
```

Negotiation failure is a stage distinction, not proof of peer fault. Keep
the native result (including SSL_get_error and the error queue code) intact.

#### with-ssl-result

```scheme def
(with-ssl-result (proc arg ...))
```

Run a TLS operation, accepting a positive status or a character indicating the
required I/O direction. Raise on other results.

### Procedures

#### ssl-connection-lost?

```scheme def
(def (ssl-connection-lost? e)
  => :boolean)
```

Whether `e` is an `SSLError` that only says the other end has gone: a read or
a write failed because the connection was reset or closed. On a socket without
TLS the same event is an `OSError` with `EPIPE` or `ECONNRESET`. Any other
value gives `#f`, as does every error in JavaScript.

#### ssl-error?

```scheme def
(ssl-error? value)
```

See [`ssl-error?`](../ssl.md#ssl-error) in the SSL/TLS Sockets reference.

#### ssl-local-error?

```scheme def
(def (ssl-local-error? (result : :t))
  => :boolean)
```

Recognize failures originating in the local TLS implementation, including the
legacy allocation failure result.
