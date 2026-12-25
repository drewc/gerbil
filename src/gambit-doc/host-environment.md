# The Host Environment

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Files and directories, processes, time, users, and hosts and services on the network.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Host environment

The host environment is the set of resources, such as the filesystem,
network and processes, that are managed by the operating system within
which the Scheme program is executing.  This chapter specifies how the
host environment can be accessed from within the Scheme program.

In this chapter we say that the Scheme program being executed is a
process, even though the concept of process does not exist in some
operating systems supported by Gambit (e.g. MSDOS).

### Handling of file names

Gambit uses a naming convention for files that is compatible with
the one used by the host environment but extended to allow
referring to the *home directory* of the current user or some
specific user and the *installation directories*.

A *path* is a string that denotes a file, for example
`"src/readme.txt"`.  Each component of a path is separated by a
`/` under UNIX and macOS and by a `/` or `\` under
MSDOS and Microsoft Windows.  A leading separator indicates an
absolute path under UNIX, macOS, MSDOS and Microsoft Windows.  A
path which does not contain a path separator is relative to the
*current working directory* on all operating systems.  A volume
specifier such as `C:` may prefix a file name under MSDOS and
Microsoft Windows.

A path which starts with the characters `~~` denotes a file in an
installation directory.  If nothing follows the `~~` then the
directory denoted is the central installation directory.  Otherwise
what follows the `~~` is the name of the installation directory,
for example `~~lib` denotes the `lib` installation
directory.  Note that the location of the installation directories may
be overridden by using the `-:~~NAME=DIRECTORY`
runtime option or by defining the `GAMBOPT` environment variable.
Unless explicitly overridden, `~~execdir` denotes the directory
containing the current executable program.

A path which starts with the character `~` not followed by
`~` denotes a file in the user's home directory.  The user's home
directory is contained in the `HOME` environment variable under
UNIX, macOS, MSDOS and Microsoft Windows.  Under MSDOS and
Microsoft Windows, if the `HOME` environment variable is not
defined, the environment variables `HOMEDRIVE` and
`HOMEPATH` are concatenated if they are defined.  If this fails
to yield a home directory, the central installation directory is used
instead.

A path which starts with the characters `~username`
denotes a file in the home directory of the given user.  Under UNIX
and macOS this is found using the password file.  There is no
equivalent under MSDOS and Microsoft Windows.

#### initial-current-directory current-directory

```scheme def
(initial-current-directory)
(current-directory [new-current-directory])
```

The procedure `initial-current-directory` returns
the absolute *normalized path* of the current working
directory of the current process when it was started.

The parameter object `current-directory` is bound to the current
working directory.  Calling this procedure with no argument returns
the absolute *normalized path* of the directory and calling this
procedure with one argument sets the directory to
*new-current-directory*.  The initial binding of this parameter
object is the path returned by `initial-current-directory`.
The path returned by `current-directory` always contains a trailing
directory separator.  Modifications of the parameter object do not
change the current working directory of the current process (i.e.
that is accessible with the UNIX `getcwd()` function and the
Microsoft Windows `GetCurrentDirectory` function).  It is an
error to mutate the string returned by `current-directory`.

For example under UNIX:

```scheme nocheck
> (current-directory)
"/Users/feeley/gambit/doc/"
> (current-directory "..")
> (current-directory)
"/Users/feeley/gambit/"
> (initial-current-directory)
"/Users/feeley/gambit/doc/"
> (path-expand "foo" "~~")
"/usr/local/Gambit/foo"
> (parameterize ((current-directory "~~")) (path-expand "foo"))
"/usr/local/Gambit/foo"
```

#### path-expand

```scheme def
(path-expand path [origin-directory])
```

The procedure `path-expand` takes the path of a file or directory
and returns an expanded path, which is an absolute path when
*path* or *origin-directory* are absolute paths.
The optional *origin-directory* parameter, which defaults
to the current working directory, is the directory used to resolve
relative paths.  Components of the paths *path* and
*origin-directory* need not exist.

For example under UNIX:

```scheme nocheck
> (path-expand "foo")
"/Users/feeley/gambit/doc/foo"
> (path-expand "~/foo")
"/Users/feeley/foo"
> (path-expand "~~lib/foo")
"/usr/local/Gambit/lib/foo"
> (path-expand "../foo")
"/Users/feeley/gambit/doc/../foo"
> (path-expand "foo" "")
"foo"
> (path-expand "foo" "/tmp")
"/tmp/foo"
> (path-expand "this/file/does/not/exist")
"/Users/feeley/gambit/doc/this/file/does/not/exist"
> (path-expand "")
"/Users/feeley/gambit/doc/"
```

#### path-normalize

```scheme def
(path-normalize path [allow-relative? [origin-directory]])
```

The procedure `path-normalize` takes a path of a file or
directory and returns its normalized path.  The optional
*origin-directory* parameter, which defaults to the current
working directory, is the directory used to resolve relative paths.
All components of the paths *path* and
*origin-directory* must exist, except possibly the last
component of *path*.  A normalized path is a path
containing no redundant parts and which is consistent with the current
structure of the filesystem.  A normalized path of a directory will
always end with a path separator (i.e. `/`, `\`, or `:`
depending on the operating system).  The optional
*allow-relative?* parameter, which defaults to `#f`,
indicates if the path returned can be expressed relatively to
*origin-directory*: a `#f` requests an absolute path,
the symbol `shortest` requests the shortest of the absolute and
relative paths, and any other value requests the relative path.  The
shortest path is useful for interaction with the user because short
relative paths are typically easier to read than long absolute paths.

