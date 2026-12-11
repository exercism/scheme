(import (rnrs))

(define (shift-back value amount)
  (bitwise-arithmetic-shift-right value amount))

(define (set-bits value mask)
  (bitwise-ior value mask))

(define (flip-bits value mask)
  (bitwise-xor value mask))

(define (clear-bits value mask)
  (bitwise-and value (bitwise-not mask)))

(define (bit-on? value position)
  (bitwise-bit-set? value position))
