(import (rnrs))

(define (get-card stack position)
  (vector-ref stack position))

(define (set-card! stack position card)
  (vector-set! stack position card))

(define (make-stack card count)
  (make-vector count card))

(define (enchant stack)
  (vector-map (lambda (card) (* card 2)) stack))

(define (swap-top-and-bottom! stack)
  (let* ((top (- (vector-length stack) 1))
         (top-card (vector-ref stack top)))
    (vector-set! stack top (vector-ref stack 0))
    (vector-set! stack 0 top-card)))

(define (find-card stack card)
  (let loop ((position 0))
    (cond ((= position (vector-length stack)) #f)
          ((= (vector-ref stack position) card) position)
          (else (loop (+ position 1))))))

(define (stack-total stack)
  (apply + (vector->list stack)))
