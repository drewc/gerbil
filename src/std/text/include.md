# Including Text Files

Embed a text file as a string literal when the module expands. The path
is relative to the source file, so a compiled program can use a template
or other text resource without opening the file at run time.

A command can ship its help text or a database schema in the executable. Edit
the text in its own file, then recompile the module to pick up the change.

```scheme
(import :std/text/include)
```

## Migration notes

Replace the old `:std/misc/text` import with `:std/text/include`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`include-text`](#include-text) | Read a file during expansion. |

## Reference

### Macros

#### include-text

```scheme def
(include-text path)
```

Macro that expands to the contents of the file at *path*, read at compile
time, as a string literal. A relative *path* is resolved against the directory
of the source file that uses the macro.

::: tip Examples:
```scheme nocheck
;; minimal.vert, next to the source file:
;; #version 420 core
;;
;; void main(void)
;; {
;;     gl_Position = gl_Vertex;
;; }
(def vert-shader-src (include-text "minimal.vert"))

> vert-shader-src
"#version 420 core\n\nvoid main(void)\n{\n    gl_Position = gl_Vertex;\n}\n"
```
:::
