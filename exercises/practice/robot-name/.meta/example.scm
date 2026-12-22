(import (rnrs))

(define-record-type manufactured-robot
  (fields (mutable name)))

(define (make-robot)
  (make-manufactured-robot #f))

(define (random-letter)
  (integer->char (+ 65 (random 26))))

(define (random-digit)
  (integer->char (+ 48 (random 10))))

(define (random-name)
  (list->string (list
    (random-letter)
    (random-letter)
    (random-digit)
    (random-digit)
    (random-digit))))

(define robot-names (make-hashtable equal-hash equal?))

(define (unique-name)
  (let ((name (random-name)))
    (cond
      ((hashtable-contains? robot-names name)
        (unique-name))
      (else
        (hashtable-set! robot-names name #t)
        name))))

(define (robot-name robot)
  (or (manufactured-robot-name robot)
    (let ((name (unique-name)))
      (manufactured-robot-name-set! robot name)
      name)))

(define (reset-robot! robot)
  (manufactured-robot-name-set! robot #f))
