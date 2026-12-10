(import (rnrs))

(define new-list
  '())

(define existing-list
  '("Scheme" "Clojure" "Haskell"))

(define (add-language language languages)
  (cons language languages))

(define (first-language languages)
  (car languages))

(define (remove-language languages)
  (cdr languages))

(define (count-languages languages)
  (length languages))

(define (reverse-list languages)
  (reverse languages))

(define (learning? language languages)
  (if (member language languages) #t #f))
