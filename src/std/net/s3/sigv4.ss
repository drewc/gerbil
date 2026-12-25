;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; AWS Signature Version 4 — canonical requests and authorization headers.

(import :std/crypto/digest
        :std/crypto/hmac
        :std/encoding/hex
        :std/net/uri)
(export aws4-canonical-query-string
        aws4-canonical-request
        aws4-sign-request
        aws4-sign
        aws4-auth)

;; Reference: https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-header-based-auth.html

(def (canonical-value (value : :t))
  => :string
  (if value
    (uri-encode
     (if (string? value)
       value
       (with-output-to-string [] (cut display value))))
    ""))

(def (canonical-field<? (a :- (Pair :string :string))
                        (b :- (Pair :string :string)))
  => :boolean
  (let ((a-key (car a))
        (b-key (car b)))
    (or (string<? a-key b-key)
        (and (string=? a-key b-key)
             (string<? (cdr a) (cdr b))))))

;; Encode and sort a query exactly as it appears in the signed request target.
(def (aws4-canonical-query-string (query : (AList :string :t)))
  => :string
  (let (fields
        (list-sort
         canonical-field<?
         (map (lambda (field)
                (cons (uri-encode (car field))
                      (canonical-value (cdr field))))
              query)))
    (string-join
     (map (lambda (field)
            (string-append (car field) "=" (cdr field)))
          fields)
     "&")))

(def (canonical-header<? (a :- (Pair :string :string))
                         (b :- (Pair :string :string)))
  => :boolean
  (string<? (car a) (car b)))

;; Trim and collapse only the four ASCII separators used by SigV4.
(def (canonical-header-value (value : :string))
  => :string
  (let* ((n (string-length value))
         (out (make-string n)))
    (let loop ((i 0) (j 0) (space? #f))
      (if (< i n)
        (let (c (string-ref value i))
          (case c
            ((#\space #\tab #\return #\newline)
             (loop (1+ i) j (> j 0)))
            (else
             (when space? (string-set! out j #\space))
             (let (j (if space? (1+ j) j))
               (string-set! out j c)
               (loop (1+ i) (1+ j) #f)))))
        (if (= j n) out (substring out 0 j))))))

(definstance HeaderValues (Table :string (List :string)))

(def (canonicalized-headers (headers :- (AList :string :string)))
  => (:- (AList :string :string))
  (let ((values-by-name (:> HeaderValues (make-hash-table-string)))
        (fields []))
    (for-each
     (lambda (header)
       (let ((name (string-downcase (car header)))
             (value (canonical-header-value (cdr header))))
         (values-by-name.set! name (cons value (values-by-name.ref name [])))))
     headers)
    ;; Merge case-insensitive duplicates in wire order, then sort field names.
    (values-by-name.for-each
     (lambda (name values)
       (set! fields (cons (cons name (string-join (reverse values) ",")) fields))))
    (list-sort canonical-header<? fields)))

(def (canonical-headers (fields :- (AList :string :string)))
  => :string
  (string-join
   (map (lambda (header)
          (string-append (car header) ":" (cdr header) "\n"))
        fields)
   ""))

(def (signed-headers (fields :- (AList :string :string)))
  => :string
  (string-join (map car fields) ";"))

;; Use the same encoded query in the request target and the same sorted
;; header names in Authorization as in the canonical request.
(def (canonical-request (verb    :- :symbol)
                        (uri     :- :string)
                        (query   :- (AList :string :t))
                        (headers :- (AList :string :string))
                        (hash    :- :u8vector))
  => (Values :string :string :string)
  (let* ((encoded (aws4-canonical-query-string query))
         (fields (canonicalized-headers headers))
         (names (signed-headers fields)))
    (values
     (string-append (symbol->string verb) "\n"
                    uri "\n"
                    encoded "\n"
                    (canonical-headers fields) "\n"
                    names "\n"
                    (hex-encode hash))
     encoded names)))

(def (aws4-canonical-request
      verb:    (verb    : :symbol)
      uri:     (uri     : :string)
      query:   (query   : (AList :string :t))
      headers: (headers : (AList :string :string))
      hash:    (hash    : :u8vector))
  => :string
  (let ((values request encoded names) (canonical-request verb uri query headers hash))
    request))

(def (signing-key (scope      : :string)
                  (secret-key : :string))
  => :u8vector
  (match (string-split scope #\/)
    ([date region service]
     (let* ((date-key
             (hmac-sha256 (string->utf8 (string-append "AWS4" secret-key))
                          (string->utf8 date)))
            (date-region-key
             (hmac-sha256 date-key (string->utf8 region)))
            (date-region-service-key
             (hmac-sha256 date-region-key (string->utf8 service))))
       (hmac-sha256 date-region-service-key
                    (string->utf8 "aws4_request"))))
    (else
     (error "Bad request scope; expected date/region/service" scope))))

(def (string-to-sign (scope     : :string)
                     (request   : :string)
                     (timestamp : :string))
  => :string
  (string-append "AWS4-HMAC-SHA256\n"
                 timestamp "\n"
                 scope "/aws4_request\n"
                 (hex-encode (sha256 (string->utf8 request)))))

;; Calculate a signature for a canonical request.
(def (aws4-sign (scope      : :string)
                (request    : :string)
                (timestamp  : :string)
                (secret-key : :string))
  => :u8vector
  (hmac-sha256 (signing-key scope secret-key)
               (string->utf8 (string-to-sign scope request timestamp))))

;; Build the Authorization header value for a canonical request.
(def (aws4-auth (scope      : :string)
                (request    : :string)
                (timestamp  : :string)
                (headers    : (AList :string :string))
                (secret-key : :string)
                (access-key : :string))
  => :string
  (authorization scope request timestamp (signed-headers (canonicalized-headers headers))
                 secret-key access-key))

(def (authorization (scope      :- :string)
                    (request    :- :string)
                    (timestamp  :- :string)
                    (names      :- :string)
                    (secret-key :- :string)
                    (access-key :- :string))
  => :string
  (string-append
   "AWS4-HMAC-SHA256 "
   "Credential=" access-key "/" scope "/aws4_request,"
   "SignedHeaders=" names ","
   "Signature=" (hex-encode
                  (aws4-sign scope request timestamp secret-key))))

;; Return the query string and Authorization value for the HTTP client.
(def (aws4-sign-request (scope      : :string)
                        (timestamp  : :string)
                        (secret-key : :string)
                        (access-key : :string)
                        verb:    (verb    : :symbol)
                        uri:     (uri     : :string)
                        query:   (query   : (AList :string :t))
                        headers: (headers : (AList :string :string))
                        hash:    (hash    : :u8vector))
  => (Values :string :string)
  (let ((values request encoded names) (canonical-request verb uri query headers hash))
    (values encoded (authorization scope request timestamp names secret-key access-key))))
