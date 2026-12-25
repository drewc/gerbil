# Rotating log files

## Overview

A rotating sink writes to a file and manages a backlog of earlier
files. Create the sink and [register it](system.md#add-system-sink)
to start delivery.

Size limits determine when to start a new file. The backlog determines how
much history remains after several rotations. Consider both when estimating
how long diagnostics from a busy service will remain available.

```scheme
(import :std/log/rotate)
```

### Choosing file limits

```scheme
(def options
  (LogRotateOpt name: "/service/files" file: "service.log"
                size: 1048576 backlog: 8388608))
(def files (new-log-rotate-sink options))
(LogRotateOpt-size options)   ; => 1048576
```

This constructs a sink without registering it. Configure the output
directory before constructing the options.

## Exports

| Binding | Purpose |
| --- | --- |
| [`LogRotateOpt`](#logrotateopt) | Configure a rotating destination. |
| [`new-log-rotate-sink`](#new-log-rotate-sink) | Build a sink. |

## Reference

### Types and templates

#### LogRotateOpt

```scheme def
(defclass LogRotateOpt
  ((name            : :string    := "/system/log/rotate")
   (level           : :fixnum    := INFO)
   (dir             : :string    := (log-directory)) ; log directory
   (file            : :string    := "gerbil.log")    ; log base file name
   (size            : :integer   := (expt 2 22))     ; log file size rotation trigger
   (backlog         : :integer   := (expt 2 24))     ; aggregate backlog size
   (max-age         : (Maybe :real) := #f)           ; seconds a rotated file is kept; #f: as long as the backlog allows
   (interval        : (Maybe :real) := #f)           ; seconds a file covers at most; #f: only size rotates
   (flush           : :flonum    := 0.1)             ; log flush interval, seconds
   (compress        : (Fn (:string) :string) := compress-gzip)   ; file compressor procedure lambda (path) => path
   (compress-suffix : :string    := ".gz")           ; compressor output suffix; empty for identity
   (write           : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept          : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)
```

The default name is `/system/log/rotate` and the default level is
`INFO`. Set `dir:` and `file:` for the destination, initially the
[log directory](interface.md#log-directory) and `gerbil.log`.

`size:` sets the rotation threshold (4 MiB), `backlog:` the aggregate
backlog budget (16 MiB), and `flush:` the flush interval (0.1 seconds).

`interval:` rotates a nonempty file at multiples of the interval in seconds
since the Unix epoch. It must be finite and positive. On startup, the sink
rotates a nonempty file last written in an earlier interval.

`max-age:` expires archives after a finite, nonnegative number of seconds.
The timestamp in the archive name records when the file rotated. A zero
limit expires archives as soon as their age is positive.

Both settings default to `#f`. The sink checks them on incoming messages
and flush timeouts. For example, `interval: 86400 max-age: 432000` rotates
at midnight UTC and retains each archive for up to five more days, subject
to the backlog budget and the time of the next check.

`compress:` maps a path to the resulting path and `compress-suffix:`
defaults to `".gz"`. Use `identity` with an empty suffix to leave files
uncompressed. `accept:` filters records. `write:` receives a buffered
writer and record and must return the number of bytes written.

### Implemented interfaces

The rotating sink implements [`LogSink`](interface.md#logsink),
which extends [`Logger`](interface.md#logger) with `start!` and `stop!`
for managing the destination.

### Procedures

#### new-log-rotate-sink

```scheme def
(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt))
                         events: (events :? Channel := #f))
  => LogSink)
```

If an archive has already been removed when the sink expires it, the sink
continues. If the current log is missing at rotation, the sink opens a new
one. Other failures, including compression errors, still reach the owner.

The optional channel receives rotation notifications. The sink starts when the logging system processes its registration.