For example under UNIX:

```scheme nocheck
> (path-expand "../foo")
"/Users/feeley/gambit/doc/../foo"
> (path-normalize "../foo")
"/Users/feeley/gambit/foo"
> (path-normalize "this/file/does/not/exist")
*** ERROR IN (console)@3.1 -- No such file or directory
(path-normalize "this/file/does/not/exist")
```

#### path-extension path-strip-extension path-directory …

```scheme def
(path-extension path)
(path-strip-extension path)
(path-directory path)
(path-strip-directory path)
(path-strip-trailing-directory-separator path)
(path-volume path)
(path-strip-volume path)
```

These procedures extract various parts of a path, which need not be a
normalized path.  The procedure `path-extension` returns the file
extension (including the period) or the empty string if there is no
extension.  The procedure `path-strip-extension` returns the path
with the extension stripped off.  The procedure `path-directory`
returns the file's directory (including the last path separator) or
the empty string if no directory is specified in the path.  The
procedure `path-strip-directory` returns the path with the
directory stripped off.  The procedure
`path-strip-trailing-directory-separator` returns the path with
the directory separator stripped off if one is at the end of the path.
The procedure `path-volume` returns the file's volume (including
the last path separator) or the empty string if no volume is specified
in the path.  The procedure `path-strip-volume` returns the path
with the volume stripped off.

For example under UNIX:

```scheme nocheck
> (path-extension "/tmp/foo")
""
> (path-extension "/tmp/foo.txt")
".txt"
> (path-strip-extension "/tmp/foo.txt")
"/tmp/foo"
> (path-directory "/tmp/foo.txt")
"/tmp/"
> (path-strip-directory "/tmp/foo.txt")
"foo.txt"
> (path-strip-trailing-directory-separator "/usr/local/bin/")
"/usr/local/bin"
> (path-strip-trailing-directory-separator "/usr/local/bin")
"/usr/local/bin"
> (path-volume "/tmp/foo.txt")
""
> (path-volume "C:/tmp/foo.txt")
"" ; result is "C:" under Microsoft Windows
> (path-strip-volume "C:/tmp/foo.txt")
"C:/tmp/foo.txt" ; result is "/tmp/foo.txt" under Microsoft Windows
```

### Filesystem operations

#### create-directory create-temporary-directory

```scheme def
(create-directory path-or-settings)
(create-temporary-directory [path-or-settings])
```

These procedures create directories.  The argument
*path-or-settings* is either a string denoting a filesystem path
or a list of port settings which must contain a `path:` setting
in the case the procedure `create-directory`.
The procedure `create-directory` returns an unspecified value.
In the case of `create-temporary-directory` the path is
used as a prefix to generate new directory paths until the path of a
directory not currently existing is generated and that path
is returned.  When a path is not specified it
defaults to a unique name in the operating system's temporary directory.
Here are the settings allowed:

- `path:` *string*

  This setting indicates the location of the directory to create in the
  filesystem.  There is no default value for this setting.
- `permissions:` *12-bit-exact-integer*

  This setting controls the UNIX permissions that will be attached to
  the file if it is created.  The default value of this setting is
  `#o777`.

For example:

```scheme nocheck
> (create-directory "newdir")
> (create-temporary-directory "~/foo")
"/Users/feeley/foo91992"
> (create-temporary-directory)
"/tmp/gsi-temp91992"
> (create-directory "newdir")
*** ERROR IN (console)@2.1 -- File exists
(create-directory "newdir")
```

#### create-fifo

```scheme def
(create-fifo path-or-settings)
```

This procedure creates a FIFO.  The argument *path-or-settings* is
either a string denoting a filesystem path or a list of port settings
which must contain a `path:` setting.  Here are the settings
allowed:

- `path:` *string*

  This setting indicates the location of the FIFO to create in the
  filesystem.  There is no default value for this setting.
- `permissions:` *12-bit-exact-integer*

  This setting controls the UNIX permissions that will be attached to
  the file if it is created.  The default value of this setting is
  `#o666`.

For example:

```scheme nocheck
> (create-fifo "fifo")
> (define a (open-input-file "fifo"))
> (define b (open-output-file "fifo"))
> (display "1 22 333" b)
> (force-output b)
> (read a)
1
> (read a)
22
```

#### create-link

```scheme def
(create-link source-path destination-path)
```

This procedure creates a hard link between *source-path* and
*destination-path*.  The argument *source-path* must be a
string denoting the path of an existing file.  The argument
*destination-path* must be a string denoting the path of the link
to create.

#### create-symbolic-link

```scheme def
(create-symbolic-link source-path destination-path)
```

This procedure creates a symbolic link between *source-path* and
*destination-path*.  The argument *source-path* must be a
string denoting the path of an existing file.  The argument
*destination-path* must be a string denoting the path of the
symbolic link to create.

#### rename-file

```scheme def
(rename-file source-path destination-path [replace?])
```

This procedure renames the file *source-path* to
*destination-path*.  The argument *source-path* must be a
string denoting the path of an existing file.  The argument
*destination-path* must be a string denoting the new path of the
file.  If *replace?* is absent or true, an existing
*destination-path* will be replaced by *source-path*.
Otherwise, the rename operation will fail if *destination-path*
exists.  Not all filesystems support atomic renaming and existence
testing.

#### copy-file

```scheme def
(copy-file source-path destination-path)
```

