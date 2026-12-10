(import (rnrs))

(define (key-object-identity a b)
  (eq? a b))

(define (key-numbers a b)
  (eqv? a b))

(define (key-numbers-of-different-types a b)
  (= a b))

(define (key-characters a b)
  (char=? a b))

(define (key-characters-case-insensitively a b)
  (char-ci=? a b))

(define (key-strings a b)
  (string=? a b))

(define (key-strings-case-insensitively a b)
  (string-ci=? a b))

(define (key-pairs-of-symbols a b)
  (equal? a b))

(define (key-pairs-of-characters a b)
  (equal? a b))

(define (key-pairs-of-numbers a b)
  (equal? a b))

(define (key-pairs-of-characters-case-insensitively a b)
  (and (char-ci=? (car a) (car b))
       (char-ci=? (cdr a) (cdr b))))

(define (key-pairs-of-numbers-of-different-types a b)
  (and (= (car a) (car b))
       (= (cdr a) (cdr b))))

(define (key-vectors a b)
  (eq? a b))

(define (key-vectors-loosely a b)
  (and (= (vector-length a) (vector-length b))
       (for-all = (vector->list a) (vector->list b))))
