# Gambit Reader Syntax

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

These examples use Gambit's reader. Gerbil selects a readtable with its prelude. See [Readtables](readtables.md) for the controls.

## Boolean syntax

Booleans are required to be followed by a delimiter
(i.e. `#f64()` is not the boolean `#f` followed by the
number `64` and the empty list).

## Character syntax

Characters are required to be followed by a delimiter
(i.e. `#\spaceballs` is not the character `#\space` followed
by the symbol `balls`).  The lexical syntax of characters is
extended to allow the following:

- `#\nul`: Unicode character 0
- `#\alarm`: Unicode character 7
- `#\backspace`: Unicode character 8
- `#\tab`: Unicode character 9
- `#\newline`: Unicode character 10 (newline character)
- `#\linefeed`: Unicode character 10
- `#\vtab`: Unicode character 11
- `#\page`: Unicode character 12
- `#\return`: Unicode character 13
- `#\esc`: Unicode character 27
- `#\space`: Unicode character 32 (space character)
- `#\delete`: Unicode character 127
- `#\xhh`: character encoded in hexadecimal (>= 1 hexadecimal digit)
- `#\uhhhh`: character encoded in hexadecimal (exactly 4 hexadecimal digits)
- `#\Uhhhhhhhh`: character encoded in hexadecimal (exactly 8 hexadecimal digits)

## String syntax

The lexical syntax of quoted strings is extended to allow the following
escape codes:

- `\a`: Unicode character 7
- `\b`: Unicode character 8
- `\t`: Unicode character 9
- `\n`: Unicode character 10 (newline character)
- `\v`: Unicode character 11
- `\f`: Unicode character 12
- `\r`: Unicode character 13
- `\"`: `"`
- `\\`: `\`
- `\|`: `|`
- `\?`: `?`
- `\ooo`: character encoded in octal (1 to 3 octal digits, first digit must be less
  than 4 when there are 3 octal digits)
- `\xhh`: character encoded in hexadecimal (>= 1 hexadecimal digit)
- `\uhhhh`: character encoded in hexadecimal (exactly 4 hexadecimal digits)
- `\Uhhhhhhhh`: character encoded in hexadecimal (exactly 8 hexadecimal digits)
- `\<space>`: Unicode character 32 (space character)
- `\<newline><whitespace-except-newline>*`: This sequence expands to nothing (it is useful for splitting a long
  string literal on multiple lines while respecting proper indentation
  of the source code)

Gambit also supports a “here string” syntax that is similar
to shell “here documents”.  For example:

```scheme
> (pretty-print #<<THE-END
hello
world
THE-END
)
"hello\nworld"
```

The here string starts with the sequence `#<<`.  The part of the
line after the `#<<` up to and including the newline character is
the key. The first line afterward that matches the key marks the end
of the here string.  The string contains all the characters between
the start key and the end key, with the exception of the newline
character before the end key.

## Symbol syntax

The lexical syntax of symbols is extended to allow a leading and
trailing vertical bar (e.g. `|a\|b"c:|`).  The symbol's name
corresponds verbatim to the characters between the vertical bars
except for escaped characters.  The same escape sequences as for
strings are permitted except that `"` does not need to be escaped
and `|` needs to be escaped.

For example:

```scheme
> (symbol->string '|a\|b"c:|)
"a|b\"c:"
```

## Keyword syntax

The lexical syntax of keywords is like symbols, but with a colon at
the end (note that this can be changed to a leading colon by setting
the `keywords-allowed?` field of the readtable to the symbol
`prefix`).  A colon by itself is not a keyword, it is a symbol.
Vertical bars can be used like symbols but the colon must be outside
the vertical bars.  Note that the string returned by the
`keyword->string` procedure does not include the colon.

For example:

```scheme
> (keyword->string 'foo:)
"foo"
> (map keyword? '(|ab()cd:| |ab()cd|: : ||:))
(#f #t #f #t)
```

## Box syntax

The lexical syntax of boxes is `#&obj` where *obj* is the
content of the box.

For example:

