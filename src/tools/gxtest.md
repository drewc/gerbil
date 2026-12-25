# gxtest — Test runner

```text
gerbil test [options] [file-or-directory ...]
gxtest [options] [file-or-directory ...]
```

With no paths the runner looks for tests in the current directory.
Append `/...` to a directory to recurse into subdirectories. The
[Getting started](../guide/getting-started.md) project illustrates
both ways to select its library tests.

```sh
gerbil test hello/lib-test.ss
gerbil test --parallel 4 hello/...
```

| Option | Effect |
| --- | --- |
| `-r`, `--run regex` | Match the [rx pattern](../std/text/rx.md#syntax) against exported suite binding names, such as `scan-test`. |
| `-D features` | Define comma-separated features for conditional expansion, for instance to enable tests that require a database. |
| `--isolate` | Run each test module in a fresh process. |
| `--parallel n` | Run up to `n` module processes concurrently. Implies `--isolate`. |
| `--cgroup dir` | Run isolated modules in a delegated Linux cgroup v2 directory. |
| `-v`, `--verbosity n` | Set reporting verbosity (default 3). |
| `-g`, `--global-env` | Use the global package environment. |

Isolation separates process state. Tests that share a database, port
or filesystem path still need to coordinate access when run in parallel.
See [Testing](../dev/test.md) for writing suites.
