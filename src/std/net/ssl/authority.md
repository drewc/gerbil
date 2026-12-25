# Certificate authority

A certificate authority of your own, and a server context that issues a
certificate for each name as a client asks for it. Development machines and
internal networks get TLS for any name, with nothing to prepare for a new one.

Clients trust the authority's root certificate, and through it every name.
Install it only on clients that you manage. A public site needs certificates
from an authority that everyone trusts; load those with
[`make-server-ssl-context`](libssl.md#make-server-ssl-context).

```scheme
(import :std/net/ssl/authority)
```

```scheme
(import :std/net/address :std/net/ssl :std/net/ssl/authority)

(def root "/etc/myserver/root.crt")
(def key "/etc/myserver/root.key")

(unless (file-exists? root)
  (make-certificate-authority! root key))

(def ctx (make-issuing-ssl-context root key))

;; a name with a certificate from elsewhere keeps it
(ssl-context-add-server-name! ctx "www.example.com"
                              (make-server-ssl-context "www.pem" "www.key"))

(ssl-listen (string->address "inet4:0.0.0.0:443") ctx)
```

**Keep the key secret.** Whoever has it can pass for any site to every client
that trusts the root.

## Exports

| Binding | Purpose |
| --- | --- |
| [`make-certificate-authority!`](#make-certificate-authority) | Make an authority's certificate and key. |
| [`make-issuing-ssl-context`](#make-issuing-ssl-context) | Create a server context that issues certificates. |

See also [SSL/TLS Sockets](../ssl.md).

## Reference

### Procedures

#### make-certificate-authority!

```scheme def
(def (make-certificate-authority! (cert-path : :string)
                                  (key-path  : :string)
                                  name: (name : :string := "Gerbil local authority")
                                  days: (days : :fixnum := 3650))
  => :void)
```

Generate a P-384 key and a self-signed root certificate in two PEM files.
The root uses ECDSA with SHA-384. Its path length constraint is zero, so
the issuer signs server certificates directly. The root key itself can
sign certificates for other purposes. Keep it dedicated to this service.

Clients see `name` (1 to 64 bytes of UTF-8) as the authority's common name.
The root is valid for `days` days. The key file is created with mode `0600`.
Both paths must be new. If either file exists or cannot be written, the
procedure raises an `IOError` and removes any file it created.

#### make-issuing-ssl-context

```scheme def
(def (make-issuing-ssl-context (cert-path : :string)
                               (key-path  : :string)
                               (min-protocol-version : :fixnum := TLS1_2_VERSION))
  => (:- :foreign))
```

Create a context for a server that has a certificate for any name. A handshake
gets one for the name the client asks for (SNI), or, when it asks for none as
when it connects to an address, for the address it connected to. That is the
address on this machine: behind a port forwarded from another address, a client
that names no one is refused by its own check.

Names added with
[`ssl-context-add-server-name!`](libssl.md#ssl-context-add-server-name) go on
with their own certificates. A name that isn't a valid DNS name ends the
handshake.

Each context generates one P-384 server key in memory and uses it for all
certificates it issues. Clients must support ECDSA with P-384 even when
the authority uses a different curve, such as P-256. An authority created
by [`make-certificate-authority!`](#make-certificate-authority) signs the
server certificates with SHA-384.

The context caches certificates for the 256 most recently requested names.
Each certificate lasts a week. After half a week the next request for that
name triggers renewal. The cache has no lock. Use a separate context per
worker if handshakes run concurrently on multiple native threads.

Raises an `IOError` if a file cannot be read, the key is password-protected
or does not match the certificate, or the certificate is not a CA certificate.
The authority must already be valid and unexpired when the context is created.
