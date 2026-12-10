(import (rnrs))

(define expected-bake-time 60)

(define (preparation-time layers)
  (* 2 layers))

(define (remaining-time time-in-oven)
  (- expected-bake-time time-in-oven))

(define (total-working-time layers time-in-oven)
  (+ (preparation-time layers) time-in-oven))