```scheme
> (list '#&"hello" '#&123)
(#&"hello" #&123)
> (box (box (+ 10 20)))
#&#&30
```

## Number syntax

The lexical syntax of the special inexact real numbers is as follows:

- `+inf.0`: positive infinity
- `-inf.0`: negative infinity
- `+nan.0`: “not a number”
- `-0.`: negative zero (`0.` is the positive zero)

## Homogeneous vector syntax

Homogeneous vectors are vectors containing raw numbers of the same
type (signed or unsigned exact integers or inexact reals).  There are
10 types of homogeneous vectors:
`s8vector` (vector of 8 bit signed integers),
`u8vector` (vector of 8 bit unsigned integers),
`s16vector` (vector of 16 bit signed integers),
`u16vector` (vector of 16 bit unsigned integers),
`s32vector` (vector of 32 bit signed integers),
`u32vector` (vector of 32 bit unsigned integers),
`s64vector` (vector of 64 bit signed integers),
`u64vector` (vector of 64 bit unsigned integers),
`f32vector` (vector of 32 bit floating point numbers),
and `f64vector` (vector of 64 bit floating point numbers).

The external representation of homogeneous vectors is similar to
normal vectors but with the `#(` prefix replaced respectively
with
`#s8(`, `#u8(`,
`#s16(`, `#u16(`,
`#s32(`, `#u32(`,
`#s64(`, `#u64(`,
`#f32(`, and `#f64(`.

The elements of the integer homogeneous vectors must be exact integers
fitting in the given precision.  The elements of the floating point
homogeneous vectors must be inexact reals.

## Special #! syntax

The lexical syntax of the special `#!` objects is as follows:

- `#!eof`: end-of-file object
- `#!void`: void object
- `#!optional`: optional object
- `#!rest`: rest object
- `#!key`: key object

## Multiline comment syntax

Multiline comments are delimited by the tokens `#|` and `|#`.
These comments can be nested.

## Scheme infix syntax extension

The reader supports an infix syntax extension which is called SIX
(Scheme Infix eXtension).  This extension is both supported by the
`read` procedure and in program source code.

The backslash character is a delimiter that marks the beginning of a
single datum expressed in the infix syntax (the details are given
below).  One way to think about it is that the backslash character
escapes the prefix syntax temporarily to use the infix syntax.  For
example a three element list could be written as `(X \Y Z)`, the elements *X* and *Z* are expressed
using the normal prefix syntax and *Y* is expressed using the
infix syntax.

When the reader encounters an infix datum, it constructs a syntax tree
for that particular datum.  Each node of this tree is represented with
a list whose first element is a symbol indicating the type of node.
For example, `(six.identifier abc)` is the representation of the
infix identifier `abc` and `(six.index (six.identifier abc) (six.identifier i))` is the representation of the infix datum
`abc[i];`.  The reader will return this representation wrapped
with a `(six.infix ...)` form.

### SIX grammar

The SIX grammar is given below.  On the left hand side are the
production rules.  On the right hand side is the datum that is
constructed by the reader.  The notation *$i* denotes the datum
that is constructed by the reader for the *i*th part of the
production rule.

In this grammar most statements end with a semicolon.  When the
\<infix datum> is immediately following the backslash character
that indicates the start of an infix datum, the ending semicolon is
optional (a semicolon is automatically inserted when the datum could
be complete and a whitespace or inappropriate character is encountered
such as a closing parenthesis).  For example `(f \2*n (list) \5)` is equivalent to `(f \2*n; (list) \5;)`.

