(import (rnrs))

(define (transform ch)
  (cond ((char=? ch #\-) "_")
        ((char-whitespace? ch) "")
        ((char-upper-case? ch) (list->string (list #\- (char-downcase ch))))
        ((char-numeric? ch) "")
        ((char<=? #\α ch #\ω) "?")
        (else (list->string (list ch)))))

(define (clean-chars chars)
  (if (null? chars)
      ""
      (string-append (transform (car chars))
                     (clean-chars (cdr chars)))))

(define (clean identifier)
  (clean-chars (string->list identifier)))
