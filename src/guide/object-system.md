# The Gerbil Object System

A class gives an object a name, a representation, and a place in a
hierarchy. A method gives it behavior. An interface lets a client say
which behavior it needs without knowing that hierarchy.

These decisions are independent. We'll define a meter and its methods,
then use an interface to let the same client read measurements from
two unrelated classes. The examples build on each other. Use
`prelude: :gerbil/base` in a module, or evaluate `(import :gerbil/base)`
at the REPL.

## Classes, structs, and names

```scheme
(defstruct Meter ((value : :fixnum)))
(defstruct (TaggedMeter Meter) ((tag : :symbol)))

(def m (TaggedMeter 10 'requests))
(Meter? m)                          ; #t
(TaggedMeter? m)                    ; #t
(Meter-value m)                     ; 10
(set! (Meter-value m) 12)
(TaggedMeter-tag m)                 ; requests
```

`Meter` introduces a family of bindings. It's worth knowing which one
you need, especially when exporting a library.

| Name | Use |
| --- | --- |
| `Meter` | Type name and constructor syntax, also a pattern in `match` |
| `make-Meter` | Constructor procedure, suitable for passing to `map` |
| `Meter?` | Membership predicate, including subclasses |
| `Meter-value` | Checked accessor |
| `Meter-value-set!` | Checked mutator, also reached by `set!` on the accessor |
| `Meter::t` | Runtime class descriptor |

```scheme
(map make-Meter [1 2 3])
(match m ((TaggedMeter n tag) [tag n]))  ; (requests 12)
(eq? (class-of m) TaggedMeter::t)        ; #t
(subclass? TaggedMeter::t Meter::t)      ; #t
(direct-instance? Meter::t m)            ; #f
```

Membership is nominal. Defining another struct with a `value` slot
doesn't make its instances meters. Use the predicate for the ordinary
substitutability question. Ask for the exact class only when a subclass
would be wrong.

### Two objects behind a type name

There are two different questions we can ask about `Meter`.

* While expanding `(Meter 7)` or `(match x ((Meter n) n))`, the
  expander needs the constructor and the pattern for a meter. The
  syntax binding for `Meter` supplies that information. It's also
  how a type annotation can tell the expander what `self.value` means.
* At runtime a client that has never seen the spelling `Meter` can
  still ask an object for its class, inspect its slots and find a
  method. The **class descriptor** is the runtime object that makes
  this possible. `Meter::t` names it directly.

The metaobject protocol, or **MOP**, is the set of operations by which
Gerbil constructs and consults these objects. A useful way to learn it
is to follow the decisions the runtime has to make for `m`.

```scheme
(def k (class-of m))
(class-type-name k)                  ; TaggedMeter
(class-type-slot-list k)             ; (value tag)
(map class-type-name (class-precedence-list k))
;; (TaggedMeter Meter object t)

(def props (class-type-properties k))
(agetq direct-slots: props)          ; (tag)
(map class-type-name (agetq direct-supers: props))
;; (Meter)
```

The direct declarations describe what the author wrote. The slot list
and precedence list describe the assembled class, including inheritance.
`class-precedence-list` includes the class itself. Starting at the
parents would miss every override.

`class-type-name` is handy for a debugger. `class-type-id` supplies the
identity used by the runtime. Two modules can both define a `Meter`.
Compare descriptors with `class-type=?` when asking about type identity.
Use `subclass?` for the inclusive inheritance test. Don't compare the
printed names. In particular a fresh definition at the prompt can leave
you with objects of the previous definition still in hand.

### Choosing a layout

A struct fixes the offsets of its slots. Descendants preserve that
prefix. This is what lets `Meter-value` read the same field of every
subclass. A derived struct takes the inherited constructor arguments
first. Two unrelated structs can't both supply the prefix.

A class has more freedom. It can combine independently defined sets
of slots. Its default constructor accepts keyword arguments.

```scheme
(defclass Located (host))
(defclass Named (name))
(defclass (Endpoint Located Named) (port))

(def api (Endpoint name: 'api host: "localhost" port: 8080))
[(Named-name api) (Located-host api) (Endpoint-port api)]
;; (api "localhost" 8080)
```

Choose a struct for a record with a natural layout. Choose a class when
combining behavior and state from several parents matters more. A class
can also extend a struct. The same constraint on the struct prefix
still applies.

A slot name denotes one slot in the resulting layout. Two inheritance
paths don't give you two independent copies. A writable slot's type
has to agree along those paths. If a subclass narrowed it, the parent's
mutator could install a value that the subclass promises never to see.