This procedure copies the file *source-path* to
*destination-path*.  The argument *source-path* must be a
string denoting the path of an existing file.  The argument
*destination-path* must be a string denoting the path of the
file to create.

#### delete-file

```scheme def
(delete-file path)
```

This procedure deletes the file *path*.  The argument *path*
must be a string denoting the path of an existing file.

#### delete-directory

```scheme def
(delete-directory path)
```

This procedure deletes the directory *path*.  The argument
*path* must be a string denoting the path of an existing
empty directory.

#### delete-file-or-directory

```scheme def
(delete-file-or-directory path [recursive?])
```

This procedure deletes the file or directory *path*.  The argument
*path* must be a string denoting the path of an existing file or
directory.  If *recursive?* is specified and is true, directories
are recursively deleted.  Otherwise only empty directories can be
deleted.

#### directory-files

```scheme def
(directory-files [path-or-settings])
```

This procedure returns the list of the files in a directory.  The
argument *path-or-settings* is either a string denoting a
filesystem path to a directory or a list of settings which must
contain a `path:` setting.  If it is not specified,
*path-or-settings* defaults to the current directory (the value
bound to the `current-directory` parameter object).  Here are the
settings allowed:

- `path:` *string*

  This setting indicates the location of the directory in the filesystem.
  There is no default value for this setting.
- `ignore-hidden:` ( `#f` | `#t` | `dot-and-dot-dot` )

  This setting controls whether hidden-files will be returned.  Under
  UNIX and macOS hidden-files are those that start with a period
  (such as `.`, `..`, and `.profile`).  Under Microsoft
  Windows hidden files are the `.` and `..` entries and the
  files whose “hidden file” attribute is set.  A setting of `#f`
  will enumerate all the files.  A setting of `#t` will only
  enumerate the files that are not hidden.  A setting of
  `dot-and-dot-dot` will enumerate all the files except for the
  `.` and `..` hidden files.  The default value of this
  setting is `#t`.

For example:

```scheme nocheck
> (directory-files)
("complex" "README" "simple")
> (directory-files "../include")
("config.h" "config.h.in" "gambit.h" "makefile" "makefile.in")
> (directory-files (list path: "../include" ignore-hidden: #f))
("." ".." "config.h" "config.h.in" "gambit.h" "makefile" "makefile.in")
```

### Shell command execution

#### shell-command

```scheme def
(shell-command command [capture?])
```

The procedure `shell-command` calls up the shell to execute
*command* which must be a string.  The argument *capture?*,
which defaults to `#f`, indicates if the output of the command is
captured as a string.  If *capture?* is `#f`, this procedure
returns the exit status of the shell in the form that the C library's
`system` routine returns.  If *capture?* is not `#f`,
this procedure returns a pair consisting of the exit status of the
shell in the `car` field, and the captured output in the
`cdr` field.  Be advised that the shell that is used, and
consequently the syntax of *command*, depends on the operating
system.  On Unix, the shell `/bin/sh` is usually invoked.  On Windows,
the shell `cmd.exe` is usually invoked.

For example under UNIX:

```scheme nocheck
> (shell-command "ls -sk f*.scm")
4 fact.scm   4 fib.scm
0
> (shell-command "ls -sk f*.scm" #t)
(0 . "4 fact.scm   4 fib.scm\n")
> (shell-command "echo x\\\\\\\\y $HOME" #t)
(0 . "x\\y /Users/feeley\n")
```

For example under Windows:

```scheme nocheck
> (shell-command "echo x\\\\\\\\y %HOME%" #t)
(0 . "x\\\\\\\\y C:\\Users\\feeley\r\n")
```

### Process termination

#### exit

```scheme def
(exit [status])
```

The procedure `exit` causes the process to terminate with the
status *status* which must be an exact integer in the range 0 to
255 or `#f`.  If it is not specified, *status* defaults to 0.
When *status* is `#f` the process terminates with an error status.

For example under UNIX:

```sh
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (exit #f)
$ echo $?
70
```

### Invocation information

#### command-line

```scheme def
(command-line)
```

This procedure returns a list of strings corresponding to the command
line arguments, including the program file name as the first element
of the list.  When the interpreter executes a Scheme script, the list
returned by `command-line` contains the script's absolute path
followed by the remaining command line arguments.

For example under UNIX:

```sh
$ gsi -:debug -e "(pretty-print (command-line))"
("gsi" "-e" "(pretty-print (command-line))")
$ cat foo
#!/usr/local/Gambit/bin/gsi-script
(pretty-print (command-line))
$ ./foo 1 2 "3 4"
("/u/feeley/./foo" "1" "2" "3 4")
```

#### executable-path

```scheme def
(executable-path)
```

This procedure returns a string representing a
*normalized path* to the executable file from which the running process
spawned.  The path is determined dynamically using a mechanism specific
to the host operating system.

For example under UNIX:

```sh
$ echo '(pp (executable-path))' > ep.scm
$ gsc -exe ep.scm
$ pwd
/gambit/example
$ ./ep
"/gambit/example/ep"
```

### Environment variables

#### getenv setenv

```scheme def
(getenv name [default])
(setenv name [new-value])
```

The procedure `getenv` returns the value of the environment
variable *name* of the current process.  Variable names are
denoted with strings.  A string is returned if the environment
variable is bound, otherwise *default* is returned if it is
specified, otherwise an exception is raised.

The procedure `setenv` changes the binding of the environment
variable *name* to *new-value* which must be a string.
If *new-value* is not specified the binding is removed.

