# gxc — Compiler

```text
gerbil compile [options] file ...
gxc [options] file ...
```

By default `gxc` compiles library modules for the native runtime and
installs the results under `$GERBIL_PATH/lib`. Use `-exe` for a program
with a `main` procedure. For a project with a build script, use
[gerbil build](gxpkg.md#build).

If `hello.ss` imports `./util`, put the compiled library on the load path
when compiling the program. The `-d` option only sets the output directory.

```sh
gxc -d lib util.ss
GERBIL_LOADPATH="$PWD/lib${GERBIL_LOADPATH:+:$GERBIL_LOADPATH}" gxc -exe -o hello hello.ss
./hello
```

The same compilation from Scheme, for example in a REPL or a build tool,
uses the [compiler driver](../gerbil/compiler/driver.md). Unlike `gxc`, the
driver only runs `gsc` when `invoke-gsc:` is true. As `gxc -exe` does, compile
the program's module before linking the executable:

```scheme nocheck
(import :gerbil/compiler)
(compile-module "util.ss" [output-dir: "lib" invoke-gsc: #t])
(add-load-path! "lib")
(compile-module "hello.ss" [output-dir: "lib"])
(compile-exe "hello.ss" [output-dir: "lib" output-file: "hello" invoke-gsc: #t])
```

## Linking standard library overlays

Both `gxc -exe` and `gxc -exe -full-program-optimization` allow new
`:std/` modules. Gerbil reserves `:gerbil` and rejects replacements for
installed `:std/` modules at link time. A local interface or static file
can conflict with a module already used by compiled callers. Remove the
conflicting entry from the build output or load path and rebuild the
affected packages. See [Reserved names and standard library overlays](../guide/module-system.md#reserved-names-and-standard-library-overlays)
for a compatibility package example and the risks of unchecked calls.

## Output and target

| Option | Effect |
| --- | --- |
| `-d dir` | Write compiled modules to this library directory. |
| `-exe` | Build an executable. |
| `-o file` | Name the executable or build result. |
| `-static` | Link external library dependencies statically. |
| `-target C`, `-target js` | Select the native C backend (default) or the [JavaScript backend](../gerbil/js/README.md). |
| `-l lang`, `--lang lang` | Select the prelude language. |
| `-deps` | Write the dependency graph for the supplied modules. |
| `-s` | Keep intermediate Scheme source. |
| `-S` | Stop before invoking Gambit's compiler. |

## Optimization and diagnostics

Both optimization levels verify types. Use `-O0` when investigating a
difference in generated code. For example, compile with `-O0 -S` and
then `-O1 -S` to inspect the two versions of the intermediate Scheme.
See [Type semantics](../guide/type-semantics.md) for examples of what
the compiler proves.

| Option | Effect |
| --- | --- |
| `-O0` | Disable Gerbil optimizations. |
| `-O1`, `-O` | Enable Gerbil optimizations (default). |
| `-full-program-optimization` | Compile the executable and its dependencies together in Gambit. See [Choosing a link strategy](../dev/optimizing.md#choosing-a-link-strategy). |
| `-portable-fixnums` | Use fixnum bounds common to 32- and 64-bit targets. |
| `-portable` | Use portable fixnum bounds and leave host placement to Gambit. |
| `-fixpoint-budget n` | Allow this many refinement rounds before widening (default 32). |
| `-inference-budget n` | Limit fact comparisons per search (default 16384). |
| `-Wgroup`, `-Wno-group` | Enable or disable a warning group. |
| `-Werror` | Treat enabled warnings as errors. |
| `-g` | Compile with debug symbols. |
| `-V` | Show compilation steps. Lowercase `-v` prints the version. |

The groups `specializer`, `traversal`, `fixpoint` and `inference` are
enabled by default. For example, `-Werror -Wno-traversal` makes warnings
fatal while allowing implicit traversals without a diagnostic.

## Backend options

Use `-cc-options '...'` and `-ld-options '...'` to pass a string of
options to the C compiler and linker respectively. `-gsc-flag flag`
passes one flag to Gambit, and `-gsc-option option value` passes an
option with an argument. Run `gxc -h` for the installed compiler's options.