### Following a slot reference

```scheme
(Meter-value m)                      ; 12
(@ m value)                          ; 12
(slot-ref m 'value)                  ; 12
(class-slot-offset k 'value)         ; 1
(class-slot-offset k 'tag)           ; 2

(def (inspect obj)
  (map (lambda (name) (cons name (slot-ref obj name)))
       (class-type-slot-list (class-of obj))))

(inspect m)                          ; ((value . 12) (tag . requests))
```

The accessor identifies a slot in a particular family of objects.
`(@ m value)` supplies a literal slot name. `slot-ref` lets the name
itself be data, which is why `inspect` works with classes we haven't
written yet. The latter two forms ask the receiver's layout for the
slot. There is no need to guess at offsets.

In this example the struct layout fixes `value` at offset 1. The
descriptor occupies position zero. A class assembled from mixins can
put a named slot at different offsets in different descendants.
Generated accessors and runtime specialization account for this.
Caching the offset from a single sample and applying it to every
object passing the parent predicate would be a mistake.

For a **write** the difference matters even more. The generated
mutator has the slot's declared contract. The low-level `slot-set!`
finds a field and writes it. A successful name lookup says nothing
about the suitability of the new value. Prefer `(set! m.value n)`
with a known receiver or `(set! (Meter-value m) n)`. A reflective
serializer must establish the same invariants itself.

### Initialization

Use a constructor method when a caller should supply something other
than the literal slot values.

```scheme
(defstruct Batch ((items : :vector) (used : :fixnum))
  constructor: :init!)

(defmethod {:init! Batch}
  (lambda (self (capacity : :fixnum))
    (set! self.items (make-vector capacity #f))
    (set! self.used 0)))

(def batch (Batch 8))
(vector-length (Batch-items batch))   ; 8
(Batch-used batch)                    ; 0
```

The constructor allocates the receiver, invokes its initializer, and
returns the receiver. The initializer's own result is immaterial.
The expander knows the receiver type in an inline method, hence
`self.used`. If a subclass needs additional initialization, arrange for
the inherited part to run too.

The initializer also gives the constructor its signature, so the
compiler checks constructor calls like any other call. With the
definitions above in the same module, `(Batch)` fails to compile with
`signature arity mismatch` and `(Batch "big")` with `signature type
mismatch`. Callers in other modules get the same checks.

Every slot starts as `#f`. At both `-O0` and `-O1`, `gxc` checks custom
initializers for slots whose contracts exclude that value. Remove the
write to `self.used` above and compilation fails. A slot declared
`(label :? :string)` can keep its initial value. An initializer that
raises an exception need not finish constructing the object.