For example under UNIX:

```scheme nocheck
> (getenv "HOME")
"/Users/feeley"
> (getenv "DOES_NOT_EXIST" #f)
#f
> (setenv "DOES_NOT_EXIST" "it does now")
> (getenv "DOES_NOT_EXIST" #f)
"it does now"
> (setenv "DOES_NOT_EXIST")
> (getenv "DOES_NOT_EXIST" #f)
#f
> (getenv "DOES_NOT_EXIST")
*** ERROR IN (console)@7.1 -- Unbound OS environment variable
(getenv "DOES_NOT_EXIST")
```

### Measuring time

Procedures are available for measuring real time (aka “wall” time)
and cpu time (the amount of time the cpu has been executing the
process).  The resolution of the real time and cpu time clock is
operating system dependent.  Typically the resolution of the cpu time
clock is rather coarse (measured in “ticks” of 1/60th or 1/100th of
a second).  Real time is internally computed relative to some
arbitrary point in time using floating point numbers, which means that
there is a gradual loss of resolution as time elapses.  Moreover, some
operating systems report time in number of ticks using a 32 bit
integer so the value returned by the time related procedures may
wraparound much before any significant loss of resolution occurs (for
example 2.7 years if ticks are 1/50th of a second).

#### current-time time? time->seconds seconds->time

```scheme def
(current-time)
(time? obj)
(time->seconds time)
(seconds->time x)
```

The procedure `current-time` returns a *time object*
representing the current point in real time.

The procedure `time?` returns `#t` when *obj* is a time
object and `#f` otherwise.

The procedure `time->seconds` converts the time object *time*
into an inexact real number representing the number of seconds elapsed
since the “epoch” (which is 00:00:00 Coordinated Universal Time
01-01-1970).

The procedure `seconds->time` converts the real number *x*
representing the number of seconds elapsed since the “epoch” into a
time object.

For example:

```scheme nocheck
> (current-time)
#<time #2>
> (time? (current-time))
#t
> (time? 123)
#f
> (time->seconds (current-time))
1083118758.63973
> (time->seconds (current-time))
1083118759.909163
> (seconds->time (+ 10 (time->seconds (current-time))
#<time #3>  ; a time object representing 10 seconds in the future
```

#### process-times cpu-time real-time

```scheme def
(process-times)
(cpu-time)
(real-time)
```

The procedure `process-times` returns a three element f64vector
containing the cpu time that has been used by the program and the real
time that has elapsed since it was started.  The first element
corresponds to “user” time in seconds, the second element
corresponds to “system” time in seconds and the third element is the
elapsed real time in seconds.  On operating systems that can't
differentiate user and system time, the system time is zero.  On
operating systems that can't measure cpu time, the user time is equal
to the elapsed real time and the system time is zero.

The procedure `cpu-time` returns the cpu time in seconds that has
been used by the program (user time plus system time).

The procedure `real-time` returns the real time that has elapsed
since the program was started.

For example:

```scheme nocheck
> (process-times)
#f64(.02794 .021754 .159926176071167)
> (cpu-time)
.051223
> (real-time)
.40660619735717773
```

#### time

```scheme def
(time expr [port])
```

The `time` special form evaluates *expr* and returns the
result.  As a side effect it displays a message on the port *port*
which indicates various statistics about the evaluation of *expr*
including how long the evaluation took (in real time and cpu time),
how much time was spent in the garbage collector, how much memory was
allocated during the evaluation and how many minor and major page
faults occured (0 is reported if not running under UNIX).  If it is
not specified, *port* defaults to the interaction channel
(i.e. the output will appear at the REPL).

For example:

```scheme nocheck
> (define (f x)
    (let loop ((x x) (lst '()))
      (if (= x 0)
          lst
          (loop (- x 1) (cons x lst)))))
> (length (time (f 100000)))
(time (f 100000))
    683 ms real time
    558 ms cpu time (535 user, 23 system)
    8 collections accounting for 102 ms real time (70 user, 5 system)
    6400160 bytes allocated
    no minor faults
    no major faults
100000
```

### File information

#### file-exists?

```scheme def
(file-exists? path [chase?])
```

The *path* argument must be a string.  This procedure returns
`#t` when a file by that name exists, and returns `#f`
otherwise.

When *chase?* is present and `#f`, symbolic links will not be
chased, in other words if *path* refers to a symbolic link,
`file-exists?` will return `#t` whether or not it points to
an existing file.

For example:

```scheme nocheck
> (file-exists? "nofile")
#f
```

#### file-info

```scheme def
(file-info path [chase?])
```

This procedure accesses the filesystem to get information about the
file whose location is given by the string *path*.  A
file-information record is returned that contains the file's type, the
device number, the inode number, the mode (permission bits), the
number of links, the file's user id, the file's group id, the file's
size in bytes, the times of last-access, last-modification and
last-change, the attributes, and the creation time.

When *chase?* is present and `#f`, symbolic links will not be
chased, in other words if *path* refers to a symbolic link the
`file-info` procedure will return information about the link
rather than the file it links to.

For example:

```scheme nocheck
> (file-info "/dev/tty")
#<file-info #2
   type: character-special
   device: 19513156
   inode: 20728196
   mode: 438
   number-of-links: 1
   owner: 0
   group: 0
   size: 0
   last-access-time: #<time #3>
   last-modification-time: #<time #4>
   last-change-time: #<time #5>
   attributes: 128
   creation-time: #<time #6>>
```

