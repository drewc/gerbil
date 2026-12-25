# Rate limit handlers

A rate limit handler limits requests per client before they reach the
handler it guards. By default, it allows at most `events` requests in any
`window` seconds. When several processes share counters, the limit is
approximate. Refused requests receive `429 Too Many Requests` and a
`Retry-After` field.

```scheme
(import :std/net/http/server)
```

The constructors are also in `:std/net/http/server/handlers/rate-limit`.

## Overview

```scheme
(import :std/log :std/net/http/server)

(def (hello (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "hello\n")))

;; at most 5 requests from one address in any 10 seconds
(def limited
  (new-rate-limit-handler (new-closure-handler hello) events: 5 window: 10))

(def server
  (new-http-server
   (ServerConfig log: (stderr-log-sink)
                 mux: (new-static-mux rest: "" limited)
                 listen: ["inet4:127.0.0.1:8080"])))
(Server-start! server)
```

Six requests from one address at once: the sixth is answered

```
HTTP/1.1 429 Too Many Requests
Connection: keep-alive
Content-Length: 18
Content-Encoding: identity
Retry-After: 10
Content-Type: text/plain

too many requests
```

`Retry-After` is the number of seconds, rounded up and at least 1, until
the client's oldest counted request leaves the window: asking again then is
let through.

### Who the client is

