# An Introduction to Gerbil

Gerbil is a post modern dialect of LISP with a Scheme core, designed for growing programs.
A few expressions at the REPL can form the basis of a script. As the
program grows, modules define its public API and contracts describe
what clients can rely on. The same source can run under the interpreter
or compile to a native executable.

We'll take a whirlwind tour of Gerbil by counting events. Starting with
a loop over a list of cache hits and misses, we'll count bytes, build a
command-line program and give our counters some behavior. How much of
the program has to change if the events arrive over a network, or if
several threads need to share a counter?

The examples build on one another until a section calls for a fresh
session. If you're here for a particular feature, you can start with
[modules and languages](./module-system.md), [objects and the MOP](./object-system.md),
[types and generated code](./type-system.md) or
[the language guarantees](./type-semantics.md).

## Using Gerbil

After [installing Gerbil](./README.md), try `gxi`, the interpreter.
`gxc` is the compiler. `gerbil` also knows how to create a project, build
it, run its tests, and manage its dependencies. Run `gerbil help` for the
[list of commands](../tools/README.md). [Bach](../dev/bach.md) explains how the
programs fit together.

### Hello, Gerbil

```text
$ gxi
> (displayln "hello, Gerbil")
hello, Gerbil
> (exit)
```

Save the following as `hello.ss`.

```scheme
#!/usr/bin/env gxi
(export main)

(def (main . names)
  (for-each (lambda (name) (displayln "hello, " name))
            (if (null? names) ["Gerbil"] names)))
```

```sh
gxi hello.ss Ada Grace
chmod +x hello.ss
./hello.ss Ada Grace
gxc -exe -o hello hello.ss
./hello Ada Grace
```

All three invocations print two greetings. `main` receives the command
line arguments as strings. The dot in its parameter list collects them
in a list. `export` makes the entry point available to the executable
driver.

For a single file, `gxc -exe` is often all we need. Once the program
spans several modules, we'll use a [build script](#building-the-project)
to describe the library and executable and build both with `gerbil build`.

## Basic Gerbil

### Definitions and bindings

```scheme
(def events ['hit 'miss 'hit 'hit 'miss])
(def (hit? event) (eq? event 'hit))

(def (count-where accept? xs)
  (let loop ((rest xs) (n 0))
    (if (null? rest)
      n
      (loop (cdr rest) (if (accept? (car rest)) (+ n 1) n)))))

(count-where hit? events)             ; 3
(count-where (cut eq? <> 'miss) events) ; 2
```

`def` binds a value or defines a procedure. The familiar Scheme forms
`define` and `define-values` are also available. Square brackets construct a
list of the values of the enclosed expressions. The quotes matter here.
`'hit` is a symbol, `hit` would be a variable. `[x . y]` conses `x`
onto `y`. `[]` is the empty list.

The named `let` binds a local procedure and calls it with the initial
values. The recursive call is in tail position. You can happily use this
idiom for a loop over a few billion events. `cut` makes a procedure with
one argument for each `<>` in the call.

```scheme
(let (n (count-where hit? events))
  (values n (- (length events) n)))  ; 3 and 2

(let* ((hits (count-where hit? events))
       (misses (- (length events) hits)))
  [hits misses])                     ; (3 2)
```

The single-binding form saves a pair of parentheses. Ordinary `let`
evaluates its initializers in the enclosing scope, in unspecified order.
`let*` makes each binding available to the next initializer. Use `begin`
or successive body expressions for effects that must happen in order.
Only `#f` is false. In particular, `0` and `[]` are true.

### Calling conventions

A log processor often starts life with a single input. Then somebody
wants to resume a count, weight the events, and send the output
somewhere else. You can give just the infrequently used knobs names.

```scheme
(def (score events (initial 0) hit: (reward 1) miss: (penalty 1))
  (let loop ((xs events) (n initial))
    (match xs
      ([] n)
      (['hit . rest]  (loop rest (+ n reward)))
      (['miss . rest] (loop rest (- n penalty))))))

(score events)                        ; 1
(score events 10 miss: 3 hit: 2)      ; 10
(apply score [events 10 hit: 2])      ; 14
```

`initial` is an optional positional argument. `hit:` and `miss:` are
keywords. The names `reward` and `penalty` are local to the procedure.
A bare identifier after a keyword makes that argument required.
Default expressions run only for omitted arguments. They can refer to
earlier parameters. Supply the positional arguments first.

For genuinely different calls, give the procedure several arms.
`def*` combines a definition with `case-lambda`.

```scheme
(def* event-count
  ((xs) (length xs))
  ((kind xs) (count-where (cut eq? <> kind) xs)))

(event-count events)                 ; 5
(event-count 'miss events)           ; 2

(defvalues (head tail)
  (values (car events) (cdr events)))

(let (((values n m) (values 3 2))
      (first head))
  [first (+ n m)])                   ; (hit 5)

['start head tail ... 'end]          ; (start hit miss hit hit miss end)
```

You can mix ordinary and multiple-value bindings in a `let`. In a
binding position `_` discards a value. In a bracket expression the
ellipsis splices the preceding list. Compare `[head tail]`, which
has two elements, with `[head tail ...]`, which reconstructs `events`.

### Places

