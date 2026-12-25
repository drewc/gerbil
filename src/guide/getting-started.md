# Getting started with Gerbil development

Let's build a small command-line program with a library and a test.
We'll use the tools that come with Gerbil. For a tour of the language
itself, see [An Introduction to Gerbil](./intro.md).

## Check the installation

Follow the [installation instructions](./README.md) and put the
installation's `bin` directory on your `PATH`. Check that the interpreter
and compiler come from the same installation.

```sh
command -v gerbil gxi gxc
gerbil version
gxi -e '(displayln (+ 20 22))'
```

You also need a C compiler and linker to build native programs.
If you're working on Gerbil itself, see [Hacking on the standard
library](./hacking-on-the-stdlib.md) for running the checkout's tools.

## Create a project

```sh
mkdir greeting
cd greeting
gerbil new -p example -n hello
```

`gerbil new` writes into the current directory. `-p` chooses the
package prefix and `-n` names the program and its source directory.
Using an explicit prefix makes the module names independent of your
login name.

| File | Role |
| --- | --- |
| `gerbil.pkg` | Identifies the project and supplies its package prefix |
| `hello/lib.ss` | Library module `:example/hello/lib` |
| `hello/main.ss` | Entry point for the executable |
| `build.ss` | Declares the build targets and their order |
| `Makefile` | Additional targets for packaging |

The generated program is a scaffold. In particular, the command
handlers still say `Implement me!`. Replace the contents of the two
source files below. Leave `build.ss` alone.

## Write the library

In `hello/lib.ss` put the part that makes sense independently of the
command line.

```scheme
(export greeting)

(def (greeting (name : :string))
  => :string
  (string-append "Hello, " name "!"))
```

The declaration constrains both the input and the result. A caller
that already has a string can give the compiler enough evidence to
remove the argument check. See [the type system](./type-system.md).

## Add the entry point

In `hello/main.ss` use `:std/cli/getopt` to define the command line.
The same specification drives parsing and help output.

```scheme
(import :std/cli/getopt
        ./lib)
(export main)

(def (main . args)
  (call-with-getopt greet args
    program: "hello"
    help: "Greet someone"
    (argument 'name help: "Whom to greet")))

(def (greet options)
  (displayln (greeting (hash-ref options 'name))))
```

`./lib` refers to a sibling in the package. The argument specifier
binds the key `'name` in the options table. The program has no
subcommands, so the handler receives just that table.

## Build and run

```sh
gerbil build
gerbil env hello --help
gerbil env hello "Ada Lovelace"
```

The last command prints `Hello, Ada Lovelace!`. The build puts the
executable in `.gerbil/bin/hello` and compiled libraries in `.gerbil/lib`.
From the directory containing `gerbil.pkg`, `gerbil env` runs the command
with `.gerbil/bin` on `PATH` and `.gerbil/lib` on Gerbil's load path.
Keep the sources, package file, and build script under version control.

Re-run `gerbil build` after a change. To start an interactive session
with the project's libraries on the load path, use the same environment.

```sh
gerbil env gxi
```

Now import the compiled library.

```scheme
(import :example/hello/lib)
(greeting "Grace")                  ; "Hello, Grace!"
```

If you've already loaded an older build into a running interpreter,
start a fresh one or [reload the module](./shell.md#reload).

To run the program from source without building, put the project
directory on the load path and import the entry point by its module name:

```sh
gxi -e '(add-load-path! ".")' -e '(import :example/hello/main)' -e '(main "Ada Lovelace")'
```

The interpreter expands the modules from their sources, so this needs no
`gerbil build`. Running the file directly with `gxi hello/main.ss` or
`gerbil interactive hello/main.ss` doesn't work. The interpreter loads such a
file as a script, outside the package. A relative import such as `./lib` then
fails with "cannot resolve relative module path; not in module context".

## Test the library

Create `hello/lib-test.ss`.

```scheme
(import :std/test
        ./lib)
(export greeting-test)

(def greeting-test
  (test-suite "greeting"
    (test-case "a name can contain spaces"
      (check (greeting "Ada Lovelace") => "Hello, Ada Lovelace!"))))
```

```sh
gerbil test hello/lib-test.ss
gerbil test hello/...
```

The first command runs just the indicated module. The second searches
the directory recursively. Test modules export suites for the runner
to discover. Edit a test and run it again directly. If you've edited
the library, rebuild it first.

## Adding another module

The generated `build.ss` is already a useful example.

```scheme
#!/usr/bin/env gxi
(import :std/build-script)

(defbuild-script
  '("hello/lib"
    (exe: "hello/main" bin: "hello")))
```

If you split out `hello/messages.ss` and import it from `hello/lib.ss`,
put `"hello/messages"` before `"hello/lib"` in the build specification.
Use `gerbil help build` to inspect the available build modes.
`gerbil build --debug` requests native debug symbols.
`gerbil build --optimized` requests full-program optimization.
Ordinary compilation already enables Gerbil's optimizer.

For a dependency distributed separately, record it with the
[package manager](./package-manager.md). Run `gerbil help deps` in
the project to see the dependency commands. Use `gerbil clean` to
remove the project's generated artifacts when you want a fresh build.

For a static release executable in `.gerbil/bin/`, use the generated
Makefile with the [installed Alpine build image](./docker.md#build-a-static-executable).
