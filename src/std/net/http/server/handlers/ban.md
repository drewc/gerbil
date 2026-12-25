# Ban handlers

A ban handler stands in front of another handler and refuses, for a time,
the clients it has banned: `403 Forbidden` with a `Retry-After` field, before
the handler it guards sees them. A client is banned by hand, or for being
refused too often by what stands behind (a [rate limit](rate-limit.md), a
firewall). The bans are kept in a [shared memory](../../../../os/shared-memory.md),
so copies of a server on one port, each its own process, ban together: a
client banned by one is refused by all at once, and a process that is not a
server (an administrator's tool) can ban and unban too.

```scheme
(import :std/net/http/server)
```

The constructors are also in `:std/net/http/server/handlers/ban`.

## Overview

```scheme
(import :std/net/http/server :std/os/shared-memory)

(def (hello (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "hello\n")))

;; the process that starts the servers, once
(close-shared-memory! (open-ban-memory "/dev/shm/myserver-ban"))
(close-shared-memory! (open-rate-limit-memory "/dev/shm/myserver-strikes"))

;; each server: the bans first, then the rate limit, then the site
(def bans (open-shared-memory "/dev/shm/myserver-ban"))
(def guarded
  (new-ban-handler
   (new-rate-limit-handler (new-closure-handler hello) events: 300 window: 10)
   bans: bans
   strikes: (open-shared-memory "/dev/shm/myserver-strikes")
   limit: 20 window: 60 time: 600))
```

A client refused 20 times in 60 seconds (here, by the rate limit's 429) is
banned for 10 minutes, and answered:

```
HTTP/1.1 403 Forbidden
Connection: keep-alive
Content-Length: 7
Content-Encoding: identity
Retry-After: 600
Content-Type: text/plain

banned
```

Put the ban handler first: a banned client then costs a lookup in the
table and nothing more.

### Strikes

With `strikes:`, a [rate limit's memory](rate-limit.md#shared), the ban
handler looks at the status of every answer that passed through it (the
[`status`](../../server.md#responsehandler) of the response). An answer
whose status is a strike, by `strike?:` (by default `403` and `429`, a
firewall's and a rate limit's refusals), is counted for its client with
[`rate-memory-count!`](rate-limit.md#rate-memory-count), and a client
whose strikes in the sliding `window` reach `limit` is banned for `time`
seconds. A strike counts at the time the answer is finished, not when its
request came, so a slow answer counts with the newest and a ban starts then. The strike memory may be shared by the copies of a server, as the
ban table is; it should not be the one the rate limit counts requests in.
Without `strikes:`, only the bans made by hand are kept.

### By hand

Any process that maps the table can ban, unban and look:

```scheme
(ban-client! bans "203.0.113.7" 3600)  ; => #t: an hour
(client-banned bans "203.0.113.7")     ; => 3600, the seconds left
(ban-count bans)                       ; => 1, the clients banned now
(unban-client! bans "203.0.113.7")     ; => #t
(client-banned bans "203.0.113.7")     ; => 0
```

A longer ban already there stays: banning a client again for less does not
shorten it.

### The table

The table has a fixed size, `slots:` clients (4,096 by default: 32 KB).
Each slot is one 64-bit cell, a client's 32-bit fingerprint above the
second its ban ends, changed by compare-and-swap, so the processes never
lock. A client's slot is one of the 8 from its own hash on. Two clients
share a ban only when both their fingerprints and their slots collide.

Times count from the table's creation, in seconds, so a ban lasts at most
8 years. A full table bans no more (`ban-client!` answers `#f`) until bans
end; an ended ban's slot is free again. The table outlives the processes:
a server restarted keeps its bans. Opening it again with `open-ban-memory`
keeps them too, but one made with another `slots:` is refused, since the
servers already using it would look in other cells; remove its file first.

## Exports

| Binding | Description |
| --- | --- |
| [`new-ban-handler`](#new-ban-handler) | Guard a handler with bans. |
| [`open-ban-memory`](#open-ban-memory) | Create or open a ban table. |
| [`ban-memory?`](#ban-memory) | Whether a shared memory is a ban table. |
| [`ban-client!`](#ban-client) | Ban a client for a time. |
| [`unban-client!`](#unban-client) | End a client's ban. |
| [`client-banned`](#client-banned) | The seconds left of a client's ban. |
| [`ban-count`](#ban-count) | The clients banned now. |

See also [HTTP request handlers](../handlers.md) and the
[rate limit handler](rate-limit.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `ban-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

The procedures that take a time take `now:`, the current time in seconds
(as `##current-time-point` gives it) by default; a test passes its own.
`ban-client!`, `unban-client!`, `client-banned` and `ban-count` raise
`ContractViolation` when `m` is not a ban table.

#### new-ban-handler

```scheme def
(def (new-ban-handler (next : RequestHandler)
                      bans: bans
                      strikes: (strikes #f)
                      limit: (limit 20)
                      window: (window 60)
                      time: (time 600)
                      key: (key request-client-ip)
                      strike?: (strike? (lambda (code) (or (fx= code 403) (fx= code 429)))))
  => RequestHandler)
```

Return a handler that answers a banned client `403` with `Retry-After`,
and passes the others to `next`.

| Option | Default | Meaning |
| --- | --- | --- |
| `bans` | required | The ban table, from [`open-ban-memory`](#open-ban-memory) or `open-shared-memory` on its file. |
| `strikes` | `#f` | A rate limit's memory, from [`open-rate-limit-memory`](rate-limit.md#open-rate-limit-memory), where refusals are counted; `#f` bans by hand only. |
| `limit` | 20 | Strikes in a window that ban a client: a positive fixnum. |
| `window` | 60 | The strikes' sliding window, in seconds. |
| `time` | 600 | How long a ban made for strikes lasts, in seconds. |
| `key` | [`request-client-ip`](rate-limit.md#request-client-ip) | A procedure from the request to the client, a string, as for the rate limit. |
| `strike?` | 403 or 429 | A procedure from an answer's status code to whether it is a strike. |

Raises `ContractViolation` when `bans` is not a ban table, `strikes` is not
a rate limit's memory ([`rate-limit-memory?`](rate-limit.md#rate-limit-memory)),
or a number is out of range.

#### open-ban-memory

```scheme def
(def (open-ban-memory (path : :string) slots: (slots : :fixnum := 4096))
  => shared-memory)
```

Create the ban table at `path` for `slots` clients (8 bytes each), or open
the one already there, keeping its bans. Use a path on a memory file system
(`/dev/shm` on Linux). A new table is set up once, while the file is locked,
however many processes open it at the same time.

Raises `ContractViolation` when `slots` is not positive, when the file at
`path` is not a ban table (a rate limit's memory, say), or when the table
there was made with other slots; the file is then left exactly as it was.
Raises as
[`open-shared-memory`](../../../../os/shared-memory.md#open-shared-memory) does.

#### ban-memory?

```scheme def
(def (ban-memory? (m : shared-memory))
  => :boolean)
```

Return whether `m` is a ban table, as `open-ban-memory` makes one.

#### ban-client!

```scheme def
(def (ban-client! (m : shared-memory) (client : :string) (seconds : :real)
                  now: (now : :flonum := (##current-time-point)))
  => :boolean)
```

Ban `client` for `seconds` from `now`, rounded up to the second; a longer
ban already there stays. Return `#t` when the client is banned, `#f` when
the table had no free slot for it.

#### unban-client!

```scheme def
(def (unban-client! (m : shared-memory) (client : :string)
                    now: (now : :flonum := (##current-time-point)))
  => :boolean)
```

End `client`'s ban. Return `#t` when it had one.

#### client-banned

```scheme def
(def (client-banned (m : shared-memory) (client : :string)
                    now: (now : :flonum := (##current-time-point)))
  => :fixnum)
```

Return the seconds left of `client`'s ban, 0 when it has none.

#### ban-count

```scheme def
(def (ban-count (m : shared-memory) now: (now : :flonum := (##current-time-point)))
  => :fixnum)
```

Return how many clients are banned now. It reads every slot.
