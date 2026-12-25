;;; -*- Gerbil -*-
;;; © vyzo
;;; inet address utilities
(import :std/error
        :std/text/rx
        ./types)
(export #t)

(def ip4-address-rx
  (compile-rx "^(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})$"))
(def dns-host-rx
  (compile-rx "^[a-zA-Z0-9]([a-zA-Z0-9-]*[a-zA-Z0-9])?(\\.[a-zA-Z0-9]([a-zA-Z0-9-]*[a-zA-Z0-9])?)*$"))

(def (string->ip4-address (addr : :string))
  => IP4Address
  (IP4Address (parse-ip4-address addr)))

(def (parse-ip4-address (str : :string))
  => :u8vector
  (match (rx-search ip4-address-rx str)
    ([_ . octets]
     (let (octets (map string->number octets))
       (unless (andmap (cut fx< <> 256) octets)
         (raise-bad-argument string->ip4-address "not an 4 octet string" str))
       (apply u8vector octets)))
    (else
     (raise-bad-argument string->ip4-address "ip4 address string" str))))

;; The address that BSD's inet_aton reads from str, as 4 bytes. There are 1 to 4 parts
;; between the dots, each decimal, octal after a leading 0, or hexadecimal after 0x or
;; 0X; the last part fills the bytes that the others leave: a.b.c.d, a.b.16-bit,
;; a.24-bit or one 32-bit number. Unlike inet_aton, text after the address is an error.
(def (inet-aton (str : :string))
  => :u8vector
  (def (fail)
    (raise-bad-argument inet-aton "inet_aton address string" str))
  (def (digit-value c radix)
    (let (d (cond
             ((and (char>=? c #\0) (char<=? c #\9)) (fx- (char->integer c) 48))
             ((and (char>=? c #\a) (char<=? c #\f)) (fx- (char->integer c) 87))
             ((and (char>=? c #\A) (char<=? c #\F)) (fx- (char->integer c) 55))
             (else #f)))
      (and d (fx< d radix) d)))
  ;; the value of the part between start and end, or #f; at most 32 bits
  (def (part-value start end)
    (let* ((n (fx- end start))
           (hex? (and (fx>= n 2)
                      (char=? (string-ref str start) #\0)
                      (memv (string-ref str (fx1+ start)) '(#\x #\X))))
           (radix (cond (hex? 16)
                        ((and (fx>= n 2) (char=? (string-ref str start) #\0)) 8)
                        (else 10)))
           (start (if hex? (fx+ start 2) start)))
      (and (fx< start end)
           (let loop ((i start) (value 0))
             (if (fx= i end)
               value
               (let (d (digit-value (string-ref str i) radix))
                 (and d
                      (let (value (+ (* value radix) d))
                        (and (<= value #xffffffff)
                             (loop (fx1+ i) value))))))))))
  ;; Each dot commits one octet. The last part fills the remaining bytes.
  (let (bytes (make-u8vector 4 0))
    (let loop ((start 0) (i 0) (index 0))
      (cond
       ((fx= i (string-length str))
        (let (value (part-value start i))
          (unless value (fail))
          (let fill ((j 3) (v value))
            (u8vector-set! bytes j (modulo v 256))
            (cond
             ((fx> j index) (fill (fx1- j) (quotient v 256)))
             ((> v 255) (fail))
             (else bytes)))))
       ((char=? (string-ref str i) #\.)
        (when (fx= index 3) (fail))
        (let (value (part-value start i))
          (unless (and value (<= value 255)) (fail))
          (u8vector-set! bytes index value)
          (loop (fx1+ i) (fx1+ i) (fx1+ index))))
       (else (loop start (fx1+ i) index))))))

(def (string->ip6-address (addr : :string))
  => IP6Address
  (IP6Address (parse-ip6-address addr)))

(def ip6-group-rx (compile-rx "^[0-9a-fA-F]{1,4}$"))
(def ip6-compression-rx (compile-rx "::"))

;; RFC 4291: eight 16-bit groups, with at most one run elided by "::".
;; A final dotted quad occupies two groups.
(def (parse-ip6-address (str : :string))
  => :u8vector
  (def (invalid)
    (raise-bad-argument string->ip6-address "IPv6 address literal" str))
  (def (words part)
    (cond
     ((string-empty? part) [])
     ((or (string-prefix? ":" part) (string-suffix? ":" part)) (invalid))
     (else
      (map (lambda (word)
             (unless (rx-match? ip6-group-rx word) (invalid))
             (string->number word 16))
           (string-split part #\:)))))
  (when (or (string-empty? str) (fx> (string-length str) 45)) (invalid))
  (let* ((hex (if (string-index str #\.)
                (let* ((colon (or (string-rindex str #\:) (invalid)))
                       (start (fx1+ colon))
                       (ip (parse-ip4-address (substring str start (string-length str)))))
                  (def (pair-at i)
                    (number->string (fx+ (fxarithmetic-shift-left (u8vector-ref ip i) 8)
                                         (u8vector-ref ip (fx1+ i))) 16))
                  (string-append (substring str 0 start) (pair-at 0) ":" (pair-at 2)))
                str))
         ;; substring takes character indices, even on malformed input.
         (split (string-contains hex "::"))
         (left (words (if split (substring hex 0 split) hex)))
         (right (if split (words (substring hex (fx+ split 2) (string-length hex))) []))
         (gap (fx- 8 (length left) (length right))))
    (unless (if split (fxpositive? gap) (fxzero? gap)) (invalid))
    (let (bytes (make-u8vector 16 0))
      (def (write-words! groups start)
        (let loop ((rest groups) (i start))
          (unless (null? rest)
            (let (word (car rest))
              (u8vector-set! bytes i (fxarithmetic-shift-right word 8))
              (u8vector-set! bytes (fx1+ i) (fxand word 255)))
            (loop (cdr rest) (fx+ i 2)))))
      (write-words! left 0)
      (write-words! right (fx- 16 (fx* 2 (length right))))
      bytes)))

(def (string->inet4-address (addr : :string))
  => InetAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (substring addr (fx1+ x) (string-length addr)))
                (port (string->number port)))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            (else
             (let (host (string->ip4-address host))
               (InetAddress host port)))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

(def (string->inet6-address (addr : :string))
  => InetAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (substring addr (fx1+ x)(string-length addr)))
                (port (string->number port)))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            (else
             (let (host (string->ip6-address host))
               (InetAddress host port)))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

(def (string->dns-address (addr : :string))
  => DNSAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (substring addr (fx1+ x) (string-length addr)))
                (port (string->number port)))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            ((rx-match? dns-host-rx host)
             (DNSAddress host port))
            (else
             (raise-bad-argument string->inet-address "bad host" addr host))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

;; canonical address format:
;; domain:<address-string>
(definstance AddressParsers (Table :string (Fn (:string) Address)))

(def domain-table
  (:> AddressParsers
      (plist->hash-table-string
       ["ip4"   __string->ip4-address
        "ip6"   __string->ip6-address
        "inet4" __string->inet4-address
        "inet6" __string->inet6-address
        "dns"   __string->dns-address
        "unix"  make-UnixAddress])))

(def (string->address (addr : :string))
  => Address
  (cond
   ((string-index addr #\:)
    => (lambda (x)
         (let (domain (substring addr 0 x))
           (cond
            ((domain-table.ref domain #f)
             => (lambda (parse)
                  (parse (substring addr (fx1+ x) (string-length addr)))))
            (else
             (raise-bad-argument string->address "unknown domain" addr))))))
   (else
    (raise-bad-argument string->address "not a canonical address" addr))))
