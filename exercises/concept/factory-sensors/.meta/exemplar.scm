(import (rnrs))

(define (humidity-check humidity)
  (if (> humidity 70)
      (error 'humidity-check "humidity level too high" humidity)
      #t))

(define (temperature-check temperature)
  (cond ((not temperature)
         (assertion-violation 'temperature-check "sensor is broken" temperature))
        ((> temperature 500)
         (error 'temperature-check "overheating detected" temperature))
        (else #t)))

(define-record-type machine-error
  (fields humidity-problem temperature-problem))

(define (find-humidity-problem humidity)
  (guard (e ((error? e) 'humidity-too-high))
    (humidity-check humidity)
    #f))

(define (find-temperature-problem temperature)
  (guard (e ((assertion-violation? e) 'sensor-broken)
            ((error? e) 'overheating))
    (temperature-check temperature)
    #f))

(define (machine-monitor humidity temperature)
  (let ((humidity-problem (find-humidity-problem humidity))
        (temperature-problem (find-temperature-problem temperature)))
    (if (or humidity-problem temperature-problem)
        (raise (make-machine-error humidity-problem temperature-problem))
        #t)))
