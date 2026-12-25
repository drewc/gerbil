# SXML: S-expression eXtensible Markup Language

## Overview

**Deprecated:** kept as `:std/text/markup/sxml`; use the typed [XML](../markup/xml.md) and [HTML](../markup/html.md) modules.

This module adds utilities to work with XML and HTML. It has been inspired by Oleg's SXML package. See more detailed info about SXML can be found [here](http://okmij.org/ftp/Scheme/xml.html).

::: tip To use the bindings from this module:

```scheme
(import :std/text/markup/sxml)
```

:::

### Concepts

"SXML is an abstract syntax tree of an XML document. SXML is also a concrete representation of the XML Infoset in the form of S-expressions."

When developing in Gerbil we generally use sexps. XML and HTML are not quite sexps.

For parsing and printing have a look at [XML docs](./xml.md) or the [HTML docs](./html.md) depending on your needs.

There's a lot more detail in the [SMXL Specification](https://okmij.org/ftp/Scheme/SXML.html) so for basics a simple `<select>` tag.

```scheme nocheck
> (import :std/text/markup/sxml)
> (begin (write-sxml '(select (@ (name "Examiner"))
  (option (@ (value "1")) "Mr. Scruff")
  (option (@ (value "2")) "Beetlejuice"))
                   indent: 1)
  (newline))
<select name="Examiner"
  ><option value="1"
   >Mr. Scruff</option
  ><option value="2"
   >Beetlejuice</option
  ></select
  >
```

If the second item is a list that starts with an `@` symbol, `(@ ...}` marks the start of the attributes alist.

Otherwise it's an element or a block of text. Simple!

If you notice, the `write-sxml` function indents the html in a whitespace sensitive way to ensure there are no extra characters in the actual output.

### Printer

All of HTML, XML and XHTML are printed from the same function.

## Exports

