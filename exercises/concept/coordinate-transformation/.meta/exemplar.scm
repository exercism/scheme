(import (rnrs))

(define (translate2d dx dy)
  (lambda (x y)
    (list (+ x dx) (+ y dy))))

(define (scale2d sx sy)
  (lambda (x y)
    (list (* x sx) (* y sy))))

(define (compose-transform f g)
  (lambda (x y)
    (let ((first-result (f x y)))
      (g (car first-result) (cadr first-result)))))

(define (bounded-transform f width height)
  (lambda (x y)
    (let* ((result (f x y))
           (new-x (car result))
           (new-y (cadr result)))
      (if (and (<= 0 new-x width)
               (<= 0 new-y height))
          result
          (list x y)))))