|   |   |
| --- | --- |
| \<infix datum> ::= |
|     \<stat> | *$1* |
| \<stat> ::= |
|     \<if stat> | *$1* |
|   \| \<for stat> | *$1* |
|   \| \<while stat> | *$1* |
|   \| \<do stat> | *$1* |
|   \| \<switch stat> | *$1* |
|   \| \<case stat> | *$1* |
|   \| \<break stat> | *$1* |
|   \| \<continue stat> | *$1* |
|   \| \<label stat> | *$1* |
|   \| \<goto stat> | *$1* |
|   \| \<return stat> | *$1* |
|   \| \<import stat> | *$1* |
|   \| \<from stat> | *$1* |
|   \| \<expression stat> | *$1* |
|   \| \<procedure definition> | *$1* |
|   \| \<variable definition> `;` | *$1* |
|   \| \<clause stat> | *$1* |
|   \| \<compound stat> | *$1* |
|   \| `;` | `(six.compound)` |
| \<if stat> ::= |
|     `if` `(` \<pexpr> `)` \<stat> | `(six.if $3 $5)` |
|   \| `if` `(` \<pexpr> `)` \<stat> `else` \<stat> | `(six.if $3 $5 $7)` |
| \<for stat> ::= |
|     `for` `(` \<stat> \<oexpr> `;` \<oexpr> `)` \<stat> | `(six.for $3 $4 $6 $8)` |
| \<while stat> ::= |
|     `while` `(` \<pexpr> `)` \<stat> | `(six.while $3 $5)` |
| \<do stat> ::= |
|     `do` \<stat> `while` `(` \<pexpr> `)` `;` | `(six.do-while $2 $5)` |
| \<switch stat> ::= |
|     `switch` `(` \<pexpr> `)` \<stat> | `(six.switch $3 $5)` |
| \<case stat> ::= |
|     `case` \<expr> `:` \<stat> | `(six.case $2 $4)` |
| \<break stat> ::= |
|     `break` `;` | `(six.break)` |
| \<continue stat> ::= |
|     `continue` `;` | `(six.continue)` |
| \<label stat> ::= |
|     \<identifier> `:` \<stat> | `(six.label $1 $3)` |
| \<goto stat> ::= |
|     `goto` \<expr> `;` | `(six.goto $2)` |
| \<return stat> ::= |
|     `return` `;` | `(six.return)` |
|   \| `return` \<expr> `;` | `(six.return $2)` |
| \<import stat> ::= |
|     `import` \<nonempty import clause list> `;` | `(six.import $2...)` |
| \<from stat> ::= |
|     `from` \<expr> `import` \<nonempty import clause list> `;` | `(six.from-import $2 $4...)` |
|     `from` \<expr> `import` `*` `;` | `(six.from-import-* $2)` |
| \<import clause> ::= |
|     \<expr1> `as` \<expr2> | `(six.xasy $1 $3)` |
|   \| \<expr1> | *$1* |
| \<import clause list> ::= |
|     \<nonempty import clause list> | `($1...)` |
|   \|  | `()` |
| \<nonempty import clause list> ::= |
|     \<import clause> | `($1)` |
|   \| \<import clause> `,` \<nonempty import clause list> | `($1 $3...)` |
| \<expression stat> ::= |
|     \<expr> `;` | *$1* |
| \<clause stat> ::= |
|     \<expr> `.` | `(six.clause $1)` |
| \<pexpr> ::= |
|     \<procedure definition> | *$1* |
|   \| \<variable definition> | *$1* |
|   \| \<expr> | *$1* |
| \<procedure definition> ::= |
|     \<type> \<id-or-prefix> `(` \<parameters> `)` \<body> | `(six.define-procedure $2 (six.procedure $1 $4 $6))` |
|   \| `function` \<id-or-prefix> `(` \<parameters> `)` \<body> | `(six.define-procedure $2 (six.procedure #f $4 $6))` |
| \<variable definition> ::= |
|     \<type> \<id-or-prefix> \<dimensions> \<iexpr> | `(six.define-variable $2 $1 $3 $4)` |
| \<iexpr> ::= |
|     `=` \<expr> | *$2* |
|   \|  | `#f` |
| \<dimensions> ::= |
|   \| `[` \<expr> `]` \<dimensions> | `($2 . $4)` |
|   \|  | `()` |
| \<oexpr> ::= |
|     \<expr> | *$1* |
|   \|  | `#f` |
| \<expr> ::= |
|     \<expr22> | *$1* |
| \<expr22> ::= |
|     \<expr21> `:-` \<expr22> | `(six.x:-y $1 $3)` |
|   \| \<expr21> | *$1* |
| \<expr21> ::= |
|     \<expr21> `,` \<expr20> | `(\|six.x,y\| $1 $3)` |
|   \| \<expr20> | *$1* |
| \<expr20> ::= |
|     `yield` \<expr20> | `(six.yieldx $2)` |
|   \| \<expr19> | *$1* |
| \<expr19> ::= |
|     \<expr18> `:=` \<expr19> | `(six.x:=y $1 $3)` |
|   \| \<expr18> | *$1* |
| \<expr18> ::= |
|     \<expr17> `%=` \<expr18> | `(six.x%=y $1 $3)` |
|   \| \<expr17> `&=` \<expr18> | `(six.x&=y $1 $3)` |
|   \| \<expr17> `**=` \<expr18> | `(six.x**=y $1 $3)` |
|   \| \<expr17> `*=` \<expr18> | `(six.x*=y $1 $3)` |
|   \| \<expr17> `@=` \<expr18> | `(six.x@=y $1 $3)` |
|   \| \<expr17> `+=` \<expr18> | `(six.x+=y $1 $3)` |
|   \| \<expr17> `-=` \<expr18> | `(six.x-=y $1 $3)` |
|   \| \<expr17> `//=` \<expr18> | `(six.x//=y $1 $3)` |
|   \| \<expr17> `/=` \<expr18> | `(six.x/=y $1 $3)` |
|   \| \<expr17> `<<=` \<expr18> | `(six.x<<=y $1 $3)` |
|   \| \<expr17> `=` \<expr18> | `(six.x=y $1 $3)` |
|   \| \<expr17> `>>>=` \<expr18> | `(six.x>>>=y $1 $3)` |
|   \| \<expr17> `>>=` \<expr18> | `(six.x>>=y $1 $3)` |
|   \| \<expr17> `^=` \<expr18> | `(six.x^=y $1 $3)` |
|   \| \<expr17> `\|=` \<expr18> | `(\|six.x\\|=y\| $1 $3)` |
|   \| \<expr17> | *$1* |
| \<expr17> ::= |
|     \<expr16> `:` \<expr17> | `(six.x:y $1 $3)` |
|   \| \<expr16> | *$1* |
| \<expr16> ::= |
|     \<expr15> `?` \<expr> `:` \<expr16> | `(six.x?y:z $1 $3 $5)` |
|   \| \<expr15> | *$1* |
| \<expr15> ::= |
|     \<expr15> `or` \<expr14> | `(six.xory $1 $3)` |
|   \| \<expr14> | *$1* |
| \<expr14> ::= |
|     \<expr14> `and` \<expr13> | `(six.xandy $1 $3)` |
|   \| \<expr13> | *$1* |
| \<expr13> ::= |
|     `not` \<expr13> | `(six.notx $1)` |
|   \| \<expr12> | *$1* |
| \<expr12> ::= |
|     \<expr12> `\|\|` \<expr11> | `(\|six.x\\|\\|y\| $1 $3)` |
|   \| \<expr12> `??` \<expr11> | `(six.x??y $1 $3)` |
|   \| \<expr11> | *$1* |
| \<expr11> ::= |
|     \<expr11> `&&` \<expr10> | `(six.x&&y $1 $3)` |
|   \| \<expr10> | *$1* |
| \<expr10> ::= |
|     \<expr10> `\|` \<expr9> | `(\|six.x\\|y\| $1 $3)` |
|   \| \<expr9> | *$1* |
| \<expr9> ::= |
|     \<expr9> `^` \<expr8> | `(six.x^y $1 $3)` |
|   \| \<expr8> | *$1* |
| \<expr8> ::= |
|     \<expr8> `&` \<expr7> | `(six.x&y $1 $3)` |
|   \| \<expr7> | *$1* |
| \<expr7> ::= |
|     \<expr7> `!=` \<expr6> | `(six.x!=y $1 $3)` |
|   \| \<expr7> `==` \<expr6> | `(six.x==y $1 $3)` |
|   \| \<expr7> `!==` \<expr6> | `(six.x!==y $1 $3)` |
|   \| \<expr7> `===` \<expr6> | `(six.x===y $1 $3)` |
|   \| \<expr6> | *$1* |
| \<expr6> ::= |
|     \<expr6> `<` \<expr5> | `(six.x<y $1 $3)` |
|   \| \<expr6> `<=` \<expr5> | `(six.x<=y $1 $3)` |
|   \| \<expr6> `>` \<expr5> | `(six.x>y $1 $3)` |
|   \| \<expr6> `>=` \<expr5> | `(six.x>=y $1 $3)` |
|   \| \<expr6> `in` \<expr5> | `(six.xiny $1 $3)` |
|   \| \<expr6> `is` \<expr5> | `(six.xisy $1 $3)` |
|   \| \<expr6> `instanceof` \<expr5> | `(six.xinstanceofy $1 $3)` |
|   \| \<expr5> | *$1* |
| \<expr5> ::= |
|     \<expr5> `<<` \<expr4> | `(six.x<<y $1 $3)` |
|   \| \<expr5> `>>` \<expr4> | `(six.x>>y $1 $3)` |
|   \| \<expr5> `>>>` \<expr4> | `(six.x>>>y $1 $3)` |
|   \| \<expr4> | *$1* |
| \<expr4> ::= |
|     \<expr4> `+` \<expr3> | `(six.x+y $1 $3)` |
|   \| \<expr4> `-` \<expr3> | `(six.x-y $1 $3)` |
|   \| \<expr3> | *$1* |
| \<expr3> ::= |
|     \<expr3> `%` \<expr2> | `(six.x%y $1 $3)` |
|   \| \<expr3> `*` \<expr2> | `(six.x*y $1 $3)` |
|   \| \<expr3> `@` \<expr2> | `(six.x@y $1 $3)` |
|   \| \<expr3> `/` \<expr2> | `(six.x/y $1 $3)` |
|   \| \<expr3> `//` \<expr2> | `(six.x//y $1 $3)` |
|   \| \<expr2> | *$1* |
| \<expr2> ::= |
|     `&` \<expr2> | `(six.&x $2)` |
|   \| `+` \<expr2> | `(six.+x $2)` |
|   \| `-` \<expr2> | `(six.-x $2)` |
|   \| `*` \<expr2> | `(six.*x $2)` |
|   \| `**` \<expr2> | `(six.**x $2)` |
|   \| `!` \<expr2> | `(six.!x $2)` |
|   \| `!` | `(six.!)` |
|   \| `++` \<expr2> | `(six.++x $2)` |
|   \| `--` \<expr2> | `(six.--x $2)` |
|   \| `~` \<expr2> | `(six.~x $2)` |
|   \| \<expr2> `**` \<expr1> | `(six.x**y $1 $3)` |
|   \| `await` \<expr2> | `(six.awaitx $2)` |
|   \| `typeof` \<expr2> | `(six.typeofx $2)` |
|   \| `void` \<expr2> | `(six.voidx $2)` |
|   \| `delete` \<expr2> | `(six.deletex $2)` |
|   \| \<expr1> | *$1* |
| \<expr1> ::= |
|     \<expr1> `++` | `(six.x++ $1)` |
|   \| \<expr1> `--` | `(six.x-- $1)` |
|   \| \<expr1> `(` \<arguments> `)` | `(six.call $1 . $3)` |
|   \| \<expr1> `[` \<expr> `]` | `(six.index $1 $3)` |
|   \| \<expr1> `->` \<id-or-prefix> | `(six.arrow $1 $3)` |
|   \| \<expr1> `.` \<id-or-prefix> | `(six.dot $1 $3)` |
|   \| \<expr1> `?.` \<id-or-prefix> | `(six.optdot $1 $3)` |
|   \| \<expr1> `?.` `[` \<expr> `]` | `(six.optindex $1 $4)` |
|   \| \<expr1> `?.` `(` \<arguments> `)` | `(six.optcall $1 . $4)` |
|   \| \<expr1> `=>` \<arrow body> | `(six.arrow-function $1 $3)` |
|   \| `async` \<expr1> `=>` \<arrow body> | `(six.async-arrow-function $2 $4)` |
|   \| \<expr0> | *$1* |
| \<expr0> ::= |
|     \<id-or-prefix> | *$1* |
|   \| \<string> | `(six.literal $1)` |
|   \| \<char> | `(six.literal $1)` |
|   \| \<number> | `(six.literal $1)` |
|   \| `(` \<expr> `)` | *$2* |
|   \| `(` \<block stat> `)` | *$2* |
|   \| \<datum-starting-with-#> | *$1* |
|   \| `{` \<properties> `}` | `(six.object . $2)` |
|   \| `` ` `` \<template> `` ` `` | `(six.template . $2)` |
|   \| `/` \<regex source> `/` \<regex flags> | `(six.regex $2 $4)` |
|   \| `[` \<elements> `]` | *$2* |
|   \| \<type> `(` \<parameters> `)` \<body> | `(six.procedure $1 $3 $5)` |
|   \| `function` `(` \<parameters> `)` \<body> | `(six.procedure #f $3 $5)` |
|   \| `new` \<id-or-prefix> `(` \<arguments> `)` | `(six.new $2 . $4)` |
|   \| `async` \<expr0> | `(six.asyncx $2)` |
| \<block stat> ::= |
|     `{` \<stat list> `}` | `(six.compound . $2)` |
| \<body> ::= |
|     `{` \<stat list> `}` | `(six.procedure-body . $2)` |
| \<stat list> ::= |
|     \<stat> \<stat list> | `($1 . $2)` |
|   \|  | `()` |
| \<parameters> ::= |
|     \<nonempty parameters> | *$1* |
|   \|  | `()` |
| \<nonempty parameters> ::= |
|     \<parameter> `,` \<nonempty parameters> | `($1 . $3)` |
|   \| \<parameter> | `($1)` |
| \<parameter> ::= |
|     \<type> \<id-or-prefix> | `($2 $1)` |
| \<arguments> ::= |
|     \<nonempty arguments> | *$1* |
|   \|  | `()` |
| \<nonempty arguments> ::= |
|     \<argument> `,` \<nonempty arguments> | `($1 . $3)` |
|   \| \<argument> | `($1)` |
| \<argument> ::= |
|     \<expr> | *$1* |
|   \| `...` \<expr> | `(six.spread $2)` |
| \<arrow body> ::= |
|     \<block stat> | *$1* |
|   \| \<expr20> | *$1* |
| \<properties> ::= |
|     \<property> `,` \<properties> | `($1 . $3)` |
|   \| \<property> | `($1)` |
|   \|  | `()` |
| \<property> ::= |
|     \<identifier> `:` \<expr20> | `(six.property (six.identifier $1) $3)` |
|   \| \<string> `:` \<expr20> | `(six.property (six.literal $1) $3)` |
|   \| \<number> `:` \<expr20> | `(six.property (six.literal $1) $3)` |
|   \| `[` \<expr> `]` `:` \<expr20> | `(six.computed-property $2 $5)` |
|   \| \<identifier> | `(six.property (six.identifier $1) (six.identifier $1))` |
|   \| `...` \<expr> | `(six.spread $2)` |
| \<template> ::= |
|     \<text> `${` \<expr> `}` \<template> | `($1 $3 . $5)` |
|   \| \<text> | `($1)` |
| \<elements> ::= |
|     \<nonempty elements> | *$1* |
|   \|  | `(six.null)` |
| \<nonempty elements> ::= |
|     \<argument> | `(six.list $1 (six.null))` |
|   \| \<argument> `,` \<nonempty elements> | `(six.list $1 $3)` |
|   \| \<expr> `\|` \<expr> | `(six.cons $1 $3)` |
| \<id-or-prefix> ::= |
|     \<identifier> | `(six.identifier $1)` |
|   \| `\` \<datum> | *$2* |
| \<type> ::= |
|     `scmobj` | `scmobj` |

Inside an infix datum, a backslash followed by a datum in the prefix
syntax escapes back to Scheme: in `\f(\(car x), y)` the first
argument of `f` is the Scheme expression `(car x)`, and in
`obj.\data-ref` the name of the property is `data-ref`.

The parameters of an arrow function are an identifier, a `,`
expression of identifiers, or `()`, which reads as
`(six.params)`.  In an object, a property is an identifier, a
string, a number or `[` \<expr> `]`, and an identifier
alone, as in `{a, b}`, is the property of that name with the
variable of that name as value.

A template is the JavaScript template literal: the \<text> is
kept as written, escapes included, up to the next `${` or
unescaped backquote, and the `${...}` parts are infix
expressions, so `` `hello ${\name}!` `` contains the value of the
Scheme variable `name`.  A backquote opens a template when the
global variable `##six-escape-to-scheme` is `#\\`, the
default.  Older code that used the backquote to escape to Scheme, as
in `` \f(`x) ``, can set it to `` #\` ``: the backquote then reads
as `quasiquote`, as in the prefix syntax, and there are no
templates.

### SIX semantics

The semantics of SIX depends on the definition of the
`six.XXX` identifiers (as procedures and macros).  Many of
these identifiers are predefined macros which give SIX a semantics
that is close to C's while also borrowing some semantics from
JavaScript and Python (such as `===` `in`, `**`, `//`).
The programmer may override these definitions to
change the semantics either globally or locally.  For example,
`six.x^y` is a predefined macro that expands `(six.x^y x y)`
into `(bitwise-xor x y)`.  If the programmer prefers the `^`
operator to express exponentiation in a specific procedure, then in
that procedure `six.x^y` can be redefined as a macro that expands
`(six.x^y x y)` into `(expt x y)`.  Note that the
associativity and precedence of operators cannot be changed as that is
a syntactic issue, so this will give a left associative exponentiation
operator with an unusual precedence.

Note that some identifiers do not have a predefined semantics and
are undefined identifiers, for example:
`six.label`, `six.goto`, `six.switch`, `six.case`,
`six.break`, `six.continue`, `six.return`,
`six.clause`, `six.x:-y`, `six.@`, `six.@=`,
`six.import`, `six.from-import`, `six.from-import-*`,
and `six.!`.

Here is an example showing some of the predefined syntax and
semantics of SIX. In Gerbil, the reader reads SIX, but the `six.` forms don't have the meaning that Gambit gives them, so these examples raise an error at the prompt of `gxi`. In Gerbil, SIX is JavaScript: see [JavaScript interoperation](../std/js.md).

```scheme nocheck
> (list (+ 1 2) \3+4 (+ 5 6))
(3 7 11)
> \[ 1+2, \(+ 3 4), 5+6 ]
(3 7 11)
> (map (lambda (x) \(x*x-1)/log(x+1)) '(1 2 3 4))
(0 2.730717679880512 5.7707801635558535 9.320024018394177)
> (map \function (x) { return (x*x-1)/log(x+1); } '(1 2 3 4))
(0. 2.730717679880512 5.7707801635558535 9.320024018394177)
> \map(function (x) { return (x*x-1)/log(x+1); }, [1, 2, 3, 4])
(0. 2.730717679880512 5.7707801635558535 9.320024018394177)
> \scmobj n=expt(10,5)
> n
100000
> \scmobj t[3][10]=88
> \t[0][9]=t[2][1]=11
11
> t
#(#(88 88 88 88 88 88 88 88 88 11)
  #(88 88 88 88 88 88 88 88 88 88)
  #(88 11 88 88 88 88 88 88 88 88))
> \scmobj radix=new parameter(10)
> \radix(2)
> \radix()
2
> \for (scmobj i=0; i<5; i++) pp(1<<i*8)
1
256
65536
16777216
4294967296
> \function \make-adder(x) { return function (y) { x+y; }; }
> \map(new adder(100), [1,2,3,4])
(101 102 103 104)
> (map (make-adder 100) (list 1 2 3 4))
(101 102 103 104)
```

---

This page is made from the manual of [Gambit](https://gambitscheme.org), adapted for Gerbil with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
