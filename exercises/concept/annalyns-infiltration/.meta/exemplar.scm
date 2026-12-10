(import (rnrs))

(define (can-fast-attack? knight-awake)
  (not knight-awake))

(define (can-spy? knight-awake archer-awake prisoner-awake)
  (or knight-awake archer-awake prisoner-awake))

(define (can-signal-prisoner? archer-awake prisoner-awake)
  (and prisoner-awake (not archer-awake)))

(define (can-free-prisoner? knight-awake archer-awake prisoner-awake dog-present)
  (or (and dog-present (not archer-awake))
      (and prisoner-awake (not knight-awake) (not archer-awake))))
