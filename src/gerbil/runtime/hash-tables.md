# Hash tables

Use `make-hash-table` for general keys and values. Choose a specific key
domain for strings, symbols or keywords. A concrete instance of the
`Table` template can also fix the value domain.

A table of page hits illustrates the distinction. The string constructor
selects the key representation, and the `Counts` instance below also requires
every stored count to be a fixnum.

```scheme
(import :gerbil/runtime/hash)
(definstance Counts (Table :string :fixnum))
(def hits (:> Counts (make-hash-table-string)))
(hash-update! hits "/index" (lambda (n) (+ 1 n)) 0)
(hash-ref hits "/index")             ; 1
(hash-ref hits "/missing" #f)        ; #f
(Counts? (hash-copy hits))           ; #t
```

## Types and interfaces

```scheme def
(deftemplate {K V} Table
  (interface ()
    (ref {D} (key : K) (default : D)) => (U V D)
    (set! (key : K) (value : V)) => :void
    (update! {D} (key : K) (proc : (Fn ((U V D)) V)) (default : D)) => :void
    (delete! (key : K)) => :void
    (for-each (proc : (Fn (K V) :t))) => :void
    (copy) => :t
    (new (size-hint :? :fixnum := #f)) => :t
    (clear!) => :void
    (length) => :fixnum))
```

```scheme def
(definstance HashTable (Table :t :t))
(definstance StringTable (Table :string :t))
(definstance SymbolicTable (Table :symbolic :t))
```

