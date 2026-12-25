# Shared memory

Map one file into several processes and use it as a vector of 64-bit cells,
which every process reads and changes atomically, with no locks. Only opening
a file locks it, while it is sized and set up.

```scheme
(import :std/os/shared-memory)
```

The module needs a POSIX system with `mmap` (Linux, the BSDs, macOS) and a C
compiler with the GCC atomic builtins (GCC, Clang). It is not available in
JavaScript.

## Overview

Gambit runs Scheme on one core per process, so a program that uses every core
runs several processes: several copies of one server on one port
(`SO_REUSEPORT`), for instance. State they must agree on, such as how many
requests a client has made, has to live outside any one of them. This module
gives them a small, fixed-size table of numbers in memory they all map. The
HTTP server's [rate limit](../net/http/server/handlers/rate-limit.md#shared)
and [ban](../net/http/server/handlers/ban.md) handlers keep their counts and
bans in one.

Only numbers live there, never Scheme objects: each cell holds a fixnum, from
−2^60 to 2^60 − 1 on 64-bit Gambit, so no value read is ever a bignum. A cell
changes atomically, with the processor's own instructions: a read never sees
half of a write, and compare-and-swap and add are safe when several processes
change the same cell at once.

```scheme
(import :std/os/shared-memory)

;; one process makes it, 1024 cells of 0
(def m (open-shared-memory "/dev/shm/myapp-counts" cells: 1024))
;; the others map it as it is
(def m2 (open-shared-memory "/dev/shm/myapp-counts"))

(shared-memory-add! m 7 1)        ; => 1
(shared-memory-ref m2 7)          ; => 1
(shared-memory-cas! m2 7 1 10)    ; => #t
(shared-memory-ref m 7)           ; => 10
(close-shared-memory! m)
(close-shared-memory! m2)
```

### Changing a cell from what it holds

