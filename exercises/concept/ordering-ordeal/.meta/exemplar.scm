(import (rnrs))

(define (sort-quantities quantities)
  (list-sort > quantities))

(define (sort-quantities! quantities)
  (vector-sort! > quantities))

(define (bigger-order? order-a order-b)
  (or (> (cdr order-a) (cdr order-b))
      (and (= (cdr order-a) (cdr order-b))
           (string<? (car order-a) (car order-b)))))

(define (sort-orders orders)
  (list-sort bigger-order? orders))

(define (production-schedule orders)
  (map car
       (sort-orders (filter (lambda (order) (> (cdr order) 0))
                            orders))))
