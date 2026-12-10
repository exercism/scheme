(import (rnrs))

(define (emphatic? ratings)
  (for-all (lambda (rating) (or (= rating 1) (= rating 5)))
           ratings))

(define (emphatics customers)
  (filter (lambda (customer) (emphatic? (cadr customer)))
          customers))

(define (to-binary ratings)
  (map (lambda (rating) (if (= rating 1) 0 1))
       ratings))

(define (to-binary-matrix ratings-lists)
  (map to-binary ratings-lists))

(define (cheese-scores matrix)
  (apply map + matrix))