#### file-info?

```scheme def
(file-info? obj)
```

This procedure returns `#t` when *obj* is a file-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (file-info? (file-info "/dev/tty"))
#t
> (file-info? 123)
#f
```

#### file-info-type

```scheme def
(file-info-type file-info)
```

Returns the type field of the file-information record
*file-info*.  The type is denoted by a symbol.
The following types are possible:

- `regular`: Regular file
- `directory`: Directory
- `character-special`: Character special device
- `block-special`: Block special device
- `fifo`: FIFO
- `symbolic-link`: Symbolic link
- `socket`: Socket
- `unknown`: File is of an unknown type

For example:

```scheme nocheck
> (file-info-type (file-info "/dev/tty"))
character-special
> (file-info-type (file-info "/dev"))
directory
```

#### file-info-device

```scheme def
(file-info-device file-info)
```

Returns the device field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-device (file-info "/dev/tty"))
19513156
```

#### file-info-inode

```scheme def
(file-info-inode file-info)
```

Returns the inode field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-inode (file-info "/dev/tty"))
20728196
```

#### file-info-mode

```scheme def
(file-info-mode file-info)
```

Returns the mode field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-mode (file-info "/dev/tty"))
438
```

#### file-info-number-of-links

```scheme def
(file-info-number-of-links file-info)
```

Returns the number-of-links field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-number-of-links (file-info "/dev/tty"))
1
```

#### file-info-owner

```scheme def
(file-info-owner file-info)
```

Returns the owner field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-owner (file-info "/dev/tty"))
0
```

#### file-info-group

```scheme def
(file-info-group file-info)
```

Returns the group field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-group (file-info "/dev/tty"))
0
```

#### file-info-size

```scheme def
(file-info-size file-info)
```

Returns the size field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-size (file-info "/dev/tty"))
0
```

#### file-info-last-access-time

```scheme def
(file-info-last-access-time file-info)
```

Returns the last-access-time field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-last-access-time (file-info "/dev/tty"))
#<time #2>
```

#### file-info-last-modification-time

```scheme def
(file-info-last-modification-time file-info)
```

Returns the last-modification-time field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-last-modification-time (file-info "/dev/tty"))
#<time #2>
```

#### file-info-last-change-time

```scheme def
(file-info-last-change-time file-info)
```

Returns the last-change-time field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-last-change-time (file-info "/dev/tty"))
#<time #2>
```

#### file-info-attributes

```scheme def
(file-info-attributes file-info)
```

Returns the attributes field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-attributes (file-info "/dev/tty"))
128
```

#### file-info-creation-time

```scheme def
(file-info-creation-time file-info)
```

Returns the creation-time field of the file-information record
*file-info*.

For example:

```scheme nocheck
> (file-info-creation-time (file-info "/dev/tty"))
#<time #2>
```

#### file-type file-device file-inode …

```scheme def
(file-type path)
(file-device path)
(file-inode path)
(file-mode path)
(file-number-of-links path)
(file-owner path)
(file-group path)
(file-size path)
(file-last-access-time path)
(file-last-modification-time path)
(file-last-change-time path)
(file-attributes path)
(file-creation-time path)
```

These procedures combine a call to the `file-info` procedure and
a call to a file-information record field accessor.  For instance
`(file-type path)` is equivalent to `(file-info-type (file-info path))`.

#### file-last-access-and-modification-times-set!

```scheme def
(file-last-access-and-modification-times-set! path [atime [mtime]])
```

This procedure changes the last-access and last-modification times of
the file whose location is given by the string *path*.  Time is
specified either with a time object indicating an absolute point in
time or a real number indicating the number of seconds relative to the
moment the procedure is called.  When *atime* and *mtime* are
not specified, the last-access and last-modification times are set to
the current time.  When *mtime* is not specified, the last-access
and last-modification times are set to *atime*.  Otherwise the
last-access time is set to *atime* and the last-modification time
is set to *mtime*.

For example:

```scheme nocheck
> (define (t path)
    (list (time->seconds (file-last-access-time path))
          (time->seconds (file-last-modification-time path))))
> (with-output-to-file "nl.txt" newline)
> (t "nl.txt")
(1429547027. 1429547027.)
> (t "nl.txt")
(1429547027. 1429547027.)
> (file-last-access-and-modification-times-set! "nl.txt")
> (t "nl.txt")
(1429547039. 1429547039.)
> (file-last-access-and-modification-times-set! "nl.txt" -60)
> (t "nl.txt")
(1429547006. 1429547006.)
> (file-last-access-and-modification-times-set! "nl.txt" -60 0)
> (t "nl.txt")
(1429547049. 1429547109.)
```

### Group information

#### group-info

```scheme def
(group-info group-name-or-id)
```

This procedure accesses the group database to get information about the
group identified by *group-name-or-id*, which is the group's symbolic
name (string) or the group's GID (exact integer).  A group-information
record is returned that contains the group's symbolic name, the group's
id (GID), and the group's members (list of symbolic user names).

For example:

```scheme nocheck
> (group-info "staff")
#<group-info #2 name: "staff" gid: 20 members: ("root")>
> (group-info 29)
#<group-info #3
   name: "certusers"
   gid: 29
   members: ("root" "jabber" "postfix" "cyrusimap")>
> (group-info 5000)
*** ERROR IN (console)@3.1 -- Resource temporarily unavailable
(group-info 5000)
```

#### group-info?

```scheme def
(group-info? obj)
```