The compiler follows direct writes and simple calls to helpers defined
in the same module. If a write is conditional or the initializer passes
the receiver to an imported helper, `gxc` can lose track of which slots
were written. It reports `-Wconstructor` for obligations it cannot settle.
After checking an imported helper, place `(declare (pragma -Wno-constructor))`
at the start of the initializer body to suppress that warning locally.
See [constructor analysis](../gerbil/core/objects.md#constructor-analysis)
for an example. A proven omission remains an error.

**Allocation alone does not establish the slot invariants.**
`(new-instance Batch::t)` is the low-level allocation step. It skips
`:init!`. Code that builds objects in stages, such as a deserializer
reconstructing a cycle, must initialize the slots before clients can
observe them. The same obligation applies to custom constructors.
A write check establishes the contract only for the slot being written.

When the class itself arrives as data, call `make-instance` with a
descriptor and the constructor arguments. Contrast this with the
allocation step above.

```scheme
(class-type-constructor Batch::t)    ; :init!
(def other (make-instance Batch::t 16))
(vector-length (Batch-items other))  ; 16

(def twin (struct-copy other))
(eq? twin other)                     ; #f
(eq? (Batch-items twin) (Batch-items other)) ; #t
```

`struct-copy` is shallow. It preserves the concrete type and copies
the fields. It doesn't run the constructor again. This is precisely
what you want for some records and a spectacularly bad way to duplicate
an owner of a file descriptor.

The descriptor records the constructor selector. An ordinary class can
cache the effective initializer, including one inherited from a parent.
When method binding changes the applicable constructor, the cache must
follow that change. A metaclass can make lookup depend on the receiver,
in which case caching one answer for every instance would be wrong.

Use `abstract: #t` for a base that should never be allocated directly.
Use `final: #t` to rule out subclasses. These address different questions
from [sealing](#sealing-a-class).

## Dynamic methods

```scheme
(defmethod {bump! Meter}
  (lambda (self step)
    (set! self.value (fx+ self.value step))
    self.value))

(defmethod {label Meter}
  (lambda (self) 'meter))

(defmethod {label TaggedMeter}
  (lambda (self) self.tag))

{m.bump! 3}                          ; 15
{m.label}                            ; requests
```

The first argument of the procedure is the receiver. Notice that we
wrote `self.value` without declaring a type for `self`. When the
implementation is a literal lambda, `defmethod` injects the class from
the method head as the type of the first argument. In `bump!` that's
`Meter`. In the second implementation of `label` it's `TaggedMeter`,
so we can also use `self.tag`. The name `self` is a convention. You can
call the argument anything you like.

The braces perform **dynamic dispatch**. For `{m.bump! 3}` the runtime
looks up the symbol `bump!` starting at the actual class of `m`, finds
the implementation inherited from `Meter` and calls it with `m` and
`3`. The same lookup for `label` finds the override in `TaggedMeter`.

The selector alone tells the caller nothing about `step` or the result.
Unrelated classes can give `bump!` different arities and meanings.
You can put contracts on the implementation's arguments as for any
procedure. In this example `fx+` itself requires fixnums.

Since the selector is a symbol, it can also be data.

```scheme
(call-method m 'label)               ; requests
(let (proc (method-ref m 'bump!))
  (and proc (proc m 1)))             ; 16
```

`method-ref` returns the implementation or `#f`. You supply the receiver
yourself. Treat this as a low-level operation. In particular, fetching
an interface implementation and calling it directly can bypass the
checks performed by an interface call.

Compare these two ways to pass a method to another procedure.

```scheme
(def label-of (method-ref m 'label))
(def my-label (bound-method-ref m 'label))
(label-of m)                         ; requests
(my-label)                           ; requests
```

`label-of` is a procedure selected for the class of `m`. Passing an
unrelated object as the receiver won't perform dispatch again.
`my-label` closes over the receiver as well. If you want selection
to happen on each invocation, pass `(lambda (x) {x.label})` instead.

### Which implementation wins?

Look at `(class-precedence-list (class-of m))`. Search starts at the
receiver's class and follows this linearization, taking the first
definition. Gerbil's C4 linearization accounts for the order of the
direct parents, their own precedence lists, and the struct layout
constraint. A shared ancestor occurs once. Inconsistent requirements
are an error at class construction.

```scheme
(defclass Root ())
(defclass (Left Root) ())
(defclass (Right Root) ())
(defclass (Both Left Right) ())

(defmethod {route Root}
  (lambda (self) ['root]))

(defmethod {route Right}
  (lambda (self)
    (cons 'right (call-next-method Right::t self 'route))))

(defmethod {route Left}
  (lambda (self)
    (cons 'left (call-next-method Left::t self 'route))))

(def both (Both))
{both.route}                         ; (left right root)
```

The interesting call is the one inside `Left`. The next implementation
is in `Right`, even though `Right` isn't a parent of `Left`. The search
resumes **after the defining class in the receiver's precedence list**.
Pass that defining class to `call-next-method`. Passing the runtime class
can send you straight back into the same method.

### Builtin objects

Every value has a class, including immediates, pairs, and procedures.
`:t` is the common top. `:object` covers ordinary Gerbil objects.
You can extend a system class with methods.

```scheme
(defmethod {meter-reading :fixnum}
  (lambda (self) self))

(def n 23)
{n.meter-reading}                    ; 23
```

A binding on a builtin class is visible beyond the file that installs
it. Use a selector you own. Defining the same method twice on the same
class is an error under ordinary binding. If you need a private set of
operations over someone else's objects, consider an interface.

## Interfaces

A client that consumes readings may require a fixnum regardless of
how the reading was produced. We can express that requirement in a
protocol shared by a mutable meter and a fixed source.

```scheme
(interface Readable
  (reading) => :fixnum)

(defmethod {reading Meter}
  (lambda (self) self.value)
  interface: Readable)

(defstruct Fixed ((amount : :fixnum)))

(defmethod {reading Fixed}
  (lambda (self) self.amount)
  interface: Readable)

(def (difference (left : Readable) (right : Readable))
  (fx- (left.reading) (right.reading)))

(difference m (Fixed 4))             ; 12
```

Neither concrete type has to list `Readable` as a parent. The
`interface: Readable` option on `defmethod` binds the implementation
under the interface's own selector. This lets two libraries choose
the same method name independently. We can even give the meter a
dynamic method with the same spelling and a different result.

```scheme
(defmethod {reading Meter}
  (lambda (self) ['ticks self.value]))

{m.reading}                          ; (ticks 16)
(m.Readable::reading)                ; 16
```

The first expression asks the receiver what `reading` means. In the
second, the caller has chosen the protocol. Gerbil looks for the
implementation registered for `Readable`. In its absence the call fails,
even if the receiver has a dynamic method named `reading`.

### Object, instance, or predicate?

```scheme
(def view (Readable m))
(Readable? m)                        ; #f
(is-Readable? m)                     ; #t
(Readable? view)                     ; #t
(eq? view (Readable view))           ; #t
(Readable-reading view)              ; 16
```

* `Readable?` recognizes an interface instance.
* `is-Readable?` asks whether the object satisfies the interface.
* `(Readable obj)` adapts an object. It raises a cast error if a required
  method is missing. Passing the same interface instance through again
  takes the identity path.

The wrapper holds the object and the resolved methods. The interface
declaration fixes the position of each method in the wrapper. A call
like `(left.reading)` in `difference` extracts the procedure from that
position and calls it with the underlying object as its receiver.
There's no search by method name on each call. The wrapper shares the
underlying state, so a change to `m` is visible through `view`.

```scheme
{m.bump! 1}
(let (r (Readable m))
  (r.reading))                       ; 17

(def (read-once obj)
  (obj.Readable::reading))

(read-once m)                        ; 17
```

Use a qualified call for a single operation. Starting with a raw
object, `obj.Readable::reading` resolves the interface prototype and
the receiver together. It can call the method directly without
allocating an intermediate wrapper. For repeated calls, accept a
`Readable` argument or bind a view once.

| Expression | How it resolves |
| --- | --- |
| `{m.reading}` | Looks for a dynamic method named `reading` |
| `(m.Readable::reading)` | Selects the named interface operation |
| `(r.reading)` | The expander uses the known interface type of `r` |
| `(Readable-reading r)` | Calls the generated entry by name |

### Following a dotted name

The expander uses the type of a binding to select an accessor, a
mutator or an interface operation. It can follow the declared types
of intermediate slots all the way to the operation.

```scheme
(defstruct Panel ((meter : Meter) (source : Readable)))

(let* ((meter (Meter 4))
       (panel (Panel meter (Readable meter))))
  (set! panel.meter.value 9)
  [panel.meter.value
   (.meter.value panel)
   (panel.source.reading)
   (panel.meter.Readable::reading)])  ; (9 9 9 9)
```

Here `panel.meter` has type `Meter`, so the assignment uses the
mutator for `Meter`'s `value` slot. The leading dot in
`(.meter.value panel)` takes the receiver from the first operand.
That's useful when the receiver is itself an expression.
`panel.source` has type `Readable`, so the expander knows where to
find `reading`. For `panel.meter` we supply the interface explicitly.

A binding for the complete dotted identifier wins. Otherwise Gerbil
looks for a slot at each step. A slot in operator position can itself
hold a procedure. Only when the last component of a call doesn't name
a slot does Gerbil try an interface method. To ask for a dynamic
method, use braces. If the expander can't determine the type of an
intermediate expression, name it in a typed `let`.

### Composing protocols

```scheme
(defstruct Adjustment ((delta : :fixnum)))

(interface (Adjustable Readable)
  (adjust! (change : Adjustment)) => :fixnum)

(defmethod {adjust! Meter}
  (lambda (self change)
    (set! self.value (fx+ self.value change.delta))
    self.value)
  interface: Adjustable)

(def (advance (meter : Adjustable))
  (meter.adjust! (Adjustment 2))
  (meter.reading))

(advance m)                          ; 19
```

`Adjustable` includes the method declared by `Readable`. The object
must supply both.

### Who checks the contract?

For an interface method, `defmethod` injects the **full signature**
into a literal implementation lambda. The class supplies the receiver
type and the interface supplies the other arguments, their preconditions
and the expected result. That's why both `self.value` and `change.delta`
work here. The lambda doesn't repeat either type or the result
declaration. It can use its own parameter names. If you bind an existing
procedure instead, the compiler checks its signature for compatibility
at the binding site.

Consider these two callers.

```scheme
(def (adjust-known (meter : Adjustable) (change : Adjustment))
  (meter.adjust! change))

(def (adjust-from-input (meter : Adjustable) input)
  (meter.adjust! input))
```

* **At the call site**, the interface entry must establish the method's
  argument contracts before handing control to the implementation.
  In `adjust-known` the argument contract already establishes
  `Adjustment`, so the compiler can drop the repeated check. In
  `adjust-from-input` an unknown input must pass the check. An integer
  such as `2` fails before the meter changes. A procedural precondition
  works the same way, including one that refers to an earlier argument.
* **In the implementation**, the compiler can rely on those preconditions.
  It verifies the declared result when compiling the binding. Here
  `self.value` has type `:fixnum`, so callers can use the result as a
  fixnum without testing it on every return. The addition itself can
  still overflow.

You can see this division of labor in the Scheme emitted by
`gxc -O -S -s`. In the body of `adjust-known` the call reduces to
two field reads and an application. In `adjust-from-input` there's
also an `Adjustment` test before those reads. The implementation of
`adjust!` can go straight to the `delta` slot in either case.

Here is the central part of the Scheme generated for the implementation
entry of `adjust-known`. Local names are shortened and copies of the
arguments are folded away.

```scheme
(let ((object (##unchecked-structure-ref meter '1 '#f 'adjust!))
      (method (##unchecked-structure-ref meter '2 '#f 'adjust!)))
  (method object change))
```

The method is selected by its position in the interface instance.
The quoted `adjust!` identifies the field access for diagnostics.
There is no method lookup by name, wrapper allocation or call to
`Adjustment?`. The two offsets are specific to this generated layout
and can change when the interface changes.

For `adjust-from-input`, the compiler first emits the equivalent of
`(##structure-instance-of? input 'objects#Adjustment::t)` when the
module is named `objects`. The success path uses the same dispatch.
The failure path raises before control reaches the method. You can
move the type information to a different boundary and see the check
move with it.

Calling a raw implementation obtained through `method-ref` skips the
interface entry. The responsibility for establishing those preconditions
then falls on you.

Use a concrete interface parameter when you want adaptation. Membership
inside a union is stricter. `(Maybe Readable)` accepts `#f` or a wrapper,
so pass `(Readable m)` explicitly there. See the [type system](./type-system.md)
for this distinction and for parameterized interfaces.

### Installing several methods together

`:std/interface` supplies `implement`. Here's a complete implementation
of the iterator protocol used by `for`. The object holds the next
integer to produce.

```scheme
(import :std/interface :std/iter)

(defstruct Countdown ((remaining : :fixnum)))

(implement Iterator Countdown
  (next!
   (lambda (self)
     (let (n self.remaining)
       (if (positive? n)
         (begin
           (set! self.remaining (fx- n 1))
           n)
         #!eof)))))

(for/collect (x (Countdown 3)) x)    ; (3 2 1)
```

`implement` emits the corresponding `defmethod` forms with `interface:`
and asks the runtime to build the prototype for that class. A missing
required implementation can therefore surface as the module loads,
before any loop starts. The iterator carries its own state. An
`Iterable` that promises independent traversals should make a fresh
iterator in its `iter` method.

## Runtime specialization

A loop that samples an object a million times has two obvious places
to pay for lookup. The client must find `reading`. The implementation
might call several more methods on `self`. The latter calls are often
the more expensive ones.

```scheme
(defstruct (ScaledMeter Meter) ((scale : :fixnum)))

(defmethod {factor Meter}
  (lambda (self) 1))

(defmethod {factor ScaledMeter}
  (lambda (self) self.scale))

(defmethod {scaled Meter}
  (lambda (self)
    (fx* self.value {self.factor})))

(def scaled-meter (ScaledMeter 7 3))
{scaled-meter.scaled}                ; 21
```

The optimizing compiler can emit a specializer alongside a method.
Once the receiver class is known, the specializer can resolve eligible
slot accesses and calls on `self`. In this example the implementation
of `scaled` belongs to `Meter`, but the correct `factor` for
`ScaledMeter` is the override. Specializing for the defining class
would give the wrong answer.

**Compiled interface implementations are always specialized at runtime.**
We can see where this matters by offering the scaled reading through
an interface.

```scheme
(interface Scaled
  (reading) => :fixnum)

(defmethod {reading Meter}
  (lambda (self)
    (fx* self.value {self.factor}))
  interface: Scaled)

(let (source (Scaled scaled-meter))
  (source.reading))                  ; 21
```

When Gerbil first builds the `Scaled` prototype for `ScaledMeter`, it
asks for that class's specialized method table. The specializer for
`Scaled`'s `reading` can resolve `{self.factor}` to the override on
`ScaledMeter`. Gerbil caches the method table per class and the
prototype per class and interface. A call through `source` already
has the specialized procedure. Inside that procedure, resolution of
`factor` can wait until the first call. The result is memoized.
A method with nothing to specialize keeps its original procedure.

This works even if the class is open and has never been sealed.
Constructing a wrapper can still allocate. Keep adaptation outside a
hot loop when the receiver is stable.

### What the prototype caches

There are three objects in play when we adapt `m` to `Readable`.

```scheme
(eq? (interface-instance-object view) m) ; #t
(class-type-name (class-of view))        ; Readable
(class-type-name (class-of (interface-instance-object view)))
;; TaggedMeter
```

1. The **interface descriptor** records the required operations and
   their order. The wrapper class describes how to lay out an instance.
2. The runtime can cache a **prototype** for the pair of interface and
   implementing class. It resolves the methods in that order. Two meters
   of the same class can use the same resolution.
3. An **interface instance** supplies the particular receiver together
   with the selected procedures. Sharing a prototype never means
   sharing the meter's counter.

This is why asking whether a class implements a protocol and testing
whether a value is already an instance of the protocol have different
costs. On the common path where the caller already has an instance,
adaptation can stop at an instance test. When the compiler knows that
fact, even the test can disappear.

### Sealing a class

```scheme
(seal-class! ScaledMeter::t)
{scaled-meter.scaled}                ; 21
```

Sealing prepares the specialized method table for direct use by
dynamic dispatch on instances of this class. It doesn't require a final
class. A subclass has its own table and can be sealed independently.
Binding methods can invalidate specialization. Install the methods
before sealing, and don't expect existing interface wrappers to change
their captured procedures if you rebind methods later.

Specialization is an optimization. A call on some other object, a
computed selector, or a method with no generated specializer may still
use ordinary dispatch. To measure it, compile the caller and the
implementations, warm up the prototype, and time the loop separately
from constructing its inputs. REPL timings mix in interpretation.

## When the class itself has behavior

`(class-of m)` is an object too. Its class is the **metaclass**.
For ordinary Gerbil classes, `(class-type-name (class-of Meter::t))`
returns `class`. A custom metaclass can participate in initialization
and method resolution. Here's one that supplies a computed method for
classes with a `name` slot.

```scheme
(defstruct (Naming :class) ())

(defmethod {instance-init! Naming}
  (lambda (klass obj . args)
    (apply class-instance-init! obj args)))

(defmethod {direct-method-ref Naming}
  (lambda (klass obj selector)
    (and (eq? selector 'display-name)
         (class-slot-offset klass 'name)
         (lambda (receiver) (slot-ref receiver 'name)))))

(defclass Service (name) metaclass: Naming::t)
(def service (Service name: "cache"))
{service.display-name}              ; "cache"
(eq? (class-of Service::t) Naming::t) ; #t
```

Follow the two receivers carefully. During lookup, `klass` is the
descriptor of `Service`. The runtime invokes the lookup hook on that
descriptor. The result is a procedure. During the subsequent application
`receiver` is the service that received the original message. Returning
`#f` from the hook leaves the selector unresolved at this class and
allows inherited lookup to continue.

Some lookups prepare a method for an entire class, with no particular
object available yet. That's why our hook inspects the descriptor and
leaves the read of `name` to the returned procedure. It also explains
why an ordinary `defmethod` is usually the better place for application
behavior. Reach for a metaclass when the *rule for finding or constructing*
an implementation is what you want to change.

For a debugger, begin with `class-of`, `class-type-slot-list` and
`class-precedence-list`. Then check `method-ref` for a dynamic call or
the interface predicates for a protocol call. For a compiler or language
extension, begin with the syntax binding instead. Those are two separate
views of the same class, useful at different times.

## Designing the module boundary

Export a type when a client needs to talk about it. Export constructors
and operations deliberately. `(export (struct-out Meter))` exposes the
struct API, including its accessors and mutators. If the representation
is likely to change, export a constructor and a small set of procedures
or an interface instead. Withholding a binding is an API decision. The
low-level object protocol still supports reflection.

A template adds a second choice. Methods shared by all instances can
live on its abstract base, while each named instance retains its own
nominal identity. [Templates and instances](./type-system.md#templates-and-instances)
shows how to use that distinction without duplicating implementations.
