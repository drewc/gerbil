# The Core Prelude

A prelude supplies the initial bindings of a module. Gerbil's ordinary
source language combines a small set of [expander forms](core-expander-syntax.md)
with macros exported by `:gerbil/core`. The usual `:gerbil/base` prelude
also brings in the runtime modules, including the signatures the compiler
uses at calls. You can use these forms without importing each layer.

For a particular spelling, use the [alphabetical macro index](macros.md).
For a task, start with the corresponding group below.

| Task | Forms and conventions |
| --- | --- |
| [Define and bind names](definitions.md) | Procedures, arities, optional and keyword arguments, local recursion, assignment |
| [Control evaluation](control.md) | Conditionals, loops, continuations, exceptions and cleanup |
| [Construct data](data.md) | List and table literals, templates, promises and partial application |
| [Decompose data](patterns.md) | Pattern grammar, guards, destructuring and match expanders |
| [Define objects](objects.md) | Classes, structures, methods and dotted access |
| [Interfaces](interfaces.md) | Protocols, implementations, casts, qualified calls, inheritance and extension methods |
| [Specify contracts](contracts.md) | Checks, assertions, procedure signatures, structural types and specializers |
| [Instantiate templates](templates.md) | Nominal types, inheritance, nested types and constructor selection |
| [Write transformers](transformers.md) | Pattern macros, procedural macros and lexical context |
| [Compose modules](modules.md) | Imports, exports, phase shifts and module expanders |
| [Control compiler warnings](core-expander-syntax.md#warning-pragmas) | Module and local declarations, warning groups and severity |
| [Read an expansion](expansion.md) | Typed forms, dispatch helpers and metadata used by the prelude |
| [Find procedures](runtime-bindings.md) | Runtime bindings, setter aliases and Scheme primitives |

## Reading the forms

In a syntax example, an ellipsis after a subform denotes repetition.
In a transformer it can be part of the actual pattern language. A colon
at the end of a word denotes a keyword, as in `size:`. A leading colon can
be part of an identifier, as in `:fixnum`. The freestanding `:` in
`(x : :fixnum)` introduces a checked contract.

A source form can have a different role in a binding, expression, pattern
or module declaration. For example, `[a b]` constructs a list in an
expression and binds two variables in a pattern. The surrounding form
chooses which expander receives it. This is also why a library can add
a new pattern or import modifier without changing the reader.

See the [introduction](../../guide/intro.md) for a running example and
[The Expander](../expander/README.md) for the machinery behind these forms.
