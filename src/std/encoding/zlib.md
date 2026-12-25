# Zlib Encoding

## Overview

`:std/encoding/zlib` provides zlib and gzip compression, decompression, and
persistent compressed I/O streams. It is available when Gerbil is built with zlib.

Choose the container the other end expects. For a complete gzip payload, start
with `compress-gz`. A persistent writer is useful when records arrive in
batches and belong to one compressed stream.

```scheme
(import :std/encoding/zlib)
```

### Streaming and ownership

The deflate constructors return a `Writer`. Use a checked cast to
[`DeflateWriter`](#deflatewriter) to flush the same compressor between
messages or batches.

An explicit `flush` completes a zlib sync flush (`Z_SYNC_FLUSH`) and flushes
the underlying writer if it implements [`BufferedWriter`](../io.md#bufferedwriter).
The reader can then decode all preceding input while the stream stays open.
Repeated flushes without new input add no further markers.

With `flush: #t`, each nonempty write performs a sync flush. A downstream
buffered writer can still hold the compressed bytes until an explicit
`flush`. With the default `flush: #f`, the caller chooses when to flush.
Both modes preserve the compression dictionary across messages. Consider
compression side channels before mixing secrets and attacker-controlled
input in one stream.

A sync flush does not delimit a message. For length-prefixed messages, see
[Message I/O](../io/msg.md#compression).

### Closing a writer

Closing the writer emits the final compressed bytes and checksum, flushes
a buffered sink, closes the sink and releases the compressor and its buffer.
The internal `DetachableBuffer` operation used by `compress` finishes the
stream and releases the compressor while leaving the sink open.

If finishing or flushing fails, the writer still attempts cleanup and
propagates the original exception, including a raised `#f`. It suppresses
errors from closing the sink. Close and detach are final even on failure.
Repeating either operation has no effect. Any later write or flush raises
`Closed`, including a write of zero bytes.

Serialize access to a shared stream. A failed write or flush may already
have published some output, so retrying it can duplicate data. The sink's
methods must return or raise without escaping through a continuation.

## Exports

| Binding | Purpose |
| --- | --- |
| [`DeflateWriter`](#deflatewriter) | Flush compressed output while keeping the stream open. |
| [`compress`](#compress) | Compress a byte vector using zlib, gzip or no framing. |
| [`compress-gz`](#compress-gz) | Compress a byte vector using gzip framing. |
| [`crc32`](#crc32) | The CRC-32 of bytes or a string, as gzip and zip use it. |
| [`open-deflate-gz-writer`](#open-deflate-gz-writer) | Write a gzip stream to an output sink. |
| [`open-deflate-writer`](#open-deflate-writer) | Compress writes to a sink using zlib, gzip or no framing. |
| [`open-inflate-reader`](#open-inflate-reader) | Read decompressed bytes from a zlib, gzip or raw deflate stream. |
| [`uncompress`](#uncompress) | Decompress a zlib, gzip or raw deflate byte vector. |

## Reference

### Types and templates

#### DeflateWriter

```scheme def
(interface (DeflateWriter Writer)
  (flush) => :void)
```

`DeflateWriter` extends [`Writer`](../io.md#writer) with `flush`. Call
`DeflateWriter-flush` when a reader needs the bytes written so far and the
writer will send more data on the same stream. See
[Streaming and ownership](#streaming-and-ownership) for how this interacts
with downstream buffering.

### Implemented interfaces

The inflate stream implements [`Reader`](../io.md#reader). The deflate stream
implements [`Writer`](../io.md#writer) and `DeflateWriter`. Both implement
[`Closer`](../io.md#closer). Close the writer to finish the compressed stream.

### Procedures

#### compress

```scheme def
(def (compress (data : :u8vector)
               gzip:        (gzip? : :boolean := #f)
               raw:         (raw?  : :boolean := #f)
               compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector)
```

Compresses a u8vector into a complete zlib stream, a gzip stream with `gzip: #t`,
or raw deflate data, with no header or trailer, with `raw: #t`.
It finishes the compressor and returns an independently owned output u8vector.

#### compress-gz

```scheme def
(def (compress-gz (data : :u8vector)
                  compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector)
```

Equivalent to `compress` with `gzip: #t`.

#### crc32

```scheme def
(def (crc32 data (crc 0) (start 0) (end #f)))
```

Returns the CRC-32 of `data`, a u8vector or a string, which is encoded in UTF-8,
between `start` and `end`, the end of the data by default. It is the CRC of
gzip, zip and PNG, between 0 and `#xffffffff`. To continue a CRC over more
bytes, pass the result so far as `crc`:

```scheme
(crc32 "123456789")               ; => #xcbf43926
(crc32 "6789" (crc32 "12345"))    ; => #xcbf43926
```

#### open-deflate-gz-writer

```scheme def
(def (open-deflate-gz-writer (writer      : Writer)
                             (buffer-size : :fixnum := default-buffer-size)
                             compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                             flush:       (flush?      : :boolean := #f))
  => Writer)
```

Equivalent to `open-deflate-writer` with `gzip: #t`, including ownership and the
checked `DeflateWriter` cast.

#### open-deflate-writer

```scheme def
(def (open-deflate-writer (writer      : Writer)
                          (buffer-size : :fixnum := default-buffer-size)
                          gzip:        (gzip?       : :boolean := #f)
                          raw:         (raw?        : :boolean := #f)
                          compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                          flush:       (flush?      : :boolean := #f))
  => Writer)
```

Accepts a `Writer`-compatible sink. `buffer-size` is a nonnegative fixnum
that defaults to 32768. The buffer cache can round the size up, and the
compressor reserves at least seven bytes for sync flushing. Use `gzip: #t`
for gzip framing, or `raw: #t` for raw deflate data with no header or
trailer, as in a zip archive; giving both raises a bad argument error. The compression level defaults to -1 (zlib's default).
Explicit levels range from 0 to 9.
`flush:` selects automatic per-write sync flushing. Invalid native compression
parameters raise a zlib error. The returned `Writer` is castable to `DeflateWriter`.

#### open-inflate-reader

```scheme def
(def (open-inflate-reader (reader : Reader)
                          (buffer-size : :fixnum := default-buffer-size)
                          strict: (strict? : :boolean := #f)
                          raw:    (raw?    : :boolean := #f))
  => Reader)
```

Wraps a `Reader`-compatible source and automatically recognizes zlib or gzip
framing. With `raw: #t` the source is raw deflate data, with no header or trailer;
there is then no checksum to verify, and the stream ends with its last block. The default buffer size is 32768. Closing the wrapper closes the source
and releases decompression state. Sync-flushed data can be read before the
compressed stream is finished; a flush boundary is not a message framing API.

For a nonempty output range, `read` returns nonzero decoded data satisfying `need`,
or zero at EOF when `need` is zero. Reaching compressed-source EOF or the native
stream end before satisfying `need` raises premature end of input. Fragmented
headers and flush markers do not cause false EOF, and pending decoded output is
drained before source EOF is reported. Native and underlying read errors propagate.

By default the reader tolerates a missing trailer once it has satisfied
the minimum read. Even an empty or header-only source can return zero with
`need = 0`. Set `strict: #t` to require a complete stream, including its
trailer. Premature source EOF then raises even when `need` is zero.

#### uncompress

```scheme def
(def (uncompress (data : :u8vector)
                  raw: (raw? : :boolean := #f))
  => :u8vector)
```

Decompresses zlib or gzip bytes, or raw deflate data with `raw: #t`, into a u8vector. This reader-based convenience
operation can return the available data from a sync-flushed, unfinished stream;
it is not a strict end-of-stream/trailer validation API.