A variable is one place you can put a value. An accessor can name
another.

```scheme
(def buckets (vector 0 0))
(set! (vector-ref buckets 1) 3)
(vector-ref buckets 1)               ; 3

(def (misses) (vector-ref buckets 1))
(def (misses-set! n) (set! (vector-ref buckets 1) n))
(set! (misses) 8)
(misses)                             ; 8
```

For an ordinary procedure `(set! (misses) 8)` expands to
`(misses-set! 8)`. With arguments the new value comes last. A macro
can supply a different expansion for a place. This is how the same
`set!` syntax works for vectors, struct accessors and dotted slot names.

An identifier itself can stand for a place. With `identifier-rules`
we can give a bare name separate expansions for reading and writing.

```scheme
(defsyntax miss-count
  (identifier-rules (set!)
    ((set! _ n) (misses-set! n))
    (id (identifier? #'id) (misses))))

(set! miss-count 9)
miss-count                           ; 9
```

The first rule sees the entire assignment. The guard on the second
rule restricts it to a reference to the name. Both operations still
use the same vector element.

### Patterns

Here is the same loop over a slightly more interesting log. A hit now
carries a byte count.

```scheme
(def log-entries [['hit 120] ['miss] ['hit 80]])

(def (hit-bytes entries)
  (let loop ((rest entries) (total 0))
    (match rest
      ([] total)
      ([['hit n] . more] (loop more (+ total n)))
      ([['miss] . more] (loop more total))
      ([bad . _] (error "bad log entry" bad)))))

(hit-bytes log-entries)              ; 200

(with ([kind size] (car log-entries))
  (cons kind size))                  ; (hit . 120)
```

`match` tries clauses in order. A quoted symbol matches itself, an
identifier binds a variable, and `_` ignores a value. Use `with` for a
destructuring bind when you expect just one shape. A mismatch raises an
exception. If a failure belongs to your protocol, handle it explicitly.

```scheme
(try
  (hit-bytes [['damaged]])
  (catch (e) 'invalid))              ; invalid
```

`match` is useful in argument position too. The `<>` form creates a
one-argument procedure. A pattern can use a predicate to decide whether
to accept a value.

```scheme
(def entry-size
  (match <>
    (['hit (? fixnum? n)] n)
    (['miss] 0)
    (other (error "bad entry" other))))

(map entry-size log-entries)         ; (120 0 80)

(with ((['hit first] (car log-entries))
       (['hit last] (caddr log-entries)))
  (- first last))                    ; 40
```

A `catch` can also have a predicate. Suppose a data source may supply
an invalid size. The checked cast `(: value :fixnum)` raises a contract
violation if the value isn't a small integer.

```scheme
(def (checked-size value)
  (try (: value :fixnum)
       (catch (contract-violation-error? e) #f)))

(checked-size 42)                    ; 42
(checked-size "42")                  ; #f
```

Handlers are tried in order. Other exceptions propagate out of
`checked-size`. A `finally` clause runs on the way out, including when
a handler raises. We'll use it below to release database and HTTP
resources.

### Macros

Suppose we want to count successful evaluations of an expression and
keep its result. For a single pattern and expansion, use `defrule`.

```scheme
(defrule (counted counter expr)
  (let (value expr)
    (set! counter (+ counter 1))
    value))

(let (value 0)
  (let (answer (counted value (+ 40 2)))
    [answer value]))                 ; (42 1)
```

The expansion introduces its own `value` to hold the result. Hygiene
keeps it distinct from the caller's `value`. The `set!` increments the
caller's counter, and the final `value` still yields 42. The expression
runs once. If it raises, the counter stays put.

Use `defrules` when you have several patterns. Let's count either one
event or a whole batch.

```scheme
(defrules count! ()
  ((_ counter)
   (count! counter 1))
  ((_ counter delta)
   (set! counter (+ counter delta))))

(let (hits 0)
  (count! hits)
  (count! hits 12)
  hits)                              ; 13
```

The empty list after `count!` is the list of literal identifiers.
The rules match in order. The first rewrites a one-argument use into
a two-argument use, which the second expands to a `set!`.

`defrules` suffices for pattern-driven rewrites. When the transformer
needs to compute, use `defsyntax` and `syntax-case`. The transformer
runs at expansion time. Put its helpers in `begin-syntax` or import them
with `for-syntax`. See the [macro tutorial](../tutorial/lang/README.md)
for a more ambitious use of this machinery.

### Extending the pattern language

A wire representation is a poor thing to scatter all over a program.
Suppose we want a constructor and a pattern that both understand hit
records, while the actual log still contains two-element lists.

```scheme
(defsyntax-for-match HitRecord
  (syntax-rules ()
    ((_ size) ['hit size]))
  (syntax-rules ()
    ((_ size) ['hit size])))

(def record (HitRecord 64))
(match record
  ((HitRecord n) (* 2 n))
  (else 0))                          ; 128
```

The first transformer runs in a pattern, the second in an expression.
They happen to have identical bodies because the list notation works
in both languages. We can now teach the pattern to read an old format
while the constructor writes a new one.

Here's a macro that does a little work at expansion time. We want
`(fields (hits n) (bytes m))` to construct an association list. The
field names are syntax. Only the values should be evaluated.

