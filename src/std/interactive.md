# Interactive development

## Overview

Read the documentation of a binding, inspect macro expansions, enter a
module context or reload source in a running Gerbil session. The module uses
the expander and is intended for `gxi`, which imports it when it starts a REPL.

At the REPL, start with `@doc` to look up an unfamiliar form. If a macro
expansion surprises you, `@expand1` shows just the first step, which is often
enough to see where a binding came from.

```scheme
(import :std/interactive)
```

### Reading the documentation

```scheme nocheck
> (@doc list-sort)
;; :gambit-doc/pairs-and-lists  (src/gambit-doc/pairs-and-lists.md:476)
### list-sort list-sort!

(list-sort less? list)
(list-sort! less? list)
...
```

The first line has the page and the line of the section in the source of
the documentation. A last line that starts with `;; also in:` names the
other pages that document the binding.

`gxi` also shows it for Gambit's help command: `,(h list-sort)` and
`(help list-sort)` are the same as `(@doc list-sort)`, and `,h` alone says
so.

### Expanding a form

```scheme
(defrule (twice e) (let (v e) (+ v v)))
(@expand1 (twice 21))
```

The expander prints the result of one transformation and returns the
syntax object for further inspection. Expanding this expression does
not evaluate the addition. Use `@expand-expr` for a fully expanded
expression.

## Exports

| Binding | Purpose |
| --- | --- |
| [`@doc`](#doc) | Show the documentation of a binding. |
| [`@expand`](#expand) | Expand a literal form. |
| [`@expand-expr`](#expand-expr) | Expand in expression context. |
| [`@expand1`](#expand1) | Take one expansion step. |
| [`enter!`](#enter) | Start a nested REPL. |
| [`import/base`](#importbase) | Import loaded libraries by prefix. |
| [`reload!`](#reload) | Reload and import modules. |
| [`reload-all!`](#reload-all) | Reload matching libraries. |
| [`reload1!`](#reload1) | Reload one module. |
| [`enter-module!`](#enter-module) | Enter a computed module name. |
| [`macro-expand`](#macro-expand) | Expand a computed form. |
| [`macro-expand-expr`](#macro-expand-expr) | Expand a computed expression. |
| [`macro-expand1`](#macro-expand1) | Expand a computed form once. |
| [`repl-help`](#repl-help) | Show the documentation for `,h` and `help`. |

## Reference

### Macros

#### @doc

```scheme def
(@doc id)
```

Show the section of the reference that documents `id`, as Markdown. `@doc`
resolves `id` where it is written, so it knows which module defines the
binding. The section comes from the page of that module, or else from the
page of a module above it that exports the binding: `format` is defined in
`:std/format/api` and documented in `:std/format`. An identifier that isn't
bound shows a section about its name, so you can read about a procedure
before you import its module.

The index of the documentation is the first `doc-index.scm` in the load
path, which is read the first time. The installation has it in `lib`. The
environment variable `GERBIL_DOC_INDEX` can name another file.

In a shell, [`gerbil doc`](../tools/gxdoc.md) shows the same.
The REPL in the browser has its own `@doc`, without this module.

#### @expand

```scheme def
(@expand form)
```

Pass the unevaluated form to `macro-expand`.

#### @expand-expr

```scheme def
(@expand-expr form)
```

Use expression expansion rules for the given form.

#### @expand1

```scheme def
(@expand1 form)
```

Show the next expansion without recursively expanding the result.

#### enter!

```scheme def
(enter! module)
```

Read the module name literally and switch the expander context for the duration of a nested REPL.

#### import/base

```scheme def
(import/base "prefix")
```

Match non-builtin module paths already loaded in the process. This does not search the filesystem.

#### reload!

```scheme def
(reload! module ...)
```

Expand a `reload1!` form per module, in order. Top-level initialization can run again.

Compiled modules that call the reloaded module may use `##fast-call`,
which skips the arity check. After a reload from source, such a caller
can crash the process. Do a clean build of the code you reload with
`GERBIL_BUILD_NO_FAST_CALL=1` set, or compile it with `gxc -no-fast-call`;
see [Reloading compiled callers](../tools/gxc.md#reloading-compiled-callers).

#### reload-all!

```scheme def
(reload-all! "prefix")
```

Use a literal path prefix such as `"app/"`. Reload matching non-builtin modules in their previous load order and import them.

#### reload1!

```scheme def
(reload1! module)
```

A file path reloads the source. A library identifier also reloads previously loaded modules under its path prefix.

### Procedures

#### enter-module!

```scheme def
(def (enter-module! mod))
```

Like `enter!` with an evaluated module argument. Leaving the nested REPL restores the preceding context.

#### macro-expand

```scheme def
(def (macro-expand expr (expand-e core-expand*)))
```

Apply `expand-e`, pretty-print the resulting datum and return the expanded syntax object.

#### macro-expand-expr

```scheme def
(def (macro-expand-expr expr))
```

Use `core-expand-expression` as the expansion procedure.

#### macro-expand1

```scheme def
(def (macro-expand1 expr))
```

Use `core-expand1` as the expansion procedure.

#### repl-help

```scheme def
(def (repl-help subject))
```

Show the documentation of `subject`, a symbol or a procedure, as `@doc`
does; `subject` is resolved when this is called, so it needs the binding in
the current context. A procedure stands for its name, without its module.
`gxi` makes this Gambit's help hook, `(##help-hook-set! repl-help)`, so
that `,(h id)` and `(help id)` show the documentation of `id`, and `,h`
alone, or after an error, says how to use them.
