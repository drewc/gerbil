(import :std/test
        :std/error
        :std/os/sockaddr
        :std/text/rx
        :std/string/stringer
        :std/string/utf8
        ./types
        ./parser
        ./stringer
        ./resolver)

(export ip-address-test
        address-test)

(def (maybe-make-IP4Address o)
  (if (IP4Address? o) o (IP4Address o)))

(def (maybe-make-IP6Address o)
  (if (IP6Address? o) o (IP6Address o)))

(def (test-ip4<->string str ip)
  (test-ip<->string str ip string->ip4-address ip4-address->string
                    maybe-make-IP4Address))

(def (test-ip6<->string str ip)
  (test-ip<->string str ip string->ip6-address ip6-address->string
                    maybe-make-IP6Address))

(def (test-ip6<-string str ip)
  (test-ip<-string str ip string->ip6-address
                   maybe-make-IP6Address))

(def (test-ip<->string str ip to-ip to-str make)
  (test-ip<-string str ip to-ip make)
  (test-ip->string str ip to-str make))

(def (test-ip<-string str ip to-ip make)
  (check (to-ip str) => (make ip)))

(def (test-ip->string str ip to-str make)
  (check (to-str (make ip)) => str))

(def (test-address<->string str)
  (check (address->string (string->address str)) => str))

(def ip-address-test
  (test-suite "IP address to string conversion"
    (test-case "Compiled address patterns"
      (check (rx-match? dns-host-rx "example.org") => #t)
      (check (rx-search ip4-address-rx "127.0.0.1") => '("127.0.0.1" "127" "0" "0" "1"))
      (check (rx-match? ip6-compression-rx "2001:db8::1") => #t)
      (check (rx-match? ip6-group-rx "db8") => #t))
    (test-case "IPv4"
      (test-ip4<->string "0.0.0.0" inaddr-any4)
      (test-ip4<->string "127.0.0.1" localhost4)
      (test-ip4<->string "192.168.1.1" #u8(192 168 1 1))
      (check-exception
       (string->ip4-address "192.279.302.543")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192..168.1.1")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192.168.1.1.2")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192.168.1")
       contract-violation-error?))
    (test-case "inet-aton reads what inet_aton reads"
      ;; the results of glibc's inet_aton for the same strings
      (for-each
        (lambda (vector)
          (check (inet-aton (car vector)) => (cadr vector)))
        '(("127.0.0.1" #u8(127 0 0 1))
          ("127.1" #u8(127 0 0 1))
          ("0x7f.1" #u8(127 0 0 1))
          ("0177.0.0.1" #u8(127 0 0 1))
          ("2130706433" #u8(127 0 0 1))
          ("0x7f000001" #u8(127 0 0 1))
          ("10.0x10203" #u8(10 1 2 3))
          ("1.2.0x304" #u8(1 2 3 4))
          ("0xffffffff" #u8(255 255 255 255))
          ("0XFF.0.0.1" #u8(255 0 0 1))
          ("1.0xffffff" #u8(1 255 255 255))
          ("0" #u8(0 0 0 0))
          ("00" #u8(0 0 0 0))))
      ;; what inet_aton refuses, and text after the address, which it ignores
      (for-each
        (lambda (str)
          (check-exception (inet-aton str) contract-violation-error?))
        '("4294967296" "256.1.1.1" "1.2.3.256" "1.2.65536" "1.0x1000000" "0x100000000"
          "08" "0x" "0x1g" "" "1..2" "1.2.3." ".1" "1.2.3.4.5" "-1" "+1" "1e3"
          " 1.2.3.4" "99999999999999999999" "1 2" "1.2.3.4 junk"))
      ;; the strict parser keeps reading a leading 0 as decimal
      (check (IPAddress-bytes (string->ip4-address "010.1.1.1")) => #u8(10 1 1 1))
      (check (inet-aton "010.1.1.1") => #u8(8 1 1 1)))
    (test-case "IPv6"
      (check-exception (string->ip6-address "π::") contract-violation-error?)
      (test-ip6<->string "::" inaddr-any6)
      (test-ip6<->string "::1" localhost6)
      (test-ip6<->string "f::1"
                         #u8(0 15 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "ff::1"
                         #u8(0 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "fff::1"
                         #u8(15 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "ffff::1"
                         #u8(255 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "f::"
                         #u8(0 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "ff::"
                         #u8(0 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "fff::"
                         #u8(15 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "ffff::"
                         #u8(255 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<-string "2001:DB8:0:0:8:800:200C:417A"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<-string "2001:db8:0:0:8:800:200c:417a"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<-string "2001:DB8::8:800:200C:417A"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<->string "2001:db8::8:800:200c:417a"
                         #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (check-exception
       (string->ip6-address "randomjunk:DB8::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address ":::DB8::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "::DB8:::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "DB8::8:800::200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "0:0:0:0:0:0:0:0:0")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "0:0:0:0::0:0:0:0:0")
       contract-violation-error?))))

(def address-test
  (test-suite "address to string round trip conversion"
    (test-case "Unknown or missing domain"
      (check-exception (string->address "unknown:localhost") ContractViolation?)
      (check-exception (string->address "localhost") ContractViolation?))
    (test-case "ip4"
      (test-address<->string "ip4:127.0.0.1"))
    (test-case "ip6"
      (test-address<->string "ip6:::1"))
    (test-case "inet4"
      (test-address<->string "inet4:127.0.0.1:8080"))
    (test-case "inet6"
      (test-address<->string "inet6:::1:8080"))
    (test-case "unix"
      (test-address<->string "unix:/tmp/a/b/c")
      (let* ((limit (sockaddr_un-path-size))
             (exact-ascii (make-string limit #\a))
             (over-ascii  (make-string (fx+ limit 1) #\a))
             ;; "é" encodes to 2 UTF-8 bytes so byte length > character count.
             (exact-utf8  (string-append (make-string (fx- limit 2) #\a) "é"))
             (over-utf8   (string-append (make-string (fx- limit 1) #\a) "é")))
        (check (string-utf8-length exact-utf8) => limit)
        (check (string-utf8-length over-utf8) => (fx+ limit 1))
        (check (UnixAddress-path (UnixAddress exact-ascii)) => exact-ascii)
        (check (UnixAddress-path (UnixAddress exact-utf8)) => exact-utf8)
        (check-exception (UnixAddress over-ascii) contract-violation-error?)
        (check-exception (UnixAddress over-utf8) contract-violation-error?)))
    (test-case "dns"
      (test-address<->string "dns:localhost:8080")
      (test-address<->string "dns:www.google.com:80"))))
