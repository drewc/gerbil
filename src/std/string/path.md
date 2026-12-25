# Path Utilities

Simplify POSIX paths, find a parent directory, change a file extension or
test whether one path lies under another. These operations assume POSIX
path syntax, including when you use them under WSL or Cygwin.

When deriving output names from source files, use `path-default-extension` to
respect an extension the user supplied. Use `path-force-extension` when the
output format determines the suffix.

```scheme
(import :std/string/path)
```

## Migration notes

Replace the old `:std/misc/path` import with `:std/string/path`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`absolute-path?`](#absolute-path) | Recognize an absolute path. |
| [`ensure-absolute-path`](#ensure-absolute-path) | Ensure an absolute path. |
| [`get-absolute-path`](#get-absolute-path) | Resolve a path. |
| [`path-absolute?`](#path-absolute) | Test for an absolute path. |
| [`path-default-extension`](#path-default-extension) | Supply a default extension. |
| [`path-enough`](#path-enough) | Shorten a path relative to a base. |
| [`path-extension-is?`](#path-extension-is) | Test an extension. |
| [`path-force-extension`](#path-force-extension) | Replace the extension. |
| [`path-maybe-normalize`](#path-maybe-normalize) | Optionally normalize a path. |
| [`path-normalized-directory`](#path-normalized-directory) | Normalize a directory. |
| [`path-parent`](#path-parent) | Find the parent directory. |
| [`path-simplify`](#path-simplify) | Simplify a path. |
| [`path-simplify-directory`](#path-simplify-directory) | Simplify a directory. |
| [`subpath`](#subpath) | Construct a subpath. |
| [`subpath?`](#subpath-1) | Test path containment. |

## Reference

### Procedures

#### absolute-path?

```scheme def
(def (absolute-path? path)
  => :boolean)
```

Given an object `path` that may or may not be a string, return true if
that object is indeed a string, and that string indeed denotes an absolute path
as per `path-absolute?`.

::: tip Examples:
```scheme
> (absolute-path? "/foo")
#t
> (absolute-path? "foo")
#f
> (absolute-path? 'foo)
#f
> (absolute-path? 42)
#f
> (absolute-path? #f)
#f
> (absolute-path? #t)
#f
```
:::

#### ensure-absolute-path

```scheme def
(def (ensure-absolute-path (path : :string)
                           (base #f))
  => :string)
```

Given a `path`, that may be absolute, or may be relative to a `base`,
try hard to return the absolute path that this `path` would designate
if used to open a file relative to the `base`.
Raise an error if that attempt is unsuccessful.

The `base` itself is only consulted if `path` is not absolute,
at which point it denotes a base absolute path as per `get-absolute-path`,
that will raise an exception if it cannot indeed
compute an absolute path out of it.

::: tip Examples:
```scheme
> (ensure-absolute-path "/foo" #f)
"/foo"
> (ensure-absolute-path "/foo" error)
"/foo"
> (ensure-absolute-path "foo" "/bar")
"/bar/foo"
> (ensure-absolute-path "foo" current-directory)
".../foo" ;; in your actual current-directory
> (ensure-absolute-path "foo" #f)
".../foo" ;; same as above
> (ensure-absolute-path "foo" "bar")
*** ERROR IN ? [Error]: Path not absolute
--- irritants: "bar"
```
:::

#### get-absolute-path

```scheme def
(def (get-absolute-path path-designator)
  => :string)
```

Return the absolute path associated to a `path-designator`:
  - A string designates itself.
  - A thunk designates the result of calling it.
  - `#f` designates the `(current-directory)`.

Raise an error if the designator is invalid or does not designate an absolute path.

::: tip Examples:
```scheme
> (get-absolute-path "/foo")
"/foo"
> (get-absolute-path "foo")
*** ERROR IN ? [Error]: Path not absolute
--- irritants: "foo"
> (get-absolute-path (lambda () (getenv "MY_APP_HOME" "/opt/my-application")))
"/opt/my-application" ;; or wherever that environment variable points to,
                      ;; or an error if that is not an absolute path
> (get-absolute-path #f)
"..." ;; wherever your (current-directory) points to
```
:::

#### path-absolute?

```scheme def
(def (path-absolute? (path : :string))
  => :boolean)
```

Given `path`, a string, return true if that `path` is absolute.

We only support POSIX paths, where a path absolute iff it starts with `"/"`.
In a hypothetical future where we better support Windows,
the test may be platform-dependent and more complex.

::: tip Examples:
```scheme
> (path-absolute? "/foo")
#t
> (path-absolute? "foo")
#f
```
:::

#### path-default-extension

```scheme def
(def (path-default-extension (path :  :string)
                             (ext  :? :string))
  => :string)
```

Add a default extension to a path:
given a `path` (string) and an extension `ext` (a string
starting with `"."`, or `""` or `#f` for no extension),
if the `ext` start with `"."` and the `path` has no extension
(as per `path-extension`), then return the concatenation
of the `path` and `ext`, otherwise return `path` unmodified.

::: tip Examples:
```scheme
> (path-default-extension "foo.ss" ".o")
"foo.ss"
> (path-default-extension "foo" ".o")
"foo.o"
> (path-default-extension "foo" #f)
"foo"
```
:::

#### path-enough

```scheme def
(def (path-enough (sub  :  :string)
                  (base :? :string))
  => :string)
```

If `sub` is a pathname that is under `base`, return a pathname string that
when used with `path-expand` with defaults `base`, returns `sub`.
Otherwise, return `sub` unchanged.

This function is broadly similar to the Common Lisp standard function
`enough-namestring`, or its semi-standard library variant `uiop:enough-pathname`.

::: tip Examples:
```scheme
> (path-enough "/home/user/.gerbil/lib" "/home/user")
".gerbil/lib"
> (path-enough "/etc" "/home/user")
"/etc"
> (path-enough "foo/bar/baz/quux" "foo/bar")
"baz/quux"
> (path-enough "foo/bar" "baz/quux")
"foo/bar"
```
:::

#### path-extension-is?

```scheme def
(def (path-extension-is? (path      :  :string)
                         (extension :? :string))
  => :boolean)
```

Return true if the given `path` has the given `extension`.

::: tip Examples:
```scheme
> (path-extension-is? "foo.ss" ".ss")
#t
> (path-extension-is? "foo" "")
#t
> (path-extension-is? "foo.c" "") ;; Nope, extension is ".c"
#f
> (path-extension-is? ".foo" ".foo") ;; Nope, initial "." doesn't count.
#f
> (path-extension-is? "foo.b.c" ".b.c") ;; Nope, the extension is just ".c"
#f
> (path-extension-is? "foo.ss" "")
#f
```
:::

#### path-force-extension

```scheme def
(def (path-force-extension (path :  :string)
                           (ext  :? :string))
  => :string)
```

Add a extension to a path:
given a `path` (string) and an extension `ext` (a string
starting with `"."`, or `""` for the empty extension,
or `#f` for no actual extension to force),
if `ext` is false, then return `path` unmodified,
otherwise, return a next string computed by
stripping any current extension from the `path`,
and replacing it with the provided extension `ext`
(which may be `""` at which point nothing is added to the stripped path).

Note how the semantics of `#f` and `""` differ here,
unlike in `path-default-extension`.

Also note that if a filename starts with `"."` (after disregarding any
`"/"`-delimited directory before it), then
that `"."` does not count as part of an extension;
however, there might be more than one `"."` in the filename, at which point
only the last one is considered as starting "the" extension,
but what comes before might suddenly become the extension if `ext` is `""`.
However, these are corner cases that shouldn't matter most of the time.

::: tip Examples:
```scheme
> (path-force-extension "foo.ss" ".o")
"foo.o"
> (path-force-extension "foo" ".o")
"foo.o"
> (path-force-extension "foo.ss" #f)
"foo.ss"
> (path-force-extension "foo.ss" "")
"foo"
```
:::

#### path-maybe-normalize

```scheme def
(def (path-maybe-normalize (path : :string))
  => :string)
```

Try to `path-normalize` the given `path`, but if that fails, falls back to
using `path-simplify` to at least simplify the path as much as possible.

There are many reasons why `path-normalize` may fail:
  - The file doesn't exist, and so cannot have a canonical name.
  - Along the path there may be symlinks in unreadable directories,
    "interesting" filesystems that defy introspection,
    weird `chroot` situations, etc.
  - Race conditions with other threads or processes modifying the
    system rights at the same moment may cause `path-normalize`
    to yield inconsistent results.

So you may want to gracefully fall back to a non-normalized yet simplified path
when that's the case.

Note that when the `path` is a directory and `path-normalize` succeeds,
the path it returns will end with `"/"`; however, if a directory-to-be
does not exist yet, then the fallback to `path-simplify` will not *add*
a `"/"` at the end.

::: tip Examples:
```scheme
;; Assuming /etc is indeed already a normalized path
> (path-maybe-normalize "/etc/.")
"/etc/"

;; Goes through path-simplify and does not add the / at the end!
> (path-maybe-normalize "/../../../does////../not/../exist/../etc")
"/etc"
```
:::

#### path-normalized-directory

```scheme def
(def (path-normalized-directory (path : :string))
  => :string)
```

Given a `path`, keep only its directory portion, then try to normalize it
as per `path-maybe-normalize`.

::: tip Examples:
```scheme
> (path-normalized-directory "/etc/password")
"/etc/"

;; Here we first take the path-directory portion, which is only "/"
> (path-normalized-directory "/etc")
"/"
```
:::

#### path-parent

```scheme def
(def (path-parent (path : :string))
  => :string)
```

Given the `path` to a directory, with or without trailing `"/"`,
get the path to the parent directory, and try to normalize it
as per `path-maybe-normalize`, leaving a `"/"` at the end.

::: tip Examples:
```scheme
> (path-parent "/home/user")
"/home/"
> (path-parent "/home/user/")
"/home/"
> (path-parent "/etc/X11")
"/etc/"
> (path-parent "/etc/X11/")
"/etc/"
> (path-parent "does/not/exist/")
"does/not/"
> (path-parent "does/not/exist")
"does/not/"
```
:::

#### path-simplify

```scheme def
(def (path-simplify (path                       : :string)
                    keep-dot-dot: (keep-dot-dot : :boolean := #f))
  => :string)
```

Given a `path` to a file that may or may not exist on the current filesystem,
return a simplified path, eliminating redundant uses of `"."` or `"/"`.

Unless `keep-dot-dot` is true, also remove `".."` path components that follow
a non-`".."` path component, which is usually a valid simplification,
but may fail to preserve subtle behavior such as:
  - Deliberately following a symlink then going up from the target directory
  - Simplifying away an attempt to follow a directory that may or may not exist
    as a back-handed way to detect whether it exists or not.
  - Weird behavior that may happen due to filesystem mounts.

A trailing `"/"` is kept. In an absolute path, leading `".."` components
are dropped. The empty string `""` designates the current directory.

::: tip Examples:
```scheme
> (path-simplify "/foo/./..///.../../bar/../baz////")
"/baz/"
> (path-simplify "a/b/../c")
"a/c"
> (path-simplify "a/b/../c" keep-dot-dot: #t)
"a/b/../c"
> (path-simplify "a/..")
""
```
:::

#### path-simplify-directory

```scheme def
(def (path-simplify-directory (path : :string))
  => :string)
```

Given a `path`, keep only its directory portion, then simplify it.

::: tip Examples:
```scheme
> (path-simplify-directory "/opt/local/bin/../stow/foo/bin/bar.sh")
"/opt/local/stow/foo/bin/"
```
:::

#### subpath

```scheme def
(def (subpath (top : :string) . sub-components)
  => :string)
```

Given a `top` path and any number of `sub-components`, all of them strings,
construct a path made by joining `top` and all the `sub-components` in order
into a subpath of the `top` path.

::: tip Examples:
```scheme
> (subpath "foo" "bar" "baz/quux" "myfile.ext")
"foo/bar/baz/quux/myfile.ext"
> (subpath "/home/user" ".gerbil" "lib" "static")
"/home/user/.gerbil/lib/static"
```
:::

#### subpath?

```scheme def
(def (subpath? (maybe-subpath :? :string)
               (base-path     :? :string))
  => (Maybe :string))
```

If `maybe-subpath` is lexically under `base-path`, return the relative suffix:
a path that, when used with `path-expand` with defaults `base-path`, yields
`maybe-subpath`. Otherwise, or if either argument is `#f`, return `#f`.

The comparison is lexical and does not touch the filesystem: `"."` and `".."`
are not resolved (use `path-simplify` first if they should count), and a run of
several `"/"` counts as one. Both paths must be absolute, or both relative. An
empty relative `base-path` returns `maybe-subpath` unchanged.

::: tip Examples:
```scheme
> (subpath? "/foo" "/bar")
#f
> (subpath? "/home/user/.gerbil/lib" "/home/user")
".gerbil/lib"
> (subpath? "foo/bar/baz/quux" "foo/bar")
"baz/quux"
```
:::