This procedure returns `#t` when *obj* is a group-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (group-info? (group-info "daemon"))
#t
> (group-info? 123)
#f
```

#### group-info-name

```scheme def
(group-info-name group-info)
```

Returns the symbolic name field of the group-information record
*group-info*.

For example:

```scheme nocheck
> (group-info-name (group-info 29))
"certusers"
```

#### group-info-gid

```scheme def
(group-info-gid group-info)
```

Returns the group id field of the group-information record
*group-info*.

For example:

```scheme nocheck
> (group-info-gid (group-info "staff"))
20
```

#### group-info-members

```scheme def
(group-info-members group-info)
```

Returns the members field of the group-information record
*group-info*.

For example:

```scheme nocheck
> (group-info-members (group-info "staff"))
("root")
```

### User information

#### user-name

```scheme def
(user-name)
```

This procedure returns the user's name as a string.

For example:

```scheme nocheck
> (user-name)
"feeley"
```

#### user-info

```scheme def
(user-info user-name-or-id)
```

This procedure accesses the user database to get information about the
user identified by *user-name-or-id*, which is the user's symbolic
name (string) or the user's UID (exact integer).  A user-information
record is returned that contains the user's symbolic name, the user's
id (UID), the user's group id (GID), the path to the user's home
directory, and the user's login shell.

For example:

```scheme nocheck
> (user-info "feeley")
#<user-info #2
   name: "feeley"
   uid: 506
   gid: 506
   home: "/Users/feeley"
   shell: "/bin/bash">
