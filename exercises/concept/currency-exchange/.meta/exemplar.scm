(import (rnrs))

(define (exchange-money budget exchange-rate)
  (/ budget exchange-rate))

(define (get-change budget exchanging-value)
  (- budget exchanging-value))

(define (get-value-of-bills denomination number-of-bills)
  (* denomination number-of-bills))

(define (get-number-of-bills amount denomination)
  (exact (floor (/ amount denomination))))

(define (get-leftover-of-bills amount denomination)
  (mod amount denomination))

(define (exchangeable-value budget exchange-rate spread denomination)
  (get-value-of-bills
   denomination
   (get-number-of-bills
    (exchange-money budget (* exchange-rate (+ 1 (/ spread 100))))
    denomination)))
