# Logger search internals

## Overview

`:std/ensemble/svc/sys/logger/search` scans open file snapshots and owns their
Readers in a temporary actor. The public API and limits are documented with the
[Logger service](../logger.md#paginated-log-searches).

A later page continues where the earlier one stopped. Close the search when
the user leaves the results view so the actor can release the open snapshots.

```scheme
(import :std/ensemble/svc/sys/logger/search)
```

### Ownership

The service starts a child with the initial request Envelope and tracks its thread
for capacity and shutdown. The child registers its canonical Handle, obtains a
unique protocol with `actor-next-interaction-protocol!`, and grants that capability
to the requesting Host for the configured TTL. It answers clients directly and
receives continuation/close requests on the granted protocol. The Host authorizes
remote requests; the child mailbox serializes them. There is no cursor lookup table,
caller-identity check, or page relay in the service.

On termination the child closes its Readers, notifies its owner, and sends any
terminal reply. The owner joins it and removes it from its child list. Notification
precedes the reply, so a subsequent start request sees the retirement first.

No whole-file copies or repeated scans are needed. Each exhausted Reader is closed
immediately; remaining Readers and any pending match are released on termination.
Standard actor-control shutdown stops and joins searches during service cleanup.
The owner uses `shutdown-actor` and catches/logs search-child join failures, always
removing the child from tracking. These failures do not invoke Logger failure policy.

## Exports

| Binding | Purpose |
| --- | --- |
| [`!LoggerSearchDone`](#loggersearchdone) | Notify the owner when a search finishes. |
| [`log-search`](#log-search) | Track a search across file snapshots. |
| [`proto:logger/search`](#protologgersearch) | Identify local search notifications. |
| [`log-search-close!`](#log-search-close) | Release the files held by a search. |
| [`log-search-next!`](#log-search-next) | Scan for the next page of matching records. |
| [`logger-search-thread`](#logger-search-thread) | Run a search in its worker actor. |
| [`open-log-search`](#open-log-search) | Open file snapshots and initialize a search. |

## Reference

### Types and templates

#### !LoggerSearchDone

```scheme def
(defclass !LoggerSearchDone
  ((thread : :thread))
  final: #t)
```

Contains only the retiring thread. This local-only class has no wire reader.
Cleanup finishes before the notification is sent; it carries no client result.

#### log-search

```scheme def
(defclass log-search
  ((config  :  LogSearchConfig)
   (cursor  :  LogSearchCursor)
   (pattern :~ rx?)
   (files   :  List := [])
   (pending :? LogMatch := #f)
   (closed  :  :boolean := #f))
  final: #t)
```

Internal mutable scan state: `config`, `cursor`, compiled `pattern`, remaining
`files`, a nullable `pending` match, and `closed`. It belongs to one actor and has
no internal locking. It is never serialized or returned by the public API.

### Constants

#### proto:logger/search

```scheme def
(def proto:logger/search "/sys/logger/search/local")
```

`"/sys/logger/search/local"` carries child retirement notifications to the owner.
Cursor requests use each child's unique granted interaction protocol.

### Procedures

#### log-search-close!

```scheme def
(def (log-search-close! (self : log-search))
  => :void)
```

`(log-search-close! search) => void` clears owned state and attempts every Reader
close, raising the first cleanup failure. Repeated calls do nothing.

#### log-search-next!

```scheme def
(def (log-search-next! (self : log-search))
  => LogSearchPage)
```

`(log-search-next! search) => LogSearchPage` advances the scan under configured
match, text-character, and scan-character limits. Zero disables each limit independently.
A matching line that exceeds the
remaining page space is retained for the next page. Empty continuation pages are
valid. Closed or expired state raises `Closed`; invalid UTF-8, IO errors, and lines
reaching a nonzero configured character limit fail the search. The caller still owns
cleanup after errors. The worker converts these failures to actor results.

#### logger-search-thread

```scheme def
(def (logger-search-thread (owner   : LocalActor)
                          (files   : LogFiles)
                          (pattern : :string)
                          (config  : LogSearchConfig)
                          (initial : Envelope))
  => :void)
```

`logger-search-thread` creates the
cursor grant, opens the scan, and replies to the initial Envelope. It then handles
`!SearchNext`/`!SearchClose` on the cursor protocol and ordinary actor ping/shutdown.
Its receive deadline is the token's expiry. Operation work runs outside the receive-only timeout handler,
so an IO timeout cannot be mistaken for idle cursor expiration. All exit paths
close the scan and send one terminal notification. The owning service joins it.

#### open-log-search

```scheme def
(def (open-log-search (files   : LogFiles)
                     (pattern : :string)
                     (config  : LogSearchConfig)
                     (cursor  : LogSearchCursor))
  => log-search)
```

`(open-log-search files pattern config cursor) => log-search` compiles the [rx pattern](../../../../text/rx.md#syntax),
checks inventory size and expiry, and acquires finite snapshots through `LogFiles`.
Gzip snapshots are wrapped with `open-inflate-reader`; all inputs use the existing
buffered UTF-8 line reader. Partial acquisition failure closes earlier snapshots.
The caller owns the result and must call `log-search-close!`.