> (user-info 0)
#<user-info #3 name: "root" uid: 0 gid: 0 home: "/var/root" shell: "/bin/sh">
> (user-info 5000)
*** ERROR IN (console)@3.1 -- Resource temporarily unavailable
(user-info 5000)
```

#### user-info?

```scheme def
(user-info? obj)
```

This procedure returns `#t` when *obj* is a user-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (user-info? (user-info "feeley"))
#t
> (user-info? 123)
#f
```

#### user-info-name

```scheme def
(user-info-name user-info)
```

Returns the symbolic name field of the user-information record
*user-info*.

For example:

```scheme nocheck
> (user-info-name (user-info 0))
"root"
```

#### user-info-uid

```scheme def
(user-info-uid user-info)
```

Returns the user id field of the user-information record
*user-info*.

For example:

```scheme nocheck
> (user-info-uid (user-info "feeley"))
506
```

#### user-info-gid

```scheme def
(user-info-gid user-info)
```

Returns the group id field of the user-information record
*user-info*.

For example:

```scheme nocheck
> (user-info-gid (user-info "feeley"))
506
```

#### user-info-home

```scheme def
(user-info-home user-info)
```

Returns the home directory field of the user-information record
*user-info*.

For example:

```scheme nocheck
> (user-info-home (user-info 0))
"/var/root"
```

#### user-info-shell

```scheme def
(user-info-shell user-info)
```

Returns the shell field of the user-information record
*user-info*.

For example:

```scheme nocheck
> (user-info-shell (user-info 0))
"/bin/sh"
```

### Host information

#### host-name

```scheme def
(host-name)
```

This procedure returns the machine's host name as a string.

For example:

```scheme nocheck
> (host-name)
"mega.iro.umontreal.ca"
```

#### host-info

```scheme def
(host-info host-name)
```

This procedure accesses the internet host database to get information
about the machine whose name is denoted by the string *host-name*.
A host-information record is returned that contains the official name
of the machine, a list of aliases (alternative names), and a non-empty
list of IP addresses for this machine.  An exception is raised when
*host-name* does not appear in the database.

For example:

```scheme nocheck
> (host-info "www.google.com")
#<host-info #2
   name: "www.l.google.com"
   aliases: ("www.google.com")
   addresses: (#u8(66 249 85 99) #u8(66 249 85 104))>
> (host-info "unknown.domain")
*** ERROR IN (console)@2.1 -- Unknown host
(host-info "unknown.domain")
```

#### host-info?

```scheme def
(host-info? obj)
```

This procedure returns `#t` when *obj* is a host-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (host-info? (host-info "www.google.com"))
#t
> (host-info? 123)
#f
```

#### host-info-name

```scheme def
(host-info-name host-info)
```

Returns the official name field of the host-information record
*host-info*.

For example:

```scheme nocheck
> (host-info-name (host-info "www.google.com"))
"www.l.google.com"
```

#### host-info-aliases

```scheme def
(host-info-aliases host-info)
```

Returns the aliases field of the host-information record
*host-info*.  This field is a possibly empty list of strings.

For example:

```scheme nocheck
> (host-info-aliases (host-info "www.google.com"))
("www.google.com")
```

#### host-info-addresses

```scheme def
(host-info-addresses host-info)
```

Returns the addresses field of the host-information record
*host-info*.  This field is a non-empty list of u8vectors
denoting IP addresses.

For example:

```scheme nocheck
> (host-info-addresses (host-info "www.google.com"))
(#u8(66 249 85 99) #u8(66 249 85 104))
```

#### address-infos

```scheme def
(address-infos [host: host] [service: service] [family: family] [socket-type: socket-type] [protocol: protocol])
```

This procedure is an interface to the `getaddrinfo` system call.
It accesses the internet host database to get information about the
machine whose name is denoted by the string *host* and service is
denoted by the string *service* and network address family is
*family* (`INET` or `INET6`) and network socket-type is
*socket-type* (`STREAM` or `DGRAM` or `RAW`) and
network protocol is *socket-type* (`TCP` or `UDP`).  A
list of address-information records is returned.

For example:

```scheme nocheck
> (address-infos host: "ftp.at.debian.org")
(#<address-info #2
    family: INET6
    socket-type: DGRAM
    protocol: UDP
    socket-info:
     #<socket-info #3
        family: INET6
        port-number: 0
        address: #u16(8193 2136 2 1 0 0 0 16)>>
 #<address-info #4
    family: INET6
    socket-type: STREAM
    protocol: TCP
    socket-info:
     #<socket-info #5
        family: INET6
        port-number: 0
        address: #u16(8193 2136 2 1 0 0 0 16)>>
 #<address-info #6
    family: INET
    socket-type: DGRAM
    protocol: UDP
    socket-info:
     #<socket-info #7
        family: INET
        port-number: 0
        address: #u8(213 129 232 18)>>
 #<address-info #8
    family: INET
    socket-type: STREAM
    protocol: TCP
    socket-info:
     #<socket-info #9
        family: INET
        port-number: 0
        address: #u8(213 129 232 18)>>)
> (address-infos host: "ftp.at.debian.org"
                 family: 'INET
                 protocol: 'TCP)
(#<address-info #10
    family: INET
    socket-type: STREAM
    protocol: TCP
    socket-info:
     #<socket-info #11
        family: INET
        port-number: 0
        address: #u8(213 129 232 18)>>)
> (address-infos host: "unknown.domain")
*** ERROR IN (console)@5.1 -- nodename nor servname provided, or not known
(address-infos host: "unknown.domain")
```

#### address-info?

```scheme def
(address-info? obj)
```

This procedure returns `#t` when *obj* is an address-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (map address-info?
       (address-infos host: "ftp.at.debian.org"))
(#t #t #t #t)
> (address-info? 123)
#f
```

#### address-info-family

```scheme def
(address-info-family address-info)
```

Returns the family field of the address-information record
*address-info*.

For example:

```scheme nocheck
> (map address-info-family
       (address-infos host: "ftp.at.debian.org"))
(INET6 INET6 INET INET)
```

#### address-info-socket-type

```scheme def
(address-info-socket-type address-info)
```

Returns the socket-type field of the address-information record
*address-info*.

For example:

```scheme nocheck
> (map address-info-socket-type
       (address-infos host: "ftp.at.debian.org"))
(DGRAM STREAM DGRAM STREAM)
```

#### address-info-protocol

```scheme def
(address-info-protocol address-info)
```

Returns the protocol field of the address-information record
*address-info*.

For example:

```scheme nocheck
> (map address-info-protocol
       (address-infos host: "ftp.at.debian.org"))
(UDP TCP UDP TCP)
```

#### address-info-socket-info

```scheme def
(address-info-socket-info address-info)
```

Returns the socket-info field of the address-information record
*address-info*.

For example:

```scheme nocheck
> (map address-info-socket-info
       (address-infos host: "ftp.at.debian.org"))
(#<socket-info #2
    family: INET6
    port-number: 0
    address: #u16(8193 2136 2 1 0 0 0 16)>
 #<socket-info #3
    family: INET6
    port-number: 0
    address: #u16(8193 2136 2 1 0 0 0 16)>
 #<socket-info #4
    family: INET
    port-number: 0
    address: #u8(213 129 232 18)>
 #<socket-info #5
    family: INET
    port-number: 0
    address: #u8(213 129 232 18)>)
```

### Service information

#### service-info

```scheme def
(service-info service-name-or-id)
```

This procedure accesses the service database to get information about
the service identified by *service-name-or-id*, which is the
service's symbolic name (string) or the service's port number (exact
integer).  A service-information record is returned that contains the
service's symbolic name, a list of aliases (alternative names), the
port number (exact integer), and the protocol name (string).  An
exception is raised when *service-name-or-id* does not appear in
the database.

For example:

```scheme nocheck
> (service-info "http")
#<service-info #2
   name: "http"
   aliases: ("www" "www-http")
   port-number: 80
   protocol: "udp">
> (service-info 80)
#<service-info #3
   name: "http"
   aliases: ("www" "www-http")
   port-number: 80
   protocol: "udp">
```

#### service-info?

```scheme def
(service-info? obj)
```

This procedure returns `#t` when *obj* is a service-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (service-info? (service-info "http"))
#t
> (service-info? 123)
#f
```

#### service-info-name

```scheme def
(service-info-name service-info)
```

Returns the symbolic name field of the service-information record
*service-info*.

For example:

```scheme nocheck
> (service-info-name (service-info 80))
"http"
```

#### service-info-aliases

```scheme def
(service-info-aliases service-info)
```

Returns the aliases field of the service-information record
*service-info*.  This field is a possibly empty list of strings.

For example:

```scheme nocheck
> (service-info-aliases (service-info "http"))
("www" "www-http")
```

#### service-info-port-number

```scheme def
(service-info-port-number service-info)
```

Returns the service port number field of the service-information
record *service-info*.

For example:

```scheme nocheck
> (service-info-port-number (service-info "http"))
80
```

#### service-info-protocol

```scheme def
(service-info-protocol service-info)
```

Returns the service protocol name field of the service-information
record *service-info*.

For example:

```scheme nocheck
> (service-info-protocol (service-info "http"))
"udp"
```

### Protocol information

#### protocol-info

```scheme def
(protocol-info protocol-name-or-id)
```

This procedure accesses the protocol database to get information about
the protocol identified by *protocol-name-or-id*, which is the
protocol's symbolic name (string) or the protocol's number (exact
integer).  A protocol-information record is returned that contains the
protocol's symbolic name, a list of aliases (alternative names), and
the protocol number (32 bit unsigned exact integer).  An exception is
raised when *protocol-name-or-id* does not appear in the database.

For example:

```scheme nocheck
> (protocol-info "tcp")
#<protocol-info #2 name: "tcp" aliases: ("TCP") number: 6>
> (protocol-info 6)
#<protocol-info #2 name: "tcp" aliases: ("TCP") number: 6>
```

#### protocol-info?

```scheme def
(protocol-info? obj)
```

This procedure returns `#t` when *obj* is a protocol-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (protocol-info? (protocol-info "tcp"))
#t
> (protocol-info? 123)
#f
```

#### protocol-info-name

```scheme def
(protocol-info-name protocol-info)
```

Returns the symbolic name field of the protocol-information record
*protocol-info*.

For example:

```scheme nocheck
> (protocol-info-name (protocol-info 6))
"tcp"
```

#### protocol-info-aliases

```scheme def
(protocol-info-aliases protocol-info)
```

Returns the aliases field of the protocol-information record
*protocol-info*.  This field is a possibly empty list of strings.

For example:

```scheme nocheck
> (protocol-info-aliases (protocol-info "tcp"))
("TCP")
```

#### protocol-info-number

```scheme def
(protocol-info-number protocol-info)
```

Returns the protocol number field of the protocol-information record
*protocol-info*.

For example:

```scheme nocheck
> (protocol-info-number (protocol-info "tcp"))
6
```

### Network information

#### network-info

```scheme def
(network-info network-name-or-id)
```

This procedure accesses the network database to get information about
the network identified by *network-name-or-id*, which is the
network's symbolic name (string) or the network's number (exact
integer).  A network-information record is returned that contains the
network's symbolic name, a list of aliases (alternative names), and
the network number (32 bit unsigned exact integer).  An exception is
raised when *network-name-or-id* does not appear in the database.

For example:

```scheme nocheck
> (network-info "loopback")
#<network-info #2
   name: "loopback"
   aliases: ("loopback-net")
   number: 127>
> (network-info 127)
#<network-info #3
   name: "loopback"
   aliases: ("loopback-net")
   number: 127>
```

#### network-info?

```scheme def
(network-info? obj)
```

This procedure returns `#t` when *obj* is a network-information
record and `#f` otherwise.

For example:

```scheme nocheck
> (network-info? (network-info "loopback"))
#t
> (network-info? 123)
#f
```

#### network-info-name

```scheme def
(network-info-name network-info)
```

Returns the symbolic name field of the network-information record
*network-info*.

For example:

```scheme nocheck
> (network-info-name (network-info 127))
"loopback"
```

#### network-info-aliases

```scheme def
(network-info-aliases network-info)
```

Returns the aliases field of the network-information record
*network-info*.  This field is a possibly empty list of strings.

For example:

```scheme nocheck
> (network-info-aliases (network-info "loopback"))
("loopback-net")
```

#### network-info-number

```scheme def
(network-info-number network-info)
```

Returns the network number field of the network-information record
*network-info*.

For example:

```scheme nocheck
> (network-info-number (network-info "loopback"))
127
```

## The command line and the environment

### command-name command-args

```scheme def
(command-name)
(command-args)
```

The first element of `(command-line)`, which is the program, and the list of the others.

### script-file script-directory

```scheme def
(script-file)
(script-directory)
```

The path of the script that is running and of its directory, or `#f` if there isn't one. This is about the scripts of the
host.

### get-environment-variable get-environment-variables

```scheme def
(get-environment-variable name)
(get-environment-variables)
```

The first returns the value of an environment variable, or `#f` if there is none. The second returns all of them, as a list
of pairs of the name and the value.

```scheme
> (get-environment-variable "NO_SUCH_VARIABLE")
#f
```

### emergency-exit

```scheme def
(emergency-exit [status])
```

Ends the process at once, without what `exit` does first: it doesn't run the *after* procedures of `dynamic-wind`, and
buffered output may be lost.

## Time

### current-second current-jiffy jiffies-per-second

```scheme def
(current-second)
(current-jiffy)
(jiffies-per-second)
```

`current-second` returns the number of seconds since the beginning of 1970, as an inexact number. `current-jiffy` returns
an exact integer that counts jiffies, to measure how long something takes; `jiffies-per-second` is how many of them there
are in a second.

```scheme
> (jiffies-per-second)
1000000
```

### timeout->time

```scheme def
(timeout->time timeout)
```

Returns the time object for a timeout, which is a number of seconds from now or a time object.

```scheme
> (time? (timeout->time 10))
#t
```

## The system

### system-version system-version-string

```scheme def
(system-version)
(system-version-string)
```

The version of Gambit, as an integer and as a string. For the version of Gerbil, see
[System Information](../gerbil/runtime/system-information.md).

### system-type system-type-string

```scheme def
(system-type)
(system-type-string)
```

What Gambit was built for: a list of the CPU, the vendor and the operating system, as symbols, and the same as a string.

### configure-command-string system-stamp

```scheme def
(configure-command-string)
(system-stamp)
```

The command that configured the build of Gambit, and a number that identifies that build by its date and time.

---

This page is made from the manual of [Gambit](https://gambitscheme.org), adapted for Gerbil with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
