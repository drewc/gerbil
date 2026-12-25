# The Gerbil Homebrew Tap

```sh
brew tap mighty-gerbils/gerbil https://git.cons.io/mighty-gerbils/homebrew-gerbil
brew install mighty-gerbils/gerbil/gerbil-scheme
```

Check the installed version with `gerbil version`. Use the full name:
`brew install gerbil-scheme` can install the formula of homebrew-core
instead, which may be a release behind.

If you tapped the repository on GitHub before, change to this one with

```sh
brew tap --custom-remote mighty-gerbils/gerbil https://git.cons.io/mighty-gerbils/homebrew-gerbil
```

## With your OpenSSL, or with ours

`gerbil-scheme` uses Homebrew's `openssl@4`. On a Mac you can install
`gerbil-scheme-with-ssl` instead, which brings an OpenSSL of its own and
needs no other package. Take that one on an Intel Mac, where Homebrew
would have to compile its OpenSSL.

## Programs that you compile

An executable that `gxc` makes doesn't contain OpenSSL. If it uses it, for
example for `:std/crypto/digest` or HTTPS, it needs the one of the package that
you compiled it with: Homebrew's `openssl@4`, or `gerbil-scheme-with-ssl`
itself. On another Mac it runs only if that is installed there too. To see
what a program needs, run `otool -L` on it.

## Testing the next release

`gerbil-scheme-staging` and `gerbil-scheme-staging-with-ssl` are built from
the staging branch. Uninstall the package that you have first.

```sh
brew uninstall gerbil-scheme
brew install mighty-gerbils/gerbil/gerbil-scheme-staging
```

For a specific branch or commit, follow [the macOS source build](../macos.md).
