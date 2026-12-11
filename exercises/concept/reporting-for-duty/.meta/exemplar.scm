(import (rnrs))

(define (format-quarter-value quarter value)
  (call-with-string-output-port
    (lambda (port)
      (display "The value " port)
      (display quarter port)
      (display " quarter: " port)
      (display value port))))

(define (format-two-quarters port quarter1 value1 quarter2 value2)
  (newline port)
  (display (format-quarter-value quarter1 value1) port)
  (newline port)
  (display (format-quarter-value quarter2 value2) port)
  (newline port))

(define (format-two-quarters-for-reading port quarter1 value1 quarter2 value2)
  (write (list (format-quarter-value quarter1 value1)
               (format-quarter-value quarter2 value2))
         port))

(define (read-two-quarters report)
  (read (open-string-input-port report)))