| Binding | Purpose |
| --- | --- |
| [`sxml-attribute-e`](#sxml-attribute-e) | Read an attribute value. |
| [`sxml-attribute-getq`](#sxml-attribute-getq) | Look up an attribute. |
| [`sxml-attributes`](#sxml-attributes) | Read the attributes. |
| [`sxml-children`](#sxml-children) | List child nodes. |
| [`sxml-class?`](#sxml-class) | Test class membership. |
| [`sxml-e`](#sxml-e) | Extract node contents. |
| [`sxml-e?`](#sxml-e-1) | Test a node. |
| [`sxml-find`](#sxml-find) | Find a node. |
| [`sxml-find*`](#sxml-find-1) | Find multiple matches. |
| [`sxml-find/context`](#sxml-findcontext) | Find a node with its context. |
| [`sxml-id?`](#sxml-id) | Match an identifier. |
| [`sxml-select`](#sxml-select) | Select matching nodes. |
| [`sxml-select*`](#sxml-select-1) | Select multiple matches. |
| [`sxpath`](#sxpath) | Compile a path query. |
| [`write-sxml`](#write-sxml) | Write SXML. |

## Reference

### Procedures

#### sxml-attribute-e

```scheme def
(def (sxml-attribute-e n key))
```

- `n` — sxml node
- `key` — string; node key

Returns the node *n* attribute value for given *key* or #f if value is not found.

#### sxml-attribute-getq

```scheme def
(def (sxml-attribute-getq key attrs))
```

- `key` — string; node key
- `attrs` — alist?

attribute list => value

#### sxml-attributes

```scheme def
(def (sxml-attributes n))
```

- `n` — sxml node

Returns the attributes of given node *n* or #f if node does have any attributes.

#### sxml-children

```scheme def
(def (sxml-children n))
```

- `n` — sxml node

returns nodes children as a list

#### sxml-class?

```scheme def
(def (sxml-class? klass))
```

- `klass` — string; node class to match

returns dom class

#### sxml-e

```scheme def
(def (sxml-e n))
```

- `n` — sxml node

Returns the element type of node *n* or #f if no type is found.

#### sxml-e?

```scheme def
(def (sxml-e? el))
```

- `el` — sxml element

returns element type

#### sxml-find

```scheme def
(def (sxml-find n predf (mapf values)))
```

- `n` — sxml nodes
- `predf` — predicate function
- `mapf` — transform function

Find the first child that satisfies a predicate *predf*, using depth-first search. Predicate *predf* is a lambda which takes an node as parameter and returns an boolean. If optional *mapf* is given the results satisfying *predf* are transformed with it.

#### sxml-find\*

```scheme def
(def (sxml-find* n pred (mapf values)))
```

- `n` — sxml node
- `pred` — predicate fn
- `mapf` — transform fn

find in immediate children

#### sxml-find/context

```scheme def
(def (sxml-find/context n predf (mapf (lambda (x y) x))))
```

- `n` — sxml node
- `predf` — predicate fn to match
- `mapf` — transform fn to apply to matches

find with context

#### sxml-id?

```scheme def
(def (sxml-id? id))
```

- `id` — sxml node id value

returns dom id

#### sxml-select

```scheme def
(def (sxml-select n predf (mapf values)))
```

- `n` — sxml nodes
- `predf` — predicate function
- `mapf` — transform function

Collects all children from node *n* that satisfy a predicate *predf*; optionally transforms result with mapping function *mapf* once a node satisfies a predicate, its children are not traversed.

#### sxml-select\*

```scheme def
(def (sxml-select* n predf (mapf values)))
```

- `n` — sxml nodes
- `predf` — predicate function
- `mapf` — transform function

Select from immediate children of node *n* using predicate function *predf*. Results satisfying *predf* are transformed if given optional mapping function *mapf*.

#### sxpath

```scheme def
(define (sxpath path))
```

Compile an abbreviated SXPath into a procedure that selects a node set from a
node or node set. The list `path` expands according to these rules.

```scheme
(sxpath '()) -> (node-join)
(sxpath '(path-component ...)) ->
       (node-join (sxpath1 path-component) (sxpath '(...)))
(sxpath1 '//) -> (node-or
            (node-self (node-typeof? '*any*))
             (node-closure (node-typeof? '*any*)))
(sxpath1 '(equal? x)) -> (select-kids (node-equal? x))
(sxpath1 '(eq? x))    -> (select-kids (node-eq? x))
(sxpath1 ?symbol)     -> (select-kids (node-typeof? ?symbol)
(sxpath1 procedure)   -> procedure
(sxpath1 '(?symbol ...)) -> (sxpath1 '((?symbol) ...))
(sxpath1 '(path reducer ...)) ->
       (node-reduce (sxpath path) (sxpathr reducer) ...)
(sxpathr number)      -> (node-pos number)
(sxpathr path-filter) -> (filter (sxpath path-filter))
```

#### write-sxml

```scheme def
(def (write-sxml
      sxml
      port: (port (current-sxml-output-port))
      indent: (indent #f)
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\")))
```

Pass a single element, a list of elements or text as `sxml`. The `port:`
and `xml?:` options default to the current output port and output mode
for SXML. Supply a starting indentation level with `indent:` for formatted
output. The `quote-char:` option selects single or double quotes for
attributes.

This is a generic abstract markup printer. The deprecated [XML](sxml/xml.md) and [HTML](sxml/html.md) interfaces use this representation.

```scheme nocheck
> (write-sxml '(*TOP*
              (div
               (p "I'm paragraph one")
               (p "I'm paragraph two"))))
<div><p>I'm paragraph one</p><p>I'm paragraph two</p></div>
```

By default the `(current-sxml-output-port)` is set to `(current-output-port)`. It may not be what is expected and is really just for REPL use so set the port or parameterize `(current-sxml-output-port)` for best results.

The XML/HTML can be indented. It does so inside the tags so as not to pollute or change semantics.

```scheme nocheck
> (write-sxml '(*TOP*
              (div
               (p "I'm paragraph one")
               (p "I'm paragraph two"))) indent: 1)
<div
  ><p
   >I'm paragraph one</p
  ><p
   >I'm paragraph two</p
  ></div
  >
```

For HTML, the default, empty tags with no close are allowed.

```scheme nocheck
> (write-sxml'(*TOP*
               (area)
               (base)
               (br)
               (col)
               (embed)
               (hr)
               (img)
               (input)
               (link)
               (meta)
               (track)
               (wbr)))

<area><base><br><col><embed><hr><img><input><link><meta><track><wbr>
```

When set to `xml?` things are different.

```scheme nocheck
> (write-sxml'(*TOP*
               (area)
               (base)
               (br)
               (col)
               (embed)
               (hr)
               (img)
               (input)
               (link)
               (meta)
               (track)
               (wbr)) xml?: #t)

<area /><base /><br /><col /><embed /><hr /><img /><input /><link /><meta /><track /><wbr />
```
