# Protobuf wire I/O

The buffered reader and writer extensions handle the wire representation of
individual field values. Message definitions supply the field numbers and
decide which encoding to use.

A numeric field can use a variable-length or a fixed-width encoding. Follow
the declared wire representation when selecting a reader, even if both
encodings produce an integer in Gerbil.

```scheme
(import :std/encoding/protobuf/io)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`BufferedReader-read-boolean`](#bufferedreader-read-boolean) | Read one byte and return `#f` for zero and `#t` for any nonzero byte. |
| [`BufferedReader-read-delimited`](#bufferedreader-read-delimited) | Read the length and call the decoder with a reader bounded to that many bytes. |
| [`BufferedReader-read-delimited-string`](#bufferedreader-read-delimited-string) | Read a UTF-8 string prefixed with its byte length. |
| [`BufferedReader-read-delimited-u8vector`](#bufferedreader-read-delimited-u8vector) | Read a byte vector prefixed with its length. |
| [`BufferedReader-read-double`](#bufferedreader-read-double) | Read a 64-bit floating-point field. |
| [`BufferedReader-read-field-header`](#bufferedreader-read-field-header) | Read a field header and return the field number and wire tag as two values. |
| [`BufferedReader-read-fixed32`](#bufferedreader-read-fixed32) | Read a 32-bit unsigned integer in little-endian byte order. |
| [`BufferedReader-read-fixed64`](#bufferedreader-read-fixed64) | Read a 64-bit unsigned integer in little-endian byte order. |
| [`BufferedReader-read-float`](#bufferedreader-read-float) | Read a 32-bit floating-point field. |
| [`BufferedReader-read-key-value-pair`](#bufferedreader-read-key-value-pair) | Read a length-prefixed map entry and return a pair containing the decoded key and value. |
| [`BufferedReader-read-packed`](#bufferedreader-read-packed) | Read a length-delimited sequence of elements and return them as a list in wire order. |
| [`BufferedReader-read-sfixed32`](#bufferedreader-read-sfixed32) | Read a 32-bit signed integer in little-endian byte order. |
| [`BufferedReader-read-sfixed64`](#bufferedreader-read-sfixed64) | Read a 64-bit signed integer in little-endian byte order. |
| [`BufferedReader-read-varint*`](#bufferedreader-read-varint) | Read a signed integer using the 64-bit two's-complement varint representation. |
| [`BufferedReader-read-varint-zigzag*`](#bufferedreader-read-varint-zigzag) | Read a signed integer using zigzag mapping and variable-length encoding. |
| [`BufferedReader-skip-unknown`](#bufferedreader-skip-unknown) | Skip the payload of an unrecognized field according to its wire tag. |
| [`BufferedReader-skip-varint`](#bufferedreader-skip-varint) | Discard bytes through the first byte with a clear continuation bit. |
| [`BufferedWriter-write-boolean`](#bufferedwriter-write-boolean) | Encode false as a zero byte and true as a one byte. |
| [`BufferedWriter-write-delimited`](#bufferedwriter-write-delimited) | Write a length-prefixed payload using the supplied procedure for its contents. |
| [`BufferedWriter-write-delimited-string`](#bufferedwriter-write-delimited-string) | Write a UTF-8 string prefixed with its byte length. |
| [`BufferedWriter-write-delimited-u8vector`](#bufferedwriter-write-delimited-u8vector) | Write a byte vector prefixed with its length. |
| [`BufferedWriter-write-double`](#bufferedwriter-write-double) | Write a 64-bit floating-point field. |
| [`BufferedWriter-write-field-header`](#bufferedwriter-write-field-header) | Write a field header by combining the field number and wire tag into a single varint. |
| [`BufferedWriter-write-fixed32`](#bufferedwriter-write-fixed32) | Write a 32-bit unsigned integer in little-endian byte order. |
| [`BufferedWriter-write-fixed64`](#bufferedwriter-write-fixed64) | Write a 64-bit unsigned integer in little-endian byte order. |
| [`BufferedWriter-write-float`](#bufferedwriter-write-float) | Write a 32-bit floating-point field. |
| [`BufferedWriter-write-key-value-pair`](#bufferedwriter-write-key-value-pair) | Write one map entry using the key and value codecs. |
| [`BufferedWriter-write-packed`](#bufferedwriter-write-packed) | Write a list of elements in a single length-prefixed field using the supplied element writer. |
| [`BufferedWriter-write-sfixed32`](#bufferedwriter-write-sfixed32) | Write a 32-bit signed integer in little-endian byte order. |
| [`BufferedWriter-write-sfixed64`](#bufferedwriter-write-sfixed64) | Write a 64-bit signed integer in little-endian byte order. |
| [`BufferedWriter-write-varint*`](#bufferedwriter-write-varint) | Write a signed integer using the 64-bit two's-complement varint representation. |
| [`BufferedWriter-write-varint-zigzag*`](#bufferedwriter-write-varint-zigzag) | Write a signed integer using zigzag mapping and variable-length encoding. |
| [`marshal-protobuf`](#marshal-protobuf) | Serialize the object with the supplied writer into a fresh in-memory byte vector. |
| [`unmarshal-protobuf`](#unmarshal-protobuf) | Open a buffered reader on the byte vector and return the result of the supplied decoder. |

See also [Protocol Buffers](../protobuf.md).

## Reference

### Procedures

#### BufferedReader-read-boolean

```scheme def
(def (BufferedReader-read-boolean (buf : BufferedReader)))
```

Read one byte and return `#f` for zero and `#t` for any nonzero byte.

#### BufferedReader-read-delimited

```scheme def
(def (BufferedReader-read-delimited (buf : BufferedReader) (read-e : :procedure)))
```

Read the length and call the decoder with a reader bounded to that many bytes.
Skip any bytes left in the field before returning the result.

#### BufferedReader-read-delimited-string

```scheme def
(def (BufferedReader-read-delimited-string (buf : BufferedReader)))
```

Read a UTF-8 string prefixed with its byte length.

#### BufferedReader-read-delimited-u8vector

```scheme def
(def (BufferedReader-read-delimited-u8vector (buf : BufferedReader)))
```

Read a byte vector prefixed with its length.

#### BufferedReader-read-double

```scheme def
(def (BufferedReader-read-double (buf : BufferedReader)))
```

Read a 64-bit floating-point field.

#### BufferedReader-read-field-header

```scheme def
(def (BufferedReader-read-field-header (buf : BufferedReader)))
```

Read a field header and return the field number and wire tag as two values.

#### BufferedReader-read-fixed32

```scheme def
(def (BufferedReader-read-fixed32 (buf : BufferedReader)))
```

Read a 32-bit unsigned integer in little-endian byte order.

#### BufferedReader-read-fixed64

```scheme def
(def (BufferedReader-read-fixed64 (buf : BufferedReader)))
```

Read a 64-bit unsigned integer in little-endian byte order.

#### BufferedReader-read-float

```scheme def
(def (BufferedReader-read-float (buf : BufferedReader)))
```

Read a 32-bit floating-point field.

#### BufferedReader-read-key-value-pair

```scheme def
(def (BufferedReader-read-key-value-pair (buf : BufferedReader) read-key-e read-value-e))
```

Read a length-prefixed map entry and return a pair containing the decoded key and
value. A missing field contributes `#f`.

#### BufferedReader-read-packed

```scheme def
(def (BufferedReader-read-packed (buf : BufferedReader) read-e))
```

Read a length-delimited sequence of elements and return them as a list in wire
order.

#### BufferedReader-read-sfixed32

```scheme def
(def (BufferedReader-read-sfixed32 (buf : BufferedReader)))
```

Read a 32-bit signed integer in little-endian byte order.

#### BufferedReader-read-sfixed64

```scheme def
(def (BufferedReader-read-sfixed64 (buf : BufferedReader)))
```

Read a 64-bit signed integer in little-endian byte order.

#### BufferedReader-read-varint*

```scheme def
(def (BufferedReader-read-varint* (buf : BufferedReader)))
```

Read a signed integer using the 64-bit two's-complement varint representation.

#### BufferedReader-read-varint-zigzag*

```scheme def
(def (BufferedReader-read-varint-zigzag* (buf : BufferedReader)))
```

Read a signed integer using zigzag mapping and variable-length encoding.

#### BufferedReader-skip-unknown

```scheme def
(def (BufferedReader-skip-unknown (buf : BufferedReader) tag))
```

Skip the payload of an unrecognized field according to its wire tag.

#### BufferedReader-skip-varint

```scheme def
(def (BufferedReader-skip-varint (buf : BufferedReader)))
```

Discard bytes through the first byte with a clear continuation bit.

#### BufferedWriter-write-boolean

```scheme def
(def (BufferedWriter-write-boolean (buf : BufferedWriter) x) => :fixnum)
```

Encode false as a zero byte and true as a one byte.

#### BufferedWriter-write-delimited

```scheme def
(def (BufferedWriter-write-delimited (buf : BufferedWriter) obj (write-e : :procedure)) => :fixnum)
```

Write a length-prefixed payload using the supplied procedure for its contents.

#### BufferedWriter-write-delimited-string

```scheme def
(def (BufferedWriter-write-delimited-string (buf : BufferedWriter) (str : :string)) => :fixnum)
```

Write a UTF-8 string prefixed with its byte length.

#### BufferedWriter-write-delimited-u8vector

```scheme def
(def (BufferedWriter-write-delimited-u8vector (buf : BufferedWriter) (bytes : :u8vector)) => :fixnum)
```

Write a byte vector prefixed with its length.

#### BufferedWriter-write-double

```scheme def
(def (BufferedWriter-write-double (buf : BufferedWriter) x) => :fixnum)
```

Write a 64-bit floating-point field.

#### BufferedWriter-write-field-header

```scheme def
(def (BufferedWriter-write-field-header (buf : BufferedWriter) x tag) => :fixnum)
```

Write a field header by combining the field number and wire tag into a single
varint.

#### BufferedWriter-write-fixed32

```scheme def
(def (BufferedWriter-write-fixed32 (buf : BufferedWriter) x) => :fixnum)
```

Write a 32-bit unsigned integer in little-endian byte order.

#### BufferedWriter-write-fixed64

```scheme def
(def (BufferedWriter-write-fixed64 (buf : BufferedWriter) x) => :fixnum)
```

Write a 64-bit unsigned integer in little-endian byte order.

#### BufferedWriter-write-float

```scheme def
(def (BufferedWriter-write-float (buf : BufferedWriter) x) => :fixnum)
```

Write a 32-bit floating-point field.

#### BufferedWriter-write-key-value-pair

```scheme def
(def (BufferedWriter-write-key-value-pair (buf : BufferedWriter) k v ktag write-key-e vtag write-value-e) => :fixnum)
```

Write one map entry using the key and value codecs.

#### BufferedWriter-write-packed

```scheme def
(def (BufferedWriter-write-packed (buf : BufferedWriter) xs write-e) => :fixnum)
```

Write a list of elements in a single length-prefixed field using the supplied
element writer.

#### BufferedWriter-write-sfixed32

```scheme def
(def (BufferedWriter-write-sfixed32 (buf : BufferedWriter) x) => :fixnum)
```

Write a 32-bit signed integer in little-endian byte order.

#### BufferedWriter-write-sfixed64

```scheme def
(def (BufferedWriter-write-sfixed64 (buf : BufferedWriter) x) => :fixnum)
```

Write a 64-bit signed integer in little-endian byte order.

#### BufferedWriter-write-varint*

```scheme def
(def (BufferedWriter-write-varint* (buf : BufferedWriter) x) => :fixnum)
```

Write a signed integer using the 64-bit two's-complement varint representation.

#### BufferedWriter-write-varint-zigzag*

```scheme def
(def (BufferedWriter-write-varint-zigzag* (buf : BufferedWriter) x) => :fixnum)
```

Write a signed integer using zigzag mapping and variable-length encoding.

#### marshal-protobuf

```scheme def
(def (marshal-protobuf obj write-e))
```

Serialize the object with the supplied writer into a fresh in-memory byte vector.

#### unmarshal-protobuf

```scheme def
(def (unmarshal-protobuf bytes read-e))
```

Open a buffered reader on the byte vector and return the result of the supplied
decoder.
