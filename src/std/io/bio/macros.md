# Buffered I/O extension forms

Define an operation once for a buffered reader or writer. Extensions let
callers use dotted syntax without changing the set of methods required of
every stream implementation.

A protocol with a recurring length field can give that field a name and a pair
of operations. The rest of the parser can then read and write lengths without
repeating the byte order or encoding at each call.

Codecs that need direct access to buffered bytes can import the internal
window forms from this module.

```scheme
(import :std/io/bio/macros)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defreader-ext`](#defreader-ext) | Define buffered extensions. |
| [`defreader-ext*`](#defreader-ext-binding) | Define buffered extensions. |
| [`defwriter-ext`](#defwriter-ext) | Define buffered extensions. |
| [`defwriter-ext*`](#defwriter-ext-binding) | Define buffered extensions. |
| [`if-input-buffer`](#if-input-buffer) | Inspect a contiguous run of unread bytes and optionally consume a prefix. |
| [`if-output-buffer`](#if-output-buffer) | Write directly into space already available in a buffer. |
| [`is-input-buffer-instance?`](#is-input-buffer-instance) | Check whether a reader wraps a `basic-input-buffer`. |
| [`is-output-buffer-instance?`](#is-output-buffer-instance) | Check whether a writer wraps a `basic-output-buffer`. |

See also [Buffered byte streams](../bio.md).

## Reference

### Macros

#### defreader-ext

```scheme def
(defreader-ext (method reader . args) body ...)
```

See [`defreader-ext`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defreader-ext* {#defreader-ext-binding}

```scheme def
(defreader-ext* (method reader . args) body ...)
```

See [`defreader-ext*`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defwriter-ext

```scheme def
(defwriter-ext (method writer . args) body ...)
```

See [`defwriter-ext`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### defwriter-ext* {#defwriter-ext-binding}

```scheme def
(defwriter-ext* (method writer . args) body ...)
```

See [`defwriter-ext*`](../../io.md#defreader-ext) in the Buffered byte streams reference.

#### if-input-buffer

```scheme def
(if-input-buffer reader (buf start end advance!) fast slow)
```

Evaluate `reader` once. When the buffered reader has a nonempty window,
evaluate `fast` with its byte vector `buf` and the half-open interval
`[start, end)`. Treat these bytes as read-only. A delimited reader over
a basic buffer exposes only the bytes within **all** enclosing limits.

Call `(advance! pos)` once to consume up to the absolute position `pos`,
which must be between `start` and `end` inclusive. This updates each
delimiter's remaining count. Omit the call to leave the input untouched.
For example, a decoder can look for a complete token, then restart with
its streaming implementation if the token crosses the buffer boundary.

The form never refills the buffer. It evaluates `slow` for an empty or
closed buffer and for readers without a compatible window, including
direct binary ports and framed message views. Use ordinary reader
operations there. Both forms return the value of the selected branch.

#### if-output-buffer

```scheme def
(if-output-buffer writer need (buf start advance!) fast slow)
```

Evaluate `writer` and `need` once. If the open buffered writer already has
room for `need` bytes (a nonnegative fixnum), `fast` can write into `buf`
starting at `start`. Call `(advance! pos)` once to publish the bytes up to
but excluding `pos`. The position must lie between `start` and
`(+ start need)` inclusive. Without this call the write cursor stays put.

If space is short or the writer has no usable window, `slow` runs instead.
The form itself never drains or grows the buffer.

For **both** forms, finish using the borrowed byte vector and advance the
cursor before doing any other I/O on the stream. If you abandon the window,
discard it without advancing. A refill, drain or resize can replace the vector.

#### is-input-buffer-instance?

```scheme def
(is-input-buffer-instance? reader)
```

Check whether the reader wraps a `basic-input-buffer` so the operation can use its
byte vector and read cursors directly.

#### is-output-buffer-instance?

```scheme def
(is-output-buffer-instance? writer)
```

Check whether the writer wraps a `basic-output-buffer` so the operation can write
directly into the available space.
