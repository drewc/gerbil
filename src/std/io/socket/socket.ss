;;; -*- Gerbil -*-
;;; © vyzo
;;; POSIX/BSD sockets
(import :std/error
        :std/os/error
        :std/os/device
        :std/os/socket
        :std/os/sockaddr
        :std/os/sockopt
        :std/net/address/types
        :std/time/timeout
        ./types
        ./sockaddr)
(export #t)

;; Wait for a nonblocking connect() to complete. ##wait-for-io! can wake up
;; early on EINTR while the handshake is still in progress (SO_ERROR is 0 and
;; getpeername reports ENOTCONN), so keep waiting against one deadline until
;; getpeername succeeds or an error/timeout occurs.
(def (wait-socket-connect (sock        : SocketDevice)
                          (addr        : EndpointAddress)
                          (deadline    : IOTimeout)
                          (wait!       : (Fn (SocketDevice IOTimeout) :t))
                          (so-error    : (Fn (SocketDevice) :t))
                          (getpeername : (Fn (SocketDevice) :t)))
  => SocketDevice
  (def (connecting?)
    => :boolean
    (try
     (getpeername sock)
     #f
     (catch (os-error? e)
       (if (fx= (OSError-errno e) ENOTCONN)
         #t
         (raise e)))))
  (let loop ()
    (if (wait! sock deadline)
      (let (errno (so-error sock) : :fixnum)
        (if (fx= errno 0)
          (if (connecting?)
            (let (errno (so-error sock) : :fixnum)
              (if (fx= errno 0)
                (loop)
                (raise-socket-connect-error connect errno address: addr)))
            sock)
          (raise-socket-connect-error connect errno address: addr)))
      (raise-timeout connect "connection timeout" address: addr))))

(def (socket-connect (addr  : EndpointAddress)
                     (type  : :fixnum)
                     (proto : :fixnum)
                     (timeo : IOTimeout))
  => SocketDevice
  (let (domain
        (case addr.domain
          ((inet4) AF_INET)
          ((inet6) AF_INET6)
          ((unix)  AF_UNIX)
          (else
           (raise-bad-argument connect "bad address domain" address: addr))))
    ;; Finish address allocation/validation before acquiring a socket device.
    (let* ((sa   (address->sockaddr addr))
           (sock (open-client-socket-device domain type proto)))
      (with-error-device-close sock
        (let (errno (socket-device-connect sock sa))
          (if (fx< errno 0)
            (wait-socket-connect sock addr (timeout->deadline timeo)
                                 device-wait-output!
                                 (lambda (dev) (socket-device-getsockopt dev SOL_SOCKET.SO_ERROR))
                                 socket-device-getpeername)
            sock))))))

(def (socket-listen (addr     : EndpointAddress)
                    (type     : :fixnum)
                    (proto    : :fixnum)
                    (backlog  : :fixnum)
                    (sockopts : (AList SockOpt :t)))
  => SocketDevice
  (let (domain
        (case addr.domain
          ((inet4) AF_INET)
          ((inet6) AF_INET6)
          ((unix)  AF_UNIX)
          (else
           (raise-bad-argument stream-listen "bad address domain" address: addr))))
    ;; Finish address allocation/validation before acquiring a socket device.
    (let* ((sa   (address->sockaddr addr))
           (sock (open-server-socket-device domain type proto)))
      (begin0
          (with-error-device-close sock
            (for-each
              (lambda (kv)
                (socket-device-setsockopt sock (car kv) (cdr kv)))
              sockopts)
            (socket-device-bind   sock sa)
            (socket-device-listen sock backlog)
            sock)))))
