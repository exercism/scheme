(import (rnrs))

(define-syntax twice
  (syntax-rules ()
    ((_ expr) (begin expr expr))))

(define-syntax collect
  (syntax-rules ()
    ((_ (name value ...) body)
     (list (let ((name value)) body) ...))))

(define-syntax chain
  (syntax-rules ()
    ((_ value) value)
    ((_ value (f arg ...) step ...)
     (chain (f value arg ...) step ...))))

(define-syntax signal-case
  (syntax-rules (otherwise)
    ((_ code (value result) ... (otherwise default))
     (let ((signal code))
       (cond ((= signal value) result) ...
             (else default))))))
