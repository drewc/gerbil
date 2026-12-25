;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Ensemble Host protocol constants
(import (only-in :std/actor/proto !Error !Error:::init! actor-error-auth-required)
        (only-in ../auth AuthorizationRequired))
(export (struct-out !TransportAuthorizationError)
        actor:/ensemble/host/root
        proto:/ensemble/actor
        proto:/ensemble/host
        host-error-unknown-actor
        host-error-remote-unavailable
        host-error-unsupported-group)

;; Reserved Host service identity. A backing service actor is optional.
(def actor:/ensemble/host/root "/ensemble/host/root")

;; Actor transport is distinct from the Host delivery-error namespace.
(def proto:/ensemble/actor "/ensemble/actor/v0")

;; Protocol namespace for Host delivery errors.
(def proto:/ensemble/host "/ensemble/host/v0")

(def host-error-unknown-actor 0)
(def host-error-remote-unavailable 1)
(def host-error-unsupported-group 2)

;; Local reply from the sender to its waiting actor. The typed cause records
;; which transport operation failed before this request could be published.
(defstruct (!TransportAuthorizationError !Error)
  ((cause :- AuthorizationRequired))
  final: #t
  constructor: :init!)

(defmethod {:init! !TransportAuthorizationError}
  (lambda (self (cause : AuthorizationRequired))
    ;; The imported initializer writes message, code and protocol.
    (declare (pragma -Wno-constructor))
    (!Error:::init! self "authorization required" actor-error-auth-required proto:/ensemble/host)
    (set! self.cause cause)))
