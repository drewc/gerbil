# SMTP mail submission

## Overview

Use an SMTP session to submit a message or issue individual protocol commands. The envelope sender and recipients are separate from headers displayed by mail readers.

For a single notification, start with `send-mail`. The session interface is
useful when a program needs to inspect a reply or make a decision between
successive commands.

```scheme
(import :std/net/smtp)
```

### Submit a message

```scheme
(def (notify (mail : SMTP))
  (mail.send-mail "sender@example.org" "user@example.org"
                  Subject: "Build complete" "All tests passed."))
```

### Sign in to a mail server

Mail submission usually needs TLS and an account. Port 465 speaks TLS from the start. Port 587 upgrades with STARTTLS, which `tls: #t` requires.

```scheme
(let (mail (smtp-connect "mail.example.org:465" tls: 'implicit))
  (smtp-authenticate mail "sender" "secret")
  (send-mail mail "<sender@example.org>" "<user@example.org>"
             Subject: "Build complete" "All tests passed.")
  (SMTP-QUIT mail))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SMTP`](#smtp) | Exchange SMTP commands and replies. |
| [`smtp-connection`](#smtp-connection) | Recognize the connection implementation. |
| [`end-data`](#end-data) | Finish a DATA transaction. |
| [`headers->alist`](#headers-alist) | Normalize header fields. |
| [`send-command`](#send-command) | Send a single command. |
| [`send-headers`](#send-headers) | Emit header lines. |
| [`send-mail`](#send-mail) | Submit a message. |
| [`session-read-all`](#session-read-all) | Read a reply as bytes. |
| [`session-read-lines`](#session-read-lines) | Read a multiline reply. |
| [`smtp-authenticate`](#smtp-authenticate) | Sign in to the server. |
| [`smtp-connect`](#smtp-connect) | Open an SMTP session. |
| [`smtp-data-writer`](#smtp-data-writer) | Prepare a DATA writer. |
| [`write-data`](#write-data) | Write a body range. |

## Reference

### Types and templates

#### SMTP

A session exposes the server keywords, the underlying socket and the buffered streams. `QUIT` requests orderly shutdown. Close the socket even if an operation raises.

```scheme def
(interface (SMTP Socket)
  (send-mail (return-path  : :string)
             (forward-path : (U :string (List :string))) . data)
  => (List :string)
  (send-command (cmd : (U :string :u8vector))) => :void
  (read-all) => :u8vector
  (read-lines) => (List :string)
  (keywords) => (List :string)
  (socket) => StreamSocket
  (reader) => BufferedReader
  (writer) => BufferedWriter
  (EHLO (domain-or-address : :string)) => (List :string)
  (HELO (domain : :string)) => (List :string)
  (MAIL (from : :string)) => (List :string)
  (RCPT (to : :string)) => (List :string)
  (DATA) => (List :string)
  (RSET) => (List :string)
  (NOOP (str : :string := "")) => (List :string)
  (QUIT) => (List :string)
  (VRFY (address : :string)) => (List :string)
  (STARTTLS) => (List :string))
```

#### smtp-connection

```scheme def
(defstruct (smtp-connection client-session)
  ((ehlo : (List :string)))
  final: #t)
```

Use the `SMTP` interface returned by `smtp-connect` for protocol operations.

### Implemented interfaces

`smtp-connection` implements `SMTP`, which extends [`Socket`](../io.md#base-socket-functionality).

### Procedures

#### end-data

```scheme def
(def (end-data (writer : SMTPDataWriter))
  => :void)
```

Write the terminating line and flush the output.

#### headers->alist

```scheme def
(def (headers->alist (headers : List))
  => (:- (AList :t :t)))
```

Convert a list of header specifications to key-value pairs.

#### send-command

```scheme def
(def (send-command (self : session)
                   (cmd  : (U :string :u8vector)))
  => :void)
```

Write a command on the session. Use the session's `read-lines` method to consume the reply.

#### send-headers

```scheme def
(def (send-headers (headers  : List)
                   (send-one : (Fn (:string) :t)))
  => :void)
```

Apply `send-one` to each formatted header line.

#### send-mail

```scheme def
(def (send-mail (smtp         : SMTP)
                (return-path  : :string)
                (forward-path : (U :string (List :string))) . data)
  => (List :string))
```

Supply the envelope return path and one recipient or a nonempty list of recipients. Header keywords take string values. Pass header lists and message data as trailing arguments. The result is a list of reply lines.

#### session-read-all

```scheme def
(def (session-read-all (self : session))
  => :u8vector)
```

Read from the underlying session. The `SMTP` method is `read-all`.

#### session-read-lines

```scheme def
(def (session-read-lines (self : session))
  => (:- (List :string)))
```

Collect the server response lines for the current command.

#### smtp-authenticate

```scheme def
(def (smtp-authenticate (smtp : SMTP)
                        (user : :string)
                        (password : :string)
                        mechanism: (mechanism :? :string := #f)
                        plaintext: (plaintext? : :boolean := #f))
  => (List :string))
```

The client tries one mechanism per call. It selects the first eligible
mechanism in the order `CRAM-MD5`, `PLAIN`, `LOGIN`, or the mechanism named
by `mechanism:`. Success returns the server's reply. A rejected password
raises an I/O error.

If the server sends a malformed or unexpected challenge, the client cancels
the exchange as specified in [RFC 4954 §4](https://www.rfc-editor.org/rfc/rfc4954.html#section-4)
and raises an I/O error. You can retry on the same connection after the
server acknowledges cancellation. If cancellation fails, the client closes
the connection.

`PLAIN` and `LOGIN` reveal the password to anybody who can read the connection. Without TLS they are refused before anything is sent. Pass `plaintext: #t` to allow them, for example to a server on the same machine.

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

Supply an address or a host and port string. The default `tls: 'maybe` requests STARTTLS when advertised. Use `tls: #t` to require it. The client sends EHLO again after upgrading. Use `tls: 'implicit` for a server that speaks TLS from the first byte, usually on port 465.

#### smtp-data-writer

```scheme def
(def (smtp-data-writer (writer : BufferedWriter))
  => BufferedWriter)
```

Wrap a buffered writer to escape a leading period on each line.

#### write-data

```scheme def
(def (write-data (writer : SMTPDataWriter)
                 (bytes : :u8vector)
                 (start :~ (in-range? 0 (fxmax 1 (u8vector-length bytes)))
                        :- :fixnum := 0)
                 (end :~ (in-range-inclusive? start (u8vector-length bytes))
                      :- :fixnum := (u8vector-length bytes)))
  => :void)
```

Write bytes through the DATA writer. Call `end-data` after the last chunk.
