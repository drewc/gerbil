# Gerbil on macOS

If you're using the [Homebrew tap](./homebrew/README.md), check
`gerbil version` against the examples you want to run. To build a
particular revision from source you'll need the command line developer
tools and the libraries listed under [Installation](./README.md#installation).

## Build from source

Install the developer tools with `xcode-select --install` if necessary.
With Homebrew you can put the dependency prefixes on the include and
library search paths explicitly. This also covers libraries installed
outside the system search path.

```sh
brew install openssl@3 sqlite zlib
ssl=$(brew --prefix openssl@3)
sqlite=$(brew --prefix sqlite)
zlib=$(brew --prefix zlib)
export CFLAGS="-I$ssl/include -I$sqlite/include -I$zlib/include ${CFLAGS:-}"
export LDFLAGS="-L$ssl/lib -L$sqlite/lib -L$zlib/lib ${LDFLAGS:-}"
```

From the Gerbil checkout, build with the selected toolchain.

```sh
./configure --prefix="$HOME/opt/gerbil"
make -j4
make install
export PATH="$HOME/opt/gerbil/bin:$PATH"
gerbil version
```

For MacPorts, substitute its include and library directories. If you
use an alternative C compiler, select it with `CC` before configuration.
The Gerbil compiler driver links with the same compiler; set `GERBIL_GCC`
only to use a different one. Use a toolchain
and libraries built for the same architecture, particularly if you have
both Intel and Apple Silicon installations on your machine.

## Check the toolchain

Build the [introductory executable](./intro.md) and try the
[first C binding](./ffi.md). The latter exercises the C headers and
linker as well as the Gerbil installation.
