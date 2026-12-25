# Language parsers

The `:std/text/parser` directory contains several modules. Select a
parser according to the shape of the input and the way you want to
describe its grammar.

For a small grammar inside a module, start with [`deflexer` and
`defparser`](parser/ebnf.md). A larger grammar can occupy its own [language
module](parser/ebnf/lang.md) and export a parser to the rest of the program.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/text/parser/ll1`](parser/ll1.md) | Combine parsers over a character reader with one character of lookahead. |
| [`:std/text/parser/char-set`](parser/char-set.md) | Classify characters in a lexer or parser. |
| [`:std/text/parser/base`](parser/base.md) | Preserve tokens and locations, construct syntax and report parse errors. |
| [`:std/text/parser/ebnf`](parser/ebnf.md) | Define lexers and parsers with `deflexer` and `defparser`. |

For a grammar that needs backtracking, see the separate
[Parsec library](parsec.md). For matching text without building a syntax
tree, see [regular expressions](rx.md).

## A grammar as a module

Use `#lang :std/text/parser/ebnf/lang` at the top of a grammar file.
The prelude reads lexer and parser declarations and exports the resulting
bindings. A client imports the grammar like an ordinary Gerbil module.

The [custom language tutorial](../../tutorial/lang/README.md) implements
a small language in stages. Read its [grammar](../../tutorial/lang/scuby-grammar.ss)
alongside the [language prelude](parser/ebnf/lang.md) to see how a
sequence of tokens becomes a module.
