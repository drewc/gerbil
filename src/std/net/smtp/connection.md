# SMTP connections

`smtp-connect` opens the transport, reads the server greeting and returns an
`SMTP` session. The `domain:` argument identifies the client during the
greeting, while the address names the server to contact.

The connection and subsequent reads have separate timeouts. Use `timeout:` for
connecting and `input-timeout:` to limit waits for replies.

```scheme
(import :std/net/smtp/connection)
```

## Exports

| Binding | Description |
| --- | --- |
| [`smtp-connection`](#smtp-connection) | Recognize the connection implementation. |
| [`smtp-connect`](#smtp-connect) | Open an SMTP session. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Types and templates

#### smtp-connection

```scheme def
(defstruct (smtp-connection client-session)
  ((ehlo : (List :string)))
  final: #t)
```

See [`smtp-connection`](../smtp.md#smtp-connection) in the SMTP mail submission reference.

### Procedures

#### smtp-connect

```scheme def
(def (smtp-connect (address :~ (lambda (x) (or (string? x) (Address? x))))
                   timeout: (timeo :~ timeout? := 5)
                   input-timeout: (itimeo :~ timeout? := #f)
                   domain: (domain : :string := (##host-name))
                   tls: (tls :~ (lambda (x) (memq x '(#t #f maybe implicit))) := 'maybe)
                   ssl-context: (context :~ SSL_CTX? :- :foreign
                                         := (default-client-ssl-context)))
  => SMTP)
```

See [`smtp-connect`](../smtp.md#smtp-connect) in the SMTP mail submission reference.
