# Parser Combinators

## Overview

A parser is a value. Combinators build larger parsers from smaller ones,
and ordinary Gerbil code can choose the next parser based on the input
read so far.

```scheme
(import :std/text/parsec)
```

In this expression grammar, each level of precedence has its own parser.
An expression adds terms, a term multiplies factors, and a factor is a
natural number or a parenthesized expression.

```scheme
(def-parsec-bnf
  EXPR   ::= (.chainl1 TERM (.>> (.char #\+) (.return +)))
  TERM   ::= (.chainl1 FACTOR (.>> (.char #\*) (.return *)))
  FACTOR ::= (.or (.natural)
                  (.between (.char #\() (.char #\)) EXPR)))
```

```scheme
> (parse EXPR "2*(3+4)+1")
15
> (parse EXPR "2*(3+x)")
*** ERROR line 1, column 6: expected a number or #\(, but found #\x
```

- **One token decides.** By default an alternative that has consumed input is the right one. So nothing is
  parsed twice, and an error is about what was really there.
- **Unlimited when asked.** [`try`](#try) goes back from any distance, in as many places as
  needed. With lists as the inner monad, a parser follows *all* branches and returns
  [every result](#all-the-results).
- **Strings, ports and lists of tokens** as input, in C and JavaScript.

For a language with a fixed grammar, `:std/text/parser/ebnf` makes a lexer and a parser from the grammar. A
monad is for when the grammar depends on the input, as in Markdown, Org or XML, where the end of an
element depends on how it started.

### Where It Comes From

The idea is that of [Monadic Parser Combinators](https://people.cs.nott.ac.uk/pszgmh/monparsing.pdf) by Graham
Hutton and Erik Meijer (NOTTCS-TR-96-4, 1996). There, a parser is a function from a string to a list of results,
each with the rest of the string:

```
type Parser a = String -> [(a,String)]
```

In section 7, they show that this is a state over the list monad. With [`:std/monad`](../monad.md) that is
`(stateT [])`, and only `item`, which takes one character, has to be defined:

```scheme
(import :std/monad
        :std/text/parsec)

(def Parser (stateT []))

(def item
  (du ((m Parser : MonadState)
       (z Parser : MonadZero))
    inp <- (m.get)
    (if (string-empty? inp)
      (z.zero)
      (du m
        (m.put! (substring inp 1 (string-length inp)))
        (m.return (string-ref inp 0))))))

(def (sat pred)
  (du (m Parser : MonadZero)
    x <- item
    (if (pred x) (m.return x) (m.zero))))

(def (many p)
  (using (m Parser : MonadPlus)
    (m.plus (du m
              x <- p
              xs <- (many p)
              (m.return [x . xs]))
            (m.return []))))
```

```scheme
> ((many (sat (cut eqv? #\a <>))) "aab")
(((#\a #\a) . "b") ((#\a) . "ab") (() . "aab"))
```

It's a complete parser, with every way to parse the input. It is also slow, can't say what went wrong, and
holds on to all of the input. [Parsec](https://www.microsoft.com/en-us/research/publication/parsec-direct-style-monadic-parser-combinators-for-the-real-world/),
by Daan Leijen and Erik Meijer (2001), solves this by remembering whether a parser has *consumed* anything. A choice then
only has to look at that, and a special combinator, `try`, marks where it may look further.

This library has the engine of the second, and keeps the inner monad of the first. So the list of results is still there for when
you want it.

### Syntax and Running

#### Syntax

Use [`do-parsec`](#do-parsec) to compose parser actions, [`def-parsec`](#def-parsec) to name a parser, or [`def-parsec-bnf`](#def-parsec-bnf-) for grammar rules.

##### Indentation

For Emacs:

```
(put 'do-parsec 'gerbil-indent-function 0)
(put 'def-parsec 'gerbil-indent-function 1)
(put 'def-parsec-bnf 'gerbil-indent-function 0)
```

#### Running

In these, `input` is a string, an input port, a list of tokens or a [`Stream`](#stream). A parser
that succeeds doesn't have to be at the end of the input. If it should, let it finish with `(.eof)`.

See [`parse`](#parse), [`parse/rest`](#parserest) and [`parse-all`](#parse-all) to choose which results to keep.

#### Errors

A failed [`parse`](#parse) raises a [`ParsecError`](#parsecerror). Use [`run-parser`](#run-parser) to control failure reporting.

### The Parsers

The methods of the `Parsec` interface. In [`do-parsec`](#do-parsec) and the like, `(.many p)` calls the
method `many`, and the headings here are without that dot.

The examples in this section also use:

```scheme
(import :std/text/parsec
        :std/error
        (only-in :std/text/parser/base location-line location-col)
        (only-in :std/string/misc string-index))
```

`Parsec` inherits from [`MonadState`](../monad.md#state), [`MonadError`](../monad.md#errorhandler),
[`MonadTrans`](../monad.md#transformer), `Fail`, `Zero`, `Or` and `Plus`. In the signatures, `p`, `open`, `close`,
`sep`, `end` and `op` are parsers.

| | |
|---|---|
| [Basic](#basic-parsers) | `return` `>>=` `>>` `liftM` `satisfy` `any-token` `peek-token` `eof` |
| [Alternatives](#alternatives) | `or` `choice` `option` `optional` `try` `look-ahead` `not` `plus` |
| [Failure](#failure) | `fail` `zero` `throw` `catch` `label` |
| [Repetition](#repetition) | `many` `many1` `skip-many` `skip-many1` `many-till` `count` |
| [Separators](#separators-and-brackets) | `between` `sep-by` `sep-by1` `end-by` `end-by1` `sep-end-by` `sep-end-by1` |
| [Operators](#operators) | `chainl1` `chainr1` |
| [Characters](#characters) | `char` `string` `one-of` `none-of` `take-while` `take-while1` `letter` `digit` `alphanumeric` `space` `spaces` `newline` `end-of-line` `natural` |
| [State](#state-and-position) | `location` `xoff` `input` `input-set!` `user` `user-set!` `lift` `run` `get` `put!` `state` |

#### Basic Parsers

##### return
```
(return a)
```

Succeeds with the value `a`, without consuming anything.

##### >>= >>
```
(>>= p (f : :procedure))
(>> p q)
```

`p`, and then the parser that `f` returns for its value. Or `p` and then `q`, with the value of `q`. The clauses of
`do-parsec` do the same.

##### liftM
```
(liftM (f : :procedure) . ps)
```

Runs the parsers `ps` one after the other. The value is `f` of their values.

::: tip Examples:
```scheme
> (parse (do-parsec (.liftM cons (.letter) (.natural))) "a42")
(#\a . 42)
```
:::

##### satisfy
```
(satisfy (pred : :procedure))
```

One token for which `pred` is true. Fails at the end of the input, without calling `pred`.

##### any-token
```
(any-token)
```

Any token. Fails at the end of the input.

##### peek-token
```
(peek-token)
```

The next token, or the eof object at the end. Always succeeds, and doesn't consume it.

##### eof
```
(eof)
```

Succeeds at the end of the input.

#### Alternatives

##### or
```
(or a b)
```

`a`, or `b` if `a` fails *without consuming any input*. If `a` has consumed something, its failure is that of
the whole.

::: tip Examples:
```scheme
> (run-parser (do-parsec (.or (.digit) (.letter))) "a")
#\a
> (run-parser (do-parsec (.or (.string "let") (.string "lambda"))) "lambda")
#f
```
:::

In the last one, the `l` was that of `let`. With `(.try (.string "let"))` it works.

##### choice
```
(choice . ps)
```

The `or` of any number of parsers. Without any, it's `zero`.

##### option
```
(option default (p : :procedure))
```

`p`, or the value `default` if that fails without consuming input.

##### optional
```
(optional (p : :procedure))
```

`p`, if it's there. The value is void in any case.

##### try
```
(try (p : :procedure))
```

Like `p`, but if it fails, it has not consumed anything, however far it got. So an `or` goes on with the next one. This
goes for a `throw` in `p` too.

::: tip Examples:
```scheme
> (run-parser (do-parsec (.or (.try (.string "let")) (.string "lambda"))) "lambda")
"lambda"
```
:::

The input is parsed again by the next alternative, so put it around what decides, and not around everything. In
this parser, an error after `(let ` is an error in the `let`:

```scheme
(def-parsec FORM
  kind <- (.or (.try (.string "(let ")) (.string "(lambda "))
  body <- (.take-while (cut char=? <> #\x))
  (.char #\))
  (.return [kind body]))
```

```scheme
> (parse FORM "(lambda xx)")
("(lambda " "xx")
> (parse FORM "(let y)")
*** ERROR line 1, column 6: expected #\), but found #\y
```

##### look-ahead
```
(look-ahead (p : :procedure))
```

Like `p`, but if it succeeds, nothing has been consumed. If it fails after consuming input, then that is still
consumed, unless there is a `try` in it.

::: tip Examples:
```scheme
> (parse (do-parsec
           next <- (.look-ahead (.many (.letter)))
           (.any-token)
           rest <- (.many (.letter))
           (.return [next rest]))
         "ab")
((#\a #\b) (#\b))
```
:::

##### not
```
(not (p : :procedure))
```

Succeeds with `#t` if `p` fails, and fails if `p` succeeds. Never consumes anything.

::: tip Examples:
```scheme
(def-parsec IF
  (.string "if")
  (.not (.letter))
  (.return 'if))
```
```scheme
> [(run-parser IF "if x") (run-parser IF "iffy")]
(if #f)
```
:::

##### plus
```
(plus a b)
```

The results of both `a` and `b`, if the inner monad has room for them. See
[All the results](#all-the-results). Otherwise it's the same as `or`.

#### Failure

##### fail zero
```
(fail)
(fail message . irritants)
(zero)
```

Fails without consuming anything. That means "this isn't it", so an `or` goes on with the next one.

##### throw
```
(throw (message : :string) . irritants)
```

Fails for good: no `or` goes on after this. It's for when you know what this is, and also that it's wrong. Only `try`
and `catch` get past it.

::: tip Examples:
```scheme
(def-parsec HEADING
  hashes <- (.many1 (.char #\#))
  (let (level (length hashes))
    (if (> level 6)
      (.throw "too many #" level)
      (.return level))))
```
```scheme
> (parse (do-parsec (.or HEADING (.return 0))) "##")
2
> (parse (do-parsec (.or HEADING (.return 0))) "#######")
*** ERROR line 1, column 8: too many #
```
:::

##### catch
```
(catch p (handler : :procedure))
```

`p`, or if that fails in any way, the parser that `handler` returns for the [`ParsecError`](#parsecerror). That one
starts where `p` started.

::: tip Examples:
```scheme
> (parse (do-parsec
           (.catch (.natural)
                   (lambda (e) (.return (Error-message e)))))
         "x")
"expected a number, but found #\\x"
```
:::

##### label
```
(label (p : :procedure) (what : :string))
(.? p what)                                  ; in do-parsec
```

`p`, but if it fails without consuming input, `what` is what was expected.

::: tip Examples:
```scheme
(def-parsec HEX
  (.? (.satisfy (cut string-index "0123456789abcdef" <>)) "a hex digit"))
```
```scheme
> (parse (do-parsec (.char #\#) (.count 6 HEX)) "#12fg00")
*** ERROR line 1, column 5: expected a hex digit, but found #\g
```
:::

#### Repetition

Unless it says something else, the value is a list of the values. All but `count` run in constant stack space. There, a parser
that succeeds without consuming anything is an error, as it would be repeated forever.

##### many many1
```
(many (p : :procedure))
(many1 (p : :procedure))
```

`p` as often as it succeeds. `many1` fails if that is never. If `p` fails after consuming input, the whole fails.

##### skip-many skip-many1
```
(skip-many (p : :procedure))
(skip-many1 (p : :procedure))
```

The same, but the value is how many there were.

##### many-till
```
(many-till (p : :procedure) (end : :procedure))
```

`p` until `end` succeeds. `end` goes first every time. It's consumed, but isn't in the list. If it has more than one
token, it needs a `try`.

::: tip Examples:
```scheme
> (parse (do-parsec
           (.string "/*")
           (.liftM list->string (.many-till (.any-token) (.try (.string "*/")))))
         "/* 2*3 */")
" 2*3 "
```
:::

##### count
```
(count (n : :fixnum) (p : :procedure))
```

`p`, exactly `n` times.

#### Separators and Brackets

##### between
```
(between (open : :procedure) (close : :procedure) (p : :procedure))
```

`open`, `p` and `close`. The value is that of `p`.

##### sep-by sep-by1
```
(sep-by (p : :procedure) (sep : :procedure))
(sep-by1 (p : :procedure) (sep : :procedure))
```

Any number of `p`, or at least one, with a `sep` between them. After a `sep` there has to be a `p`.

##### end-by end-by1
```
(end-by (p : :procedure) (sep : :procedure))
(end-by1 (p : :procedure) (sep : :procedure))
```

The same, with a `sep` after each of them.

##### sep-end-by sep-end-by1
```
(sep-end-by (p : :procedure) (sep : :procedure))
(sep-end-by1 (p : :procedure) (sep : :procedure))
```

The same, where a `sep` after the last one is optional.

::: tip Examples:
```scheme
(def-parsec (all p)
  x <- p
  (.eof)
  (.return x))

(def (try-inputs p)
  (map (cut run-parser (all p) <>) ["" "1;2" "1;2;"]))
```
```scheme
> (try-inputs (do-parsec (.sep-by (.natural) (.char #\;))))
(() (1 2) #f)
> (try-inputs (do-parsec (.end-by (.natural) (.char #\;))))
(() #f (1 2))
> (try-inputs (do-parsec (.sep-end-by (.natural) (.char #\;))))
(() (1 2) (1 2))
```
:::

#### Operators

##### chainl1 chainr1
```
(chainl1 (p : :procedure) (op : :procedure))
(chainr1 (p : :procedure) (op : :procedure))
```

At least one `p`, with an `op` between them. The value of `op` is a procedure of two arguments, which is applied to the
values on both sides. With `chainl1`, the first one goes first, and with `chainr1` the last one.

::: tip Examples:
```scheme
(def-parsec MINUS (.char #\-) (.return (cut list <> '- <>)))
```
```scheme
> (parse (do-parsec (.chainl1 (.natural) MINUS)) "3-2-1")
((3 - 2) - 1)
> (parse (do-parsec (.chainr1 (.natural) MINUS)) "3-2-1")
(3 - (2 - 1))
```
:::

One chain for each level of precedence, as in the [overview](#overview), makes a parser for expressions.

#### Characters

These are for strings and ports. With other tokens they fail, except for `char`, `one-of` and `none-of`, which compare
with `eqv?`.

##### char
```
(char (c : :char))
```

That character.

##### string
```
(string (str : :string) (c=? :- :procedure := char=?))
```

The characters of `str`. `c=?` compares the one in the input with the one in `str`. The value is what is in the input.

::: tip Examples:
```scheme
> (parse (do-parsec (.string "begin" char-ci=?)) "BEGIN")
"BEGIN"
```
:::

When only the first characters are right, they have been consumed. See [`or`](#or).

##### one-of none-of
```
(one-of (chars : :string))
(none-of (chars : :string))
```

A character that is in `chars`, or one that isn't.

##### take-while take-while1
```
(take-while (pred : :procedure))
(take-while1 (pred : :procedure))
```

A string of the characters for which `pred` is true. `take-while1` fails if there are none. This is faster than `many`, which makes a
result for each character.

##### letter digit alphanumeric space
```
(letter)
(digit)
(alphanumeric)
(space)
```

One character: one that is `char-alphabetic?`, one of `0` to `9`, either of those, or one that is `char-whitespace?`.

##### spaces
```
(spaces)
```

Any amount of white space, including none. The value is a string.

##### newline end-of-line
```
(newline)
(end-of-line)
```

`newline` is `#\newline`. `end-of-line` is that, or a return and a newline, or the end of the input.

##### natural
```
(natural)
```

An unsigned decimal integer. The value is the number.

#### State and Position

##### location xoff
```
(location)
(xoff)
```

Where this is: a `location` of `:std/text/parser/base`, with the line and column from 0, and the number of tokens
before it. Nothing is consumed.

::: tip Examples:
```scheme
> (parse (do-parsec
           (.many-till (.any-token) (.newline))
           (.spaces)
           loc <- (.location)
           off <- (.xoff)
           (.return [(location-line loc) (location-col loc) off]))
         "one\n  two")
(1 2 6)
```
:::

##### input input-set!
```
(input)
(input-set! input)
```

The rest of the input, and continuing with another. This can be anything that [`parse`](#parse) takes.

::: tip Examples:
```scheme
;; the value of p in another input
(def-parsec (within input p)
  rest <- (.input)
  (.input-set! input)
  x <- p
  (.input-set! rest)
  (.return x))
```
```scheme
> (parse (do-parsec
           name <- (.take-while1 char-alphabetic?)
           n <- (within "42" (.natural))
           rest <- (.any-token)
           (.return [name n rest]))
         "foo!")
("foo" 42 #\!)
```
:::

##### user user-set!
```
(user)
(user-set! value)
```

A state of your own. It starts as the `user:` of `parse`, and goes back together with the input when a parser does. For
something with several parts, use a struct or an alist that isn't mutated.

##### lift run get put! state
```
(lift c)
(run p input [user])
(get)
(put! s)
(state (f : :procedure))
```

Those of the [monad interfaces](../monad.md#interfaces). `lift` is a parser that has the value of a monadic value of the
[inner monad](#other-monads), and `run` returns the result in that monad. The state of `get` and `put!` is the
internal one, with the input and the state of the user in it. You probably want `user`.

### Input, Results and Extending

The examples in this section also use:

```scheme
(import :std/text/parsec
        :std/monad
        :std/instance)
```

#### How It Works

A parser is a procedure. It takes the state of the parser, which is a position in the input together with the state of the
user, and returns either a reply, with a value and the next state, or a failure, with a note of what went wrong. Both
also say whether any input was consumed, which is all that `or` has to know.

None of these objects ever change. So going back isn't an operation: the next alternative gets the same state as
the first one did.

##### parsecT

```scheme def
(defstruct (parsecT transformer) ((monad : Monad))
  constructor: :init!)
```

```
(make-parsecT [inner])
```

The parser monad, as a [monad transformer](../monad.md#transformers). The replies are monadic values of `inner`, which is
[`Identity`](../monad.md#identity) by default. To make a parser use it, cast it to `Parsec` and make it the
[`current-parsec`](#current-parsec).

#### All the Results

With [lists](../monad.md#lists) inside, a parser can have any number of results. `(.plus a b)` has those of both `a`
and `b`, and what comes next continues from each of them.

::: tip Examples:
```scheme
> (parameterize ((current-parsec (Parsec (make-parsecT []))))
    (parse-all (do-parsec
                 x <- (.plus (.string "a") (.string "ab"))
                 y <- (.plus (.string "bc") (.string "c"))
                 (.eof)
                 (.return [x y]))
               "abc"))
(("a" "bc") ("ab" "c"))
```
:::

The other combinators are still deterministic. `or` and `many` don't make more results, so only those parts of a grammar that
are ambiguous take more time. Each result goes its own way through the input, as far as it likes, and doesn't disturb
the others.

All the results are computed, even for `parse`, which returns the first. So there has to be a finite number of
them. And if every `plus` can go either way, there are exponentially many.

#### Other Monads

Any monad can be inside. [`lift`](#lift-run-get-put-state) makes a parser of its monadic values, and `run` gives
the result in that monad. This one has output:

::: tip Examples:
```scheme
(def Logged (Parsec (make-parsecT writer)))

(def digits
  (parameterize ((current-parsec Logged))
    (do-parsec
      (.skip-many (do-parsec
                    d <- (.digit)
                    (.lift (MonadWriter-tell writer [d])))))))
```
```scheme
> (cdr (Runnable-run Logged digits "123"))
(#\1 #\2 #\3)
```
:::

Only for `Identity` and lists, `parse` and the others on [that section](#running) take the value out.

What the inner monad does, stays done when the parser goes back: the output of an alternative that failed is still there. The
[state of the user](#user-user-set) goes back.

#### Input

##### open-stream

```scheme def
(def (open-stream input))
```

The input for a parser, made from a string, an input port, a list of tokens or a `Stream`. The procedures that run a
parser already do this. A string must not be mutated while it is being parsed.

The tokens in a list can be anything:

::: tip Examples:
```scheme
> (parse (do-parsec
           (.chainl1 (.satisfy number?)
                     (.>> (.satisfy (cut eq? <> '+)) (.return +))))
         '(1 + 2 + 39))
42
```
:::

If they are tokens of `:std/text/parser/base`, their own locations are used.

From a port, one character is read when a parser needs it. When `parse` returns, the port is after the last one
that was consumed, also by an alternative that failed. So if a parser doesn't go back, something else can continue to read from the port.
Otherwise use the second value of [`parse/rest`](#parserest).

##### Stream

```scheme def
(interface Stream
  (peek) => :t
  (advance) => Stream
  (xoff) => :fixnum
  (location) => location)
```

A position in the input. Implement this for another kind of input.

- `peek` is the token here, or the eof object at the end.
- `advance` is the position after it, or the same one at the end. It must not change this one.
- `xoff` is a number that grows with each token, such as how many there were before this one. The error that got
  furthest is the one with the highest `xoff`.
- `location` is what `.location` returns, and what errors show.

In errors, a token is written as it is, unless it has a method `describe` that returns a string:

::: tip Examples:
```scheme
(defstruct Word (text))
(defmethod {describe Word}
  (lambda (self) (string-append "the word " (Word-text self))))
```
```scheme
> (parse (do-parsec (.satisfy number?)) [(make-Word "hello")])
*** ERROR line 1, column 1: unexpected the word hello
```
:::

[`:javascript/parser`](../../lang/javascript/parser.md) is an example of a `Stream`: the tokens of a language
where how to read one depends on the parser.

#### Memory

Text from a port is kept in chunks, for as long as a parser may return to it, and is garbage after that. So what
matters is which parsers are *waiting*:

- `or`, `look-ahead`, `not`, `label` and `catch` hold on to the input from where they started until the
  parser in them returns. That's also so for `or` after the first token, when it won't go back any more.
- `many`, `skip-many` and `many-till` only hold on to the current item. `sep-by`, `sep-end-by`, `option` and `optional` are an `or`.

So for a file that doesn't fit in memory, parse a repetition of small items, and don't put that repetition itself in
an `or`.

These three also take constant stack space. Nesting takes stack for each level, which Gerbil allocates on the heap.

#### Extending

A new combinator is only a procedure, so most of the time you need nothing but
[`def-parsec`](#def-parsec):

```scheme
(def-parsec (lexeme p)
  x <- p
  (.spaces)
  (.return x))
```

```scheme
> (parse (do-parsec (.many (lexeme (.natural)))) "1 2  3")
(1 2 3)
```

To change a method, or to add some, inherit from the struct and, for new ones, from the interface:

```scheme
(interface (LispParsec Parsec)
  (parens (p : :procedure)))

(defstruct (lisp-parsecT parsecT) ())

;; comments are white space
(instance (P Parsec) lisp-parsecT
  ((spaces)
   (P.skip-many
     (P.or (P.space)
           (P.>> (P.char #\;) (P.many-till (P.any-token) (P.end-of-line)))))))

(instance (P LispParsec) lisp-parsecT
  ((parens p)
   (P.between (P.>> (P.char #\() (P.spaces)) (P.char #\)) p)))

(def numbers
  (parameterize ((current-parsec (Parsec (make-lisp-parsecT))))
    (using (P (current-parsec) : LispParsec)
      (P.parens (P.many (lexeme (P.natural)))))))
```

```scheme
> (parse numbers "(1 ; one\n 2)")
(1 2)
```

A method belongs to the interface that declares it. `spaces` is one of `Parsec`, so it has to be in an instance of
`Parsec`. In the one of `LispParsec`, `lexeme` wouldn't see it. And `.parens` doesn't work in `do-parsec`, which is always
about `Parsec`.

### Examples

::: tip The examples in this section use:
```scheme
(import :std/text/parsec
        (only-in :std/text/parser/base location-line location-col))
```
:::

There are more in [parsec-test.ss](parsec-test.ss): a calculator, `#include`, Markdown headings, code and containers, and
the elements of Org mode with their offsets.

#### Lambda Expressions

This is the language of sections 6 and 8 of
[Monadic Parser Combinators](https://people.cs.nott.ac.uk/pszgmh/monparsing.pdf): lambda expressions with a `let` whose
definitions are grouped by their indentation.

```
let x = f a
    y = g
      b
in x y
```

There is no lexer. Instead, `token` skips the white space and comments after what it parses, so a parser always starts at
something significant.

The *offside rule* says that definitions which start in the same column belong together, and that everything else in a definition
is to the right of that column. The state of the user is the location of the definition that we're in, so `token` can fail for
whatever is offside.

```scheme
(def (onside? here start)
  (or (not start)
      (> (location-col here) (location-col start))
      (= (location-line here) (location-line start))))

(def-parsec-bnf
  COMMENT ::= (.try (.string "--")) (.skip-many (.none-of "\n"))
  JUNK    ::= (.skip-many (.or (.space) COMMENT))

  (token p) ::=
    here  <- (.location)
    start <- (.user)
    x     <- (if (onside? here start) p (.zero))
    JUNK
    (.return x)

  (symbol str)  ::= (token (.try (.string str)))
  (keyword str) ::= (token (.try (.>> (.string str) (.not (.alphanumeric)))))

  VARIABLE ::=
    (token (.try (do-parsec
                   x <- (.take-while1 char-alphabetic?)
                   (if (member x '("let" "in"))
                     (.zero)
                     (.return (string->symbol x))))))

  EXPR ::= (.chainl1 ATOM (.return list))
  ATOM ::= (.choice LAMBDA LET VARIABLE
                    (.between (symbol "(") (symbol ")") EXPR))

  LAMBDA ::=
    (symbol "\\")
    x <- VARIABLE
    (symbol "->")
    body <- EXPR
    (.return ['lambda [x] body])

  LET ::=
    (keyword "let")
    defs <- (many1-offside DEFINITION)
    (keyword "in")
    body <- EXPR
    (.return ['let defs body])

  DEFINITION ::=
    x <- VARIABLE
    (symbol "=")
    value <- EXPR
    (.return [x value])

  ;; p, each time in the same column
  (many1-offside p) ::=
    outer <- (.user)
    first <- (.location)
    ps    <- (.many1 (starting-in (location-col first) p))
    (.user-set! outer)
    (.return ps)

  (starting-in col p) ::=
    here <- (.location)
    (if (= (location-col here) col) (.user-set! here) (.zero))
    p

  PROGRAM ::=
    JUNK
    e <- EXPR
    (.eof)
    (.return e))
```

```scheme
> (parse PROGRAM "\\f -> \\x -> f (f x) -- twice")
(lambda (f) (lambda (x) (f (f x))))
> (parse PROGRAM "let x = f a\n    y = g\n      b\nin x y")
(let ((x (f a)) (y (g b))) (x y))
```

#### Org Mode

The name of a block says how it ends. No context-free grammar can do that, but here `END-OF` is a procedure that takes the name.

```scheme
(def-parsec-bnf
  LINE ::= (.liftM list->string (.many-till (.any-token) (.end-of-line)))

  KEYWORD ::=
    (.string "#+")
    key <- (.take-while1 (lambda (c) (not (memv c '(#\: #\space #\newline)))))
    (.string ": ")
    value <- LINE
    (.return ['keyword key value])

  BLOCK ::=
    (.string "#+begin_" char-ci=?)
    name <- (.take-while1 char-alphabetic?)
    LINE
    lines <- (.many-till LINE (.try (END-OF name)))
    (.return ['block name lines ...])

  (END-OF name) ::=
    (.string "#+end_" char-ci=?)
    (.string name char-ci=?)
    (.end-of-line)

  ;; any other line; not at the end, where it would succeed forever
  TEXT ::=
    (.not (.eof))
    (.liftM (cut list 'text <>) LINE)

  DOCUMENT ::= (.many (.choice (.try KEYWORD) (.try BLOCK) TEXT)))
```

```scheme
> (parse DOCUMENT "#+title: Parsec\n#+BEGIN_SRC scheme\n(+ 1 2)\n#+end_foo\n#+END_SRC\nbye\n")
((keyword "title" "Parsec") (block "SRC" "(+ 1 2)" "#+end_foo") (text "bye"))
```

### Comparison

How `:std/text/parsec` lines up with the paper it comes from, and with other libraries of this kind. These are as documented in
December 2026.

The examples in this section use:

```scheme
(import :std/text/parsec
        (only-in :std/string/misc string-index))
```

#### At a Glance

| | going back | results | errors | inner monad | user state | input |
|---|---|---|---|---|---|---|
| **`:std/text/parsec`** | where there is a `try` | one, or all with lists inside | furthest position, expected, labels, `throw` | any | yes, goes back | strings, ports, lists of tokens, `Stream` |
| [Hutton and Meijer][hm] | always | all, or one with `first` and `Maybe` | none | any with a zero and plus | position only, for the offside rule | strings |
| [Parsec][parsec] | where there is a `try` | one | position, expected, labels | any | yes, goes back | `Stream` class |
| [Megaparsec][mega] | `try`; `string` by itself | one | typed, several at once, recovery | any | with `StateT` | `Stream` class |
| [Attoparsec][atto] | always | one | basic | no | no | text in pieces |
| [Parsack][parsack] (Racket) | where there is a `try` | one | expected, labels | no | yes | strings, ports |
| [Megaparsack][megaparsack] (Racket) | where there is a `try/p` | one | expected, labels | no | parameters | strings, tokens with syntax |
| [Comparse][comparse] (Chicken) | always | one | none | no | no | a `parser-input` object |

So the default is that of Parsec. What is different:

- With lists inside, `plus` gives every result, as in the paper. The monad of Parsec can be a transformer over lists too, but
  its choice only ever takes one.
- There are two ways to fail. `fail` is the usual one, and `throw` is one that a choice doesn't get past, also if nothing was consumed.
- A port is read while parsing, one character at a time.

#### Monadic Parser Combinators

The names in [the paper][hm] by Hutton and Meijer, with the section they are in.

| Paper | § | `:std/text/parsec` |
|---|---|---|
| `result`, `bind` | 2 | `return`, `>>=` |
| `zero`, `item`, `sat` | 2 | `zero`, `any-token`, `satisfy` |
| `char`, `digit`, `letter`, `alphanum`, `string` | 2, 3 | `char`, `digit`, `letter`, `alphanumeric`, `string` |
| `lower`, `upper` | 2 | `(.satisfy char-lower-case?)`, `(.satisfy char-upper-case?)` |
| `word`, `ident` | 2, 4 | `take-while` |
| `p ++ q` (`plus`) | 2, 3 | `plus`, with [lists inside](#all-the-results) |
| `p +++ q` | 5 | `(.or (.try p) q)` |
| monad comprehensions | 3 | [`do-parsec`](#do-parsec) |
| `many`, `many1` | 4 | `many`, `many1`, which only return the longest |
| `nat` | 4 | `natural` |
| `sepby`, `sepby1`, `bracket open p close` | 4 | `sep-by`, `sep-by1`, `(.between open close p)` |
| `chainl1`, `chainr1` | 4 | `chainl1`, `chainr1` |
| `chainl p op v`, `chainr p op v` | 4 | `(.option v (.chainl1 p op))` |
| `first`, `force` | 5 | not needed: `or` is already deterministic, and nothing is lazy |
| `spaces`, `comment`, `junk`, `token`, `symbol`, `identifier` | 6 | [defined in the example](#lambda-expressions) |
| `StateM`, `ReaderM`; `update`, `set`, `fetch` | 7, 8 | [`stateT`](../monad.md#state-statet), [`readerT`](../monad.md#reader); `modifyM`, `put!`, `get` |
| `off`, `many1_offside` | 8 | [defined in the example](#lambda-expressions), with the user state |

Their `set` returns the old state, and so does our `put!`.

#### Parsec

```scheme def
(interface (Parsec MonadState MonadError MonadTrans Fail Zero Or Plus)

  (satisfy (pred : :procedure))
  (eof)
  (peek-token)
  (try (p : :procedure))
  (look-ahead (p : :procedure))
  (not (p : :procedure))
  (label (p : :procedure) (what : :string))
  (xoff)
  (location)
  (input)
  (input-set! input)
  (user)
  (user-set! value)
  (liftM (f : :procedure) . ps)


  (any-token)
  (many  (p : :procedure))
  (many1 (p : :procedure))
  (skip-many  (p : :procedure))
  (skip-many1 (p : :procedure))
  (many-till (p : :procedure) (end : :procedure))
  (count (n : :fixnum) (p : :procedure))
  (choice . ps)
  (option default (p : :procedure))
  (optional (p : :procedure))
  (between (open : :procedure) (close : :procedure) (p : :procedure))
  (sep-by      (p : :procedure) (sep : :procedure))
  (sep-by1     (p : :procedure) (sep : :procedure))
  (end-by      (p : :procedure) (sep : :procedure))
  (end-by1     (p : :procedure) (sep : :procedure))
  (sep-end-by  (p : :procedure) (sep : :procedure))
  (sep-end-by1 (p : :procedure) (sep : :procedure))
  (chainl1 (p : :procedure) (op : :procedure))
  (chainr1 (p : :procedure) (op : :procedure))


  (char (c : :char))
  (string (str : :string) (c=? :- :procedure := char=?))
  (one-of (chars : :string))
  (none-of (chars : :string))
  (take-while  (pred : :procedure))
  (take-while1 (pred : :procedure))
  (letter)
  (digit)
  (alphanumeric)
  (space)
  (spaces)
  (newline)
  (end-of-line)
  (natural))
```

| Haskell | `:std/text/parsec` |
|---|---|
| `<\|>`, `choice`, `option x`, `optional` | `or`, `choice`, `option`, `optional` |
| `optionMaybe p` | `(.option #f p)` |
| `try`, `lookAhead`, `notFollowedBy` | `try`, `look-ahead`, `not` |
| `<?>`, `label` | `.?`, `label` |
| `parserFail`, `fail`, `parserZero` | `fail`, `zero` |
| `unexpected` | `fail` with a message |
| `many`, `many1`, `skipMany`, `skipMany1`, `manyTill`, `count` | `many`, `many1`, `skip-many`, `skip-many1`, `many-till`, `count` |
| `sepBy`, `endBy`, `sepEndBy`, each with a `1` | `sep-by`, `end-by`, `sep-end-by`, each with a `1` |
| `chainl1`, `chainr1` | `chainl1`, `chainr1` |
| `chainl p op x`, `chainr p op x` | `(.option x (.chainl1 p op))` |
| `between`, `eof`, `anyToken` | `between`, `eof`, `any-token` |
| `char`, `string`, `oneOf`, `noneOf`, `satisfy` | `char`, `string`, `one-of`, `none-of`, `satisfy` |
| `string'` | `(.try (.string str))` |
| `letter`, `digit`, `alphaNum`, `space`, `newline`, `anyChar` | `letter`, `digit`, `alphanumeric`, `space`, `newline`, `any-token` |
| `spaces` | `spaces`, where the value is the string |
| `endOfLine`, `crlf` | `end-of-line`, which is also true at the end of the input |
| `upper`, `lower`, `tab`, `hexDigit`, `octDigit` | `satisfy`, `char` and `one-of` |
| `getPosition`, `getInput`, `setInput` | `location`, `input`, `input-set!` |
| `getState`, `putState` | `user`, `user-set!` |
| `modifyState f` | `(.>>= (.user) (lambda (u) (.user-set! (f u))))` |
| `parse`, `runParser`, `runParserT` | `parse`, `(parse p input user: u)`, `run` |

The meaning of `<|>`, `try`, `lookAhead`, `notFollowedBy` and `<?>` is the same. In both, `lookAhead` consumes input when its parser fails
after consuming.

There is no `parserTrace`, no tables of operators like those of `Text.Parsec.Expr`, and no maker of lexers as in
`Text.Parsec.Token`. `chainl1` and a `lexeme` parser go a long way:

```scheme
(def-parsec (lexeme p)
  x <- p
  (.spaces)
  (.return x))

(def-parsec HEX-NUMBER
  (.string "#x")
  digits <- (.many1 (.one-of "0123456789abcdef"))
  (.return (string->number (list->string digits) 16)))
```

```scheme
> (parse (do-parsec (.many (lexeme HEX-NUMBER))) "#xff #x10")
(255 16)
```

##### Where the 2001 paper differs

In [the paper about Parsec][leijen] by Leijen and Meijer, a choice between two parsers that both succeed takes the second if only that one
consumes input: the "longest match". Here the first one that succeeds is taken:

```scheme
> (parse (do-parsec (.or (.return 'first) (.any-token))) "a")
first
```

That design also depends on lazy evaluation. There, a choice knows that its first parser has consumed something *before* that parser is done, and lets go
of the input. Scheme is strict, so here a choice holds on to it until the parser returns. See [Memory](#memory).

#### Megaparsec

[Megaparsec][mega] started as a fork of Parsec. Apart from the names above:

| Haskell | `:std/text/parsec` |
|---|---|
| `takeWhileP (Just what) pred`, `takeWhile1P` | `(.? (.take-while pred) what)`, `take-while1` |
| `string`, `chunk`, `tokens` | `(.try (.string str))`, as theirs go back by themselves |
| `single`, `anySingle` | `char` for a character, `any-token` |
| `atEnd` | `(.option #f (.>> (.eof) (.return #t)))` |
| `getOffset`, `getSourcePos` | `xoff`, `location` |
| `match p` | not there |
| `failure`, `fancyFailure`, `customFailure` | `fail` and `throw`, with irritants instead of types |
| `observing p` | `(.catch p (lambda (e) (.return e)))` |
| `withRecovery handler p` | `(.catch p handler)`, but see below |
| `region`, `registerParseError` | not there: there is one error |
| `hidden p` | not there |

`catch` starts the handler where `p` started, so to recover, the handler has to skip the input itself:

```scheme
(def-parsec STATEMENT
  x <- (.natural)
  (.char #\;)
  (.return x))

(def-parsec RECOVERING
  (.catch STATEMENT
          (lambda (e)
            (do-parsec
              (.many-till (.any-token) (.char #\;))
              (.return 'bad)))))
```

```scheme
> (parse (do-parsec (.many-till RECOVERING (.eof))) "1;2x;3;")
(1 bad 3)
```

#### Attoparsec, Comparse and PEGs

In these, every alternative goes back by itself. So `(.or p q)` there is `(.or (.try p) q)` here. That's convenient, at the cost of the errors: the
failure of the last alternative hides what was wrong in the first.

[Attoparsec][atto] can also stop at the end of a piece of input, and go on when there's more. Here a port does that: the thread waits in `read-char`.

#### Racket

[Parsack][parsack] and [Megaparsack][megaparsack] work like Parsec. The first has the names of Haskell, such as `many1` and `<or>`. In the second, all
names end in `/p`, and what is called `many+/p` there is `many1` here. `guard/p` is a test after a parser:

```scheme
(def-parsec (guarded p ok?)
  (.try (do-parsec
          x <- p
          (if (ok? x) (.return x) (.zero)))))
```

```scheme
> [(run-parser (guarded (do-parsec (.natural)) even?) "42")
   (run-parser (guarded (do-parsec (.natural)) even?) "43")]
(42 #f)
```

[hm]: https://people.cs.nott.ac.uk/pszgmh/monparsing.pdf
[leijen]: https://www.microsoft.com/en-us/research/publication/parsec-direct-style-monadic-parser-combinators-for-the-real-world/
[parsec]: https://hackage.haskell.org/package/parsec
[mega]: https://github.com/mrkkrp/megaparsec
[atto]: https://hackage.haskell.org/package/attoparsec
[parsack]: https://docs.racket-lang.org/parsack/index.html
[megaparsack]: https://docs.racket-lang.org/megaparsack/
[comparse]: https://wiki.call-cc.org/eggref/5/comparse

## Exports

| Binding | Purpose |
| --- | --- |
| [`Parsec`](#parsec) | Compose parsers through interface methods. |
| [`ParsecError`](#parsecerror), [`ParsecError?`](#parsecerror), [`ParsecError-location`](#parsecerror), [`ParsecError-expected`](#parsecerror) | Inspect a parse failure. |
| [`Stream`](#stream) | Supply a token stream. |
| [`open-stream`](#open-stream) | Prepare parser input. |
| [`parsecT`](#parsect), [`make-parsecT`](#parsect), [`parsecT?`](#parsect) | Select an inner monad. |
| [`def-parsec`](#def-parsec) | Define a named parser. |
| [`def-parsec-bnf`](#def-parsec-bnf-) | Write a grammar. |
| [`do-parsec`](#do-parsec) | Sequence parser actions. |
| [`current-parsec`](#current-parsec) | Select the parser implementation. |
| [`parse`](#parse) | Return the first success. |
| [`parse-all`](#parse-all) | Collect all results. |
| [`parse/rest`](#parserest) | Keep the unconsumed input. |
| [`run-parser`](#run-parser) | Choose how to handle failure. |

## Reference

### Types and templates

#### Parser values

The [`Parsec` methods](#the-parsers) construct and compose parsers. [`parsecT`](#parsect) supplies the parser implementation. The [`Stream` interface](#stream) lets parsers read custom token sequences.

#### ParsecError

```scheme def
(deferror-class (ParsecError ParseError) (location expected))
```

```
(ParsecError? obj) => :boolean
(ParsecError-location e) => location
(ParsecError-expected e) => List
```

The error of a parser that failed. It's an `Error` and a `parse-error?` of `:std/text/parser/base`.

| | |
|---|---|
| `(Error-message e)` | what went wrong |
| `(Error-where e)` | the line and column as text, from 1 |
| `(Error-irritants e)` | those of `fail` or `throw` |
| `(ParsecError-location e)` | the `location`, with line and column from 0 |
| `(ParsecError-expected e)` | a list of strings: what would have been right there |

When several alternatives failed, those that got furthest count. What else could have been there, such as another digit,
is also in the list:

::: tip Examples:
```scheme
(def-parsec LIST
  (.between (.char #\[) (.char #\]) (.sep-by (.natural) (.char #\,))))
```
```scheme
> (parse LIST "[1,2;3]")
*** ERROR line 1, column 5: expected #\, or #\], but found #\;
```
:::

### Implemented interfaces

`parsecT` implements `Parsec`. The [choice of inner monad](#other-monads) determines which results the parser can retain.

- [Syntax and running](#syntax-and-running): `def-parsec`, `do-parsec`, `parse` ...
- [The parsers](#the-parsers): every parser and combinator
- [Input, results and extending](#input-results-and-extending): ports and tokens, memory, all the results of an ambiguous
  grammar, other monads, and methods of your own
- [Examples](#examples): a lambda calculus with layout, and Org mode
- [Comparison](#comparison): with the paper this comes from, Parsec, Megaparsec and others

### Macros

#### def-parsec

```scheme def
(def-parsec name clause ... last)
(def-parsec (name arg ...) clause ... last)
```

Defines a parser, or a procedure that returns one. The clauses are those of `do-parsec`.

Unlike `(def name (do-parsec ...))`, the parser can refer to itself and to those that are defined later. That
works because the parser is made when it runs for the first time.

::: tip Examples:
```scheme
(def-parsec (parens p)
  (.between (.char #\() (.char #\)) p))

(def-parsec NESTED
  (.or (.liftM 1+ (parens NESTED))
       (.return 0)))
```
```scheme
> (parse NESTED "((()))")
3
```
:::

::: warning
The first clause is an expression that is evaluated once, and not each time that the parser runs. The others are
evaluated each time. So a side effect doesn't belong in the first clause.
:::

#### def-parsec-bnf ::=

```scheme def
(def-parsec-bnf rule ...)
```

Write a rule as `name ::= clause ... last` or `(name arg ...) ::= clause ... last`.

The same as a `def-parsec` for each rule. A rule ends where the next `name ::=` starts.

::: tip Examples:
```scheme
(def-parsec-bnf
  PAIR ::=
    key <- NAME
    (.char #\=)
    value <- (.natural)
    (.return (cons key value))
  NAME  ::= (.take-while1 char-alphabetic?)
  PAIRS ::= (.sep-by PAIR (.char #\,)))
```
```scheme
> (parse PAIRS "a=1,b=2")
(("a" . 1) ("b" . 2))
```
:::

A rule that starts with itself, as `E ::= (.or (.>> E ...) ...)`, never ends. Use
[`chainl1`](#chainl1-chainr1) instead.

#### do-parsec

```scheme def
(do-parsec clause ... last)
```

Use `var <- parser` to bind a result or `parser` to discard it. End with a parser whose result becomes the result of the sequence.

A parser that runs the clauses one after the other. The clauses are those of [`du`](../monad.md#du), in the
[`current-parsec`](#current-parsec).

In the clauses, an application `(.method arg ...)` calls that method of the [`Parsec`](#the-parsers) interface.
`.?` is the method `label`. If there is a binding with the same name as `.method`, it's an application of that. Only
applications work: `(.digit)` is a parser, `.digit` isn't.

::: tip Examples:
```scheme
> (parse (do-parsec
           x <- (.any-token)
           (.any-token)
           z <- (.any-token)
           (.return [x z]))
         "abc")
(#\a #\c)
```
:::

Each clause is an expression, so `if`, `let` and others can choose the parser. For a plain binding, use `let`
with another `do-parsec` in it.

### Procedures

#### current-parsec

```scheme def
(def current-parsec
  (make-parameter (Parsec (make-parsecT))))
```

A parameter with the `Parsec` that the syntax and the procedures in this section use. By default it's one with
`Identity` inside.

A parser has to run in the one it was made in, so `parameterize` goes around both.

#### parse

```scheme def
(def (parse (p : :procedure) input user: (user #f)))
```

The value of `p`. Raises a [`ParsecError`](#parsecerror) if it fails. `user` is the first
[state of the user](#user-user-set).

::: tip Examples:
```scheme
> (parse (do-parsec (.many (.digit))) "12a")
(#\1 #\2)
> (parse (do-parsec (.many (.digit)) (.eof)) "12a")
*** ERROR line 1, column 3: expected a digit or the end of the input, but found #\a
```
:::

#### parse-all

```scheme def
(def (parse-all (p : :procedure) input user: (user #f))
  => List)
```

A list of the values of all the results, which is empty if there are none. There can only be more than one for a
parser that is [made for that](#all-the-results).

#### parse/rest

```scheme def
(def (parse/rest (p : :procedure) input user: (user #f)))
```

Like `parse`, but also returns the rest of the input, which can be the input of another parser.

::: tip Examples:
```scheme
> (let ((values first rest) (parse/rest (do-parsec (.natural)) "12ab"))
    [first (parse (do-parsec (.any-token)) rest)])
(12 #\a)
```
:::

#### run-parser

```scheme def
(def (run-parser (p : :procedure) input (raise? #t)))
```

The value of `p`, or `#f` if it fails. An error of [`throw`](#throw) is raised, or returned if `raise?` is
`#f`.

::: tip Examples:
```scheme
> (run-parser (do-parsec (.digit)) "a")
#f
> (run-parser (do-parsec (.throw "no good")) "a")
*** ERROR line 1, column 1: no good
```
:::
