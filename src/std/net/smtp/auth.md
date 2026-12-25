# SMTP authentication

Servers that accept mail for other domains ask the sender to sign in first.
The `AUTH` extension names the mechanisms a server offers in its reply to
`EHLO`. The client proves its identity once, before the first message.

A mechanism may send the password itself, protected only by the connection.
Establish TLS before signing in.

```scheme
(import :std/net/smtp/auth)
```

## Exports

| Binding | Description |
| --- | --- |
| [`smtp-authenticate`](#smtp-authenticate) | Sign in to the server. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Procedures

#### smtp-authenticate

```scheme def
(def (smtp-authenticate (smtp : SMTP)
                        (user : :string)
                        (password : :string)
                        mechanism: (mechanism :? :string := #f)
                        plaintext: (plaintext? : :boolean := #f))
  => (List :string))
```

See [`smtp-authenticate`](../smtp.md#smtp-authenticate) in the SMTP mail submission reference.
