(import (rnrs))

(define (factorial n)
  (let loop ((i n)
             (result 1))
    (if (<= i 1)
        result
        (loop (- i 1) (* i result)))))

(define (double-factorial n)
  (let loop ((i n)
             (result 1))
    (if (<= i 1)
        result
        (loop (- i 2) (* i result)))))

(define (pipers-pi limit)
  (let loop ((k 0)
             (total 0))
    (if (> k limit)
        (inexact (* 2 total))
        (loop (+ k 1)
              (+ total (/ (factorial k)
                          (double-factorial (+ (* 2 k) 1))))))))
