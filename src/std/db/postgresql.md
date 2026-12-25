# PostgreSQL

## Overview

Open a PostgreSQL connection as a [Driver](interface.md#driver).
Use `new-db` or `new-cached-db` from [`:std/db`](../db.md) to add
transaction methods and queries that collect rows.

PostgreSQL identifies column types by number. A catalog maps those identifiers
to Gerbil conversions. Select a different `current-catalog` when a query uses
an application-specific type.

```scheme
(import :std/db/postgresql)
```

### Connecting and binding parameters

The URL parser runs without contacting the server. A query uses positional
placeholders such as `$1`. Supply values as a separate list.

```scheme
(import :std/db)
(parse-postgres-database-url "postgres://reader@localhost:5432/books") ; => ("localhost" 5432 "books" "reader" #f #f)

(def (titles url author)
  (let (db (new-db (postgresql-connect url)))
    (try
      (db.query "SELECT title FROM books WHERE author = $1 ORDER BY title" [author])
      (finally (db.close)))))
```

Calling `titles` requires a reachable server and a database containing
the indicated table. The single selected column produces a list of titles.

## Exports

| Binding | Purpose |
| --- | --- |
| [`postgresql-command`](#postgresql-command) | Inspect command state. |
| [`postgresql-connection`](#postgresql-connection) | Inspect a connection implementation. |
| [`postgresql-query`](#postgresql-query) | Inspect a result cursor. |
| [`postgresql-statement`](#postgresql-statement) | Inspect a prepared command. |
| [`default-catalog`](#default-catalog) | Find the built-in conversions. |
| [`defcatalog`](#defcatalog) | Define conversions for PostgreSQL type identifiers. |
| [`defcatalog-default`](#defcatalog-default) | Extend the shared default catalog. |
| [`current-catalog`](#current-catalog) | Select conversions dynamically. |
| [`parse-postgres-database-url`](#parse-postgres-database-url) | Split a connection URL. |
| [`postgresql-connect`](#postgresql-connect) | Open a driver. |

## Reference

### Types and templates

#### postgresql-command

```scheme def
(defstruct postgresql-command
  ((conn     :- postgresql-connection)
   (complete : :t := #f)
   (input    : :t := #f)
   (token    : :t := #f))
  constructor: :init!)
```

Shared command state for a connection, including the completion and input associated with the current operation.

#### postgresql-connection

```scheme def
(defstruct postgresql-connection
  ((driver :- LocalActor)
   (host : :string)
   (port : :fixnum)
   (user : :string)
   (db   : :string))
  print: (host port user db)
  final: #t)
```

The driver wrapper contains the connection state, host, port, user and database. Close the driver through the public `Driver` interface.

#### postgresql-query

```scheme def
(defstruct (postgresql-query postgresql-command)
  ((str    :? :string := #f)
   (cmd    :? postgresql-command := #f)
   (cols   : List := [])
   (stmt   :? postgresql-statement := #f)
   (greedy : :boolean := #t))
  constructor: :init!
  final: #t)
```

The query implementation keeps the state for reading rows. Consume results through `Query` while the statement is open.

#### postgresql-statement

```scheme def
(defstruct (postgresql-statement postgresql-command)
  ((cols   : List := [])
   (params : List := [])
   (bind   : :t := #f)
   (row    : :t := #f)
   (name   : :t := #f))
  constructor: :init!
  final: #t)
```

A command with column and parameter metadata. Use the `Statement` methods to bind values, execute and close it.

### Implemented interfaces

`postgresql-connect` returns a [`Driver`](interface.md#driver). Preparing SQL
produces a [`Statement`](interface.md#statement), and the statement's `query`
method returns a [`Query`](interface.md#query). All three implement
[`Closer`](../io.md#closer). A query also implements [`Iterable`](../iter.md#iterable)
so it can supply rows directly to a `for` loop.

### Constants

#### default-catalog

```scheme def
default-catalog
```

The standard mappings include booleans, integers, floating-point and numeric values, text, dates and timestamps.

### Macros

#### defcatalog

```scheme def
(defcatalog (name base ...) ((oid ...) serialize deserialize) ...)
```

Each clause installs a serializer and deserializer for the listed numeric OIDs. A catalog can start with mappings from other catalogs. Later clauses replace inherited entries.

#### defcatalog-default

```scheme def
(defcatalog-default ((oid ...) serialize deserialize) ...)
```

Install conversions in `default-catalog`. Use an independent catalog for changes local to a single dynamic extent.

### Procedures

#### current-catalog

```scheme def
(def current-catalog (make-parameter default-catalog))
```

A parameter initially holding `default-catalog`. Use `parameterize` to select a catalog for the dynamic extent of an operation.

#### parse-postgres-database-url

```scheme def
(def (parse-postgres-database-url url))
```

Return `[host port database user password params]` or `#f` if the input does not match the supported `postgres://` syntax. The port is a number when present. Missing optional fields are `#f`.

#### postgresql-connect

```scheme def
(def (postgresql-connect (url :? :string := #f)
                         host: (host :? :string := #f)
                         port: (port :? :fixnum := #f)
                         user: (user :? :string := #f)
                         passwd: (passwd :? :string := #f)
                         db: (db :? :string := #f)
                         ssl: (ssl :~ (one-of #t #f maybe) := #f)
                         ssl-context: (ssl-context :~ (? (or not SSL_CTX?)) := #f)
                         timeout: (timeo : IOTimeout := !NoTimeout))
  => Driver)
```

With no URL, the defaults are host `127.0.0.1`, port `5432`, the user
named by `USER`, an empty password and a database named after the user.
Supply a username explicitly if `USER` is unset. A supplied URL replaces
the host, port, database, user and password arguments before applying
defaults. The parsed query string is ignored. The caller owns the connection.

`ssl: #t` requires TLS and fails when the server doesn't offer it; `ssl: 'maybe`
uses TLS when the server offers it. `ssl-context:` is the client context for
the handshake. Without one, `(default-client-ssl-context)` verifies the
server's certificate against the system's trusted certificates.
