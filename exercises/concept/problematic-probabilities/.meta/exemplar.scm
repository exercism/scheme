(import (rnrs))

(define (success-ratios successes trials)
  (map / successes trials))

(define (probabilities successes trials)
  (map inexact (success-ratios successes trials)))

(define (mean numbers)
  (/ (apply + numbers) (length numbers)))

(define (check-mean successes trials)
  (let ((exact-mean (mean (success-ratios successes trials)))
        (float-mean (mean (probabilities successes trials))))
    (if (= (inexact exact-mean) float-mean)
        #t
        exact-mean)))

(define (check-probability successes trials)
  (let ((exact-product (apply * (success-ratios successes trials)))
        (float-product (apply * (probabilities successes trials))))
    (if (= (inexact exact-product) float-product)
        #t
        exact-product)))

(define (simplest-ratio probability tolerance)
  (rationalize (exact probability) tolerance))
