# The interactive shell

Run `gxi` without arguments for an interactive Gerbil session. The
interpreter loads `lib/init.ss` from the installation and then
`~/.gerbil/init.ss` if it exists. The first file imports `:std/interactive`,
which provides the operations below. A script that needs them can import
the module explicitly.

## Working in a project

From the directory containing `gerbil.pkg` in the
[example project](./getting-started.md), run

```sh
gerbil env gxi
```

```scheme
(import :example/hello/lib)
(greeting "Grace")                  ; "Hello, Grace!"
(load-path)
```

`gerbil env` runs a command with the project's workspace and tools.
`(load-path)` shows the directories the interpreter actually searches.
Use `(add-load-path! "/path/to/lib")` to prepend a directory for this
session.

## Read the documentation

`@doc` shows the documentation of a binding, without leaving the prompt:

```scheme nocheck
> (@doc list-sort)
;; :gambit-doc/pairs-and-lists  (src/gambit-doc/pairs-and-lists.md:476)
### list-sort list-sort!

(list-sort less? list)
(list-sort! less? list)
...
```

It works for procedures, macros and types, and for names that you haven't
imported yet. The first line has the page, so `(@doc read-json)` also tells
you which module to import. The REPL on the site of the documentation has
`@doc` too, and [`gerbil doc`](../tools/gxdoc.md) shows the same in a shell:

```sh
gerbil doc :std/format#format
```

See [`@doc`](../std/interactive.md#doc) in the reference.

## Reload

After editing a source file and rebuilding the library, reload the
module into the session.

```scheme
(reload! :example/hello/lib)
(greeting "Grace")
```

`reload!` takes one or more module paths and imports the new bindings.
A string such as `(reload! "hello/lib.ss")` reads the named source file.
A library path uses the module search path. To reload the loaded modules
under a common prefix in their original load order, use
`(reload-all! "example/hello/")`. The prefix is a string without the
leading colon.

Reloading a library doesn't re-expand code that used one of its macros.
Rebuild the clients too if you change an expansion. When you change a
class layout, start a fresh session so old instances don't survive.

## Enter a module

```scheme
(enter! :example/hello/lib)
```

This starts a nested REPL in the module's syntactic context. You can
inspect internal bindings without exporting them.

## Inspect an expansion

```scheme
(@expand1 (when ready? (run)))
(@expand (when ready? (run)))
(@expand-expr (let (x 1) (+ x 2)))
```

`@expand1` performs one expansion step. `@expand` continues until the
outer form is a core form. `@expand-expr` expands an entire expression,
including its subexpressions. These macros print the expansion and return
a syntax object. To work on data you already have, use the corresponding
procedures.

```scheme
(def form '(when ready? (run)))
(macro-expand1 form)
(macro-expand form)
(macro-expand-expr '(let (x 1) (+ x 2)))
```

## Personal initialization

Put imports you use at the prompt in `~/.gerbil/init.ss`. For example,

```scheme
(import :gerbil/base :std/iter :std/format)
```

A program run as `gxi program.ss` skips interactive initialization.
Put the imports the program needs in its own source.
