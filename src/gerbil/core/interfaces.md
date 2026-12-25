# Interfaces

An interface declares a set of callable operations. A class can implement
the protocol without inheriting from another implementation or declaring
the relationship in its class definition. The caller chooses the protocol.
The implementation supplies methods specialized for its own representation.

The following examples build on one another in a single module.

## Declaring a protocol {#interface}

```scheme
(interface Readable
  (reading) => :fixnum)
```

Write a method name followed by its formals inside the parentheses.
Write its result declaration after the closing parenthesis. The
receiver is implicit. This example declares one operation, `reading`,
that takes no additional arguments and returns a fixnum.

```text
(interface Name
  (method formal ...) => Result
  (other-method formal ...))
(interface (Name Parent ...)
  (method {T ...} formal ...) => Result)
```

The result declaration is optional. Formals can include contracts,
defaults, keywords and a dotted rest tail. A method can bind its own
type parameters. In `(fetch {D} (key : K) (default : D)) => (U V D)`
the default type is selected independently on each call. The enclosing
[interface template](templates.md) supplies `K` and `V`.

## Implementing a method

```scheme
(defstruct Meter ((value : :fixnum)))
(defmethod {reading Meter}
  (lambda (self) self.value)
  interface: Readable)

(def m (Meter 4))
(def view (Readable m))
```

`interface: Readable` registers the method under the protocol's
qualified selector. The implementation receives the original `Meter`
as its first argument. It can read `self.value` because `defmethod`
supplies the receiver type. For an inline interface implementation the
expander supplies the complete declared method signature. An existing
procedure used as the implementation retains its own signature, which
the compiler checks for compatibility when available.

An ordinary dynamic method with the same spelling can coexist with
the interface method.

```scheme
(defmethod {reading Meter}
  (lambda (self) ['ticks self.value]))

{m.reading}                          ; (ticks 4)
(m.Readable::reading)                ; 4
```

Omitting `interface:` registers only a dynamic method. Its presence does
not satisfy the interface. Independent protocols can therefore choose
the same spelling with different meanings and result types.

## Adapting and testing a value

| Expression | Result |
| --- | --- |
| `(Readable? m)` | `#f`. The meter itself is an implementation |
| `(is-Readable? m)` | `#t`. The meter can supply every required method |
| `(Readable? view)` | `#t`. The view is an instance of the interface |
| `(eq? view (Readable view))` | `#t`. Reusing an existing view preserves identity |
| `(make-Readable m)` | A wrapper over the meter, equivalent to `(Readable m)` |
| `(try-Readable 42)` | `#f` if the value cannot implement the protocol |

`Readable` raises a cast error on a failed adaptation. Use `try-Readable`
when failure is an ordinary alternative and you need the resulting view.
Testing with `is-Readable?` first and then casting repeats part of the work.

The generated `Readable::t` is the wrapper's class descriptor.
`Readable::interface` is the protocol descriptor used by the
[runtime cast and resolution procedures](../runtime/interfaces.md).
They serve different roles even though both belong to the same declaration.

## Calling an operation

```scheme
(def (read-gauge (g : Readable))
  (g.reading))

(read-gauge m)                       ; 4
(Readable-reading view)              ; 4
(map Readable-reading [view view])   ; (4 4)
```

* For repeated use, accept a `Readable` or bind a view once. A checked
  argument adapts the object at the boundary. `(g.reading)` then uses
  the known method slot in the wrapper.
* For one call, `(m.Readable::reading)` resolves the prototype and the
  actual receiver together. A compiled call can dispatch directly
  without allocating a separate wrapper.
* `Readable-reading` also works as a first-class procedure. An operator
  occurrence can expand inline. Passing the name to `map` selects its
  callable entry.

The wrapper stores a reference to the original object. Mutations of that
object are visible through previously acquired views. Compiled interface
methods are specialized at runtime when the prototype for an implementing
class is prepared. This allows slot operations on the receiver to use
its concrete layout. Invoking a method on a view requires no fresh lookup
by selector name.

## Extending a protocol

```scheme
(interface (Adjustable Readable)
  (adjust! (delta : :fixnum)) => :fixnum)

(defmethod {adjust! Meter}
  (lambda (self delta)
    (set! self.value (fx+ self.value delta))
    self.value)
  interface: Adjustable)

(def (advance! (m : Adjustable))
  (m.adjust! 3)
  (m.reading))

(advance! m)                         ; 7
(Readable-reading view)              ; 7
```

The derived interface includes the parent operations. `Meter` already
implements `Readable`, so it only needs the new operation. When resolving
an inherited method the runtime tries the derived protocol's selector
first, then the declaring parents in precedence order. A conflicting
signature for an inherited selector is an expansion error.

