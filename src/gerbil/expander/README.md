# The Expander

The expander resolves names and reduces Gerbil forms to a small language
shared by the interpreter and compiler. Its inputs and outputs are syntax
objects. The distinction between syntax and ordinary data matters even for
an expression with no macros of your own.

```scheme
(import :gerbil/expander)
(def form (quote-syntax (let (x 20) (+ x 2))))
(syntax->datum (core-expand form))
;; (%#let-values (((x) (%#quote 20)))
;;   (%#call (%#ref +) (%#ref x) (%#quote 2)))
(eval-syntax form)                    ; 22
```

`let` has introduced a local binding, `+` is a reference and the numbers
are literals. The two occurrences of `x` share a lexical identity. The
printed datum is convenient for inspection but loses the information
that establishes this connection. Pass the original expanded syntax to
a consumer such as [interpreter-compile](../interpreter.md#interpreter-compile).

| Task | Reference |
| --- | --- |
| Read forms and preserve source locations | [The reader and ASTs](ast.md) |
| Convert between syntax objects and data | [Syntax objects](syntax-objects.md) |
| Compare and resolve identifiers | [Identifiers and bindings](identifiers.md) |
| Process syntax lists, properties and patterns | [Syntax utilities](utilities.md) |
| Report a bad form at its origin | [Syntax errors](syntax-errors.md) |
| Define a macro | [Writing transformers](../core/transformers.md) |
| Inspect the language produced by expansion | [Core expander syntax](../core/core-expander-syntax.md) |

## Phases and contexts

The core prelude supplies the transformer API at phase 1. Import
`:gerbil/expander` to use it at phase 0, as in the example above. A
phase is relative to the surrounding module. A macro running one phase
above its client can itself use a macro defined a further phase up.

| Parameter | Meaning |
| --- | --- |
| `current-expander-context` | Scope in which new names are bound and references resolved |
| `current-expander-phi` | Current phase, initially zero |
| `current-expander-marks` | Hygiene marks in effect while expanding a transformer |
| `current-expander-path` | Expansion path maintained by the driver |
| `current-expander-compiling?` | Whether this expansion is part of compilation |
| `current-compilation-target` | Backend selected for the output, such as `C` or `js` |
| `current-portable-fixnums?` | Whether generated code must respect the common fixnum range. `portable-fixnum?` tests that range |
| `current-module-reader-path`, `current-module-reader-args` | Input path and arguments for the module reader |

`local-context?` recognizes a nested lexical scope. `make-local-context`
constructs one. `top-context?`, `module-context?` and `prelude-context?`
distinguish the surrounding top level, module and prelude environments.
`(core-context-top)` walks out to the enclosing top context.
`expander-context-id` identifies a context. `module-context-ns` gives
the namespace used for a module's runtime names.

## Expanding and evaluating forms

| Call | Effect |
| --- | --- |
| `(core-expand stx)` | Expand a top-level form in the current context. Definitions can extend that context |
| `(core-expand stx #t)` | Require an expression |
| `(core-expand-head stx)` | Expand the outer form until its head is a bound core form. Its operands can still contain macros |
| `(core-expand-expression+1 stx)` | Expand an expression one phase higher |
| `(core-quote-syntax stx)` | Capture the context and marks for later resolution |
| `(eval-syntax stx)` | Expand and evaluate a source form through the installed compiler and evaluator hooks |
| `(eval-syntax+1 stx)` | Do the same at the next phase |

Both evaluation procedures accept an optional expression flag. Expansion
itself may execute transformer code, load dependencies and change bindings.
To inspect literal input without running its transformers, stop after
`read-syntax`.

## Expanders

A syntax binding contains an expander or another syntax value. Use
`expander?` and `expander-e` to inspect an expander, and
`expander-binding?` and `expander-binding-e` for an expander binding.
`feature-expander?` recognizes a feature used by `cond-expand`.

`make-user-expander` builds a transformer with a definition context
and phase. `user-expander?`, `user-expander-context` and
`user-expander-phi` expose that information. `(core-apply-expander K stx)`
applies a transformer using the expansion protocol. Directly invoking
a transformer procedure can bypass mark management. The lower-level
`core-apply-user-macro` takes the transformer, input, context, phase
and method explicitly.

`make-import-expander`, `make-export-expander` and
`make-import-export-expander` wrap procedures for their respective
module contexts. Their predicates are `import-expander?`,
`export-expander?` and `import-export-expander?`. Normally use the
[definition macros](../core/modules.md) that construct these objects.

## Modules

```scheme
(import :gerbil/expander)
(def ctx (import-module ':gerbil/core))
(module-context? ctx)                ; #t
(map module-export-name (module-context-export ctx))
```

`(import-module path reload? eval?)` returns the module context. Both
flags default to `#f`. The first requests a reload, the second also
evaluates the module. `(eval-module ctx)` requests evaluation explicitly.
A module can expose a binding through several imports and at several
phases. Use both the name and phase when building an export index.

`core-library-module-path?` recognizes library paths.
`core-resolve-library-module-path` locates a library on the load path.
`core-resolve-module-path` resolves module specifications and
`core-resolve-path` resolves ordinary source paths. The latter two
accept an optional relative origin. A source location lets a transformer
resolve a file beside its input independently of the working directory.

`(core-runtime-module-deps ctx)` returns the runtime dependencies of a
module context in link order. It includes transitive dependencies and
the prelude, taking phase shifts into account. Extension lookup uses
`(core-runtime-module-distance ctx provider)` to find the shortest runtime
import path, measured in import edges. It returns `#f` for an unreachable
provider. The expander caches distances for the current module until its
import list changes. A module entered at the REPL treats loaded providers
as direct imports.

| Record | Inspection |
| --- | --- |
| Module context | `module-context-import`, `module-context-export` and `module-context-code` give dependencies, exports and expanded code |
| `module-import?` | `module-import-source`, `module-import-name`, `module-import-phi` and `module-import-weak?` identify the imported binding |
| `module-export?` | `module-export-context` and `module-export-key` locate the source binding. `module-export-name`, `module-export-phi` and `module-export-weak?` describe its public view |
| `import-set?` | `import-set-source`, `import-set-phi` and `import-set-imports` describe a group |
| `export-set?` | `export-set-source`, `export-set-phi` and `export-set-exports` describe a group |

`core-expand-import-source` and `core-expand-export-source` process
individual specifications. Use `core-resolve-module-export` to recover
the binding behind an export. A re-export can return an import binding.
`(core-module-export->import out rename shift)` creates an import
from an export, defaulting to no rename and a zero phase shift.
`make-module-import` and `make-module-export` construct the records
directly when implementing an expander.
