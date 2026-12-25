# Scheme in infix syntax

Write expressions in infix syntax (SIX), as in Gambit: `\3+4` is `(+ 3 4)`.

Gerbil's reader reads `\expr` as `(six.infix ast)`, where the nodes of the
tree are forms like `(six.x+y x y)` and `(six.literal 3)`. This module gives
them Gambit's meaning: C's operators and statements, with some borrowed from
JavaScript and Python, such as `===`, `**` and `//`. The
[Gambit syntax reference](../gambit-doc/syntax.md) has the grammar and the
meaning of each node.

Import `:std/six` explicitly in the REPL, just as in a module or script.

```scheme
> (import :std/six)
> (list (+ 1 2) \3+4 (+ 5 6))
(3 7 11)
> \[ 1+2, \(+ 3 4), 5+6 ]
(3 7 11)
```

The same import enables infix expressions in source files.

```scheme
(import :std/six)
```

### Reading infix

Outside parentheses, an infix expression ends at a space, so write
`\(x + 1)` with them and `\x+1` without. Inside the infix, `\` reads a
Gerbil datum, which is an expression of Gerbil with its own lexical
context:

```scheme
> (def l [7 8])
> \(1 : \(cdr l))
(1 8)
> (def v (vector 1 2 3))
> \(v[1] = 20)
20
> v
#(1 20 3)
> (map \function (x) { return x*x; } [1 2 3])
(1 4 9)
```

A Gerbil expression in a branch is evaluated only if the branch is taken,
as in `\(ok ? \(f) : \(g))`.

[`:std/js`](js.md) also exports a `six.infix`, which reads the same syntax
as JavaScript instead; import one or the other.

## Exports

| Binding | Purpose |
| --- | --- |
| [`six.infix`](#sixinfix) | Expand infix syntax with Gambit's meaning. |

## Reference

### Macros

#### six.infix

```scheme def
(six.infix ast)
```

Expand the infix tree `ast` with Gambit's macros for its nodes, and
expand the result as Gerbil code in the lexical context of the use.
Variables in the infix refer to Gerbil's bindings, local or global, and a
macro can use infix hygienically. A node without a meaning in Gambit,
such as `six.return` outside a function or `six.goto`, stays a call to an
unbound procedure.

```scheme
> (def x 10)
> \x*2+1
21
> (let (x 1) \x+1)
2
> (let (n 0) \(n += 5) n)
5
```
