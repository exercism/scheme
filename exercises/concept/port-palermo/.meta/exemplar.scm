(import (rnrs))

(define palermo-identifier 'PALE)

(define (port-identifier name)
  (string->symbol (string-upcase (substring name 0 4))))

(define (ship-cargo ship-id)
  (string->symbol (substring (symbol->string ship-id) 0 3)))

(define (terminal ship-id)
  (if (or (eq? (ship-cargo ship-id) 'OIL)
          (eq? (ship-cargo ship-id) 'GAS))
      'A
      'B))

(define (valid-identifier? value)
  (and (symbol? value)
       (= (string-length (symbol->string value)) 4)
       (string=? (symbol->string value)
                 (string-upcase (symbol->string value)))))
