(import :std/test
        :std/error
        :std/text/rx
        (only-in ./address/types DNSAddress-port)
        ./url)

(export url-constructor-test
        url-relative-test
        url-with-query-test)

(defrule (check-url string proto host path query)
  (let (url (URL string))
    (check (URL-proto url) => proto)
    (check (URL-host url) => host)
    (check (URL-path url) => path)
    (check (URL-query url) => query)))

(defrule (check-malformed-URLs string ...)
  (begin
    (check-exception (URL string) ContractViolation?) ...))

(defrule (check-url-relative base-url-str relative-str expected-string expected-path expected-query)
  (let* ((base (URL base-url-str))
         (new-url (URL-relative relative-str base)))
    (check (URL-string new-url) => expected-string)
    (check (URL-path new-url) => expected-path)
    (check (URL-query new-url) => expected-query)))

(defrule (check-query base-str params expected-str)
  (let* ((base (URL base-str))
         (new-url (URL-with-query base params))
         (expected-query
          (let ((idx (string-index expected-str #\?)))
            (if idx
              (substring expected-str (fx+ idx 1) (string-length expected-str))
              #f))))
    (check (URL-string new-url) => expected-str)
    (check (URL-query new-url) => expected-query)))

(def url-constructor-test
  (test-suite "URL from string"
    (test-case "Compiled URL patterns"
      (check (rx-search url-rx "https://example.org/λ?q=é")
             => '("https://example.org/λ?q=é" "https" "example.org" "/λ" "q=é"))
      (check (rx-search url-path-rx "/λ#anchor") => '("/λ#anchor" "/λ" #f)))
    (test-case "Protocol ports"
      (def (port url) (DNSAddress-port (URL-address (URL url))))
      (check (port "http://example.org") => 80)
      (check (port "ws://example.org") => 80)
      (check (port "https://example.org") => 443)
      (check (port "wss://example.org") => 443)
      (check (port "ws://example.org:8080") => 8080)
      (check-exception (URL "unknown://example.org") ContractViolation?))

    (test-case "Well-formed URL"
      (check-url "http://www.example.com/api/v1/users?id=42#section2"
                 "http" "www.example.com" "/api/v1/users" "id=42")
      (check-url "www.example.com/api/v1/users?id=42#section2"
                 "https" "www.example.com" "/api/v1/users" "id=42")
      (check-url "www.example.com:8080/api/v1/users?id=42#section2"
                 "https" "www.example.com:8080" "/api/v1/users" "id=42")
      (check-url "http://127.0.0.1/api" "http" "127.0.0.1" "/api" #f)
      (check-url "http://www.example.com/?id=42#section2"
                 "http" "www.example.com" "/" "id=42")
      (check-url "http://www.example.com/api/v1/users"
                 "http" "www.example.com" "/api/v1/users" #f))

    (test-case "Malformed URL"
      (check-malformed-URLs "https:///api/v1/users" "http://?id=42" ; empty domain
                            ""
                            "tcp://www.example.com/api/v1/users?id=42#section2" ; invalid protocol name
                            "http:/www.example.com" "https//www.example.com" "http:www.example.com" ; malformed protocol separator
                            "/api/v1/users"  "../index.html")))) ; relative path

(def url-relative-test
  (test-suite "URL-relative"
    (test-case "Not relative"
      (check-url-relative "http://example.com/api/v1/"
                          "https://other.com/docs"
                          "https://other.com/docs" "/docs" #f))
    (test-case "Root"
      (check-url-relative "http://example.com/api/v1/users?id=1"
                          ""
                          "http://example.com/" "/" #f))
    (test-case "Absolute"
      (check-url-relative "http://example.com/api/v1/users"
                          "/v2/admins?role=admin"
                          "http://example.com/v2/admins?role=admin" "/v2/admins" "role=admin"))
    (test-case "Relative without /"
      (check-url-relative "http://example.com/api/v1/users"
                          "search?q=gerbil"
                          "http://example.com/api/v1/search?q=gerbil" "/api/v1/search" "q=gerbil"))
    (test-case "Relative from root"
      (check-url-relative "http://example.com/"
                          "index.html"
                          "http://example.com/index.html" "/index.html" #f))))

(def url-with-query-test
  (test-suite "URL-with-query"

    (test-case "Add query params to URL without query"
      (check-query "http://example.com/api/users"
                   '(("id" . "42") ("role" . "admin"))
                   "http://example.com/api/users?id=42&role=admin"))

    (test-case "Replace existing query params"
      (check-query "http://example.com/api/users?old_param=1"
                   '(("new_param" . "2"))
                   "http://example.com/api/users?new_param=2"))

    (test-case "Repeated flags and values"
      (check-query "http://example.com/"
                   '(("k" . #f) ("k" . "") ("k" . "a b"))
                   "http://example.com/?k&k=&k=a+b")
      (check-exception (URL-with-query (URL "http://example.com/") '(("k" . 42)))
                       contract-violation-error?))

    (test-case "Remove query params with empty list"
      (check-query "http://example.com/api/users?delete=me"
                   '()
                   "http://example.com/api/users"))))
