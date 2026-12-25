# Hex

Convert byte vectors to hexadecimal strings and back. The lower-level
operations read a single digit or a pair of digits when a parser encounters
hexadecimal escapes inside a larger string.

Each byte occupies two digits, including any leading zero. For instance, the
four characters `00ff` represent two bytes. Decoding the pairs separately
preserves that width when reading a fixed-size field.

```scheme
(import :std/encoding/hex)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`hex`](#hex-1) | Encode one nibble. |
| [`hex-decode`](#hex-decode) | Decode hex digits. |
| [`hex-decode-byte`](#hex-decode-byte) | Read two digits. |
| [`hex-decode-nibble`](#hex-decode-nibble) | Read a single digit. |
| [`hex-digit-value`](#hex-digit-value) | Read a hexadecimal digit from a byte. |
| [`hex-encode`](#hex-encode) | Encode bytes as hex digits. |
| [`hexlify`](#hexlify) | Alias for hex-encode. |
| [`unhex`](#unhex) | Decode one digit or raise. |
| [`unhex*`](#unhex-1) | Decode one digit or return false. |
| [`unhexlify`](#unhexlify) | Alias for hex-decode. |

## Reference

### Procedures

#### hex

```scheme def
(def (hex (u4 :~ (in-range? 0 16) :- :fixnum))
  => :char)
```

Returns hex character for give *u4* integer value. Signals an error if integer
value can't be converted to hex.

::: tip Examples
```scheme
> (hex 15)
#\f
> (hex 1)
#\1
> (hex 99)
*** ERROR IN (console)@20.1 -- (Argument 2) Out of range
(string-ref "0123456789abcdef" 99)
1>
```
:::

#### hex-decode

```scheme def
(def (hex-decode (str    : :string)
                 (start  :~ (in-range? 0 (fxmax (string-length str) 1))
                         :- :fixnum :=  0)
                 (end    :~ (in-range-inclusive? start (string-length str))
                         :- :fixnum := (string-length str)))
  => :u8vector)
```

- `str` — string to decode

Returns a newly allocated u8vector with contents set to hex decoded *str*.

#### hex-decode-byte

```scheme def
(def (hex-decode-byte (string : :string)
                      (pos :~ (in-range? 0 (fx- (string-length string) 1)) :- :fixnum))
  => :fixnum)
```

`hex-decode-byte` reads two hexadecimal digits starting at `pos`.

#### hex-decode-nibble

```scheme def
(def (hex-decode-nibble
      (string : :string)
      (pos :~ (in-range? 0 (string-length string)) :- :fixnum))
  => :fixnum)
```

`hex-decode-nibble` reads one hexadecimal digit at `pos`.

#### hex-digit-value

```scheme def
(definline (hex-digit-value (byte : :fixnum))
  => :fixnum)
```

`(hex-digit-value byte)` looks up the numeric value of an ASCII byte.

#### hex-encode

```scheme def
(def (hex-encode (bytes  : :u8vector)
                 (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                         :- :fixnum :=  0)
                 (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                         :- :fixnum := (u8vector-length bytes)))
  => :string)
```

- `bytes` — u8vector to convert
- `start` — exact integer as start index
- `end` — exact integer as end index | #f

Returns a newly allocated string containing hex encoded characters from given
*bytes*.
Optional *start* gives starting index to start the encoding, *end* gives ending
index. Giving #f in *end* means reading to the end of byte vector.

#### hexlify

```scheme def
(def (hexlify (bytes  : :u8vector)
              (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                      :- :fixnum :=  0)
              (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                      :- :fixnum := (u8vector-length bytes)))
  => :string)
```

Short for `hex-encode`.

#### unhex

```scheme def
(def (unhex (char : :char))
  => :fixnum)
```

Returns hex value for given *char*. Signals an error if *char* isn't valid hex
character.

::: tip Examples
```scheme
> (unhex #\f)
15
> (unhex #\3)
3
> (unhex #\i)
*** ERROR IN (console)@12.1 -- Unbound table key
(table-ref '#<table #4> #\i)
1>
```
:::

#### unhex*

```scheme def
(def (unhex* (char : :char)))
```

Returns hex value for given *char*. Returns #f if *char* isn't valid hex
character.

::: tip Examples
```scheme
> (unhex* #\f)
15
> (unhex* #\3)
3
> (unhex* #\i)
#f
```
:::

#### unhexlify

```scheme def
(def (unhexlify (str    : :string)
                (start  :~ (in-range? 0 (fxmax (string-length str) 1))
                        :- :fixnum :=  0)
                (end    :~ (in-range-inclusive? start (string-length str))
                        :- :fixnum := (string-length str)))
  => :u8vector)
```

Short for `hex-decode`.