To change a cell by a rule of your own, read it, compute the new value, and
store it with [`shared-memory-cas!`](#shared-memory-cas), trying again when
another process changed the cell in between:

```scheme
;; keep the largest value seen in cell i
(def (shared-memory-max! m i v)
  (let loop ()
    (let (old (shared-memory-ref m i))
      (unless (or (>= old v) (shared-memory-cas! m i old v))
        (loop)))))
```

Several numbers that must change together do not fit this model: pack them
into one cell (a count in its low bits and a time above it, say), or keep
them in a process of their own.

### The file

On Linux, put the file under `/dev/shm`: it is memory, never written to a
disk, and the processes of a container share it. Any path works elsewhere,
though a file on a disk is written back from time to time.

The file outlives the processes, and its cells with it: a program that
starts again finds the values it left. The process that made it deletes it
when none needs it, with `delete-file`. The file is created with mode `0600`,
for the processes of its user only.

### Opening it from several processes

Every process may open the file with `cells:`; whichever comes first creates
it. An open locks the file (`flock`) from before it reads the file's size until
it returns, so two processes never size it at once: a file is grown, never
shrunk, and the larger request is the size that stays. A process asking for
fewer cells than the file has maps only those.

A table that must be set up once, or that has a layout of its own, does that
in `setup:`, which runs while the file is still locked and is told whether the
file was new. With `grow: #f`, an existing file is mapped as it is, so `setup`
can refuse one of another kind or size before anything in it has changed:

```scheme
(def magic 4242)

(def (open-table path slots)
  (open-shared-memory path cells: (+ 2 slots) grow: #f
    setup: (lambda (m new?)
             (cond
              (new?
               (shared-memory-set! m 1 slots)
               (shared-memory-set! m 0 magic))
              ((not (and (= (shared-memory-length m) (+ 2 slots))
                         (= (shared-memory-ref m 0) magic)))
               (error "not a table of this size" path))))))
```

A process opening the file while another holds its lock waits, and all of it
with it: Gambit's threads run on one system thread. Keep `setup` short, and do
not open shared memory inside it.

### The mapping

The memory is mapped until [`close-shared-memory!`](#close-shared-memory);
the garbage collector does not unmap it. A process maps at most 256 at once.

## Exports

| Binding | Purpose |
| --- | --- |
| [`shared-memory`](#shared-memory), [`shared-memory?`](#shared-memory), [`shared-memory-path`](#shared-memory), [`shared-memory-length`](#shared-memory) | The mapping, its path and its number of cells. |
| [`close-shared-memory!`](#close-shared-memory) | Unmap a file. |
| [`open-shared-memory`](#open-shared-memory) | Map a file, making it if asked. |
| [`shared-memory-add!`](#shared-memory-add) | Add to a cell. |
| [`shared-memory-cas!`](#shared-memory-cas) | Change a cell from the value given. |
| [`shared-memory-ref`](#shared-memory-ref) | Read a cell. |
| [`shared-memory-set!`](#shared-memory-set) | Write a cell. |

## Reference

### Types and templates

#### shared-memory

```scheme def
(defstruct shared-memory
  ((handle :- :fixnum)
   (path   :- :string)
   (length :- :fixnum)
   (open?  :- :boolean))
  final: #t)
```

```scheme def
(shared-memory? obj)
(shared-memory-path m)
(shared-memory-length m)
```

A mapping, as [`open-shared-memory`](#open-shared-memory) returns it: the
path it was opened with, and its number of cells. Make one only with
`open-shared-memory`. A value built by hand reaches no memory outside a
mapping: its reads give 0 and its writes do nothing.

### Procedures

#### close-shared-memory!

```scheme def
(def (close-shared-memory! (m : shared-memory))
  => :void)
```

Unmap `m`. Closing it again does nothing, and its cells cannot be used after.
The file stays, for the other processes. Raises `OSError` when the system
fails to unmap it.

#### open-shared-memory

```scheme def
(def (open-shared-memory (path : :string)
                         cells: (cells : :fixnum := 0)
                         grow: (grow? : :boolean := #t)
                         setup: (setup : (Maybe :procedure) := #f))
  => shared-memory)
```

Map the file at `path`. Every process that maps the same path sees the same
cells.

- With `cells`, the file is created when missing, with that many cells of 0.
  A smaller file is grown to that many, the new cells 0; with `grow: #f` it is
  mapped as it is. A file is never shrunk: one already larger keeps its size,
  and only its first `cells` cells are mapped.
- Without, an existing file is mapped whole: its size must be a positive
  multiple of 8 bytes.

The file is locked from before its size is read until the procedure returns;
another process opening it waits (see
[Opening it from several processes](#opening-it-from-several-processes)).
`setup`, when given, is called as `(setup m new?)` while the lock is held:
`m` is the mapping, and `new?` is `#t` when the file had no cells before this
open. When `setup` raises, `m` is unmapped and the exception passes on.

Raises `OSError` when the file cannot be opened, locked or mapped (a missing
file without `cells`, a size not a multiple of 8, permissions, or 256 mappings
already open), and `ContractViolation` for a negative `cells`.

#### shared-memory-add!

```scheme def
(def (shared-memory-add! (m : shared-memory) (i : :fixnum) (n : :fixnum))
  => :fixnum)
```

Add `n` to cell `i`, atomically, and return its new value. A sum past the
fixnums raises `ContractViolation`; the cell keeps that sum, as the
processor wrote it.

#### shared-memory-cas!

```scheme def
(def (shared-memory-cas! (m : shared-memory) (i : :fixnum) (old : :fixnum) (new : :fixnum))
  => :boolean)
```

Set cell `i` to `new` if it holds `old`, atomically; `#t` when it did, `#f`
when the cell held something else and was left as it is.

#### shared-memory-ref

```scheme def
(def (shared-memory-ref (m : shared-memory) (i : :fixnum))
  => :fixnum)
```

The value of cell `i`, counted from 0. The read sees every write that came
before it in another process's order of events (acquire order). A value
outside the fixnums raises `ContractViolation`: a sum that
[`shared-memory-add!`](#shared-memory-add) stored past them, or a value
another program wrote.

#### shared-memory-set!

```scheme def
(def (shared-memory-set! (m : shared-memory) (i : :fixnum) (v : :fixnum))
  => :void)
```

Write `v` to cell `i`, atomically (release order: a process that reads it
also sees the writes made before it).

Every operation on a cell raises `ContractViolation` for an index out of
range or a closed mapping.