The client is a string from `key:`, a procedure of the request. By default
it is [`request-client-ip`](#request-client-ip), the address the
connection came from, without its port, so every connection from one
address counts together.

Behind a front that passes the client's address in a field, the key can
read that field instead. Do this only when the front is trusted and always
sets the field: otherwise a client chooses its own key and is never
limited.

```scheme
(new-rate-limit-handler next
  key: (lambda (req)
         (or (assget "X-Forwarded-For" (Request-headers req))
             (request-client-ip req))))
```

### In one process: exact

Without `shared:`, the handler keeps each client's request times in the
last window, oldest first, in a ring that grows as the client uses it (up
to `events`): a client that asks once costs a few words, whatever the
limit. The count is exact: a request is let through while fewer than
`events` of the client's requests are in the window ending now, and a
refused request is not counted. A client that has made no request in a
window is forgotten when the table is next swept, once a window. The table
is shared by the server's threads under one mutex, held for the lookup
only.

### Across processes: shared {#shared}

Copies of a server on one port, each its own process, each see a part of
a client's requests. With `shared:`,
they count each client together in a [shared memory](../../../../os/shared-memory.md),
without locks:

```scheme
;; the process that starts the copies, once
(close-shared-memory! (open-rate-limit-memory "/dev/shm/myserver-rate"))

;; each copy
(new-rate-limit-handler next events: 300 window: 10
                        shared: (open-shared-memory "/dev/shm/myserver-rate"))
```

The shared count is an estimate of the sliding window, the one Cloudflare's
and nginx's limits use: each client has a counter for the current window
and one for the previous; the previous count is weighted by the part of
the sliding window it still covers, and the current one added. A request
is let through while the count before it is below the limit, and only a
request let through is counted. With a limit of 10 in 1 second, 10 requests
late in one second and none since, 0.45 s into the next second, count as
5.5: 5 more are let through at once (at 5.5, 6.5, 7.5, 8.5 and 9.5), and the
next, at 10.5, is refused.

Concurrent workers can also admit requests against the same count before
any of them updates it, so a burst can briefly exceed the limit.

Each counter is one 64-bit cell, the window's number above its count,
changed by compare-and-swap. The counters are in two tables, each indexed
by its own hash of the client, and the smaller of the two counts is the
client's (a count-min sketch): two clients share a count only when both of
their hashes collide, and a collision can only count a client too high,
never too low. The memory has a fixed size, `slots:` clients per table
(16,384 by default: 512 KB in all); size it above the number of clients
expected in a window.

The memory outlives the processes: a copy restarted keeps the counts.
Opening it again with `open-rate-limit-memory` keeps them too, but one made
with another `slots:` is refused, since the copies already using it would
count in other cells; remove its file first.

### With bans

A rate limit's memory can also count other events: a
[ban handler](ban.md) counts each client's refusals in one with
[`rate-memory-count!`](#rate-memory-count), and bans a client refused too
often.

## Exports

| Binding | Description |
| --- | --- |
| [`new-rate-limit-handler`](#new-rate-limit-handler) | Guard a handler with a rate limit. |
| [`open-rate-limit-memory`](#open-rate-limit-memory) | Create or open the shared memory for copies of a server. |
| [`rate-limit-memory?`](#rate-limit-memory) | Whether a value is a rate limit's shared memory. |
| [`rate-memory-count!`](#rate-memory-count) | Count one event of a client's in that memory. |
| [`rate-hash`](#rate-hash) | The 32-bit FNV-1a hash of a string. |
| [`request-client-ip`](#request-client-ip) | The address a request came from, without its port. |

See also [HTTP request handlers](../handlers.md) and the
[ban handler](ban.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `rate-limit-handler` | [`RequestHandler`](../interface.md#requesthandler) |
| `rate-shared-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-rate-limit-handler

```scheme def
(def (new-rate-limit-handler (next : RequestHandler)
                             events: (events 300)
                             window: (window 10)
                             key: (key request-client-ip)
                             shared: (shared #f))
  => RequestHandler)
```

Return a handler that forwards requests to `next` up to a per-client limit
of `events` requests in `window` seconds. The limit is approximate when
`shared:` is supplied. Excess requests receive `429` with `Retry-After`.

| Option | Default | Meaning |
| --- | --- | --- |
| `events` | 300 | Requests let through per client in a window: a positive fixnum below 2<sup>32</sup>. |
| `window` | 10 | The window, in seconds: a positive real. |
| `key` | [`request-client-ip`](#request-client-ip) | A procedure from the request to the client, a string. |
| `shared` | `#f` | A memory from [`open-rate-limit-memory`](#open-rate-limit-memory), to count together with other processes; `#f` counts in this process only, exactly. |

Raises `ContractViolation` for an `events` or `window` out of range, and
for a `shared` that is not a rate limit's memory.

#### open-rate-limit-memory

```scheme def
(def (open-rate-limit-memory (path : :string) slots: (slots : :fixnum := 16384))
  => shared-memory)
```

Create the shared memory at `path` for a [shared](#shared) rate limit,
`slots` clients per table (32 bytes each), or open the one already there,
keeping its counts. Use a path on a memory file system (`/dev/shm` on
Linux). A new memory is set up once, while the file is locked, however many
processes open it at the same time.

Raises `ContractViolation` when `slots` is not positive, when the file at
`path` is not a rate limit's memory (a ban table, say), or when the memory
there was made with other slots; the file is then left exactly as it was.
Raises as
[`open-shared-memory`](../../../../os/shared-memory.md#open-shared-memory) does.

#### rate-limit-memory?

```scheme def
(def (rate-limit-memory? m)
  => :boolean)
```

Whether `m` is a shared memory that
[`open-rate-limit-memory`](#open-rate-limit-memory) made: what `shared:` of
the rate limit and `strikes:` of the [ban handler](ban.md) take.

#### rate-memory-count!

```scheme def
(def (rate-memory-count! (m : shared-memory) (client : :string) (window : :flonum) (now : :flonum))
  => :flonum)
```

Count one event of `client`'s in the rate limit memory `m`, at time `now`
(seconds, as `##current-time-point` gives them), and return the client's
estimated events in the sliding window of `window` seconds ending now, this
one included. For counts other than requests: a [ban handler](ban.md)
counts refusals with it. A count that comes late, for a window older than
the one the client's counts are already in, is dropped rather than replacing
the newer counts. Raises `ContractViolation` when `m` is not a rate
limit's memory.

#### rate-hash

```scheme def
(def (rate-hash (s : :string) (basis : :fixnum))
  => :fixnum)
```

Return the 32-bit FNV-1a hash of the characters of `s`, from `basis` (the
offset basis; FNV's own is 2166136261). The shared tables and the ban
table index clients by it, each with its own basis.

#### request-client-ip

```scheme def
(def (request-client-ip (req : Request))
  => :string)
```

Return the address the request's connection came from, without its port
(`"127.0.0.1"`, `"::1"`), or `""` when it did not come over IP. The default
`key` of the rate limit and the ban handlers.
