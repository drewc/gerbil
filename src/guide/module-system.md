# The Gerbil Module System

A module has a name, a language and a public set of bindings. Those
bindings can include macros and types as well as procedures and data.
For example, the expander can use a type exported by a separately
compiled library to resolve a dotted reference in a client.

We'll build a small library, define its public API and add a macro
whose implementation depends on another module. That example illustrates
which parts of the library a client needs at expansion time and at runtime.

## A module at the prompt

```scheme
(module Tally
  (export tick! total)
  (def n 0)
  (def (tick!) (set! n (+ n 1)))
  (def (total) n))

(import Tally)
(tick!)
(total)                              ; 1
```

`Tally` is a binding in the surrounding context. `import` makes two
of its bindings visible here. It doesn't bring `n` into scope.
Importing the procedures under new names doesn't create another
counter either.

```scheme
(import (prefix-in Tally t.))
(t.tick!)
(total)                              ; 2
```

`t.tick!` is one identifier. The expander finds its binding before it
tries to interpret the dot as an operation on an object called `t`.

A named `module` can also occur inside a file. This allows two parts of
an implementation to share a file while keeping separate namespaces.
Clients of `Tally` share its state. To give each client an independent
counter, export a constructor.

## Files and library names

Create an empty directory and put the following in `gerbil.pkg`.

```scheme
(package: tour prelude: :gerbil/base)
```

Save these three files beside it. Each file already constitutes a
module, so there's no enclosing `module` form.

```scheme
;; meter.ss
(export Meter make-meter tick! total)

(defstruct Meter ((n : :fixnum)))

(def (make-meter) => Meter (Meter 0))

(def (tick! (m : Meter) (step : :fixnum := 1))
  => :void
  (set! m.n (fx+ m.n step)))

(def (total (m : Meter)) => :fixnum m.n)
```

```scheme
;; api.ss
(import "meter")
(export (import: "meter"))
```

```scheme
;; report.ss
(import (prefix-in "api" tally.))
(export main)

(def (main . names)
  (let (m (tally.make-meter))
    (for-each (lambda (_) (tally.tick! m)) names)
    (displayln (tally.total m))))
```

```sh
gxi report.ss hit miss hit
```

The result is `3`. `report.ss` depends on the public module `api.ss`.
It can keep that import if we split the implementation into several
files. The re-export preserves binding identity. A meter returned
through `api` has exactly the class declared by `meter`.

### How gerbil.pkg determines a library name

The expander looks for `gerbil.pkg` in the directory containing the
source file, then in each parent directory. The first file it finds
defines the package root. A nested package therefore has its own
defaults, independent of the enclosing package.

The file contains a single, unquoted property list. In the example
above, `package: tour` supplies the common prefix. The rest of the
library name follows the path from the package root to the source file,
with the extension removed. Adding a subdirectory gives us this layout.

```text
gerbil.pkg                  (package: tour prelude: :gerbil/base)
meter.ss                    :tour/meter
api.ss                      :tour/api
report.ss                   :tour/report
stats/window.ss             :tour/stats/window
```

An empty `gerbil.pkg` is equivalent to `()`. It marks the root and leaves
the prefix empty. In that case, `meter.ss` defines `:meter` and
`stats/window.ss` defines `:stats/window`. This is useful when the
directory structure already describes the desired library hierarchy.

`prelude:` selects the default language for modules written as
S-expressions. A file can select a different prelude with a `prelude:`
directive at its head and still derive its name from the package.
Specifying a package name in the file skips package discovery altogether.
For example, with the following declarations at the head of
`stats/window.ss`, its library name is `:metrics/window`.

```scheme
package: metrics
prelude: :gerbil/base
```

Here the second line is necessary because the module no longer inherits
the package's prelude. Normally both declarations belong in `gerbil.pkg`.

The same property list can record dependencies for the
[package manager](./package-manager.md). For example, `depend:` takes
a list of repository names.

```scheme
(package: tour
 prelude: :gerbil/base
 depend: ("git.cons.io/mighty-gerbils/gerbil-utils"))
```

`gerbil deps install` installs the dependencies. Each source module still
chooses the bindings it needs with `import`.

### Reading an import

Returning to the original `tour` package, consider the imports available
to `:tour/stats/window`. A relative path can refer to a source file or
to a library, depending on how it is written.

| Written in `stats/window.ss` | What it asks for |
| --- | --- |
| `"../meter"` | A file relative to this source file |
| `:tour/meter` | A library by its full name |
| `../meter` | The library `:tour/meter` relative to this module's library name |
| `./rates` | The library `:tour/stats/rates` |
| `Helpers` | A module bound in the current lexical environment |

A string names a file relative to the importing source. Without an
extension, `"rates"` finds `rates.ss`, then `rates.sld`, then `rates.scm`,
the same order as a library name. A library
name is resolved through Gerbil's load path, which can contain source
trees and compiled libraries. Relative library names require a module
context. At the REPL, use the full name, such as `:tour/stats/rates`.