```scheme
(begin-syntax
  (def (field-name? stx)
    (or (identifier? stx) (stx-keyword? stx))))

(defsyntax (fields stx)
  (syntax-case stx ()
    ((_ (name value) ...)
     (stx-andmap field-name? #'(name ...))
     #'[(cons 'name value) ...])
    (_ (raise-syntax-error #f "expected (name expression) fields" stx))))

(fields (hits (count-where hit? events)) (bytes (hit-bytes log-entries)))
;; ((hits . 3) (bytes . 200))
```

`#'` quotes syntax, retaining lexical context. The middle expression
of the first clause is a guard. A bad field name is a syntax error
even in code that will never run. The expander calls `field-name?`,
so its definition belongs in `begin-syntax`. The references to `events`
and `log-entries` still belong to the caller. The
[module system](./module-system.md) lets you distribute these two parts
of a program together.

### String Templates

String templates are part of the default Gerbil prelude and need no import.
In a report, for example, you can embed expressions in the text with
`${...}`, much like a JavaScript template literal. The `#` before the
quote marks the string as a template. In an ordinary string, `${` has
no special meaning.

```scheme
(def hits (count-where hit? events))
#"${hits} hits, ${(hit-bytes log-entries)} bytes"   ; "3 hits, 200 bytes"
```

The values appear as `display` shows them. Escapes are those of
strings, plus `\$` for a dollar sign, so `\${` writes a literal `${`.

With a tag after `#$`, the template calls the tag instead. It gets the
list of the texts, then the values, so it can treat each value as it
likes. There is always one more text than there are values.

```scheme
#$list"a ${1} b ${2}"                ; (("a " " b " "") 1 2)
```

A tag can be a macro, which sees the texts at expansion time. This one
turns `key=${value}` pairs into an association list, with no string
left to parse when the program runs:

```scheme
(defrules pairs ()
  ((_ '(key ... last) value ...)
   [(cons 'key value) ...]))

#$pairs"hits=${hits}bytes=${200}"     ; (("hits=" . 3) ("bytes=" . 200))
```

An untagged template with embedded expressions expands to a call to
`string-template`. You can also call this procedure directly to build
a string from any values.

## Modules, libraries, and executable programs

A source file is a module. We'll separate the event counter into a
library that computes frequencies and a command-line program that
reports them. Start in an empty directory with a file called `gerbil.pkg`
containing this declaration.

```text
(package: example prelude: :gerbil/base)
```

The package supplies the prefix for the module names. The prelude makes
the runtime's full set of bindings, including its type declarations,
available to the modules. Use this prelude for the examples that follow.
For a standalone file put `prelude: :gerbil/base` at the top.

```scheme
;; tally.ss
(export frequencies)

(def (frequencies events)
  (let (counts (make-hash-table))
    (for-each
     (lambda (key)
       (hash-put! counts key (+ 1 (hash-ref counts key 0))))
     events)
    counts))
```

```scheme
;; report.ss
(import "tally")
(export main)

(def (main . events)
  (let (counts (frequencies events))
    (for-each
     (lambda (key) (displayln key " " (hash-ref counts key)))
     (hash-keys counts))))
```

The import `"tally"` names a sibling module. The interpreter can load
both modules directly from source.

```text
$ gxi report.ss hit miss hit
hit 2
miss 1
```

The lines can appear in either order. The hash table makes no ordering
guarantee.

### Building the project

We can now compile `report` to a native executable and make `tally`
available to other programs. A build script describes both targets
in Gerbil. Save this one as `build.ss` alongside `gerbil.pkg`,
`tally.ss` and `report.ss`.

```scheme
#!/usr/bin/env gxi
(import :std/build-script)

(defbuild-script
  '("tally"
    (exe: "report" bin: "report")))
```