`(Table K V)` is the interface template. `HashTable` is its general
`:t`, `:t` instance. `StringTable` fixes the key type to `:string`
and `SymbolicTable` to `:symbolic`. The latter accepts both symbols
and keywords. See [instance selection](../core/templates.md#select)
for `:>` and [interface dispatch](interfaces.md) for adaptation.

`(hash-table? x)` recognizes an existing table wrapper of any instance.
`(is-hash-table? x)` also recognizes an implementation that can satisfy
the protocol. The generic procedures below expect a wrapper. An explicit
conversion such as `(HashTable raw)` can adapt a raw backend. Choosing
a narrower type this way is a promise about existing entries and future
writes through aliases. Adaptation does not copy or scan the storage.

The protocol has `ref`, `set!`, `update!`, `delete!`, `for-each`,
`length`, `copy`, `new` and `clear!` methods. The type of a lookup
default is local to that invocation. A table of fixnums can therefore
return a symbol for a miss while still requiring fixnums for writes.

```scheme def
(interface Locker
  (read-lock!) => :void
  (read-unlock!) => :void
  (write-lock!) => :void
  (write-unlock!) => :void)
```

`Locker` supplies `read-lock!`, `read-unlock!`, `write-lock!` and
`write-unlock!`. Mutexes implement this interface.

## Construction

```scheme def
(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table size: (size #f) seed: (seed #f) test: (test equal?) hash: (hash #f)
                   lock: (lock #f) weak-keys: (weak-keys #f) weak-values: (weak-values #f))
  => Result)
```

All arguments are optional. The default comparison is `equal?`.
`size:` hints at initial capacity. Supply a compatible hash procedure
when using a custom comparison. Equal keys must have equal hashes.
A fixnum seed chooses the hash seed where supported. Weak keys or
values select Gambit storage. `lock:` requests a locked table. A
traversal can hold the read lock while invoking user code, so avoid
reentering a nonrecursive lock from that code.

| Constructor | Key comparison and default instance |
| --- | --- |
| `make-hash-table` | `equal?`, `HashTable` |
| `make-hash-table-eq` | `eq?`, `HashTable` |
| `make-hash-table-eqv` | `eqv?`, `HashTable` |
| `make-hash-table-immediate` | `eq?` with `immediate-hash`, for immediate keys only |
| `make-hash-table-string` | `string=?` with `string-hash`, `StringTable` |
| `make-hash-table-symbolic` | `eq?` with `symbolic-hash`, `SymbolicTable` |

The specialized constructors pass their remaining arguments to the same
storage constructor. The result parameter selects the concrete interface.

```scheme def
(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table-eq . args)
  => Result)
(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table-eqv . args)
  => Result)
(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table-immediate . args)
  => Result)
(def {V :> Result : (Table :string V) := StringTable}
  (make-hash-table-string . args)
  => Result)
(def {V :> Result : (Table :symbolic V) := SymbolicTable}
  (make-hash-table-symbolic . args)
  => Result)
```

## Lookup and update

```scheme def
(def {K V} (hash-clear! (h : (Table K V)))
  => :void)
(def {K V} (hash-get (h : (Table K V)) (key : K))
  => (:- (Maybe V)))
(def {K V} (hash-key? (h : (Table K V)) (key : K))
  => :boolean)
(def {K V} (hash-length (h : (Table K V)))
  => :fixnum)
(def {K V} (hash-put! (h : (Table K V)) (key : K) (value : V))
  => :void)
(def* {K V D} hash-ref
  (((h : (Table K V)) (key : K))
   => (:- V))
  (((h : (Table K V)) (key : K) (default : D))
   => (:- (U V D))))
(def {K V} (hash-remove! (h : (Table K V)) (key : K))
  => :void)
(def* {K V D} hash-update!
  (((h : (Table K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => :void)
  (((h : (Table K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => :void))
```

| Procedure | Result or effect |
| --- | --- |
| `(hash-length h)` | Number of entries |
| `(hash-ref h key)` | Stored value, or an exception recognized by `unbound-key-error?` |
| `(hash-ref h key default)` | Stored value or the supplied default, even if the default is a procedure |
| `(hash-get h key)` | Stored value or `#f`. Use a distinct default with `hash-ref` if `#f` is data |
| `(hash-key? h key)` | Test membership. The implementation uses `absent-value` as a missing sentinel |
| `(hash-put! h key value)` | Insert or replace an entry |
| `(hash-update! h key proc default)` | Store `(proc old)`, using `default` for a missing entry. The default is `#!void` when omitted |
| `(hash-remove! h key)` | Delete an entry |
| `(hash-clear! h)` | Remove all entries |

A table with a known type also supports these
[template extensions](../core/interfaces.md#definterface-extension-method).
The dotted calls use the corresponding procedure directly. For example,
on a `(Table K V)`, `(h.get key)` accepts a `K` and returns a `(Maybe V)`.

| Dotted call | Equivalent procedure call |
| --- | --- |
| `(h.find proc)` | `(hash-find proc h)` |
| `(h.find proc default)` | `(hash-find proc h default)` |
| `(h.fold proc initial)` | `(hash-fold proc initial h)` |
| `(h.get key)` | `(hash-get h key)` |
| `(h.key? key)` | `(hash-key? h key)` |
| `(h.keys)` | `(hash-keys h)` |
| `(h.map proc)` | `(hash-map proc h)` |
| `(h.values)` | `(hash-values h)` |

## Traversal and conversion

```scheme def
(def {K V} (hash->list (h : (Table K V)))
  => (:- (AList K V)))
(def {K V} (hash->plist (h : (Table K V)))
  => (:- (PList K V)))
(def* {K V R D} hash-find
  (((proc : (Fn (K V) R)) (h : (Table K V)))
   => (:- (Maybe R)))
  (((proc : (Fn (K V) R)) (h : (Table K V)) (default-value : D))
   => (:- (U R D))))
(def {K V I R} (hash-fold (proc : (Fn (K V (U I R)) R)) (iv : I) (h : (Table K V)))
  => (:- (U I R)))
(def {K V} (hash-for-each (proc : (Fn (K V) :t)) (h : (Table K V)))
  => :void)
(def {K V} (hash-keys (h : (Table K V)))
  => (:- (List K)))
(def {K V R} (hash-map (proc : (Fn (K V) R)) (h : (Table K V)))
  => (:- (List R)))
(def {K V} (hash-values (h : (Table K V)))
  => (:- (List V)))
```

Traversal order depends on storage. Do not rely on insertion order.
If the traversal must see a snapshot, copy explicitly.

| Procedure | Result or effect |
| --- | --- |
| `(hash-for-each proc h)` | Call `(proc key value)` for each entry |
| `(hash-map proc h)` | Collect the results of `(proc key value)` into a list |
| `(hash-fold proc initial h)` | Accumulate `(proc key value accumulator)`, starting with `initial` |
| `(hash-find proc h default)` | First true result of `(proc key value)`, otherwise the optional default, initially `#f` |
| `hash-keys`, `hash-values` | A list of keys or values |
| `hash->list`, `hash->plist` | An `(AList K V)` or `(PList K V)`, respectively |

`list->hash-table` accepts an association list. `plist->hash-table`
takes alternating keys and values. Both accept constructor options and
offer `-eq`, `-eqv`, `-immediate`, `-string` and `-symbolic` variants.
For example, `(plist->hash-table-symbolic [name: "Gerbil" version: 19])`
builds a `SymbolicTable`. `(list->hash-table! entries h)` and
`(plist->hash-table! entries h)` fill an existing table and return it.
Later entries overwrite earlier ones. An odd property list is an error.
These procedures can use a proven input type to omit repeated store
checks without first traversing the list to validate it.

```scheme def
(def {K V} (list->hash-table! (lst :^ (AList K V)) (h : (Table K V))))
(def {K V} (plist->hash-table! (lst :^ (PList K V)) (h : (Table K V))))
```

```scheme def
(definline {K V :> Result : (Table K V) := HashTable}
  (list->hash-table (lst :^ (AList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (list->hash-table-eq (lst :^ (AList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (list->hash-table-eqv (lst :^ (AList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (list->hash-table-immediate (lst :^ (AList K V)) . args)
  => Result)
(definline {V :> Result : (Table :string V) := StringTable}
  (list->hash-table-string (lst :^ (AList :string V)) . args)
  => Result)
(definline {V :> Result : (Table :symbolic V) := SymbolicTable}
  (list->hash-table-symbolic (lst :^ (AList :symbolic V)) . args)
  => Result)
```

```scheme def
(definline {K V :> Result : (Table K V) := HashTable}
  (plist->hash-table (lst :^ (PList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (plist->hash-table-eq (lst :^ (PList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (plist->hash-table-eqv (lst :^ (PList K V)) . args)
  => Result)
(definline {K V :> Result : (Table K V) := HashTable}
  (plist->hash-table-immediate (lst :^ (PList K V)) . args)
  => Result)
(definline {V :> Result : (Table :string V) := StringTable}
  (plist->hash-table-string (lst :^ (PList :string V)) . args)
  => Result)
(definline {V :> Result : (Table :symbolic V) := SymbolicTable}
  (plist->hash-table-symbolic (lst :^ (PList :symbolic V)) . args)
  => Result)
```

## Copy and merge

```scheme def
(def {H} (hash-copy (h :~ Table::instance? :- H))
  => (:- H))
(def {K V} (hash-merge (h : (Table K V)) . rest)
  => (:- (Table K V)))
(def {K V} (hash-merge! (h : (Table K V)) . rest)
  => (:- (Table K V)))
(def {K V} (hash-merge-right (h : (Table K V)) . rest)
  => (:- (Table K V)))
(def {K V} (hash-merge-right! (h : (Table K V)) . rest)
  => (:- (Table K V)))
(def {H} (hash-new (h :~ Table::instance? :- H))
  => (:- H))
```

`(hash-copy h)` copies the storage shallowly. `(hash-new h)` makes
an empty table of the same kind. Both preserve the concrete interface.
For locked storage, both results use the source's locker.

`(hash-merge first rest ...)` copies the first table and keeps the
leftmost value for each key. `hash-merge-right` keeps the rightmost.
`hash-merge!` and `hash-merge-right!` update and return the first table.
The destination determines the admissible keys and values.

## Low-level tables

`eq-hash` and `eqv-hash` accompany the corresponding equality tests.
`procedure-hash`, `string-hash`, `symbolic-hash` and `immediate-hash`
have narrower input domains. For internal symbol and keyword indexes
`make-symbolic-table` constructs raw storage. The low-level operations
are `symbolic-table-ref`, `symbolic-table-set!` and
`symbolic-table-delete!`. Application code normally uses
`make-hash-table-symbolic` to obtain a table with a checked interface.

`(table-new tab (size-hint #f))` makes an empty native table with the
source table's equality test, hash function, initialization setting and
weakness flags. It expects a Gambit table. Use `hash-new` to retain the
concrete Gerbil interface of a wrapped table.
