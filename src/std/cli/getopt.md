# Command-Line Option and Argument Parsing

## Overview

Describe a command line once and use that specification to parse
arguments, display help and dispatch subcommands. A parser returns a
hash table keyed by the symbols you assign to the arguments.

```scheme
(import :std/cli/getopt)
```

For changes affecting existing callers, see the [migration notes](#migrating-from-the-previous-getopt).

Build a specification with `getopt` and pass it to `getopt-parse` with
a list of strings. In this example, `-v` sets a flag, `--digits` takes
a number and the last word supplies the required positional argument.

```scheme
(def gopt
  (getopt (flag 'verbose "-v" "--verbose" help: "be verbose")
          (option 'digits "-d" "--digits" default: "6" parse: string->number)
          (argument 'key help: "the secret key")))

(getopt-parse gopt ["-v" "--digits=8" "K"])
;; => table with verbose: #t, digits: 8, key: "K"
(getopt-parse gopt ["K"])
;; => table with digits: "6" (a default is not parsed), key: "K"; no verbose
```

### Command-line syntax

Flags and options are recognized at the start of the command line (or of a
command's arguments), until `--`, which is dropped, or the first word that
does not start with `-`, or a lone `-` (conventionally standard input),
which is kept as a positional argument. Empty words are skipped. Then the positional arguments
are matched in order.

An option takes a value in one of these forms:

- the next word, whatever it looks like: `-c 5`, `--counter 5`, `-c -1`;
- attached to its long name after the _first_ `=`: `--counter=5`,
  `--window=a=b` (value `a=b`), `--window=` (value `""`);
- attached to a two-character short name: `-c5`, `-d-1` (value `-1`),
  `-d=8` (value `=8`).

A word that exactly matches a registered name always takes precedence over
these splits: with `(flag 'cv "-cv")` and `(option 'c "-c")`, `-cv` is the flag.
Help shows a multi-character single-dash alias such as `-color` bare.
A registered alias such as `--mode=plain` also matches exactly, even when
`--mode` accepts an attached value.
An attached value given to a flag (`--verbose=x`, `-v5`) is an error, as is an
unknown name. Short flags cannot be clustered: `-vc` is an error, not `-v -c`.

An option with an `optional-value:` never consumes the next word: a bare
`--totp` or `-m` yields the optional value as given (it is not parsed), and an
explicit value must be attached, as in `--totp=SHA256` or `-mfoo`; it is parsed.

If parsing fails, a getopt error is raised (see `getopt-error?`).

### Parsing and defaults

Every specifier takes `parse:`, a procedure that converts the value of each
occurrence: the string given on the command line, or `#t` for a flag.
It defaults to `identity`, so a flag stores `#t` and an option a string.
`value:` is a compatible alias of `parse:`; passing both is an error
when the specifier is created, as is passing an unknown keyword.

If the procedure raises an exception, parsing fails with a getopt error whose
irritants are the option as written (or the argument's name), the value and
the exception's message, so `call-with-getopt` reports it with the usage.
For example, `(option 'count "-n" parse: (lambda (v) (or (string->number v) (error "expected a number"))))`
makes `-n many` a "Bad value" error with the irritants `-n`, `many` and
`expected a number`.

A keyword counts as supplied whenever it is passed, whatever its value:
`default: #f` supplies the default `#f`, and `optional-value: #f` makes `#f`
the optional value. Not passing the keyword at all is what "no default" or
"no optional value" means.

A repeated flag or ordinary option keeps its last value. An omitted one
has no entry unless a specifier supplies a `default:`. Use `hash-key?` to
test presence and `hash-get` when absence should yield `#f`.

Use `multioption` to collect parsed values in command-line order across the selected
command path.
For example, `(multioption 'include "-I" "--include")` gives
`("a" "b")` for `-Ia --include b`, and the empty list when omitted.

### Shared ids

Distinct option names can share an id. Each occurrence uses the parser
for its spelling. At most one scalar specifier per id may supply a
default. A multioption may share its id only with other multioptions
at the same level.

oathtool-style mode and key encoding:

```scheme
(def gopt
  (getopt (flag 'mode #f "--hotp" parse: (lambda (_) 'hotp))
          (option 'mode #f "--totp" optional-value: '(totp . sha1)
                  parse: (lambda (s) (cons 'totp (string->symbol s))))
          (flag 'encoding "-b" "--base32" parse: (lambda (_) 'base32))
          (flag 'encoding #f "--hex" parse: (lambda (_) 'hex))
          (rest-arguments 'args)))
```

| command line                  | mode               | encoding     | args      |
|-------------------------------|--------------------|--------------|-----------|
| (none)                        | (not stored)               | (not stored) | `()`      |
| `--hotp`                      | `hotp`             | (not stored) | `()`      |
| `--totp KEY`                  | `(totp . sha1)`    | (not stored) | `("KEY")` |
| `--hotp --totp=SHA256 -b KEY` | `(totp . SHA256)`  | `base32`     | `("KEY")` |
| `--hex -b`                    | `#f`               | `base32`     | `()`      |

### Example: subcommands

The command line of a package manager, with `call-with-getopt` adding a `help`
command:

```scheme
(def (main . args)
  (call-with-getopt pkg-main args
    program: "gxpkg"
    help: "The Gerbil Package Manager"
    (command 'install help: "install one or more packages"
             (rest-arguments 'pkg help: "package to install"))
    (command 'uninstall help: "uninstall one or more packages"
             (flag 'force "-f" help: "force uninstall even if there are orphaned dependencies")
             (rest-arguments 'pkg help: "package to uninstall"))
    (command 'link help: "link a local development package"
             (argument 'pkg help: "package to link")
             (argument 'src help: "path to package source directory"))
    (command 'list help: "list installed packages")))

(def (pkg-main cmd opt)
  (let-hash opt
    (case cmd
      ((install) (install-pkgs .pkg))
      ((uninstall) (uninstall-pkgs .pkg .?force))
      ((link) (link-pkg .pkg .src))
      ((list) (list-pkgs)))))
```

### Nested commands and dispatch

```scheme
(defgetopt-dispatch handlers
  (version => show-version)
  (client
    (inspect => do-inspect)
    (status => do-status)))

(def (main . argv)
  (call-with-getopt-dispatch handlers argv
    program: "demo"
    (option 'profile "-p")
    (command 'version)
    (command 'client
      (flag 'verbose "-v")
      (command 'inspect (argument 'server))
      (command 'status))))
```

The required `program:` argument supplies the root name for help and error
usage. Here `program: "demo"` gives `Usage: demo client inspect` even if the
executable was invoked under another name. To display the invocation name,
pass the caller's argv[0] (the shell's `$0`) as `program:`. The `argv` list
passed to getopt starts with the first argument after the program name.

`demo -p home client -v inspect dev` selects `(client inspect)` and calls `do-inspect` with one table containing `profile` → `"home"`, `verbose` → `#t`, and `server` → `"dev"`. Each option is read at the level that declares it. Only the selected branch contributes defaults. A later explicit value for the same key replaces an earlier value. A default never replaces an existing option value.

A grammar with a single command level keeps returning a symbol. If any command has children, all selected commands return list paths, including a top-level leaf. Required, optional, and rest arguments are legal only on nodes that have no child commands.

`demo client help` and `demo client -h` both print the summary for `client` and list its immediate subcommands with their descriptions. The flag takes no arguments. The `help` command accepts an optional topic relative to the selected group. For example, `demo client help inspect`, `demo help client inspect`, and `demo client inspect -h` show the leaf's usage without requiring a server argument. These automatic forms belong to `call-with-getopt` and `call-with-getopt-dispatch`. The lower-level `getopt-parse` parses exactly the grammar supplied.

### Current limits {#future-work}

Pass short flags separately (`-b -v`) and put options before positional
arguments. Clustering short flags and allowing GNU-style permutation
of options are possible extensions.

## Migration notes {#migrating-from-the-previous-getopt}

Gerbil v0.19 removes the old `:std/getopt` module name. Update imports to `:std/cli/getopt`.

- Previously, omitting an option without a default inserted its id with `#f`.
  Now flags and options both omit the entry unless a specifier for the id supplies
  `default:`. Use `hash-get` for a `#f` fallback, or declare
  `default: #f` to keep the key present. When forwarding keywords to a function,
  omission now lets that function's keyword default apply.
- Two specifiers at the same command level claiming the same option name used
  to silently select the later one. The grammar now rejects the collision.
  Distinct spellings can still share an id. Automatic help reserves `-h` and
  `--help` at each level in the high-level entry points.
- A lone `-` now starts positional arguments. Attached option values such as
  `--count=3` and `-c3` are accepted. An exact registered spelling takes priority.
- Flat command grammars still return a command symbol. Introducing nested
  commands changes that result to a list of symbols for every selected command.
- With `exit-on-error: #t`, a getopt error in `call-with-getopt` now exits
  with status 2 (previously 1). Help for an unknown topic includes a diagnostic
  and the recognized parent's usage, both on the selected help port.
- Help prints default and optional values using Scheme syntax, including quotes
  around strings.

## Exports

| Binding | Purpose |
| --- | --- |
| [`defgetopt-dispatch`](#defgetopt-dispatch) | Define a command dispatcher. |
| [`argument`](#argument-optional-argument-and-rest-arguments), [`optional-argument`](#argument-optional-argument-and-rest-arguments), [`rest-arguments`](#argument-optional-argument-and-rest-arguments) | Declare positional arguments. |
| [`call-with-getopt`](#call-with-getopt) | Run a procedure with parsed options. |
| [`call-with-getopt-dispatch`](#call-with-getopt-dispatch) | Run a dispatcher with argument handling. |
| [`call-with-getopt-parse`](#call-with-getopt-parse) | Apply a procedure to parsed values. |
| [`call-with-getopt-topic`](#call-with-getopt-topic) | Select a help topic. |
| [`command`](#command) | Describe a subcommand. |
| [`flag`](#flag) | Accept a switch. |
| [`getopt`](#getopt) | Describe a command line. |
| [`getopt->specifiers`](#getopt-specifiers) | Inspect parser specifications. |
| [`getopt-dispatch`](#getopt-dispatch) | Dispatch a command. |
| [`getopt-display-help`](#getopt-display-help) | Print usage. |
| [`getopt-display-help-topic`](#getopt-display-help-topic) | Print help for a topic. |
| [`getopt-error?`](#getopt-error) | Recognize a command-line error. |
| [`getopt-parse`](#getopt-parse) | Parse arguments. |
| [`getopt-parse->function-arguments`](#getopt-parse-function-arguments) | Convert parsed values to call arguments. |
| [`getopt?`](#getopt-and-getopt-object), [`getopt-object?`](#getopt-and-getopt-object) | Recognize a parser or one of its components. |
| [`multioption`](#multioption) | Collect repeated options. |
| [`option`](#option) | Parse a named value. |

## Reference

### Macros

#### defgetopt-dispatch

```scheme def
(defgetopt-dispatch name entry ...)
```

Define a dispatch table for a separate getopt grammar. Write each leaf as `(command => handler)` and each group as `(command entry ...)`. The same syntax applies at every depth, and leaves and groups can be siblings. Keys are literal command symbols. Each handler takes the merged option table. Tables are built on first use, so handler definitions can follow the declaration.

### Procedures

#### argument, optional-argument and rest-arguments

```scheme def
(def (argument id
               help: (help #f)
               parse: (parse absent-value)
               value: (value absent-value)))
(def (optional-argument id
                        help: (help #f)
                        parse: (parse absent-value)
                        value: (value absent-value)
                        default: (default #f)))
(def (rest-arguments id
                     help: (help #f)
                     parse: (parse absent-value)
                     value: (value absent-value)))
```

A required positional argument, an optional one (its unparsed `default:` when
absent), and the list of all remaining arguments, each element parsed.
`value:` is accepted as an alias of `parse:`. Extra arguments are an error.

#### call-with-getopt

```scheme def
(def (call-with-getopt proc args
                       program: program
                       help: (help #f)
                       exit-on-error: (exit? (exit-on-error?))
                       . gopts))
```

The required `program:` string begins each usage line.
Creates a parser from the specifiers, adding a `-h`/`--help` flag at each level
and a `help [command ...]` command at each branch, and parses `args`.
On help, displays it; otherwise calls `(proc table)`, or `(proc command-id
table)` with commands. On a getopt error, if `exit-on-error?` is true, displays
the error and help on the current error port and exits with status 2;
otherwise the error is raised.

#### call-with-getopt-dispatch

```scheme def
(def (call-with-getopt-dispatch (table : :promise)
                                (args  : List)
                                program: program
                                help: (help #f)
                                exit-on-error: (exit? (exit-on-error?))
                                . specs))
```

Parse a grammar containing commands and invoke the selected leaf handler. It accepts the same `help:` and `exit-on-error:` keywords as `call-with-getopt`. With `exit-on-error: #t`, a parse or dispatch error prints the diagnostic and the selected command’s help to stderr and exits with status 2. With `exit-on-error: #f`, the caller receives the exception. Exceptions raised by the leaf handler propagate to its caller in either mode.

#### call-with-getopt-parse

```scheme def
(def (call-with-getopt-parse gopt hash fun))
```

`(apply function (getopt-parse->function-arguments getopt table))`.
See also `call-with-processed-command-line` and `define-entry-point` in
`:std/cli/multicall`.

#### call-with-getopt-topic

```scheme def
(def (call-with-getopt-topic gopt topic program proc))
```

Walk the command names in
`topic` and call `proc` with the deepest recognized parser, its full program
name, and the remaining topic symbols. An empty remainder means the entire
topic matched.

#### command

```scheme def
(def (command id help: (help #f) . args))
```

A subcommand named by the symbol `id`, with its own flags, options and
positional arguments or child commands. Options before a child command belong
to its parent.

#### flag

```scheme def
(def (flag id (short :? :string) (long :? :string := #f)
 help: (help :? :string := #f)
 parse: (parse absent-value)
 value: (value absent-value)
 default: (default absent-value))
  => !flag)
```

A flag `id` without value, named by the strings `short` and/or `long` (either
may be `#f`), e.g. `"-v"` and `"--verbose"`. Each occurrence yields
`(parse #t)`. See [Parsing and defaults](#parsing-and-defaults) and
[Shared ids](#shared-ids).

#### getopt

```scheme def
(def (getopt help: (help #f) . args))
```

Creates a parser from the specifiers. Flags and options may appear anywhere.
Positional arguments are required arguments, then optional arguments, then
at most one rest argument. A parser has either positional arguments or
commands. A command may contain nested commands. See [nested commands and dispatch tables](#nested-commands-and-dispatch).

#### getopt->specifiers

```scheme def
(def (getopt->specifiers gopt))
```

Returns the options followed by the commands or positional arguments, preserving
the order within each group. Multicall uses these specifiers to include an
entry's parser tree in its help display.

#### getopt-dispatch

```scheme def
(def (getopt-dispatch (table   : :promise)
                      command
                      (options :~ hash-table?))
  => :t)
```

Follow a parsed symbol or nonempty command path and return the leaf handler's result. An empty path, a missing handler, or a path that ends at a subtable raises an exception recognized by `getopt-error?`. Its irritants include the requested command.

#### getopt-display-help

```scheme def
(def (getopt-display-help obj program (port (current-output-port))))
```

Displays the usage and help of a parser or a command for the program named
`program`; for a getopt error, displays the error, then the help of the parser
or command that raised it.

#### getopt-display-help-topic

```scheme def
(def (getopt-display-help-topic gopt topic program (port (current-output-port))))
```

Displays help for a command symbol or a list of command symbols. An empty
path shows root help. An unknown component reports the recognized path and the offending name, then shows help for its parent. Both go to `port`, which defaults to the current output port.

#### getopt-error?

```scheme def
(getopt-error? obj)
```

Recognizes the errors raised by `getopt-parse`: unknown option or command,
missing or unexpected value, missing or unexpected arguments.

#### getopt-parse

```scheme def
(def (getopt-parse gopt args))
```

Parses the list of strings `args`. In a nested grammar the command path is a
list of symbols, even for a top-level leaf. The table includes the options
from each selected command level. Raises a getopt error on failure.

#### getopt-parse->function-arguments

```scheme def
(def (getopt-parse->function-arguments gopt h))
```

Converts a parse table into arguments for a Scheme function with an analogous
calling convention: the positional arguments in order, then the rest
arguments, then the remaining entries as keyword arguments, sorted by name.
Each stored id yields one parameter, even when several specifiers share it.
An absent flag or option with no `default:` yields no keyword argument,
so the called function's own keyword default applies.
`table` is modified: positional and rest entries are removed; use `hash-copy`
to preserve it.

#### getopt? and getopt-object?

```scheme def
(getopt? obj)
(getopt-object? obj)
```

`getopt?` recognizes parsers made by `getopt`; `getopt-object?` recognizes
specifiers (commands, flags, options and positional arguments).

#### multioption

```scheme def
(def (multioption id (short :? :string) (long :? :string := #f)
                  help: (help :? :string := #f)
                  parse: (parse absent-value)
                  value: (value absent-value)
                  optional-value: (optional absent-value))
  => !multioption)
```

Each occurrence contributes one element to a list, including duplicates.
It accepts the same value syntax and per-occurrence conversion as
`option`. With zero occurrences its value is `()`. To aggregate the list
in any other way, process it in the command handler.

#### option

```scheme def
(def (option id (short :? :string) (long :? :string := #f)
   help: (help :? :string := #f)
   parse: (parse absent-value)
   value: (value absent-value)
   default: (default absent-value)
   optional-value: (optional absent-value))
  => !option)
```

An option `id` with a value (see [Command-line syntax](#command-line-syntax)).
If `optional-value:` is passed, its value, of any type (`#f` and `""` included),
is yielded as given, without `parse:`, by a bare option, which then never
consumes the next word. Without it, a value is required.
The help shows such an option as `-s[<id>]` and `--long[=<id>]`.
