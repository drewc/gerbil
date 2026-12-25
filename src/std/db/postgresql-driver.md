# PostgreSQL wire driver

The driver exchanges protocol messages with PostgreSQL and decodes rows and
command completion. Use the PostgreSQL database module when the application
needs a connection, statement or transaction.

A command can finish successfully without producing any rows. Use the command
completion message to distinguish that case from a query that returned row
data.

```scheme
(import :std/db/postgresql-driver)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`PGCommandComplete`](#pgcommandcomplete) | Carries the server's completion tag for a finished SQL command. |
| [`PGMessage`](#pgmessage) | Pairs a PostgreSQL protocol message name with its decoded arguments. |
| [`PGRowDescription`](#pgrowdescription) | Describes the columns that subsequent data rows will contain. |
| [`postgresql-close!`](#postgresql-close) | Ask the driver actor to close its database connection. |
| [`postgresql-close-statement!`](#postgresql-close-statement) | Tell the driver to release the named prepared statement. |
| [`postgresql-continue!`](#postgresql-continue) | Resume delivery of results for the query identified by the token. |
| [`postgresql-current-notice-handler`](#postgresql-current-notice-handler) | Ask the driver actor for its current notice handler. |
| [`postgresql-current-notice-handler-set!`](#postgresql-current-notice-handler-set) | Send the driver a new handler for asynchronous server notices. |
| [`postgresql-exec!`](#postgresql-exec) | Execute the named prepared statement with the given parameter bindings. |
| [`postgresql-prepare-statement!`](#postgresql-prepare-statement) | Ask the driver to prepare the SQL text under the supplied statement name. |
| [`postgresql-query!`](#postgresql-query) | Start a query on a prepared statement using the supplied bindings. |
| [`postgresql-reset!`](#postgresql-reset) | Tell the driver to abandon the current result stream identified by the token. |
| [`postgresql-simple-query!`](#postgresql-simple-query) | Submit SQL text directly through PostgreSQL's simple query protocol. |
| [`query-token?`](#query-token) | Test whether the value identifies a query that can be continued or reset. |
| [`start-postgresql-driver!`](#start-postgresql-driver) | Connect to the database and start the local actor that owns the connection. |
| [`with-postgresql-notice-handler`](#with-postgresql-notice-handler) | Run the thunk with an additional notice handler. |

See also [SQL databases](../db.md).

## Reference

### Types and templates

#### PGCommandComplete

```scheme def
(defstruct (PGCommandComplete PGMessage) ()
  constructor: :init!
  final: #t)
```

Carries the server's completion tag for a finished SQL command.

#### PGMessage

```scheme def
(defstruct PGMessage (name args)
  print: (args))
```

Pairs a PostgreSQL protocol message name with its decoded arguments.

#### PGRowDescription

```scheme def
(defstruct (PGRowDescription PGMessage) ()
  constructor: :init!
  final: #t)
```

Describes the columns that subsequent data rows will contain.

### Procedures

#### postgresql-close!

```scheme def
(def (postgresql-close! (driver : LocalActor)))
```

Ask the driver actor to close its database connection.

#### postgresql-close-statement!

```scheme def
(def (postgresql-close-statement! (driver : LocalActor) name))
```

Tell the driver to release the named prepared statement.

#### postgresql-continue!

```scheme def
(def (postgresql-continue! (driver : LocalActor) (token : !token)))
```

Resume delivery of results for the query identified by the token.

#### postgresql-current-notice-handler

```scheme def
(def (postgresql-current-notice-handler (driver : LocalActor)))
```

Ask the driver actor for its current notice handler.

#### postgresql-current-notice-handler-set!

```scheme def
(def (postgresql-current-notice-handler-set! (driver : LocalActor) handler))
```

Send the driver a new handler for asynchronous server notices.

#### postgresql-exec!

```scheme def
(def (postgresql-exec! (driver : LocalActor) name bind))
```

Execute the named prepared statement with the given parameter bindings.

#### postgresql-prepare-statement!

```scheme def
(def (postgresql-prepare-statement! (driver : LocalActor) name sql))
```

Ask the driver to prepare the SQL text under the supplied statement name.

#### postgresql-query!

```scheme def
(def (postgresql-query! (driver : LocalActor) name bind))
```

Start a query on a prepared statement using the supplied bindings.

#### postgresql-reset!

```scheme def
(def (postgresql-reset! (driver : LocalActor) (token : !token)))
```

Tell the driver to abandon the current result stream identified by the token.

#### postgresql-simple-query!

```scheme def
(def (postgresql-simple-query! (driver : LocalActor) str))
```

Submit SQL text directly through PostgreSQL's simple query protocol.

#### query-token?

```scheme def
(query-token? value)
```

Test whether the value identifies a query that can be continued or reset.

#### start-postgresql-driver!

```scheme def
(def (start-postgresql-driver! (address : Address)
                              (user   : :string)
                              (passwd : :string)
                              (db     : :string)
                              ssl:   (ssl?   :~ (one-of #t #f maybe) := #f)
                              ssl-context: (ssl-context :~ (? (or not SSL_CTX?)) := #f)
                              timeout: (timeo  : IOTimeout := default-connect-timeout))
  => LocalActor)
```

Connect to the database and start the local actor that owns the connection.

#### with-postgresql-notice-handler

```scheme def
(def (with-postgresql-notice-handler (driver : LocalActor) handler thunk))
```

Run the thunk with an additional notice handler. It runs before the previous
handler, which is restored on exit.
