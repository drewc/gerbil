# Classes, structures and methods

A structure fixes the order of its fields. A class can combine several
superclasses and uses named slots. An interface describes operations that
unrelated classes can implement. See the [object system guide](../../guide/object-system.md)
for layout, inheritance, method resolution and the metaobject protocol.

A meter reading makes a good structure. A family of devices with shared state
can use a class. A program that only needs to read a value can depend on an
interface both kinds of object implement.

## Defining a type

### defstruct

```scheme
(defstruct Meter ((value : :fixnum)))
(defstruct (TaggedMeter Meter) ((tag : :symbol)))

(def m (TaggedMeter 3 'inlet))
(Meter? m)                          ; #t
(Meter-value m)                     ; 3
(set! (Meter-value m) 4)
```

`(defstruct Name (field ...) option ...)` binds the type name, descriptor
`Name::t`, predicate `Name?`, constructor `make-Name` and field operations
`Name-field` and `Name-field-set!`. In operator position `Name` constructs
an instance. A field may be a bare identifier or have a contract. In
`(defstruct (Name Parent) ...)` the inherited fields come first. The
same order is used in a positional match.

### defclass

```scheme
(defclass Located (host))
(defclass Named (name))
(defclass (Endpoint Located Named) (port))
(def service (Endpoint host: "localhost" name: 'admin port: 8080))
(Located-host service)              ; "localhost"
```

`(defclass (Name Super ...) (slot ...) option ...)` supports multiple
inheritance. A simple name specifies no explicit parents. The default
class initializer accepts keyword arguments for slots. An accessor must
work on subclasses with different layouts. The runtime computes slot
offsets for each concrete layout and the compiler can exploit a known one.

| Option | Effect |
| --- | --- |
| `constructor: :init!` | Allocate the receiver and call this method with the constructor arguments |
| `final: #t` | Forbid subclassing |
| `transparent: #t` | Expose the contents to generic printing and equality |
| `metaclass: Meta::t` | Use a particular descriptor class |
| `properties: expr` | Supply additional class properties |
| `id: id` | Supply an explicit type identity. Usually allow Gerbil to generate it |

```scheme
(defstruct Batch ((items : :vector) (used : :fixnum))
  constructor: :init!)
(defmethod {:init! Batch}
  (lambda (self (capacity : :fixnum))
    (set! self.items (make-vector capacity #f))
    (set! self.used 0)))
(Batch-used (Batch 8))              ; 0
```

The initializer is responsible for establishing every slot invariant.
The constructor returns the receiver. Calling the runtime allocator
directly skips this initialization.

When the class and its `:init!` method are in the same module, the
method's signature, without `self`, becomes the constructor's. `gxc`
checks calls to `Batch` and `make-Batch` against it, including calls
from other modules and keyword arguments. A wrong argument count
fails with `signature arity mismatch`. An argument that is provably
the wrong type fails with `signature type mismatch`. Arguments of
unknown type still go through the initializer's own checks at run time.

### Constructor analysis

A fresh instance starts with `#f` in every slot. At both `-O0` and
`-O1`, `gxc` checks the method named by `constructor:` for writes to
slots whose contracts exclude `#f`, including inherited slots. In
`Batch` above, both `items` and `used` require a write. A slot declared
`(label :? :string)` can retain its initial value.

| Diagnostic | Meaning |
| --- | --- |
| `Uninitialized constructor slots` | The listed slots remain unwritten on every normal return. Compilation fails. |
| `Cannot verify initialization of slots` (`-Wconstructor`) | The compiler cannot establish that every normal return initializes the listed slots. Check each path through the method. |

`-Wconstructor` is enabled by default. With `-Werror`, an inconclusive
check also stops compilation.

For example, deleting `(set! self.used 0)` is an error. Making it
conditional on a positive capacity gives a warning. A zero-capacity
batch would then reach its caller with `#f` where a fixnum is expected.
Initialize `used` unconditionally or reject the invalid input by raising
an exception. Paths that raise need no completed object.

If a subclass inherits the initializer and introduces a required slot,
`gxc` warns at the subclass definition. For example, extending a
`Batch` with a required label leaves the parent responsible for a slot
it did not declare. The parent could initialize it through a method
overridden by the subclass, so this case warrants a warning. Defining
an initializer on the subclass lets the compiler check both the new
and the inherited slots together.

The analysis follows direct writes, local aliases and simple helper
calls within the module. Both `(set! self.used 0)` and
`(slot-set! self 'used 0)` establish a write to `used`. A slot name
chosen at run time leaves the write uncertain. The compiler limits how
far it follows calls and never executes a user predicate to test
whether it accepts `#f`.
An imported helper can also leave the result uncertain. Suppose
`initialize-items!` comes from another module and always writes
`items` before returning. After verifying that contract, you can
suppress the warning for this initializer alone.

```scheme
(defmethod {:init! Batch}
  (lambda (self (capacity : :fixnum))
    ;; initialize-items! writes self.items on every return.
    (declare (pragma -Wno-constructor))
    (initialize-items! self capacity)
    (set! self.used 0)))
```

