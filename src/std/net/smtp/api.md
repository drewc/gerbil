# Sending mail

The high-level entry point combines connection setup, the SMTP envelope and
transmission of the message. Distinguish the envelope recipients from the
headers the reader sees.

Treat delivery addresses and displayed headers as separate inputs. A recipient
can receive a copy of a message without appearing in the visible list of
addressees.

```scheme
(import :std/net/smtp/api)
```

## Exports

| Binding | Description |
| --- | --- |
| [`send-mail`](#send-mail) | Submit a message. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/net/smtp/auth`](auth.md) | [`smtp-authenticate`](auth.md#smtp-authenticate) |
| [`:std/net/smtp/connection`](connection.md) | [`smtp-connect`](connection.md#smtp-connect), [`smtp-connection`](connection.md#smtp-connection) |
| [`:std/net/smtp/data`](data.md) | [`end-data`](data.md#end-data), [`smtp-data-writer`](data.md#smtp-data-writer), [`write-data`](data.md#write-data) |
| [`:std/net/smtp/headers`](headers.md) | [`headers->alist`](headers.md#headers-alist), [`send-headers`](headers.md#send-headers) |
| [`:std/net/smtp/interface`](interface.md) | [`SMTP`](interface.md#smtp) |
| [`:std/net/smtp/session`](session.md) | [`send-command`](session.md#send-command), [`session-read-all`](session.md#session-read-all), [`session-read-lines`](session.md#session-read-lines) |

See also [SMTP mail submission](../smtp.md).

## Reference

### Procedures

#### send-mail

```scheme def
(def (send-mail (smtp         : SMTP)
                (return-path  : :string)
                (forward-path : (U :string (List :string))) . data)
  => (List :string))
```

Pass header keywords as ordinary rest arguments.

See [`send-mail`](../smtp.md#send-mail) in the SMTP mail submission reference.