### Who checks the arguments?

In `(m.adjust! 3)`, the checked call must establish the domain of
`delta`. Here the literal already proves it. An unknown value reaching
that entry must pass a fixnum test before the implementation can rely
on it. The injected signature lets the implementation use `delta` as
a fixnum. The implementation is responsible for its declared result.

The raw implementation obtained through low-level method lookup may
assume the checks have happened. The word “checked” in `checked-method-ref`
refers to finding a method. It gives no guarantee that a later call
through the returned procedure enforces the interface contract.

## Extension methods {#definterface-extension-method}

```scheme
(definterface-extension-method Readable (above? self (limit : :fixnum))
  => :boolean
  (> (self.reading) limit))

(Readable-above? view 6)             ; #t
```

An extension method is a procedure written against an existing interface.
Its signature includes an explicit receiver. It adds a derived operation
without changing the wrapper layout or imposing a new requirement on
implementations. Use an inherited protocol when implementations must
supply new behavior.

For a receiver of known type, `(view.above? 6)` calls the same procedure
as `(Readable-above? view 6)`. The expander resolves the selector against
the receiver's interface, so a prefixed import or an unrelated local
`Readable` cannot redirect the call.

An extension may live in a separate module. Import its provider at runtime,
directly or through another dependency. A syntax-only import does not make
the extension available to compiled code. An ordinary interface method
always takes precedence over an extension.

The nearest provider wins. For example, if you import A and B, and B
privately imports C, an extension from A takes precedence over one from C.
Two paths to the same provider count once. If distinct providers tie at
the shortest distance, the dotted call is ambiguous. Import the procedures
under distinct names and call the one you want explicitly.

Nested modules can use extensions imported by an enclosing module. At
the REPL, dotted lookup has access to loaded providers, including inside
a module entered interactively. Reloading a provider replaces its previous
declaration for the same selector.

### Extending an interface template

In the declaration below, `K` and `V` are fresh type parameters bound by
the extension. The receiver has type `(Table K V)`. To extend one
concrete type, use its instance name, such as `Counts`. Writing
`(Table :symbol :fixnum)` in place of the parameter list is an error.

```scheme
(definterface-extension-method (Table K V) (lookup-or self (key : K) (fallback : V))
  => (:- V)
  (self.ref key fallback))

(definstance Counts (Table :symbol :fixnum))
(def (hits (counts : Counts))
  (counts.lookup-or 'hits 0))
```

This defines the parametric procedure `Table-lookup-or`. Both a concrete
`Counts` receiver and a generic `(Table K V)` receiver can use the dotted
form. An extension declared specifically for `Counts` takes precedence
over the template for that selector alone. All other template extensions
remain available on `Counts`.

A library can also attach a procedure it defines locally. The receiver
goes first by default. Use `receiver:` to specify its zero-based position
among the positional arguments. A keyword and its value do not count.
For example, the runtime declares

```scheme
(definterface-extension-method Table get hash-get)
(definterface-extension-method Table fold hash-fold receiver: 2)
```

This lets `(counts.get 'hits)` use the existing `hash-get` binding,
including its argument contracts and its `(Maybe :fixnum)` result for
this instance. Similarly, `(counts.fold f 0)` expands to `(hash-fold f 0 counts)`.
Both calls retain the procedure's signature without a forwarding procedure
or additional dispatch slot.

For example, here the receiver follows the key. Both calls supply the
same two positional arguments and the same fallback.

```scheme
(def (lookup key (table : HashTable) fallback: (fallback #f))
  (table.ref key fallback))
(definterface-extension-method HashTable at lookup receiver: 1)

(def (lookups (t : HashTable))
  (list (t.at 'x fallback: 42)
        (t.at fallback: 42 'x)))
```

When upgrading an extension provider, rebuild it before its clients.
The provider’s `.ssi` records the procedure binding. An older `.ssi`
lacks this information, so a client can see an unknown method even if
the procedure itself is in scope.

## Exporting the interface {#interface-out}

```scheme
(export (interface-out Readable Adjustable))
```

`interface-out` collects the type binding, wrapper and protocol descriptors,
constructors, predicates and method entries. For `Readable`, the public
operation `Readable-reading` has a checked procedure entry named
`::Readable-reading`. The unchecked operation `&Readable-reading` and
its procedure `__Readable-reading` are included by default. Write
`(interface-out unchecked: #f Readable)` to omit the unchecked entries.
Publish separately defined extensions explicitly when clients need them.

For a library that implements many methods together, see
[std/interface](../../std/interface.md). For generic interfaces in use,
see [runtime hash tables](../runtime/hash-tables.md).
