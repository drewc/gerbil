# JSON options and state

Read options control how JSON values become Gerbil values. A write context
holds the state of a single traversal. Keep configuration separate from the
state of an active write.

Two consumers of the same document may want different containers. A pretty
printer can keep the original member order, while a program doing repeated
lookups can request a hash table.

```scheme
(import :std/encoding/json/env)
```

## Exports

| Binding | Description |
| --- | --- |
| [`JSONReadOptions`](#jsonreadoptions) | Configure decoding. |
| [`JSONWriteContext`](#jsonwritecontext) | Track an active write. |
| [`JSONWriteOptions`](#jsonwriteoptions) | Configure encoding. |
| [`current-json-read-options`](#current-json-read-options) | Configure decoding. |
| [`current-json-write-options`](#current-json-write-options) | Configure encoding. |
| [`default-json-read-options`](#default-json-read-options) | Configure decoding. |
| [`default-json-write-options`](#default-json-write-options) | Configure encoding. |
| [`json-write-context`](#json-write-context) | Control object keys and output. |

See also [JSON](../json.md).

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
```

See [`JSONReadOptions`](../json.md#jsonreadoptions) in the JSON reference.

#### JSONWriteContext

```scheme def
(defclass JSONWriteContext
  ((opt  :  JSONWriteOptions)
   (scan :? ScanContext)     ; optional ScanContext for cycle detection; #f = no detection
   (ind  :  :fixnum))        ; current indentation level for pretty-printing (mutable)
  constructor: :init!
  final: #t)
```

See [`JSONWriteContext`](../json.md#jsonwritecontext) in the JSON reference.

#### JSONWriteOptions

```scheme def
(defclass JSONWriteOptions
  ((sort-keys :  :boolean := #f)   ; sort keys when writing
   (pretty    :? :symbol := #f)    ; pretty-print style: #f | 'standard | 'lisp
   (indent    :  :fixnum := 2)     ; spaces per indent level when pretty-printing
   (scan      :  :boolean := #f))  ; whether to scan for circularities while printing
  final: #t)
```

See [`JSONWriteOptions`](../json.md#jsonwriteoptions) in the JSON reference.

### Procedures

#### current-json-read-options

```scheme def
(current-json-read-options)
(current-json-read-options value)
```

See [`current-json-read-options`](../json.md#jsonreadoptions) in the JSON reference.

#### current-json-write-options

```scheme def
(current-json-write-options)
(current-json-write-options value)
```

See [`current-json-write-options`](../json.md#jsonwriteoptions) in the JSON reference.

#### default-json-read-options

```scheme def
(def default-json-read-options
  (JSONReadOptions))
```

Default configuration for reading JSON values.

See [`default-json-read-options`](../json.md#jsonreadoptions) in the JSON reference.

#### default-json-write-options

```scheme def
(def default-json-write-options
  (JSONWriteOptions sort-keys: #f pretty: #f indent: 2 scan: #f))
```

Default configuration for writing JSON values.

See [`default-json-write-options`](../json.md#jsonwriteoptions) in the JSON reference.

#### json-write-context

```scheme def
(def (json-write-context (x (current-json-write-options)))
  => JSONWriteContext)
```

See [`json-write-context`](../json.md#json-write-context) in the JSON reference.