### Reserved names and standard library overlays

Gerbil reserves the entire `:gerbil` namespace for the distribution.
That includes the prelude, runtime, expander, compiler and tools, as well
as names that no release has used yet.

A package can add a **new** module to `:std`. This is useful for a
compatibility library that restores an import path retired by Gerbil.
For example, a package with the following layout supplies
`:std/compat/legacy` alongside the installed standard library.

```text
gerbil.pkg                  (package: std prelude: :gerbil/base)
compat/legacy.ss
```

Build and install the package like any other library. Clients can then
use `(import :std/compat/legacy)`. Resolution works one module at a time,
so the overlay leaves other imports such as `:std/struct/queue` alone.
Prefer your own package namespace for new APIs. If a later release ships
the same module ID, remove or rename the overlay before upgrading.

**Replacing an installed module is unsafe.** Putting a different
`:std/struct/queue` earlier on the load path can change the interface
seen by the expander while the running process still uses the original
implementation. Compiled callers can contain inlined code, fixed slot
offsets and calls that omit checks. A cross-module `##fast-call` can
skip the arity check entirely. Changing the number of arguments can
therefore crash the process on the first call instead of reporting an
arity error. Keeping the same arity does not preserve the other assumptions.

Both separate and whole-program executable linking reject attempts to
replace distribution modules. Expansion and interactive loading still
follow the usual load path rules. A successful import alone gives no
assurance that the implementations agree. To change a shipped module,
rebuild Gerbil and its dependent packages together.

### Controlling the public vocabulary

These are alternative imports for clients of the installed library.

```scheme
(import (only-in :tour/api make-meter tick!))
(import (except-in :tour/api tick!))
(import (rename-in :tour/api (tick! advance!)))
(import (prefix-in :tour/api tally.))
```

`rename-in` keeps the other names. Nest the transformations to select
and rename in one operation.

```scheme
(import (rename-in (only-in :tour/api total) (total count-events)))
```

An explicit `export` list makes the public surface easy to audit.
`(export (rename: total count-events))` changes the name clients see.
`(export #t)` publishes the module's own definitions.
`(export (except-out #t scratch))` leaves one of them private.
`(export (import: "meter"))` publishes imports from another module.
Use `(struct-out Meter)` when you intend to expose the generated
struct operations too.

Hiding an accessor is an API choice. A type binding can carry layout
information, and the object system supports reflection. Don't use
an export list as an isolation mechanism.

## Phases and macros

The most useful question about a dependency is *when is it used?*
A macro can call an ordinary procedure while expanding its input.
The expression it produces can call a different procedure when the
program runs.

Save the following three files beside `meter.ss`.

```scheme
;; tags.ss
(export valid-tag?)
(def (valid-tag? name) (memq name '(hit miss)))
```

```scheme
;; syntax.ss
(import (for-syntax "tags")
        (only-in "meter" tick!))
(export count-event!)

(defsyntax (count-event! stx)
  (syntax-case stx ()
    ((_ counter tag)
     (and (identifier? #'tag) (valid-tag? (stx-e #'tag)))
     #'(tick! counter))
    (_ (raise-syntax-error #f "expected a counter and hit or miss" stx))))
```

```scheme
;; demo.ss
(import (only-in "api" make-meter total)
        "syntax")
(export main)

(def (main)
  (let (m (make-meter))
    (count-event! m hit)
    (count-event! m miss)
    (displayln (total m))))
```

```sh
gxi demo.ss
```

This prints `2`. Try misspelling `hit`. Expansion fails before `main`
can run. The two tag names are syntax accepted by this macro. There
needn't be variables called `hit` or `miss`.

* In `tags.ss`, `valid-tag?` is an ordinary procedure.
* In `syntax.ss`, `for-syntax` shifts that binding up one phase so the
  transformer can call it. The plain import of `tick!` supplies the
  binding used by the generated code.
* In `demo.ss`, a plain import of `syntax` lets us **use** the macro.
  The caller didn't import `tick!`. Hygiene preserves the binding in
  the template, even if the caller happens to define another `tick!`.

Call the phase of a module's runtime code zero. Its transformer code
runs at phase one. `begin-syntax` puts definitions there directly.
A macro that generates macros can go higher. `(phi: +2 "tags")`
shifts an import by two phases. `for-template` shifts down one.
Keep phase imports at module scope. A `begin-syntax` body is a good
place to define a helper using those imports.

This explains why building a client can require compiled *code* from
a library that exports a macro. The expander needs the implementation
of the transformer as well as its name.

## Separate compilation

From the same directory, use an isolated output directory so you can
see the artifacts for just this example.

```sh
mkdir -p lib
export GERBIL_LOADPATH="$PWD/lib${GERBIL_LOADPATH:+:$GERBIL_LOADPATH}"
gxc -d lib meter.ss api.ss tags.ss syntax.ss
ls lib/tour
gxi -e '(import :tour/api)' -e '(displayln (total (make-meter)))'
gxc -d lib -exe -o demo demo.ss
./demo
```

