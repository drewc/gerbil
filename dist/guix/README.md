# Gerbil and Guix

```sh
guix package -f dist/guix/gerbil.scm
```

This package is of Gerbil 0.18.1 and hasn't been updated since.

Guix builds from a source tree without `.git`, while Gerbil and Gambit ask Git for
their versions. So these files write the versions into the sources before the build:

| File | What it does |
|---|---|
| [gerbil.scm](gerbil.scm) | the file for `guix package -f`; includes the others |
| [gerbil-package.scm](gerbil-package.scm) | the package: version, source and dependencies |
| [gambit-build-utils.scm](gambit-build-utils.scm) | writes the version of Gambit into its `configure` and `stamp.h` |
| [gerbil-build-utils.scm](gerbil-build-utils.scm) | writes the version of Gerbil, and replaces `git` in `configure` |
| [update-gambit-stamp.sh](update-gambit-stamp.sh) | makes `gambit-stamp.scm` from Git |
| [update-gerbil-stamp.sh](update-gerbil-stamp.sh) | makes `gerbil-stamp.scm` from Git |

Since then Gerbil has a `MANIFEST` for this: with the tarball of
[source-tarball.sh](../source-tarball.sh), `configure` takes both versions from it
and never runs Git. A package of v0.19 could start from there, without the last
four files.

The [Nix package](https://github.com/muknio/nixpkgs/tree/devel/pkgs/development/compilers/gerbil)
by Fare was the example for this one.
