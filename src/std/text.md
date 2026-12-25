# Text processing

For structured documents, start with [markup languages](text/markup.md).
For a custom grammar, choose [parser combinators](text/parsec.md) or
the [parser generator](text/parser.md). The [encoding modules](encoding.md)
handle conversions between bytes and characters.

A filename filter may need only a [glob](text/glob.md). A log reader that
extracts fields can [compile a regular expression once](text/rx.md) and
reuse it for each line. For nested expressions, use a grammar.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/text/glob`](text/glob.md) | Match names with glob patterns. |
| [`:std/text/diff`](text/diff.md) | Compare texts by character or line, and write unified diffs. |
| [`:std/text/rx`](text/rx.md) | Match text or bytes without backtracking and extract captures. |
| [`:std/text/include`](text/include.md) | Embed a text file in a module at expansion time. |
| [`:std/text/template`](text/template.md) | Interpolate values into string templates. |
| [`:std/text/parsec`](text/parsec.md) | Compose parsers from smaller parsers. |
| [`:std/text/parser/char-set`](text/parser/char-set.md) | Classify characters when writing a lexer. |
| [`:std/text/parser/ll1`](text/parser/ll1.md) | Build a predictive parser from a grammar. |
