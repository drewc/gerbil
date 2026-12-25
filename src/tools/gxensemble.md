# gxensemble — Ensemble manager

Use `gerbil ensemble` (or `gxensemble`) to operate an ensemble from a
workstation. It manages operator profiles, talks to the local approval agent,
opens Clients, and provisions and deploys Servers. For a first deployment,
follow the [Ensemble Tutorial]. For the relationships between actors, Hosts,
services and identities, see [Gerbil Ensembles].

## Invocation and help

```text
gerbil ensemble [profile options] COMMAND [subcommand] [options] [arguments]
```

Use `gerbil ensemble -h` for the command groups, `gerbil ensemble server -h`
for the Server operations, and `gerbil ensemble cap grant -h` for a leaf.
Place profile options before the command. Put leaf options before positional
arguments. Use `--` when a positional argument needs a leading dash.

| Global option | Effect |
| --- | --- |
| `-g`, `--global-env` | Skip automatic selection of the current package’s `.gerbil` environment. |
| `-G DIR`, `--gerbil-path DIR` | Use DIR as `GERBIL_PATH` and search DIR/lib for compiled modules. |
| `-p NAME`, `--profile NAME` | Select the operator profile. The default is `default`. |
| `--config-dir DIR` | Look for named profiles beneath this directory. The default base is `$XDG_CONFIG_HOME/gerbil/ensemble` or `~/.config/gerbil/ensemble`. |
| `--profile-dir DIR` | Open the selected profile at this exact directory. Its configured name must match. |
| `--agent-socket PATH` | Connect to this profile agent’s Unix socket. Its directory must be private. The normal location is `$XDG_RUNTIME_DIR/gerbil/ensemble/NAME.sock`, with `agent.sock` in the profile home as the fallback. |

Run the tool from the directory containing `gerbil.pkg` to use the same
`.gerbil/lib` as `gerbil build`. An explicitly set `GERBIL_PATH` takes
precedence over package detection. Profile selection is independent of the package environment.

## Where state lives

| Contents | Default location |
| --- | --- |
| Project modules and build artifacts | The selected `(gerbil-path)`, often the project's `.gerbil` directory. |
| Server home on the deployment machine | On Linux, `~/.local/share/gerbil/ensemble/servers/NAME` by default. |
| Standalone client created with `create-client!` | On Linux, `~/.local/share/gerbil/ensemble/clients/NAME` by default. |
| Operator profile, master keys, address book, capability DB and saved deployment locations | `$XDG_CONFIG_HOME/gerbil/ensemble/PROFILE`, normally `~/.config/gerbil/ensemble/PROFILE`. |
| Named CLI console, including its keys and grants | `console/NAME` inside the operator profile. An ephemeral console has no persistent home. |
| Agent socket | `$XDG_RUNTIME_DIR/gerbil/ensemble/PROFILE.sock` or `agent.sock` inside the profile. |

An absolute `XDG_DATA_HOME` replaces `~/.local/share` in the server and
standalone client paths on any platform. When the variable is unset, empty
or relative, Linux uses the defaults above and other platforms use
`(gerbil-path)/ensemble/NAME`. With SSH, the target determines the default.
An explicit `--home DIR` takes precedence. The programmatic `root:`
override uses `ROOT/ensemble/NAME`.

A server home holds the server identity in `keys/`, grants in `cap/db`,
contacts in `addr/db`, releases in `deploy/`, and service directories and
data in `svc/` and `share/`. Back up the home and any external storage
used by its applications. Changing the environment selects a default for
new homes. Existing homes stay where they are, and `server list` shows
the locations saved in the profile. Check those paths before removing a
project's `.gerbil`. [Server home layout](../std/ensemble/server/config.md)

