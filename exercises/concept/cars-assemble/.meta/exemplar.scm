(import (rnrs))

(define cars-per-hour-at-speed-1 221)

(define (success-rate speed)
  (cond ((= speed 0) 0.0)
        ((<= speed 4) 1.0)
        ((<= speed 8) 0.9)
        ((= speed 9) 0.8)
        (else 0.77)))

(define (production-rate-per-hour speed)
  (* cars-per-hour-at-speed-1 speed (success-rate speed)))

(define (working-items-per-minute speed)
  (/ (production-rate-per-hour speed) 60))
