# S3 client construction

A client holds the configuration shared by operations on buckets and
objects. Use the S3Client interface to request a bucket and the S3Bucket
interface for operations on its contents.

A program that processes many objects can construct the client once and pass
it to the operations for each bucket. Keep the individual object keys in the
requests.

```scheme
(import :std/net/s3/client)
```

## Exports

| Binding | Description |
| --- | --- |
| [`s3-client`](#s3-client) | Connect to an endpoint. |
| [`s3-client-error?`](#s3-client-error) | Recognize client errors. |

See also [Amazon S3 client](../s3.md).

## Reference

### Procedures

#### s3-client

```scheme def
(def (s3-client
      endpoint: (endpoint : :string := "https://s3.amazonaws.com")
      access-key: (access-key :? :string := #f)
      secret-key: (secret-key :? :string := #f)
      region: (region :? :string := (or (getenv "AWS_REGION" #f)
                                        (getenv "AWS_DEFAULT_REGION" #f)))
      profile: (profile : :string := (getenv "AWS_PROFILE" "default"))
      path-style: (path-style? : :boolean := #f))
  => S3Client)
```

See [`s3-client`](../s3.md#s3-client) in the Amazon S3 client reference.

#### s3-client-error?

```scheme def
(s3-client-error? value)
```

See [`s3-client-error?`](../s3.md#s3-client-error) in the Amazon S3 client reference.
