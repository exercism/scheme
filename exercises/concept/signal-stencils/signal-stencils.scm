(import (rnrs))

;; Each macro below has one placeholder clause.
;; Its pattern, (_ . anything), matches every use of the macro,
;; so the tests can run before you write it.
;; Replace it with your own clauses.

(define-syntax twice
  (syntax-rules ()
    ((_ . anything) 'implement-me!)))

(define-syntax collect
  (syntax-rules ()
    ((_ . anything) 'implement-me!)))

(define-syntax chain
  (syntax-rules ()
    ((_ . anything) 'implement-me!)))

(define-syntax signal-case
  (syntax-rules ()
    ((_ . anything) 'implement-me!)))
