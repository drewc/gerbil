# JSON

## Overview

Read and write JSON as strings, byte vectors or streams. By default an
object becomes a [wrapped association list](../list/walist.md) that
preserves key order, and an array becomes a list. Use `JSONReadOptions`
to request hash tables or vectors instead.

Choose the entry point to match the data you have. A client with a UTF-8
response body can call `u8vector->json` directly. A program reading successive
values from a stream can call `read-json` for each one.

```scheme
(import :std/encoding/json)
```

### JSON and Scheme

Reading JSON gives:

| JSON            | Scheme                                                    |
|-----------------|-----------------------------------------------------------|
| `null`          | `#!void`                                                  |
| `true`, `false` | `#t`, `#f`                                                |
| number          | an exact integer or a flonum                              |
| string          | a string                                                  |
| array           | a list, or a vector with `array-as-vector: #t`            |
| object          | a [walist](../list/walist.md), or a hash table with `object-as-hash: #t` |

The keys of an object are strings, or symbols with `key-as-symbol: #t`.
A walist preserves every member in input order, including repeated names.
Lookup with `waget` returns the first value for a name. A hash table keeps
only the last value. To require unique names within each object, pass
`reject-duplicates: #t` to `read-json` or set it in `JSONReadOptions`.

Writing JSON takes the same values, and also:
- vectors, written as arrays;
- hash tables and walists with string or symbol keys, written as objects;
- any object with a `:json` method, which returns a value to write in its place.
  Without one, an object of a class is written with its printable slots.

::: tip Examples
```scheme
> (import :std/list/walist)
> (def j (string->json "{\"a\": [1, 2.5, null, true], \"b\": \"x\"}"))
> (walist->list j)
(("a" 1 2.5 #!void #t) ("b" . "x"))
> (json->string j)
"{\"a\":[1,2.5,null,true],\"b\":\"x\"}"

> (defclass point (x y))
> (json->string (point x: 1 y: 2))
"{\"x\":1,\"y\":2}"
> (defmethod {:json point} (lambda (self) (hash ("x" (point-x self)))))
> (json->string (point x: 1 y: 2))
"{\"x\":1}"
```
:::

`walist->list` is in `:std/list/walist`.

## Migration notes