The [warning pragma](core-expander-syntax.md#warning-pragmas) applies
to the whole initializer, including any slots added later. Revisit
the exception when changing the type. The command-line option
`-Wno-constructor` suppresses the warning across a compilation.
Neither form suppresses a proven omission.

### define-class and define-struct

These are the underlying MOP definition forms. They expand ordinary
class and structure descriptions into descriptors and operations. Use
`defclass` and `defstruct` in typed code so the prelude also processes
field contracts and makes them available to dotted references.

### defclass-type and defstruct-type

```text
(defstruct-type descriptor (parent ...) make-name name? option ...)
(defclass-type descriptor (parent ...) make-name name? option ...)
```

These low-level forms take explicit descriptor, constructor and predicate
names. `slots: ((field reader writer) ...)` specifies operation names.
The runtime uses this facility to name native representations and to
supply an explicit `name:` or `id:`. Keep descriptor identity and
representation consistent across separately compiled modules.

## Dispatch

### defmethod

`(defmethod {selector Class} procedure option ...)` installs a method
whose first argument is the receiver. If the selector names the class's
initializer, see [constructor analysis](#constructor-analysis).
The expander supplies the receiver type to an inline lambda. A separately
defined implementation keeps its own signature. A method can call an
inherited implementation with
`call-next-method` when continuing the current dispatch.

```scheme
(defstruct Counter ((n : :fixnum)))
(defmethod {reset! Counter}
  (lambda (self) (set! self.n 0)))
(def c (Counter 9))
{reset! c}
(Counter-n c)                       ; 0
```

### @method

`{reset! c}` reads as `(@method reset! c)` and expands to a dynamic
`call-method`. `{c.reset!}` splits the last component off the receiver
path. Dispatch uses the receiver's actual class. A missing method is a
runtime error. An ordinary dynamic call alone supplies no interface
signature at the call site.

### @ and @-set! {#slot-access}

`(@ obj field subfield)` performs successive dynamic `slot-ref`
operations. `(@-set! obj field subfield value)` resolves the prefix and
writes the last slot. `(set! (@ obj field) value)` uses the same setter.
Prefer `obj.field` when the receiver type is available. The typed
expander resolves the relevant operation and can diagnose misspellings.

### Interface methods {#interface}

Use `interface:` on `defmethod` to implement a protocol. The
[Interfaces chapter](interfaces.md) follows one receiver through
dynamic and qualified calls, adaptation, inheritance and extension
methods. See [runtime dispatch](../runtime/interfaces.md) for descriptor
and prototype operations.

## System classes {#system-classes}

Each name below is a type binding. In a signature use the first column.
Use the descriptor for runtime reflection and the predicate for a test.
For instance `(x : :symbolic)` accepts symbols and keywords. `:t` is
the universal type. Some names describe internal runtime representations
and are chiefly useful when reading an expansion. A class can have more
than one direct parent. The class of descriptors, `:class`, is also the
base for metaclasses.

| Type | Direct parents | Descriptor | Predicate |
| --- | --- | --- | --- |
| `:absent` | `:atom` | `absent::t` | `absent-object?` |
| `:address-info` | `:subtyped` | `address-info::t` | `address-info?` |
| `:atom` | `:special` | `atom::t` | `atom?` |
| `:bignum` | `:integer` `:subtyped` | `bignum::t` | `##bignum?` |
| `:boolean` | `:immediate` | `boolean::t` | `boolean?` |
| `:box` | `:values` | `box::t` | `box?` |
| `:builtin` | `:t` | `builtin::t` | `builtin-object?` |
| `:byte-port` | `:character-port` | `byte-port::t` | `byte-port?` |
| `:char` | `:immediate` | `char::t` | `char?` |
| `:character-port` | `:object-port` | `character-port::t` | `character-port?` |
| `:class` | `:t` | `class::t` | `class-type?` |
| `:condvar` | `:subtyped` | `condvar::t` | `condition-variable?` |
| `:continuation` | `:subtyped` | `continuation::t` | `continuation?` |
| `:cpxnum` | `:number` `:subtyped` | `cpxnum::t` | `##cpxnum?` |
| `:deleted` | `:atom` | `deleted::t` | `deleted-object?` |
| `:device-port` | `:byte-port` | `device-port::t` | `device-port?` |
| `:directory-port` | `:object-port` | `directory-port::t` | `directory-port?` |
| `:dssl-key` | `:dssl-token` | `key::t` | `dssl-key?` |
| `:dssl-optional` | `:dssl-token` | `optional::t` | `dssl-optional?` |
| `:dssl-rest` | `:dssl-token` | `rest::t` | `dssl-rest?` |
| `:dssl-token` | `:atom` | `dssl-token::t` | `dssl-token?` |
| `:eof` | `:atom` | `eof::t` | `eof-object?` |
| `:event-queue-port` | `:object-port` | `event-queue-port::t` | `event-queue-port?` |
| `:f32vector` | `:hvector` | `f32vector::t` | `f32vector?` |
| `:f64vector` | `:hvector` | `f64vector::t` | `f64vector?` |
| `:false` | `:boolean` `:atom` | `false::t` | `not` |
| `:file-info` | `:subtyped` | `file-info::t` | `file-info?` |
| `:fixnum` | `:integer` `:immediate` | `fixnum::t` | `fixnum?` |
| `:flonum` | `:real` | `flonum::t` | `flonum?` |
| `:foreign` | `:subtyped` | `foreign::t` | `foreign?` |
| `:frame` | `:subtyped` | `frame::t` | `##frame?` |
| `:haflonum` | `:flonum` `:subtyped` | `haflonum::t` | `haflonum?` |
| `:hvector` | `:sequence` | `hvector::t` | `hvector?` |
| `:immediate` | `:builtin` | `immediate::t` | `immediate?` |
| `:integer` | `:real` | `integer::t` | `exact-integer?` |
| `:keyword` | `:symbolic` | `keyword::t` | `keyword?` |
| `:mutex` | `:subtyped` | `mutex::t` | `mutex?` |
| `:null` | `:atom` | `null::t` | `null?` |
| `:number` | `:builtin` | `number::t` | `number?` |
| `:object` | `:t` | `object::t` | `object?` |
| `:object-port` | `:port` | `object-port::t` | `object-port?` |
| `:pair` | `:subtyped` | `pair::t` | `pair?` |
| `:port` | `:subtyped` | `port::t` | `port?` |
| `:procedure` | `:subtyped` | `procedure::t` | `procedure?` |
| `:processor` | `:subtyped` | `processor::t` | `processor?` |
| `:promise` | `:subtyped` | `promise::t` | `promise?` |
| `:ratnum` | `:real` `:subgtyped` | `ratnum::t` | `##ratnum?` |
| `:raw-device-port` | `:port` | `raw-device-port::t` | `raw-device-port?` |
| `:readenv` | `:subtyped` | `readenv::t` | `readenv?` |
| `:readtable` | `:subtyped` | `readtable::t` | `readtable?` |
| `:real` | `:number` | `real::t` | `real?` |
| `:return` | `:subtyped` | `return::t` | `##return?` |
| `:s16vector` | `:hvector` | `s16vector::t` | `s16vector?` |
| `:s32vector` | `:hvector` | `s32vector::t` | `s32vector?` |
| `:s64vector` | `:hvector` | `s64vector::t` | `s64vector?` |
| `:s8vector` | `:hvector` | `s8vector::t` | `s8vector?` |
| `:sequence` | `:subtyped` | `sequence::t` | `sequence?` |
| `:socket-info` | `:subtyped` | `socket-info::t` | `socket-info?` |
| `:special` | `:immediate` | `special::t` | `special-object?` |
| `:stflonum` | `:flonum` `:immediate` | `stflonum::t` | `stflonum?` |
| `:string` | `:sequence` | `string::t` | `string?` |
| `:string-port` | `:character-port` | `string-port::t` | `string-port?` |
| `:structure` | `:subtyped` | `structure::t` | `builtin-structure?` |
| `:subtyped` | `:builtin` | `subtyped::t` | `builtin-subtyped?` |
| `:symbol` | `:symbolic` | `symbol::t` | `symbol?` |
| `:symbolic` | `:subtyped` | `symbolic::t` | `symbolic?` |
| `:t` | — | `t::t` | `true` |
| `:table` | `:subtyped` | `table::t` | `table?` |
| `:tcp-server-port` | `:object-port` | `tcp-server-port::t` | `tcp-server-port?` |
| `:thread` | `:structure` | `thread::t` | `thread?` |
| `:thread-group` | `:subtyped` | `thread-group::t` | `thread-group?` |
| `:time` | `:structure` | `time::t` | `time?` |
| `:true` | `:boolean` `:atom` | `true::t` | `true?` |
| `:u16vector` | `:hvector` | `u16vector::t` | `u16vector?` |
| `:u32vector` | `:hvector` | `u32vector::t` | `u32vector?` |
| `:u64vector` | `:hvector` | `u64vector::t` | `u64vector?` |
| `:u8vector` | `:hvector` | `u8vector::t` | `u8vector?` |
| `:u8vector-port` | `:byte-port` | `u8vector-port::t` | `u8vector-port?` |
| `:udp-port` | `:object-port` | `udp-port::t` | `udp-port?` |
| `:unbound` | `:atom` | `unbound::t` | `unbound-object?` |
| `:unbound2` | `:atom` | `unbound2::t` | `unbound2-object?` |
| `:unused` | `:atom` | `unused::t` | `unused-object?` |
| `:values` | `:sequence` | `values::t` | `##values?` |
| `:vector` | `:sequence` | `vector::t` | `vector?` |
| `:vector-port` | `:object-port` | `vector-port::t` | `vector-port?` |
| `:vm` | `:subtyped` | `vm::t` | `vm?` |
| `:void` | `:atom` | `void::t` | `void?` |
| `:weak` | `:subtyped` | `weak::t` | `weak?` |
| `:writeenv` | `:subtyped` | `writeenv::t` | `writeenv?` |