[`defbuild-script`](../std/build-script.md#defbuild-script) defines the
script's entry point and resolves source paths relative to the build
script. The first target, `"tally"`, names a
library module. The `exe:` entry names the module that exports `main`,
and `bin:` gives the executable its name.

```sh
chmod +x build.ss
gerbil build
.gerbil/bin/report hit miss hit
```

The executable prints the same counts as the interpreted program.
`gerbil build` also places the compiled library in `.gerbil/lib`.
After editing either module, run `gerbil build` again to rebuild the
affected targets.

### Importing the library

The `package: example` declaration gives `tally.ss` its full library
name, `:example/tally`. A client can use that name regardless of where
its own source lives. Prefixes such as `:std/` follow the same convention.

```scheme
(import (only-in :example/tally frequencies)
        (for-syntax :gerbil/expander))
```

Use `only-in`, `except-in`, `rename-in` and `prefix-in` to control the
names you bring into scope. A plain import gives you the exported
bindings, including exported macros. `for-syntax` shifts the import one
phase up so your own transformers can use it. A module can also contain
named submodules. This is handy for keeping a set of expansion helpers
together.

[Getting started](./getting-started.md) shows how to generate a project
and its build script with `gerbil new`, then build and test it.
[The module system](./module-system.md) goes further into library paths,
phases, compiled interfaces, linking and defining your own language.

<a id="objective-gerbil"></a>

## Objective Gerbil

A frequency table records the number of occurrences of each event.
An object can also define how to update and interpret that count.
At the REPL, first evaluate
`(import :gerbil/base)` to use the same bindings as the project. Try the
examples in this section in order.

```scheme
(defstruct Counter (value))
(defclass Named (name))

(def c (Counter 0))
(Counter? c)                         ; #t
(set! (Counter-value c) 2)
(Counter-value c)                    ; 2
(Named-name (Named name: "hits"))    ; "hits"
```

A struct has a positional constructor and a stable prefix of slots.
A class normally takes slot names as keywords and can combine several
superclasses. Both have methods. Here's a dynamic one.

```scheme
(defmethod {bump! Counter}
  (lambda (self delta)
    (set! (Counter-value self) (+ (Counter-value self) delta))
    (Counter-value self)))

{c.bump! 3}                         ; 5
```

The braces ask the receiver's class for a method named `bump!`. If all we
need to do with an object is read a sample, we can name that protocol
independently of the class.

```scheme
(interface Sample
  (read))

(defmethod {read Counter}
  (lambda (self) (Counter-value self))
  interface: Sample)

(def sample (Sample c))
(Sample-read sample)                ; 5
```

`(Sample c)` resolves the implementation and returns an interface
instance that holds on to `c`. The method is bound explicitly to
`Sample`. A dynamic method named `read` alone wouldn't do it.
See [The Gerbil Object System](./object-system.md) for inheritance,
construction, method resolution, and runtime specialization.

## Typed Gerbil

Gerbil is gradually typed. We can add type annotations where they make
a program easier to read, safer or faster. An annotation documents a
contract right where the reader needs it. In the example below,
`(source : Sample)` tells us at a glance that `sample-twice` works with
any implementation of the `Sample` interface.

At compile time, Gerbil can reject calls that provably violate a
contract. When the evidence is inconclusive, a runtime check enforces
the argument contract. The same type information also enables the
compiler to eliminate redundant checks and method lookups.

When the expander knows the receiver's type, you can use
**[dotted access](./type-system.md#dotted-access)**. Here the annotation
`(source : Sample)` lets you write `(source.read)` for `(Sample-read source)`.
The expander selects the interface method from the type. The braces in
`{c.bump! 3}` ask the receiver's class to look up the method at runtime.

```scheme
(def (sample-twice (source : Sample))
  [(source.read) (source.read)])

(sample-twice c)                    ; (5 5)
(sample-twice sample)               ; (5 5)
```

The contract accepts an existing wrapper or adapts an object that
implements the interface. Neither read needs a method name lookup.

The same notation works for slots. With `hit` of type `Hit`, `hit.bytes`
reads the `bytes` slot and `(set! hit.bytes 201)` updates it.

```scheme
(defstruct Hit ((path : :string) (bytes : :fixnum)))

(def (describe (hit : Hit))
  (displayln hit.path " " hit.bytes))

(let (hit (Hit "/index" 200))
  (describe hit)
  hit.bytes)                         ; 200
```

The expander can see the constructor in the initializer, so the `let`
needs no annotation. The compiler does deeper inference later. A fact
discovered that late can't decide how to expand a dot.

A type says what kind of value to expect. A predicate can say more.

```scheme
(def (record-byte (n :~ u8? :- :fixnum))
  => :fixnum
  n)
```

`u8?` checks the range. The assertion tells the compiler what that
check establishes. Only use `:-` when you can justify it.

For a result that depends on the argument, name the type parameter.

```scheme
(def {T} (trace-value (x : T))
  => T
  (displayln "value " x)
  x)

(trace-value "ok")                  ; prints value ok and returns "ok"
```

For a container with an identity of its own, instantiate a template.

```scheme
(definstance Counts (Table :string :fixnum))
(def totals (:> Counts (make-hash-table-string)))
(hash-put! totals "hit" 3)
(hash-get totals "hit")             ; 3
```

`Counts` names a concrete interface. `:>` selects it at construction.
The generic `hash-put!` works with many such instances. The concrete
one knows which keys and values belong in this table.
[The Gerbil Type System](./type-system.md) goes into contracts,
polymorphism, explicit instantiation, and the limits of inference.

<a id="standard-library"></a>

## A whirlwind tour of the standard library

### Iteration

```scheme
(import :std/iter
        :std/format)

(for (n (in-range 3))
  (displayln (format "event %a" n)))
```

[`for`](../std/iter.md#for) consumes an iterator. Here
[`format`](../std/format.md#format) turns each number into a line of text.
`for/collect` collects the body results.
Check the iterator's contract before making a second pass. Iterating
a queue, for instance, drains it by default.

Multiple clauses of `for` advance together and stop when the shortest
input runs out. `for*` nests the loops. Here's a small join of two
sequences, followed by a reduction.

```scheme
(for/collect ((id (in-integers 1)) (event events) when (hit? event))
  [id event])                       ; ((1 hit) (3 hit) (4 hit))

(for/fold (n 0) ((entry log-entries))
  (+ n (entry-size entry)))         ; 200
```

The loop variable can be a pattern. Here we split each record into
its tag and fields, then skip the misses before reading the size.

```scheme
(for/collect ([kind . fields] log-entries unless (eq? kind 'miss))
  (car fields))                     ; (120 80)

(let (it (iter events))
  [(it.next!) (it.next!)])          ; see below
```

An `Iterable` supplies an `Iterator`. Each `next!` advances it and
returns an item or `#!eof`. Beware of the last expression! The order
of evaluation of operands is unspecified. If the order matters, bind
the results with `let*`.

```scheme
(let* ((it (iter events))
       (first (it.next!))
       (second (it.next!)))
  [first second])                   ; (hit miss)
```

To make a new data structure work with these loops, see
[implementing the iterator protocol](./object-system.md#installing-several-methods-together).

### Turning a traversal inside out

Suppose the log is a tree of batches and the entries are its leaves.
You already know how to walk it recursively. There's no need to invent
a stack and a cursor to make the walk into an iterator.
[`in-coroutine`](../std/iter.md#in-coroutine) supplies a `yield` procedure
that produces one element at a time.

```scheme
(def (sizes tree)
  (in-coroutine
   (lambda (yield)
     (def (walk node)
       (match node
         (['batch . children] (for-each walk children))
         (entry (yield (entry-size entry)))))
     (walk tree))))

(def tree ['batch ['hit 120] ['batch ['miss] ['hit 80]]])
(for/collect (size (sizes tree)) size) ; (120 0 80)
```

Each `yield` suspends the traversal, including the pending recursive
calls. Asking for the next element resumes it. The iterator uses
continuations and runs in the consuming thread. The body doesn't need
to know whether the consumer is folding, collecting or stopping after
the first hit.

### A queue that knows what it holds

The `for` family accepts a type annotation after the sequence
expression. In `(hit pending : Hit)`, the annotation applies to each
item the iterator yields. It lets the expander resolve `hit.path`
and `hit.bytes` in the loop body.

```scheme
(import :std/struct/queue)

(definstance Pending (QueueOf Hit))
(def pending (Pending))
(enqueue! pending (Hit "/index" 120))
(enqueue! pending (Hit "/logo" 80))

(queue-length pending)               ; 2
(for/collect (hit pending : Hit)
  [hit.path hit.bytes])              ; (("/index" 120) ("/logo" 80))
(queue-empty? pending)               ; #t
```

The same `enqueue!` and `for/collect` that operate on an ordinary
[`Queue`](../std/struct/queue.md) work on `Pending`. The queue checks
what gets put into it.
The iterator decides how to take things out. For a snapshot, use
`queue->list` before iterating.

### Streams and bytes

The core has Scheme ports. [`:std/io`](../std/io.md) gives you
[interfaces for moving bytes](../std/io/interface.md), including
`Reader`, `Writer`, and buffered variants. This is the
interface machinery from above doing real work.

```scheme
(import :std/io/file
        :std/io/interface)

(def (prefix path)
  (call-with-file-reader path
    (lambda (reader)
      (let* ((buf (make-u8vector 16))
             (n (reader.read buf 0 16 1)))
        (subu8vector buf 0 n)))))
```

Try `(prefix "hello.ss")` on the script from the beginning of the tour.
The reader is lent to the procedure and closed on exit. One read may
supply fewer than sixteen bytes. Only the returned prefix belongs to
this read. [`call-with-file-reader`](../std/io/file.md#call-with-file-reader)
declares the type of the procedure it accepts. That's where the
expander gets the type of `reader`, even
though the call leaves the optional `flags:` argument out.

### Regular expressions

Suppose a service writes one event per line. We want to count hits and
sometimes extract the byte count. Compile the pattern once at module
initialization and reuse it across the log.

```scheme
(import :std/text/rx)

(def hit-line (compile-rx "^hit ([0-9]+)$"))

(rx-match? hit-line "miss")          ; #f
(rx-match? hit-line "hit 120")       ; #t
(rx-search hit-line "hit 120")       ; ("hit 120" "120")

(def (line-bytes line)
  (match (rx-search hit-line line)
    ([_ digits] (string->number digits))
    (else 0)))

(line-bytes "hit 120")               ; 120
```

By default, [`:std/text/rx`](../std/text/rx.md) matches a fixed pattern in time
linear in the input length. It builds and caches transitions as it reads
the input. Use `rx-match?` when a yes or no is enough. When you need the
groups, call `rx-search` directly. It already checks for a match before
doing the extra work of recovering the captures.

By default, a dot matches one Unicode character. For a string,
[`rx-match`](../std/text/rx.md#rx-match) reports UTF-8 byte offsets.
Use [`bytes: #t`](../std/text/rx.md#patterns-of-bytes) on `compile-rx`
to match individual bytes instead.

The [pattern language](../std/text/rx.md#syntax) includes lookahead and
lookbehind. A lookahead can check the unit after a number without including
it in the result.

```scheme
(rx-search (compile-rx "[0-9]+(?= bytes)") "hit 120 bytes") ; ("120")
```

To recognize a duplicated word, enable [bounded backtracking](../std/text/rx.md#backreferences).
Here the second word must match the text captured by the first group.
The search raises `RxLimitExceeded` if it exhausts its step budget.

```scheme
(def repeated-word (compile-rx "^([a-z]+) \\1$" backreferences: 10000))
(rx-match? repeated-word "hit miss") ; #f
(rx-search repeated-word "hit hit")  ; ("hit hit" "hit")
```

For character offsets, replacement and splitting, see the external [`:clan/pregexp` package](https://git.cons.io/mighty-gerbils/gerbil-pregexp).

### JSON and XML

Use [`:std/encoding/json`](../std/encoding/json.md) to read a log received from another program.
For these events a list of arrays maps directly to our pattern language.

```scheme
(import :std/encoding/json)

(def (parse-log str)
  (map (match <>
         (["hit" (? fixnum? n)] (HitRecord n))
         (["miss"] ['miss])
         (other (error "bad input" other)))
       (string->json str)))

(def received (parse-log "[[\"hit\",120],[\"miss\"],[\"hit\",80]]"))
(hit-bytes received)                 ; 200
(json->string (map entry-size received)) ; "[120,0,80]"
```

By default, JSON objects become [wrapped association lists](../std/list/walist.md) (`WrappedAList`)
with string keys, arrays become lists, and `null` becomes `#!void`. The
wrapper keeps an empty object `{}` distinct from an empty array `[]`.

```scheme
(import :std/list/walist)
(walist->list (string->json "{\"bytes\":200}")) ; (("bytes" . 200))
```

To read objects as hash tables, set `object-as-hash:` in the reader options.

```scheme
(def response
  (string->json "{\"bytes\":200}" (JSONReadOptions object-as-hash: #t)))
(hash-ref response "bytes")          ; 200
```

The [XML reader](../std/text/markup/xml.md#read-xml) returns typed nodes.
We can follow a chain of slots straight from the result of a library call.

```scheme
(import :std/text/markup/xml)

(let (doc (read-xml "<stats xmlns='urn:cache' bytes='200'/>"))
  [doc.root.name.uri
   doc.root.name.local
   (xml-element-attribute-value doc.root "bytes")])
;; ("urn:cache" "stats" "200")
```

The namespace on the element and the unqualified attribute are
different. The attribute's value is still text. Validate and convert
it at the point where it enters the numerical part of the program.

### Threads, channels and actors

To separate the producer from the consumer, use a [channel](../std/sync/channel.md).
Here the producer gets at most two entries ahead. Try it with a much larger
batch. The amount of queued work stays bounded.

```scheme
(import :std/sync/channel)

(definstance HitChannel (ChannelOf Hit))

(def (total-bytes hits)
  (def ch (HitChannel 2))
  (def producer
    (spawn
     (lambda ()
       (try
         (for-each (cut channel-put ch <>) hits)
         (finally (channel-close ch))))))
  (let loop ((n 0))
    (let (hit (channel-get ch))
      (if (eof-object? hit)
        (begin (thread-join! producer) n)
        (loop (+ n (Hit-bytes hit)))))))

(total-bytes [(Hit "/a" 120) (Hit "/b" 80)]) ; 200
```

Closing the channel lets the consumer drain it and see EOF.
Joining the producer also reports a failure in the producer. If you
change the consumer to allow an early exit, arrange for a blocked
producer to wake up as well.

For a request and a correlated reply, use the [actor protocol](../std/actor.md).
This one-shot actor accepts a batch under a particular protocol name.

```scheme
(import :std/actor)

(def protocol-id "/example/tally/v1")
(def worker
  (spawn
   (lambda ()
     (<- protocol: protocol-id
         (['count . entries] (--> (hit-bytes entries)))))))

(def answer
  (->> (LocalActor worker) ['count . log-entries] protocol-id timeout: 2))
(thread-join! worker)
answer                               ; 200
```

`<-` selects a message and matches its payload. `-->` replies to that
request. `->>` waits for the corresponding reply, with a timeout in
seconds. A timeout ends the wait. The recipient may still be working,
so a retry can repeat an operation that has already taken effect.

For a long-lived actor, keep the state in the arguments of a receive
loop. The same operation can serve both a producer that sends updates
and a client that needs the new total.

```scheme
(def (tally-loop)
  (let loop ((n 0))
    (<- protocol: protocol-id
        (['add delta]
         (let (total (+ n delta))
           (-->? total)
           (loop total)))
        (['stop] (void)))))

(def counter-thread (spawn tally-loop))
(def counter (LocalActor counter-thread))
(-> counter ['add 3] protocol-id)
(->> counter ['add 2] protocol-id timeout: 2) ; 5
(-> counter ['stop] protocol-id)
(thread-join! counter-thread)
```

`->` sends the first update without waiting for a reply. `-->?` replies
only when the sender requested one. The actor processes the two updates
from this sender in order. It alone owns the count, so the increment
needs no lock.

A `LocalActor` addresses a thread in this process. A remote handle
also needs an actor host, a transport and a serialization agreement.

### Distributed actors with ensembles

Suppose the log lives on another machine. We can send a request to an
actor there and bring back just the byte count. Try this with the
`dev` server from the [Ensemble tutorial](../tutorial/ensemble/README.md)
and its operator agent running.

Open `gerbil ensemble console` and enter `(repl "dev")`. At the
`dev>` prompt, import the actor library with `,(import :std/actor)`.
Give the protocol a name we'll also use in the workstation console:

```scheme
(def proto:/example/tally "/example/tally/v1")
```

The actor starts with 200 bytes already counted. Each new hit adds its
byte count to the running total.

```scheme
(let (total 200)
  (register-actor! "/example/tally")
  (displayln "tally ready")
  (force-output)
  (let/cc stop
    (while #t
      (<- protocol: proto:/example/tally
          (['total] (--> total))
          (['hit bytes]
           (set! total (+ total bytes))
           (--> total))
          (['stop] (--> 'stopped) (stop (void)))))))
```

Once `tally ready` appears, open `gerbil ensemble console --ephemeral`
in a second terminal. This prompt runs on the workstation, so evaluate
the same protocol definition here. Resolve `dev` to its host identity
and address the actor by its registered name. Use
[`service-request`](../std/ensemble/client/interface.md#service-request)
to send each request and wait for its reply.

```scheme
(import :std/actor (only-in :std/ensemble/client/interface service-request))

(def tally (Handle (console-peer (current-ensemble-client) "dev")
                   "/example/tally"))
(service-request tally ['total] proto:/example/tally)  ; 200
(service-request tally ['hit 64] proto:/example/tally) ; 264
(service-request tally ['total] proto:/example/tally)  ; 264
```

Approve the console's requests for connection, actor transport and
`/example/tally/v1` authority when the agent prompts. The last query
returns 264 because the same actor on `dev` handled all three messages.
When you're finished, stop it from the workstation. The first terminal
then returns to the `dev>` prompt.

```scheme
(service-request tally ['stop] proto:/example/tally) ; stopped
```

### Working with SQL databases

With [SQLite](../std/db/sqlite.md) support enabled, try the following
in a fresh session with `:gerbil/base`. [`new-db`](../std/db/db.md#new-db)
wraps the SQLite driver in a connection that implements Gerbil's
[`DB` interface](../std/db/interface.md).
This time the database owns the rows.

```scheme
(import :std/db/sqlite :std/db/db :std/db/interface :std/iter)

(def (large-hits minimum)
  (let (db (new-db (sqlite-open ":memory:")))
    (try
      (db.exec! "CREATE TABLE hits (path TEXT, bytes INTEGER)" [])
      (for (row [["/index" 120] ["/logo" 80]])
        (db.exec! "INSERT INTO hits VALUES (?, ?)" row))
      (let (stmt (db.prepare "SELECT path, bytes FROM hits WHERE bytes >= ?"))
        (try
          (stmt.bind! [minimum])
          (for/collect (row (stmt.query)) row)
          (finally (stmt.close))))
      (finally (db.close)))))

(large-hits 100)                     ; (#("/index" 120))
```

The query binds data separately from the SQL text. `for/collect`
consumes the rows while the statement is live. Returning the iterator
from inside this `try` would close the statement before the caller
got to the first row.

### An HTTP round trip

Here's a complete loopback example. Start in a fresh session with
`:gerbil/base` and a free port 18081. The [HTTP client](../std/net/http/client.md)
and [server](../std/net/http/server.md) both use
the name `Request`. Prefixing one import makes their roles explicit.

```scheme
(import :std/log
        :std/net/http/server
        (prefix-in :std/net/http/client client.)
        :std/encoding/json)

(def (stats (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "application/json"))
              (json->u8vector [120 0 80])))

(def (round-trip)
  (let (server
        (new-http-server
         (ServerConfig
          log: (stderr-log-sink)
          listen: ["inet4:127.0.0.1:18081"]
          mux: (new-static-mux path: "/stats" (new-closure-handler stats)))))
    (server.start!)
    (try
      (let (req (client.http-get "http://127.0.0.1:18081/stats"))
        (try
          [(client.Request-status req)
           (u8vector->json (client.Request-content req))]
          (finally (client.Request-close req))))
      (finally (server.stop!)))))

(round-trip)                         ; (200 (120 0 80))
```

The mux chooses a handler by path. The handler sets the status,
headers and body. The client owns the request until it closes it,
including when decoding the response fails. In a long-running service
the server would outlive many requests.

The server's `log:` option takes a log sink. Here `stderr-log-sink`
from [`:std/log`](../std/log.md) directs the server's log messages to standard error.
See the [httpd tutorial](../tutorial/httpd/README.md) for a more in-depth example
of building a small blog and deploying it with multiple workers.

### Data and services

The same counter can form the core of a service that reads events
from a log, stores totals in a database and serves reports over HTTP.
The standard library provides modules for each of these tasks, as
well as the tools to coordinate them.

| Task | Start with |
| --- | --- |
| Match text without backtracking | [`:std/text/rx`](../std/text/rx.md) for repeated searches, captures and byte offsets |
| Use character offsets, replacement or splitting | The external [`:clan/pregexp` package](https://git.cons.io/mighty-gerbils/gerbil-pregexp) |
| Format a report | [`:std/format`](../std/format.md) |
| Exchange JSON | [`:std/encoding/json`](../std/encoding/json.md) |
| Serialize Gerbil values | [`:std/serde/marshal`](../std/serde/marshal.md) and [`:std/serde/unmarshal`](../std/serde/unmarshal.md) |
| Interpret binary representation tags | [`:std/serde/binary`](../std/serde/binary.md) |
| Read or write markup | [`:std/text/markup/xml`](../std/text/markup/xml.md) and [`:std/text/markup/html`](../std/text/markup/html.md) |
| Talk HTTP or WebSockets | [`:std/net/http/client`](../std/net/http/client.md), [`:std/net/http/server`](../std/net/http/server.md), [`:std/net/websocket`](../std/net/websocket.md) |
| Query a database | [`:std/db/interface`](../std/db/interface.md) with [`:std/db/sqlite`](../std/db/sqlite.md) or [`:std/db/postgresql`](../std/db/postgresql.md), plus [`:std/db/connpool`](../std/db/connpool.md) |
| Parse a command line | [`:std/cli/getopt`](../std/cli/getopt.md) |
| Log application events and diagnostics | [`:std/log`](../std/log.md) |
| Hash data or authenticate messages | [`:std/crypto/digest`](../std/crypto/digest.md) and [`:std/crypto/hmac`](../std/crypto/hmac.md) |
| Organize work | [`:std/struct/queue`](../std/struct/queue.md), [`:std/struct/pqueue`](../std/struct/pqueue.md) and [`:std/struct/deque`](../std/struct/deque.md) |
| Coordinate threads | [`:std/sync/channel`](../std/sync/channel.md) and [`:std/sync/rwlock`](../std/sync/rwlock.md) |
| Exchange messages between actors | [`:std/actor`](../std/actor.md) |
| Work with dates, clocks, and deadlines | [`:std/time/date`](../std/time/date.md), [`:std/time/time`](../std/time/time.md) and [`:std/time/timeout`](../std/time/timeout.md) |
| Start processes and work with files | [`:std/os/process`](../std/os/process.md) and [`:std/os/file`](../std/os/file.md) |

### Scripts and the shell

Gerbil scripts can combine library procedures with external commands.
The `$` macro from [`:std/shell`](../std/shell.md) accepts literal command arguments and
Gerbil expressions. A comma evaluates the expression that follows it.

```scheme
(import :std/shell)

(def path "access log")
($ wc -l ,path)
```

`wc` receives `access log` as a single argument. Use `,@` to splice a list
of arguments.

### Foreign code

Gerbil's foreign function interface lets you call C libraries directly
in the same process. The [`:std/ffi`](../std/ffi.md) module provides `def-C-lambda` to
bind an existing C function and `def-C` to embed a C expression in a
typed Gerbil procedure.

```scheme
(import :std/ffi)
(export c-sqrt)

(C-include "<math.h>")
(def-C-lambda c-sqrt (double) double "sqrt")
```

The binding follows the C prototype `double sqrt(double)`. Compile the
module for the C target, then import it into a script or the REPL to
call `(c-sqrt 25.0)`. See [Calling C from Gerbil](./ffi.md) for a
complete example.

## Packages

A package is a unit of distribution. The [event counter](#building-the-project)
is already a small package. A shell script can invoke `report`, while
a log analyzer can import `frequencies` and work with the counts directly.

To explore the library at the REPL, run `gerbil env gxi` in the
directory containing `gerbil.pkg`. This starts the interpreter in the
project's environment, so its module search path includes `.gerbil/lib`.

```text
$ gerbil env gxi
> (import :example/tally)
> (hash-ref (frequencies '(hit miss hit)) 'hit)
2
> (exit)
```

A package can publish any number of modules this way.
The package manager uses the repository name to fetch the code. Clients
import individual modules by their [library names](./module-system.md#files-and-library-names).

Use `gerbil pkg search keyword` to find packages and `gerbil pkg list`
to list installed packages. When a project depends on another package,
`gerbil deps -a` records its repository name in `gerbil.pkg`. Commit that
file along with `build.ss` and the sources. From a fresh checkout,
`gerbil deps -i` installs the recorded dependencies and `gerbil build`
builds the project. See
[the package manager](./package-manager.md) for selecting versions,
linking a local checkout and publishing a package.

## Where to go from here

We began with a question about how much of an event counter has to
change as the program grows. The short answer is that the counting
logic can stay remarkably small. Once `parse-log` turns JSON into the
records that `hit-bytes` expects, the same procedure can count bytes
at the REPL, in a command-line tool or in an actor. A module gives
those callers a common API. Types and contracts make its assumptions
explicit and give the compiler opportunities to eliminate checks.

To bring the examples together, try serving a live count at `/stats`.
Teach `tally-loop` to handle a `['total]` message by replying with the
current count and resuming the loop. Each HTTP handler can then ask the actor
for a snapshot while other threads continue to send updates.

The [tutorials](../tutorial/README.md) explore larger projects, from
building a [key-value store](../tutorial/kvstore/README.md) to designing
[a custom language](../tutorial/lang/README.md).

As you work on your own programs, the [Gerbil Reference](../reference.md)
covers the [core prelude](../gerbil/core/README.md) and
[runtime](../gerbil/runtime/README.md). The
[standard library](../std/README.md) is organized by task.
The [development chapters](../dev/README.md) cover
[building](../dev/build.md), [testing](../dev/test.md),
[debugging](../dev/debug.md), [profiling](../dev/profiler.md)
and [optimizing](../dev/optimizing.md) your programs.