In v0.19 the JSON library moved from `:std/text/json` to `:std/encoding/json`,
and its API changed. Parameters such as `read-json-key-as-symbol?` and
`write-json-sort-keys?` are replaced by option objects, and
`string->json-object` and `json-object->string` are now `string->json` and
`json->string`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`JSONReadOptions`](#jsonreadoptions), [`make-JSONReadOptions`](#jsonreadoptions), [`current-json-read-options`](#jsonreadoptions), [`default-json-read-options`](#jsonreadoptions) | Configure decoding. |
| [`JSONWriteContext`](#jsonwritecontext), [`make-JSONWriteContext`](#jsonwritecontext) | Track an active write. |
| [`JSONWriteOptions`](#jsonwriteoptions), [`make-JSONWriteOptions`](#jsonwriteoptions), [`current-json-write-options`](#jsonwriteoptions), [`default-json-write-options`](#jsonwriteoptions) | Configure encoding. |
| [`json->string`](#json-string) | Serialize to a string. |
| [`json->u8vector`](#json-u8vector) | Serialize to UTF-8 bytes. |
| [`json-key-string`](#json-key-string) | Convert an object key to a string. |
| [`json-sort-alist`](#json-sort-alist) | Sort entries by key. |
| [`json-write-context`](#json-write-context) | Prepare a writer context. |
| [`pretty-json`](#pretty-json) | Indent JSON output. |
| [`read-json`](#read-json) | Read one JSON value. |
| [`string->json`](#string-json) | Parse a string. |
| [`u8vector->json`](#u8vector-json) | Parse UTF-8 bytes. |
| [`write-json`](#write-json) | Write one JSON value. |
| [`write-json-object`](#write-json-object) | Write a value with an explicit context. |

## Reference

### Types and templates

#### JSONReadOptions
```scheme def
(defclass JSONReadOptions
  ((key-as-symbol     : :boolean := #f)  ; intern object names as symbols
   (array-as-vector   : :boolean := #f)  ; use vectors for arrays
   (object-as-hash    : :boolean := #f)  ; use hash tables for objects
   (reject-duplicates : :boolean := #f)) ; reject repeated names within an object
  final: #t)

(def default-json-read-options
  (JSONReadOptions))
(def current-json-read-options
  (make-parameter default-json-read-options))
```

`current-json-read-options` initially holds `default-json-read-options`.
All four options default to `#f`.

- `key-as-symbol: #t` interns object names as symbols.
- `array-as-vector: #t` builds vectors for arrays.
- `object-as-hash: #t` builds hash tables for objects.
- `reject-duplicates: #t` raises an I/O error when a name occurs twice
  in one object. The comparison uses decoded names, so `"a"` and `"\u0061"`
  count as the same name. Nested objects each have their own set of names.

::: tip Examples
```scheme
> (def h (string->json "{\"a\": [1, 2]}"
                       (JSONReadOptions key-as-symbol: #t object-as-hash: #t array-as-vector: #t)))
> (hash->list h)
((a . #(1 2)))
> (parameterize ((current-json-read-options (JSONReadOptions key-as-symbol: #t)))
    (walist->list (string->json "{\"k\": 1}")))
((k . 1))
> (walist->list (read-json "{\"a\":1,\"a\":2}"))
(("a" . 1) ("a" . 2))
> (hash-ref (read-json "{\"a\":1,\"a\":2}" object-as-hash: #t) "a")
2
```
:::

#### JSONWriteContext

```scheme def
(defclass JSONWriteContext
  ((opt  :  JSONWriteOptions)
   (scan :? ScanContext)     ; optional ScanContext for cycle detection; #f = no detection
   (ind  :  :fixnum))        ; current indentation level for pretty-printing (mutable)
  constructor: :init!
  final: #t)
```

A `JSONWriteContext` holds write options and the state of one write.
`json-write-context` returns *x* if it is a context, and makes one if it is a
`JSONWriteOptions`.

#### JSONWriteOptions
```scheme def
(defclass JSONWriteOptions
  ((sort-keys :  :boolean := #f)   ; sort keys when writing
   (pretty    :? :symbol := #f)    ; pretty-print style: #f | 'standard | 'lisp
   (indent    :  :fixnum := 2)     ; spaces per indent level when pretty-printing
   (scan      :  :boolean := #f))  ; whether to scan for circularities while printing
  final: #t)

(def default-json-write-options
  (JSONWriteOptions sort-keys: #f pretty: #f indent: 2 scan: #f))
(def current-json-write-options
  (make-parameter default-json-write-options))
```

The options for writing:
- `sort-keys`: write the keys of hash tables in order;
  walists are always written in their own order;
- `pretty`: `#f`, `'standard` or `'lisp`, as for `pretty-json`;
- `indent`: the spaces per level when pretty;
- `scan`: detect cycles while writing.

`current-json-write-options` is a parameter, by default
`default-json-write-options`.

### Procedures

#### json->string

```scheme def
(def (json->string obj . args))
```

Returns *obj* written as JSON. The options are an option object, or the
keywords of `JSONWriteOptions`.

::: tip Examples
```scheme
> (json->string (hash ("b" 1) ("a" [1 2])) sort-keys: #t)
"{\"a\":[1,2],\"b\":1}"
> (json->string #(1 2) pretty: 'standard)
"[\n  1,\n  2\n]"
```
:::

#### json->u8vector

```scheme def
(def (json->u8vector obj (ctx (json-write-context)))
  => :u8vector)
```

Returns *obj* written as JSON in UTF-8 bytes.

::: tip Examples
```scheme
> (json->u8vector [1 2])
#u8(91 49 44 50 93)
```
:::

#### json-key-string

```scheme def
(def (json-key-string key)
  => :string)
```

Turn a string, symbol or keyword into the string used for a JSON member name.
Other key types raise an argument error.

#### json-sort-alist

```scheme def
(def (json-sort-alist (lst : List)))
```

Return the entries of `lst` sorted by the string representation of their
keys. The comparison uses `string<?` on the results of `json-key-string`.

#### json-write-context

```scheme def
(def (json-write-context (x (current-json-write-options)))
  => JSONWriteContext)
```

Wrap a `JSONWriteOptions` value in a new `JSONWriteContext`. Passing an
existing context returns it unchanged. With no argument, use the current
write options.

#### pretty-json

```scheme def
(def (pretty-json writer obj
                  scan: (scan #f)
                  indent: (indent 2)
                  style: (style 'standard)
                  sort-keys: (sort-keys #f)))
```

Writes *obj* as indented JSON, followed by a newline.
`style: 'standard` is the style of `jq`; `style: 'lisp` starts and ends
arrays and objects on the lines of their first and last entries.

::: tip Examples
```scheme
> (display (pretty-json #f (hash ("a" [1 2]) ("b" (hash ("c" (void))))) sort-keys: #t))
{
  "a": [
    1,
    2
  ],
  "b": {
    "c": null
  }
}
> (display (pretty-json #f (hash ("a" [1 2]) ("b" (hash ("c" (void))))) sort-keys: #t style: 'lisp))
{"a":
  [1,
   2],
 "b":
  {"c": null}}
```
:::

#### read-json

```scheme def
(def* read-json
  ((reader options))
  ((reader))
  ((reader . args)))
```

Reads one JSON value from *reader*. The options are an option object, or
the keywords of `JSONReadOptions`.

::: tip Examples
```scheme
> (walist->list (read-json (open-input-string "{\"q\": 1}")))
(("q" . 1))
> (hash->list (read-json (open-input-string "{\"q\": [1]}") object-as-hash: #t array-as-vector: #t))
(("q" . #(1)))
```
:::

#### string->json

```scheme def
(def (string->json (str : :string)
                   (opt : JSONReadOptions := (current-json-read-options))))
```

Parses *str* and returns its value. Signals an error if *str* is not JSON,
or if anything but whitespace follows the value.

::: tip Examples
```scheme
> (string->json "[1,null]")
(1 #!void)
> (string->json "[1] x")
*** ERROR IN "encoding/json/util.ss"@68.29-68.43 [IOError]: Unexpected trailing content after JSON value
```
:::

#### u8vector->json

```scheme def
(def (u8vector->json (bytes : :u8vector)
                     (opt : JSONReadOptions := (current-json-read-options))))
```

Like `string->json`, for UTF-8 bytes.

#### write-json

```scheme def
(def* write-json
  ((writer obj ctx))
  ((writer obj))
  ((writer obj . args)))
```

Writes *obj* as JSON to *writer*. With `#f` it returns a string,
and with `'u8vector` it returns the bytes.

::: tip Examples
```scheme
> (write-json #f [1 "two" #t])
"[1,\"two\",true]"
```
:::

#### write-json-object

```scheme def
(def (write-json-object (writer : BufferedWriter) obj (ctx : JSONWriteContext))
  => :fixnum)
```

Write `obj` as JSON to the buffered writer using the options and nesting
state in `ctx`. Return the number of bytes written.
