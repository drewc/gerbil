;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/cli/getopt
        :std/error
        (only-in :std/net/address/parser parse-ip6-address)
        :std/text/rx
        ../env)
(export call-with-ensemble-options
        (struct-out SSHTarget)
        parse-ssh-target
        ssh-target->string
        profile-option
        config-dir-option
        profile-dir-option
        agent-socket-option
        server-command
        identity-command
        keystore-command
        alias-command
        cap-command
        agent-command
        console-command
        client-command
        addr-command)

(def profile-option
  (option 'profile "-p" "--profile" help: "Operator profile (default: default)"))

(def config-dir-option
  (option 'config-dir "--config-dir" help: "Directory containing operator profiles"))

(def profile-dir-option
  (option 'profile-dir "--profile-dir" help: "Use DIR as the home of the selected profile"))

(def agent-socket-option
  (option 'agent-socket "--agent-socket" help: "Unix socket in a private directory"))

(defstruct SSHTarget
  ((host    :  :string)
   (remote  :  :string)
   (port    :? :string))
  final: #t)

;; A bare IPv6 literal has no port. Brackets delimit IPv6 when a port follows.
(def ssh-name-rx (compile-rx "^[a-zA-Z0-9_][a-zA-Z0-9_.-]*$"))
(def ssh-port-rx (compile-rx "^[0-9]{1,5}$"))

(def (parse-ssh-target (value : :string))
  => SSHTarget
  (def (invalid)
    (raise-bad-argument parse-ssh-target "[user@]host[:port] or [user@][IPv6][:port]" value))
  (let* ((at (string-index value #\@))
         (login (if at (substring value 0 (fx1+ at)) ""))
         (address (if at (substring value (fx1+ at) (string-length value)) value))
         (end (string-length address))
         (colon (string-index address #\:))
         (bracket? (string-prefix? "[" address)))
    (when (and at (not (rx-match? ssh-name-rx (substring value 0 at))))
      (invalid))
    (let-values (((host port)
                  (cond
                   (bracket?
                    (let* ((close (or (string-index address #\]) (invalid)))
                           (tail (fx1+ close)))
                      (values (substring address 1 close)
                              (and (fx< tail end)
                                   (if (char=? (string-ref address tail) #\:)
                                     (substring address (fx1+ tail) end)
                                     (invalid))))))
                   ((and colon (= colon (string-rindex address #\:)))
                    (values (substring address 0 colon) (substring address (fx1+ colon) end)))
                   (else (values address #f)))))
      (when (and port (not (and (rx-match? ssh-port-rx port) (<= 1 (string->number port) 65535))))
        (invalid))
      (let (ipv6? (or bracket? (string-index host #\:)))
        (if ipv6?
          (let (zone (string-index host #\%))
            (when (and zone (not (rx-match? ssh-name-rx (substring host (fx1+ zone) (string-length host)))))
              (invalid))
            (parse-ip6-address (if zone (substring host 0 zone) host)))
          (unless (rx-match? ssh-name-rx host) (invalid)))
        (SSHTarget (string-append login host)
                   (if ipv6? (string-append login "[" host "]") (string-append login host))
                   port)))))

(def (ssh-target->string (target : SSHTarget))
  => :string
  (if target.port (string-append target.remote ":" target.port) target.remote))

(def alias-option
  (multioption 'aliases "-a" "--alias" help: "Server alias (repeatable)"))

(def server-command
  (let ((source (argument 'definition help: "Server declaration or compiled release directory"))
        (ssh (option 'ssh "--ssh" value: parse-ssh-target
                     help: "SSH destination [user@]host[:port]; bracket IPv6 for a custom port"))
        (project (option 'project "--project" help: "Package root (default: current directory)"))
        (home (option 'home "--home" help: "Server home on the deployment machine (overrides the data directory)"))
        (saved (option 'deployment "--server" help: "Use the Server home and SSH destination saved in the profile"))
        (location (optional-argument 'home help: "Server home (or select --server NAME)"))
        (publish (multioption 'publish-to "--publish-to" help: "Publish to registries under this profile alias (repeatable)"))
        (duration (option 'duration "--duration" default: "8h" help: "Requested duration of server grants"))
        (operator (option 'operator "--operator" help: "Operator DID (default: selected profile)"))
        (stdin (flag 'stdin "--passphrase-stdin" help: "Read exact keystore passphrase bytes from stdin"))
        (credential (option 'credential "--credential" help: "Profile server credential [group/]name"))
        (describe (flag 'describe-credential "--describe-credential" help: "Print credential request metadata"))
        (secret (option 'secret-file "--secret-file" help: "Read exact keystore passphrase bytes from a mounted secret")))
    (command 'server help: "Provision and deploy declarative Servers"
      (command 'create help: "Build, deploy, enroll, and save a Server in the profile" ssh project home credential publish duration alias-option source)
      (command 'list help: "List deployments saved in this profile")
      (command 'status help: "Show the state and active release of a deployed server" saved ssh location)
      (command 'start help: "Start the active release of a stopped deployment" saved ssh operator stdin secret credential describe location)
      (command 'contact help: "Show a running Server's identity and announcements" saved ssh
        (flag 'save "--save" help: "Save the announced contact in the selected operator profile")
        location)
      (command 'enroll help: "Grant a running server authority through the profile agent" ssh
        (option 'duration "--duration" default: "1h" help: "Requested grant duration")
        (flag 'signed "--signed-stdin" help: "Install signed delegations from stdin")
        (argument 'home help: "Server home") (argument 'did help: "Expected server DID")
        (rest-arguments 'protocols help: "Additional protocols beyond connection and actor transport"))
      (command 'seal help: "Seal one server credential on its systemd host" ssh credential stdin secret
        (argument 'name help: "Declared server name") (argument 'destination help: "Encrypted credential file"))
      (command 'boot help: "Boot the active release with a service credential" secret (argument 'home help: "Server home"))
      (command 'publish help: "Bundle a release, show the deployment plan, and apply it"
        saved ssh project home operator stdin secret credential
        (argument 'definition help: "Gerbil declaration file"))
      (command 'plan help: "Show native Server deployment changes" saved ssh home operator source)
      (command 'deploy help: "Deploy a native Server process and wait for readiness" saved ssh home operator stdin secret credential describe publish
        alias-option
        (option 'registry-route "--registry-route" help: "Resolved registry contact (used for SSH provisioning)")
        (option 'registry-routes "--registry-routes" help: "Resolved registry contacts (used for SSH provisioning)") source)
      (command 'restart help: "Restart a running deployment" saved ssh operator stdin secret credential describe
        (flag 'host-credential "--host-credential" help: "Require the running server to use its mounted credential")
        location)
      (command 'revert help: "Restore the previous successful deployment" saved ssh operator stdin secret credential describe
        location)
      (command 'serve help: "Deploy and stay attached to the Server process" home operator stdin secret credential source)
      (command 'sync help: "Synchronize declared external content directories with rsync" ssh project
        (flag 'dry-run "--dry-run" help: "Show transfers without writing files")
        (flag 'delete "--delete" help: "Remove destination entries absent from their source tree")
        (argument 'definition help: "Gerbil declaration file"))
      (command 'stop help: "Shut down a deployed native Server" saved ssh location)
      (command 'purge help: "Preview or permanently delete a stopped native Server home"
        saved ssh operator
        (option 'did "--did" help: "Expected Server DID (required with an explicit home)")
        (flag 'force "--force" help: "Permanently erase the verified Server home")
        location)
      (command 'bundle help: "Package a native release (over SSH, build the committed project on the target)" saved ssh project
        (argument 'definition help: "Gerbil declaration file") (argument 'destination help: "New bundle directory"))
      (command 'run-image help: "Run a composed Podman image on this host"
        operator
        (flag 'scope "--systemd-scope" help: "Start in a transient user systemd scope on this host")
        (argument 'instance help: "Local instance name for the container, volume, and secret")
        (argument 'tag help: "Local image tag")
        (rest-arguments 'podman-options help: "Podman run options (use -- before the positionals)"))
      (command 'image help: "Build a Podman overlay with the project's native gxpkg dependencies"
        ssh project
        (option 'base "--base" help: "Local Gerbil base image on the builder")
        (argument 'definition help: "Declaration path relative to the package root")
        (argument 'tag help: "Output image tag")))))

(def identity-command
  (command 'identity help: "Manage the operator identity"
    (command 'new help: "Create a profile and print its public DID"
      (optional-argument 'profile-name help: "Profile name"))
    (command 'show help: "Print the operator's public DID")))

(def agent-command
  (command 'agent help: "Run the approval agent in this terminal"
    (flag 'auto-passphrases "--auto-confirm-passphrases" help: "Approve passphrase operations for this agent session")
    (flag 'no-title "--no-title" help: "Leave the terminal title under the shell's control")
    (option 'color "--color" default: "auto"
      help: "Terminal colors: auto (default), always, or never")))

(def alias-command
  (let (name (argument 'alias help: "Profile-local identity name"))
    (command 'alias help: "Name a DID in this profile"
      (command 'set help: "Associate a name with a DID" name (argument 'did help: "Public DID"))
      (command 'lookup help: "Print the DID for a name" name)
      (command 'list help: "List local names and DIDs")
      (command 'remove help: "Forget a local name" name))))

(def cap-command
  (command 'cap help: "Exchange capability grants for the selected profile"
    (command 'grant help: "Issue approved delegations and write them to stdout"
      (option 'subject "--for" help: "Server alias, DID, or * for any server (required)")
      (option 'duration "--duration" default: "1h" help: "Requested lifetime (default: 1h)")
      (argument 'recipient help: "Recipient DID or profile-local identity alias")
      (argument 'protocol help: "Capability protocol path")
      (rest-arguments 'more-protocols help: "Additional protocol paths"))
    (command 'require help: "Trust incoming proofs covered by these input anchors"
      (optional-argument 'file help: "One token per line (default: stdin)"))
    (command 'provide help: "Use these delegations as outgoing proof"
      (optional-argument 'file help: "One token per line (default: stdin)"))))

(def keystore-command
  (let ((prefix (argument 'prefix help: "Credential namespace, e.g. server/prod"))
        (path (argument 'path help: "Secondary keystore directory")))
    (command 'keystore help: "Manage profile passphrase stores"
      (command 'new help: "Create a secondary keystore for this namespace" prefix)
      (command 'list help: "List attached keystore prefixes and locations")
      (command 'attach help: "Attach an encrypted keystore for reads and writes" prefix path)
      (command 'export help: "Export matching credentials into a new encrypted keystore" prefix path))))

(def console-option
  (option 'console "-c" "--console" help: "Use this profile console (default: default)"))

(def ephemeral-console-flag
  (flag 'ephemeral "--ephemeral" help: "Use a fresh in-memory console for this invocation"))

(def cached-only-option
  (flag 'cached-only "--cached-only" help: "Use saved capabilities without requesting new grants"))

(def batch-input-flag
  (flag 'no-tty "-T" "--no-tty" help: "Read forms without a prompt and stop on the first error"))

(def console-command
  (command 'console help: "Open an Ensemble console or run a Gerbil script"
    console-option ephemeral-console-flag cached-only-option batch-input-flag
    (option 'new "--new" help: "Create a persistent console and print its DID")
    (optional-argument 'script help: "Gerbil source file to evaluate in the console")))

(def (parse-transfer-encoding (value : :string))
  => :symbol
  (case value
    (("none") 'none)
    (("zlib") 'zlib)
    (else (raise-bad-argument parse-transfer-encoding "expected none or zlib" value))))

(def (parse-tail-lines (text : :string))
  => :fixnum
  (let (n (string->number text))
    (if (nonnegative-fixnum? n) n (raise-bad-argument gxensemble "nonnegative line count" text))))

(def client-command
  (let ((server (argument 'server help: "Server alias or DID"))
        (sink (option 'sink "--sink" help: "Log sink (default: system rotate sink)"))
        (path-arg (argument 'path help: "Path relative to the selected root"))
        (file-arg (argument 'file help: "Local file"))
        (encoding (option 'encoding "--encoding" value: parse-transfer-encoding default: 'none
                          help: "Transfer encoding: none (default) or zlib"))
        (did-arg (argument 'did help: "Host or principal DID"))
        (addresses-arg (rest-arguments 'addresses help: "Canonical addresses (empty clears)"))
        (actor-arg (option 'actor "--actor" default: "/ensemble/resolver/v0" help: "Registry actor name"))
        (name-arg (argument 'name help: "Name"))
        (ignore-version-arg (flag 'ignore-version "--ignore-version" help: "Allow a Gerbil version mismatch"))
        (tokens-arg (optional-argument 'tokens help: "Base64 token file (default: stdin)"))
        (type-arg (option 'type "--type" default: "delegate" help: "delegate, invoke or broadcast"))
        (expiration-arg (option 'expiration "--expiration" default: "1h" help: "Expiry as a duration, UTC date or Unix time"))
        (group-arg (option 'group "--group" help: "Broadcast group"))
        (recipient-arg (argument 'recipient help: "Recipient DID or profile identity alias"))
        (subject-arg (argument 'subject help: "Target DID, server alias, or *"))
        (protocol-arg (argument 'protocol help: "Capability protocol path"))
        (id-arg (argument 'id help: "Execution ID"))
        (level-arg (argument 'level help: "Log level")))
    (command 'client help: "Run a client operation"
      console-option ephemeral-console-flag cached-only-option
      (command 'lookup help: "Look up all servers with an alias"
        (option 'registry "--registry" help: "Query this server's resolver")
        (argument 'alias help: "Alias to look up"))
      (command 'inspect help: "Inspect a server by alias or DID" server
        (optional-argument 'query help: "info, services, actors, connections, streams, platform, system, configure-command, status or supervision")
        (rest-arguments 'path help: "Service for status, or supervision path components"))
      (command 'repl help: "Open a remote Gerbil REPL" batch-input-flag
        (flag 'ignore-version "--ignore-version" help: "Allow a different remote Gerbil version") server)
      (command 'shell help: "Run local scripts on a server or open a remote terminal"
        (multioption 'scripts "--script" help: "Local shell script to run (repeatable, in order)")
        (flag 'interactive "-i" "--interactive" help: "Continue with the shell after all scripts succeed")
        (flag 'no-tty "-T" "--no-tty" help: "Use stdin, stdout and stderr without allocating a terminal")
        server
        (optional-argument 'program help: "Remote program (default: /bin/sh)")
        (rest-arguments 'arguments help: "Arguments for the remote program"))
      (command 'fs help: "Work with the server filesystem"
        (option 'root "--root" default: "share" help: "Named filesystem root")
        (command 'status help: "Show transfer usage" server)
        (command 'roots help: "List named roots" server)
        (command 'list help: "List a directory" server
          (optional-argument 'path default: "" help: "Directory (default: root)"))
        (command 'stat help: "Inspect an entry" server path-arg)
        (command 'get help: "Write a file to stdout" encoding server path-arg)
        (command 'put help: "Upload a local file" encoding server path-arg file-arg)
        (command 'touch help: "Touch a file" server path-arg)
        (command 'mkdir help: "Create a directory" server path-arg)
        (command 'delete help: "Delete an entry"
          (flag 'recursive "--recursive" help: "Delete a nonempty directory tree")
          server path-arg))
      (command 'resolver help: "Administer the remote resolver"
        (command 'addresses help: "Look up addresses by DID" server did-arg)
        (command 'hosts help: "Look up DIDs by alias"
          (option 'limit "--limit" help: "Maximum number of matches")
          server
          (argument 'alias help: "Resolver alias"))
        (command 'add-host help: "Set a static contact and its aliases" alias-option
          server did-arg addresses-arg)
        (command 'upstreams help: "List upstream handles" server)
        (command 'add-upstream help: "Add a resolver with a static bootstrap address" actor-arg
          server did-arg)
        (command 'remove-upstream help: "Remove an upstream" actor-arg
          server did-arg))
      (command 'control help: "Control the running server and its applications"
        (command 'status help: "Show pending process action" server)
        (command 'start-service help: "Start a configured service or an uploaded factory"
          (option 'module "--module" help: "ServiceModule configuration file")
          (flag 'persist "--persist" help: "Save the service module for subsequent boots")
          server name-arg)
        (command 'stop-service help: "Stop an application service" server name-arg)
        (command 'shutdown help: "Request process shutdown" server)
        (command 'restart help: "Request process replacement"
          (option 'executable "--executable" help: "Replacement executable")
          (option 'gerbil-home "--gerbil-home" help: "Replacement Gerbil installation")
          server))
      (command 'loader help: "Manage uploaded and loaded modules"
        (command 'uploads help: "List uploaded artifacts" server)
        (command 'modules help: "List loaded modules" server)
        (command 'upload help: "Stage a local object file"
          (option 'version "--version" help: "Artifact Gerbil version (default: local)")
          (option 'arch "--arch" help: "Artifact architecture (default: local)")
          (option 'linker "--linker" help: "Embedded linker name (default: filename)")
          server name-arg
          (argument 'module-name help: "Canonical Gerbil module name")
          file-arg)
        (command 'delete help: "Remove an upload" server name-arg)
        (command 'load help: "Load a staged module" ignore-version-arg
          server name-arg)
        (command 'reload help: "Reload a staged module" ignore-version-arg
          server name-arg))
      (command 'cap help: "Administer the server capability context"
        (command 'principals help: "List the server principals" server)
        (command 'roots help: "List trust roots"
          (flag 'explicit "--explicit" help: "Omit implicit roots")
          server)
        (command 'add-root help: "Add a trust root" server did-arg)
        (command 'remove-root help: "Remove a trust root" server did-arg)
        (command 'input-anchors help: "List input anchors" server)
        (command 'output-anchors help: "List output anchors" server)
        (command 'add-input help: "Add input anchors from a token file or stdin" server tokens-arg)
        (command 'remove-input help: "Remove input anchors from a token file or stdin" server tokens-arg)
        (command 'add-output help: "Add output anchors from a token file or stdin" server tokens-arg)
        (command 'remove-output help: "Remove output anchors from a token file or stdin" server tokens-arg)
        (command 'tokens help: "List issued tokens" server)
        (command 'verify help: "Verify tokens against server trust" server tokens-arg)
        (command 'grant help: "Issue a token as the server" type-arg
          expiration-arg
          group-arg
          server recipient-arg subject-arg protocol-arg)
        (command 'delegate help: "Delegate a parent token as the server" type-arg
          expiration-arg
          group-arg
          server
          (argument 'parent help: "File containing one parent token")
          recipient-arg
          subject-arg
          protocol-arg))
      (command 'exec help: "Manage executions and replica groups"
        (command 'status help: "Inspect service capacity" server)
        (command 'execute help: "Start an execution from an ExecParams file" server file-arg)
        (command 'list help: "List executions" server)
        (command 'info help: "Inspect an execution" server id-arg)
        (command 'wait help: "Wait for completion"
          (option 'timeout "--timeout" help: "Timeout in seconds")
          server id-arg)
        (command 'signal help: "Signal a process or its group"
          (flag 'process-only "--process-only" help: "Signal only the leader")
          server id-arg
          (argument 'signal help: "POSIX signal number"))
        (command 'stop help: "Stop an execution" server id-arg)
        (command 'attach help: "Attach to a terminal or piped execution"
          (option 'stdout-offset "--stdout-offset" help: "Resume at this absolute stdout byte offset")
          (option 'stderr-offset "--stderr-offset" help: "Resume at this absolute stderr byte offset")
          server id-arg)
        (command 'execute-group help: "Start a replica group from an ExecutionSpec file" server file-arg)
        (command 'groups help: "List groups" server)
        (command 'group help: "Inspect a group" server name-arg)
        (command 'members help: "List group members" server name-arg)
        (command 'member help: "Inspect a replica execution" server name-arg
          (argument 'index help: "Replica index"))
        (command 'restart-group help: "Restart a group" server name-arg)
        (command 'stop-group help: "Stop a group" server name-arg)
        (command 'remove-group help: "Remove a group" server name-arg))
      (command 'publisher help: "Inspect and update live registry publication"
        (command 'show help: "Show the current announcement and registry set" server)
        (command 'announce help: "Replace announced addresses and aliases" alias-option
          server addresses-arg)
        (command 'registries help: "List publication destinations" server)
        (command 'set-registries help: "Replace publication destinations" server
          (rest-arguments 'registries help: "Registry DIDs or DID/actor handles (empty clears)"))
        (command 'addresses help: "Show bootstrap addresses for a registry" actor-arg
          server did-arg)
        (command 'set-addresses help: "Replace bootstrap addresses for a registry" actor-arg
          server did-arg addresses-arg))
      (command 'logs help: "Read and administer the remote Logger" sink
        (command 'status help: "Inspect the logger and sink states" server)
        (command 'level help: "Get the system level" server)
        (command 'set-level help: "Set the system level" server
          level-arg)
        (command 'sources help: "List sources" server)
        (command 'set-source-level help: "Set a source level" server
          name-arg
          level-arg)
        (command 'sinks help: "List sinks" server)
        (command 'set-sink-level help: "Set a sink level" server
          name-arg
          level-arg)
        (command 'attach-sink help: "Attach a sink from a LoggerSinkConfig file" server
          file-arg)
        (command 'remove-sink help: "Remove a sink" server
          name-arg)
        (command 'stream help: "Follow a named live stream on stdout"
          (multioption 'sources "--source" help: "Source:level override (repeatable)")
          server name-arg
          (optional-argument 'level default: "INFO" help: "Default stream level"))
        (command 'tail help: "Print the last lines of a log file"
          (option 'lines "-n" "--lines" default: 20 value: parse-tail-lines help: "Number of lines")
          (flag 'follow "-f" "--follow" help: "Follow the active file across rotation")
          server (argument 'file help: "Log filename"))
        (command 'list help: "List available log files" server)
        (command 'get help: "Write one decoded log file to stdout" server
          (argument 'file help: "Log filename"))
        (command 'search help: "Search log lines and print matching file, line and text" server
          (argument 'pattern help: "Regular expression"))))))

(def addr-command
  (command 'addr help: "Manage contacts in the profile address book"
    (command 'set help: "Replace a static contact's addresses and aliases"
      alias-option
      (argument 'did help: "Server DID")
      (argument 'address help: "Canonical Ensemble address")
      (rest-arguments 'more-addresses help: "Additional addresses"))
    (command 'lookup help: "Print each matching DID followed by its addresses"
      (argument 'alias help: "Alias in the profile address book"))))

(def (call-with-ensemble-options dispatch args)
  (call-with-getopt dispatch args
    program: "gerbil ensemble"
    help: "Work with an Ensemble operator profile"
    global-env-flag
    gerbil-path-option
    profile-option
    config-dir-option
    profile-dir-option
    agent-socket-option
    server-command
    identity-command
    alias-command
    keystore-command
    agent-command
    cap-command
    client-command
    console-command
    addr-command))