The last two results are `0` and `2`. With more than a handful of
modules use the [project builder](./getting-started.md). It takes care
of dependency order and output paths.

| Artifact | Consumer |
| --- | --- |
| `meter.ssi` | The expander imports bindings, including declarations needed to expand a client |
| `meter.ssxi` | The compiler requires this companion to `meter.ssi` for effects and optimization summaries |
| Native modules and phase-specific files | The loader runs code at the appropriate phase |
| Files under `lib/static` | The executable builder links the program and its dependencies |

A declaration such as the result of `make-meter` can guide expansion
in another module. A compiler proof discovered later can eliminate a
check there. Those are different jobs. See
[separate compilation and types](./type-semantics.md#separate-compilation).
Keep the outputs from a build together. Copying an old interface on
top of a new implementation can make a client compile against promises
that the code no longer keeps.

### Scripts, modules and native executables

`gxi demo.ss` runs the source as a script. We can also install the
program as a loadable module and run it by library name. Keep the
load path from the previous example.

```sh
gxc -d lib demo.ss
gxi -e '(import :tour/demo)'
gxi :tour/demo
```

Importing the module runs its top-level initializers. Here the import
produces no output. Running it by name also invokes the exported
`main` and prints `2`. A program can accept command-line arguments
with `(def (main . args) ...)` in all three forms, including the native
executable we built above.

By default, `gxc -exe` compiles modules separately and can reuse
object files under `lib/static`. A change confined to the driver
can therefore be cheap to rebuild. To give the optimizer a view of
the whole program at the cost of a more expensive build, try

```sh
gxc -d lib -exe -full-program-optimization -o demo-opt demo.ss
./demo-opt
```

The optimization level is a separate choice. `-O1` is the default.
`-O0` still checks declarations. `-S` stops before invoking Gambit so
you can inspect the generated Scheme. `-s` keeps intermediate Scheme
while compiling.

For modules that use foreign code, the executable builder reads linker
options from the modules' `.ldd` files. A build script writes one for each
`gxc:` target with `-ld-options` or `-cc-options`. Whole-program builds also
apply the C compiler flags recorded there, since they recompile the selected
modules together.
`-static` requests static linking of external
dependencies. A native executable can still depend on shared libraries.
Fully static linking requires suitable archives and a compatible
toolchain. Check the dependencies of the resulting binary on the
target system.

### Diagnosing a missing binding

1. Try importing the full library name in a fresh `gxi` with the same
   load path. The path entry should be the directory containing `tour/`.
2. Check the provider's export and every re-export. Check prefixes and
   renames at the client. A file can load successfully while leaving
   the particular name you need out of scope.
3. Check the phase. Is it the transformer that calls this procedure,
   or the code the transformer returns?
4. Rebuild stale dependencies before looking for a compiler bug.
   A running interpreter can still have an earlier definition loaded.
   See [reloading](./shell.md#reload).

`extern` declares a binding supplied by the runtime. It's appropriate
for a low-level bridge to an existing runtime symbol. It doesn't load
a library, recover its contracts or authorize assignment to the binding.
Prefer importing the provider when one exists.

## The language of a module

A prelude is itself a module. Its exports supply the initial vocabulary
for another module. `:gerbil/core` supplies the core language.
`:gerbil/base` also brings in the runtime bindings and their declared
types. We chose the latter in `gerbil.pkg`.

Here is a tiny language for writing event-counting programs. The prelude
can extend an existing language by re-exporting its bindings and adding
one of its own.

```scheme
;; counter-lang.ss
(import :gerbil/base "syntax")
(export (import: :gerbil/base) count-event!)
```

```scheme
;; example.ss
prelude: "counter-lang"
(import "meter")
(export main)
(def (main)
  (let (m (make-meter))
    (count-event! m hit)
    (displayln (total m))))
```

The module expander reads `prelude:` before expanding the body.
Run `gxi -e '(import "example")' -e '(main)'` to load it as a module.
The result is `1`. A script read as a sequence of REPL expressions
doesn't process file-module directives in the same way.

A language can go much further. `%%ref` handles references, `%%app`
handles applications, and `%%begin-module` receives the module body.
For instance Gerbil's own dotted notation depends on how its prelude
expands references and applications. A library can also define new
import and export transformations with `defsyntax-for-import` and
`defsyntax-for-export`.

To change how the source is **read**, a language can export
`read-module-body` at phase one. A `#lang` header selects the language
before the rest of the file is read. The reader consumes the input port
and returns a list of syntax objects. Those forms still pass through
normal hygienic expansion.

```scheme
#lang :gerbil/polydactyl
(export main)
(def (main) (displayln [+ 1 2]))
```

Save this as `poly.ss` and run `gxi -e '(import "poly")' -e '(main)'`.
This prints `3`. In ordinary Gerbil the brackets would construct a list
containing the procedure `+` and two integers. Try `gxi --lang polydactyl`
for the corresponding interactive language. The
[custom language tutorial](../tutorial/lang/README.md) develops this idea
further.
