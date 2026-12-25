# Gerbil on macOS

If you're using the [Homebrew tap](./homebrew/README.md), check
`gerbil version` against the examples you want to run. To build a
particular revision from source you'll need the command line developer
tools and the libraries listed under [Installation](./README.md#installation).

## Build from source

Install the developer tools with `xcode-select --install` if necessary,
and the libraries with Homebrew. `pkg-config` tells the build where they
are; `openssl@3` isn't in its default path.

```sh
brew install pkgconf openssl@3 sqlite
export PKG_CONFIG_PATH="$(brew --prefix openssl@3)/lib/pkgconfig:$(brew --prefix sqlite)/lib/pkgconfig"
```

With MacPorts:

```sh
sudo port install pkgconfig openssl3 sqlite3 zlib
export PKG_CONFIG_PATH=/opt/local/libexec/openssl3/lib/pkgconfig:/opt/local/lib/pkgconfig
```

From the Gerbil checkout, build with the selected toolchain. Set the
number of jobs with `GERBIL_BUILD_CORES`: the `make` of macOS doesn't
pass on the number of its `-j`.

```sh
./configure --prefix="$HOME/opt/gerbil"
GERBIL_BUILD_CORES=4 make
make install
export PATH="$HOME/opt/gerbil/bin:$PATH"
gerbil version
```

If you use an alternative C compiler, select it with `CC` before
configuration. The Gerbil compiler driver links with the same compiler;
set `GERBIL_GCC` only to use a different one. Use a toolchain
and libraries built for the same architecture, particularly if you have
both Intel and Apple Silicon installations on your machine.

If GCC can't create executables after an update of macOS or of the
developer tools, reinstall it: it was built for an SDK that is gone.

## Check the toolchain

Build the [introductory executable](./intro.md) and try the
[first C binding](./ffi.md). The latter exercises the C headers and
linker as well as the Gerbil installation.