To copy an operator's inventory and named consoles, back up the entire
profile and its externally attached keystores. Use the cookbook to restore
the profile on a new workstation, rebuild missing entries from running
servers, or give a colleague selected server credentials.
[Move to a new workstation](../std/ensemble/cookbook.md#move-to-a-new-workstation) ·
[Share server unlocks](../std/ensemble/cookbook.md#share-server-unlocks-with-a-fellow-administrator)

### Identity and agent

```sh
gerbil ensemble identity new work
gerbil ensemble -p work identity show
gerbil ensemble -p work agent --color auto
```

`identity new [NAME]` creates an encrypted operator keystore and prints its
public DID. `identity show` prints the DID of an existing profile. Keep the
agent in one terminal and run Clients in another. Unlocking the profile
gives the agent access to its signing key. When a Client asks for authority,
the agent displays the recipient, subject, capabilities and expiry for
approval. Each profile can run its own agent.

In a terminal the idle title is `ensemble agent | work`. While waiting for
an approval or passphrase it becomes `🔑 ensemble agent | work`. The title
returns to idle after each answer. On normal exit the agent restores the
previous window title on terminals supporting the xterm title stack. Use
`--no-title` to keep the terminal’s own title throughout. Title changes are disabled for redirected diagnostics and `TERM=dumb`.

`agent --color auto|always|never` controls its terminal palette.
At a passphrase prompt, `regex PATTERN` remembers an [rx pattern](../std/text/rx.md#syntax)
for this agent session. The pattern must match the entire server name.
`--auto-confirm-passphrases` approves passphrase operations for this session.
Capability requests still prompt. At a grant prompt we can approve the
requested path, decline it, or enter a broader parent path. We can shorten
the expiry using a duration, Unix time, or UTC date. [Agent prompts and credentials]

### Contacts

```sh
gerbil ensemble -p work addr set --alias site "$SITE_DID" dns:spark.lan:8443
gerbil ensemble -p work addr lookup site
```

`addr set [--alias NAME ...] DID ADDRESS [ADDRESS ...]` replaces that
static contact’s addresses and aliases. Supply every address and alias to
retain. `addr lookup ALIAS` prints each matching DID followed by its
addresses. When provisioning a Server, `server create` saves its announced
contact automatically. Resolution tells a Client where to dial. The peer
must still authenticate as the expected DID. [Address formats](../std/ensemble/address.md)

### Local names for DIDs

Use `alias set NAME DID` to save a public DID in the selected profile. This
also works for people who have no listening address. `alias lookup NAME`
prints the DID, `alias list` lists the mappings, and `alias remove NAME`
forgets a name. The agent shows saved names alongside the DID when it asks
for approval. Setting the same name again replaces its mapping. Grants
already signed retain the original DID.

## Granting, providing and requiring capabilities

Suppose we operate `site` and want Fare’s console to inspect it for four
hours. Fare gives us his profile DID. In our profile and then in Fare’s:

```sh
gerbil ensemble -p work alias set fare "$FARE_DID"
gerbil ensemble -p work cap grant --for site --duration 4h fare \
  /network/connect/v0 /ensemble/actor/v0 /sys/inspect/v0 > site-inspect.tokens

gerbil ensemble -p fare cap provide site-inspect.tokens
gerbil ensemble -p fare client inspect site services
```

Fare also needs a contact for `site`. When his console needs a proof,
his agent can delegate to that console using the imported grants.
The Server’s existing trust in our operator DID suffices.
[Delegating to another operator and their devices](../std/ensemble/ucan.md)

| Command | Operation |
| --- | --- |
| `cap grant --for SUBJECT [--duration TIME] RECIPIENT PROTOCOL [PROTOCOL ...]` | Approve and sign delegations for a recipient DID or a local identity name. The subject accepts a DID, a local identity name, or a Server address-book alias. A name that resolves to different subject DIDs is rejected. Use `--for '*'` explicitly for authority across trusting Servers. The default duration is one hour. |
| `cap provide [FILE]` | Import **output** anchors. These must be valid delegations addressed to this profile or a wildcard audience. They supply proofs for outgoing operations and further delegation. |
| `cap require [FILE]` | Import **input** anchors. The agent displays the trust being added and asks for confirmation. These constrain which incoming proofs the profile accepts. |

Grant output contains one base64 token per line. One protocol can yield
multiple lines when the agent issues a direct delegation and also has
applicable parent proofs. `--duration` sets the maximum lifetime. For
example, a one-hour request can yield a delegation through Fare that
expires in 20 minutes if that is how long his grant has left. The agent
returns the longest-lived grants first and saves the signed grants it issues.
Both import commands accept a file or standard input, including concatenated
grant files. They check the batch before installation. Reimporting the same
token is idempotent. To administer a *Server’s* database remotely, use its
[Cap service](../std/ensemble/svc/sys/cap.md).

## Keystores

The profile’s master keystore protects its operator key and credentials
for opening attached stores. A secondary store can hold credentials for
`server/prod`, for example. The most specific attached prefix handles both
reads and writes. Console and Server creation generate their credentials.
[Storage layout and sharing](../std/ensemble/agent.md#profile-keystores)

| Command | Operation |
| --- | --- |
| `keystore list` | List attached prefixes and store locations. |
| `keystore new PREFIX` | Create an encrypted secondary store and attach it at that namespace. |
| `keystore export PREFIX PATH` | Export matching passphrases to a new encrypted keystore directory. The agent prompts for its passphrase. |
| `keystore attach PREFIX PATH` | Attach an existing encrypted store and retain its unlock credential in the profile’s master keystore. |

## Interactive console, scripts and single requests

```sh
gerbil -:te ensemble -p work console
gerbil ensemble -p work console --new inventory
gerbil ensemble -p work console -c inventory inventory.ss
gerbil ensemble -p work client -c inventory --cached-only inspect site services
```

`console [SCRIPT]` opens the profile’s persistent `default` console and evaluates Gerbil in its
dynamic scope. The prompt binds `operator-did` and `session-did`. Forms
at this prompt run on the workstation. A script gets the same bindings and
operations and can print results with `displayln`. EOF or `,q` closes the
prompt. Script evaluation propagates errors to the caller.

For interactive use, place the Gambit runtime option `-:te` directly after
`gerbil`. It enables line editing at both the ensemble prompt and the REPL
opened with `(repl "dev")`. Left and Right edit the current input, Up and
Down navigate its history, and Ctrl-A and Ctrl-E move to either end of the
line. Scripts can use the ordinary invocation shown above. An attached
shell supplies its own editor, for example Bash in `(shell "dev" "/bin/bash")`.

`console --new NAME` provisions a named console and prints its DID.
Both `console` and `client` create `default` on first use. The agent confirms
creation in its terminal, generates the passphrase and stores it encrypted.
An agent started with `--auto-confirm-passphrases` approves creation
automatically. The command reports a newly created console on stderr.
Use `-c NAME` or `--console NAME` on `console` or `client` to reopen it with the same
identity and saved grants. Both verify the selected profile agent. With
`--cached-only`, that agent can unlock a named console while further
authorization requests are disabled. Pass `--ephemeral` to either command
for a fresh identity and in-memory capabilities on each run.

In the console, `inspect`, `lookup`, `repl`, and `shell` accept imported
server declarations as well as strings. For example, after
`(import (only-in "dev" dev))` in the tutorial directory, `(shell dev)` looks up the
declaration’s primary alias using the active Client.

| Console form | Result |
| --- | --- |
| `(inspect "site" 'services)` | Query a Server. Targets accept a DID or a unique alias. |
| `(lookup "garden")` | List the matching server DIDs and addresses using the console’s resolver. |
| `(lookup "site" "dev")` | Ask the named registry for a list of DID/address-list pairs for the alias. |
| `(with-grant-duration "15m" (inspect "dev" 'streams))` | Request fifteen-minute authority when new grants are needed during the call. |
| `(shell "dev" "/bin/bash")` | Attach a local terminal to a remote Exec process. Omitting the program starts `/bin/sh`. Type `,?` at the beginning of a line for shell-client escapes. |
| `(repl "dev")` | Enter a remote Gerbil evaluation session. The Client expands forms, and the Server evaluates them. Use `,?` for commands and `,q` to return to the ensemble console. |

Inside the remote REPL we can inspect threads, stacks and memory, import or
reload modules, read or search logs, follow a named log stream, and adjust
log levels. These operations use the relevant service grants. The shell
passes terminal input to the remote process. Its comma commands apply at
the start of a line, and `,,` sends a literal leading comma.
[Remote REPL commands](../std/ensemble/client/repl.md#repl-command) ·
[Shell and reattachment](../std/ensemble/client/shell.md)

`client [--console NAME | --ephemeral] [--cached-only] inspect SERVER [QUERY]` performs a
single request and pretty-prints its result. The default query is `info`.
Other queries are `services`, `actors`, `connections`, `streams`, `platform`,
`system`, and `configure-command`. For several requests under the same
identity and connection, use a console script. Applications can also use
the [Client API](../std/ensemble/client.md) directly.

The same client options apply to these commands. A direct REPL expands
locally. An interactive shell uses a PTY. On shell exit the command returns
the remote exit code, or 128 plus the signal number.

```sh
gerbil ensemble client lookup garden
gerbil ensemble client lookup --registry site garden
gerbil -:te ensemble client repl dev
gerbil ensemble client shell dev /bin/bash
gerbil ensemble client shell --script check.sh --script report.sh dev
gerbil ensemble client shell -i --script check.sh dev /bin/bash
gerbil ensemble client shell -T dev < check.sh > results.txt 2> errors.txt
printf 'hello\n' | gerbil ensemble client shell -T dev tr a-z A-Z
gerbil ensemble client logs --sink /net/httpd list dev
gerbil ensemble client logs --sink /net/httpd get dev request.log
gerbil ensemble client logs --sink /net/httpd tail -f -n 10 dev request.log
gerbil ensemble client logs --sink /net/httpd search dev '/greeting'
```

`--script FILE` reads a local file and streams it to the remote shell's
standard input. Each file runs in a fresh shell, in command-line order.
Standard output and error go to their respective local streams. Batch mode
works without a terminal and returns the first failing script's exit status.
After all scripts succeed, `-i` or `--interactive` opens a fresh terminal
shell. Shell variables and working-directory changes are local to each
process. The optional program selects the interpreter for both modes and
defaults to `/bin/sh`. Use `-T` or `--no-tty` to connect local stdin,
stdout and stderr to the remote process. Place client options before the
server name and remote arguments after the program. With scripts,
`-i -T` continues with local stdin once the batch succeeds.

`lookup` prints every matching DID followed by its canonical addresses.
`repl --ignore-version SERVER` allows an expert to open a session across a
Gerbil version mismatch. Logger operations work with Logger and transport
authority alone. The default sink is the system rotate sink. `get` writes
decoded bytes to stdout, and `search` reads successive result pages and
prints each match as `filename:line:text`.

Use `-T` or `--no-tty` on `console` or `client repl` to read forms from
stdin. Results go to stdout without a banner or prompt. EOF ends the session.
An error ends the batch with a nonzero status and a diagnostic on stderr.
The regular console script invocation keeps explicit control of what it prints.
With `console -T FILE`, each non-void result is also printed.

```sh
printf '%s\n' '(inspect "dev" (quote services))' | gerbil ensemble console -T
printf '%s\n' '(+ 20 22)' | gerbil ensemble client repl -T dev
```

## System actor commands

Use `gerbil ensemble client GROUP --help` to list the operations and
`gerbil ensemble client GROUP OP --help` for arguments. The client uses
the selected console's identity and requests the authority for the addressed
service. Each operation takes a server alias or DID. Local profile commands
such as `cap provide` and `addr set` still operate on the selected profile.

| Service | Client commands |
| --- | --- |
| [Inspect](../std/ensemble/svc/sys/inspect.md) | `inspect SERVER` accepts `info`, `platform`, `system`, `configure-command`, `actors`, `services`, `connections`, `streams`, `status SERVICE` and `supervision [PATH ...]`. |
| [REPL](../std/ensemble/svc/sys/repl.md) | `repl SERVER` opens a session. Comma commands cover debugging, IO, scripts and local module expansion. `,(result-mode object)` requests serialized return values, and `,(result-mode print)` restores server-side printing. |
| [Logger](../std/ensemble/svc/sys/logger.md) | `logs` supports `list`, `get`, `tail`, `search`, `stream`, `status`, `level`, `set-level`, `sources`, `set-source-level`, `sinks`, `set-sink-level`, `attach-sink` and `remove-sink`. |
| [Loader](../std/ensemble/svc/sys/loader.md) | `loader` supports `upload`, `uploads`, `delete`, `load`, `reload` and `modules`. Upload stages one compiled artifact. The REPL also supports dependency-aware import and reload. |
| [FS](../std/ensemble/svc/sys/fs.md) | `fs [--root NAME]` supports `status`, `roots`, `stat`, `list`, `get`, `put`, `touch`, `mkdir` and `delete [--recursive]`. Paths are relative to the named root, which defaults to `share`. Both `get` and `put` accept `--encoding none` (default) or `--encoding zlib` to compress the transfer. |
| [Resolver](../std/ensemble/svc/sys/resolver.md) | `resolver` supports `addresses`, `hosts`, `add-host`, `upstreams`, `add-upstream` and `remove-upstream`. An upstream needs a static route. |
| [Cap](../std/ensemble/svc/sys/cap.md) | `cap` under `client` supports `principals`, `roots`, root add/remove, input/output anchor listing and add/remove, `tokens`, `verify`, `grant` and `delegate`. Token files and output use one base64 token per line. |
| [Control](../std/ensemble/svc/sys/control.md) | `control` supports `status`, `start-service`, `stop-service`, `shutdown` and `restart`. Start accepts an optional uploaded factory descriptor and `--persist`. A process action acknowledges acceptance. Native restart needs an available credential supplier or mounted credential. Deployment-level `server start` can boot a stopped process. |
| [Exec](../std/ensemble/svc/sys/exec.md) | `exec` supports `status`, `execute`, `list`, `info`, `attach`, `wait`, `signal`, `stop`, `execute-group`, `groups`, `group`, `members`, `member`, `restart-group`, `stop-group` and `remove-group`. |
| [Host publisher](../std/ensemble/host/publisher/interface.md) | `publisher registries SERVER` lists the current destinations. `set-registries SERVER [DID[/actor] ...]` replaces the entire list. Omitting destinations clears it. Use `set-addresses` to configure bootstrap routes first. `show`, `announce` and `addresses` inspect or update the live publication. |

```sh
gerbil ensemble client inspect dev status /sys/exec/v0
gerbil ensemble client fs put --encoding zlib dev index.html ./www/index.html
gerbil ensemble client fs get --encoding zlib dev index.html > downloaded.html
gerbil ensemble client logs stream --source /ensemble/svc/sys/loader:DEBUG dev build INFO
gerbil ensemble client exec list dev
gerbil ensemble client exec attach dev "$EXECUTION_ID"
```

Exec chooses terminal or piped IO from the execution. `attach` accepts
absolute `--stdout-offset` and `--stderr-offset` positions for retained
output. Both `attach` and `wait` return the remote exit status to the
local shell. For module, subserver or container execution, give `execute`
a format-written `ExecParams` file. `execute-group` accepts an
`ExecutionSpec`, `control start-service --module` a `ServiceModule`,
and `logs attach-sink` a `LoggerSinkConfig`. These are data files
read by the format reader.

## Native Server commands

```sh
gerbil ensemble -p work server create --ssh spark.lan --home ensemble/site site.ss
gerbil ensemble -p work server create --publish-to site dev.ss
gerbil ensemble -p work server publish --ssh spark.lan --home ensemble/site site.ss
```

Use `create` for the first deployment. It builds and deploys, waits for
readiness, requests outgoing grants for the new Server, and saves the
Server’s DID, aliases, and announced addresses in the profile. Repeat
`-a NAME` or `--alias NAME` to add aliases alongside those in the declaration.
Several servers can share any alias. For example, `addr lookup web` lists
all matching contacts in the profile.

`--publish-to ALIAS` provisions each matching registry and requests
publication authority. Repeat the option for additional destinations.
Provisioning resolves aliases in the profile and saves one target per DID.
The default grant duration for creation is eight
hours. For subsequent changes, `publish` bundles once, displays the plan
and deploys that bundle. [Declaration and release lifecycle]

| Command and positional arguments | Effect |
| --- | --- |
| `server create DEFINITION` | Provision, deploy, enroll, and save the contact. Options include `--project`, `--home`, `--ssh`, `--credential`, `--publish-to` and `--duration`. |
| `server contact [--save] HOME` | Read a running Server’s DID and announcements. `--save` updates the profile; `--ssh` selects a remote home. |
| `server list` | List saved deployments offline. Each row has a `name:`, a `target:` (`local` or `(ssh "destination")`), and a `home:`. Older entries show `home: unrecorded` until we save the home with `server contact --save`. |
| `server status --server NAME` | Read the deployment home locally or over its saved SSH route. Reports identity, home, running state, active release and pending activation, including while stopped. |
| `server start --server NAME` | Start the stopped native server from its active release and wait for readiness. Uses the saved credential or an explicit `--secret-file` or `--passphrase-stdin`. An explicit home can be supplied instead. |
| `server enroll HOME DID [PROTOCOL ...]` | Obtain and install outgoing connection and actor-transport grants for the verified Server DID, plus any listed protocols. Default duration is one hour. Supports `--ssh` and `--duration`. |
| `server bundle DEFINITION DESTINATION` | Write a complete release into a new directory. `--project` selects the package root. With `--ssh`, build the committed project on the target. |
| `server plan SOURCE` | Compare a declaration or built release with the selected home. An empty plan prints nothing. Supports `--ssh`, `--home`, and `--operator`. |
| `server deploy SOURCE` | Apply the release and wait for readiness. Accepts a declaration or built release. Credential, home, SSH, operator and registry options are available. |
| `server publish DEFINITION` | Bundle, plan and deploy the same revision. Accepts project, home, SSH, operator and credential options. |
| `server restart HOME` | Restart the active release through Control. `--host-credential` requires the running Server’s mounted credential. |
| `server revert HOME` | Restore the previous successful deployment. A stopped Server stays stopped. |
| `server stop HOME` | Request orderly shutdown using the deployment endpoint in the Server home. Supports `--ssh`. |
| `server purge --server NAME` | Preview permanent deletion. Add `--force` to erase the verified, stopped Server home, including its service data. For an explicit local or SSH home, use `server purge [--ssh HOST] --did DID HOME`. [Decommissioning](../std/ensemble/server/deployment.md#permanently-decommission-a-native-server) |
| `server serve SOURCE` | Deploy locally and stay attached to the process, suitable for an external supervisor. |
| `server sync DEFINITION` | Synchronize declared external content with rsync. Uses the destination recorded by `server create` or `server contact --save` in the selected profile, defaulting to local if none was saved. `--ssh` overrides it for this run. `--dry-run` previews changes and `--delete` removes destination-only entries. Supports `--project`. |

The [server home default](#where-state-lives) applies on the target. With SSH,
a relative target path is relative to the remote login directory. SSH
destinations accept `host`, `user@host:2222` and `user@[IPv6]:2222`.
Remote composition uses the target’s Gerbil installation and committed
sources even if its architecture matches the workstation. A local native
bundle must match the target platform.

The profile remembers a deployment's primary Server name, SSH destination
and home. `server create` and `server contact --save` select the location.
A successful agent-backed deploy also records it if the name has no saved
home. Local paths are expanded on the workstation. Relative SSH paths
remain relative to the remote login directory.

When publishing a local declaration without destination or secret overrides,
`server publish site.ss` looks up the declared Server name. Use
`--server site` to require a saved destination, including when the bundle
exists only on Spark. It works with publish, bundle, plan, deploy, contact,
restart, revert and stop. To operate on a different home for one command,
supply the path and SSH destination explicitly. For an older profile that
saved only the host, record the home once while the Server is reachable:

```sh
gerbil ensemble -p work server contact --save --ssh spark.lan ensemble/site
gerbil ensemble -p work server plan --server site garden-upgrade
gerbil ensemble -p work server restart --server site
```

For a runtime upgrade, build and plan the target-native release before
stopping the old process. [Ensemble Cookbook](../std/ensemble/cookbook.md#upgrade-a-native-server-to-a-new-gerbil-runtime)

Use `--credential [group/]name` to select the credential from the profile
agent. After a successful deployment or restart, the profile remembers the
credential name for that Server, SSH destination and absolute home. A later
publish, deploy, restart or revert can omit the option. A successful explicit
selection replaces the saved name. The agent still supplies the passphrase.
Commands accepting explicit secrets can read exact bytes from
`--secret-file PATH` or `--passphrase-stdin`. An added newline changes the
passphrase. `deploy`, `restart` and `revert` also expose
`--describe-credential` for their credential exchange. `--signed-stdin`
on `enroll` and `--registry-route` on `deploy` are used by the provisioning
commands for their remote handoff. The enrolment handoff has its own format.
Use the line-oriented `cap` commands for exchanging operator delegations.

## Containers and unattended boot

| Command | Effect |
| --- | --- |
| `server image [--project DIR] [--base IMAGE] [--ssh HOST] DEFINITION TAG` | Compose the installed Gerbil base image with the project and its target-native gxpkg dependencies. The tag is local to the builder. |
| `server run-image [--systemd-scope] [--operator DID] -- INSTANCE TAG [PODMAN-OPTION ...]` | Run the local image in the foreground with its named home volume and secret. Pass port publications and content mounts as Podman options. The runner uses `--pull=never`. |
| `server seal [--ssh HOST] NAME DESTINATION` | Ask `systemd-creds` on the deployment host to encrypt the Server passphrase for its unit. Accepts a profile credential or explicit secret. |
| `server boot --secret-file PATH HOME` | Boot the active native release in the foreground using the mounted service credential. The runner can reread it across process replacement. |

Use the installation image supplied by the distribution or build it with
the optional container target. An image contains application code. The
named volume holds the running Server’s identity and state. For unattended
native boot, the system manager decrypts the sealed credential for the
unit. The workstation agent can be offline. Unit installation, credential
identifiers, and exact Podman invocation examples are in the deployment guide.
[Container composition](../std/ensemble/server/deployment.md#compose-a-target-native-image) ·
[Native systemd boot](../std/ensemble/server/deployment.md#unattended-native-boot-and-restart-with-systemd)

[Ensemble Tutorial]: ../tutorial/ensemble/README.md
[Gerbil Ensembles]: ../std/ensemble.md
[Agent prompts and credentials]: ../std/ensemble/agent.md
[Declaration and release lifecycle]: ../std/ensemble/server/deployment.md
