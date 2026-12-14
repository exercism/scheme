(import (rnrs))

(define (cell matrix r c)
  (let ((rows (length matrix))
        (cols (length (car matrix))))
    (if (and (<= 0 r) (< r rows) (<= 0 c) (< c cols))
      (list-ref (list-ref matrix r) c)
      0)))

(define (tick-cell matrix r c)
  (let* ((count (apply + (map (lambda (i) (cell matrix (+ r (quotient i 3) -1) (+ c (remainder i 3) -1))) (iota 9))))
         (current (cell matrix r c))
         (neighbours (- count current)))
    (if (= 3 (logior neighbours current))
      1
      0)))

(define (tick-row matrix r)
  (let ((cols (length (car matrix))))
    (map (lambda (c) (tick-cell matrix r c)) (iota cols))))

(define (tick matrix)
  (if (null? matrix)
    '()
    (let ((rows (length matrix)))
      (map (lambda (r) (tick-row matrix r)) (iota rows)))))
