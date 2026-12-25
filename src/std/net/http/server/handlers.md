# HTTP request handlers

A [request handler](../server.md#requesthandler) receives the request and a
[response handler](../server.md#responsehandler). A [mux](mux.md) selects
the request handler. Import `:std/net/http/server` for the constructors
on this page.

| Response | Constructor |
| --- | --- |
| Run a procedure for each request | [`new-closure-handler`](../server.md#new-closure-handler) |
| Send a status without a body | [`empty-request-handler`](../server.md#empty-request-handler) |
| Serve a single file | [`new-file-handler`](../server.md#new-file-handler) or [`new-caching-file-handler`](../server.md#new-caching-file-handler) |
| Serve files below a URL prefix | [`new-directory-handler`](../server.md#new-directory-handler) |
| Pass requests to another HTTP server | [`new-proxy-handler`](handlers/proxy.md) |
| Limit each client's requests, else 429 | [`new-rate-limit-handler`](handlers/rate-limit.md) |
| Refuse banned clients, banning those refused too often | [`new-ban-handler`](handlers/ban.md) |
| Guard a handler with a web application firewall | [`new-waf-handler`](handlers/waf.md), imported from `:std/net/http/server/handlers/waf` |

A directory request serves `index.html` if present. Otherwise the handler
returns a forbidden response. The directory listing constructor is still
unimplemented.

## A closure handler

```scheme
(import :std/net/http/server)

(def (health (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ready")))

(def health-handler (new-closure-handler health))
(RequestHandler? health-handler) ; => #t
```

The [HTTP round trip](../../http.md#a-round-trip-on-the-loopback-interface)
shows how to mount this handler and exercise it with a client.
