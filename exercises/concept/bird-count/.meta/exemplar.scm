(import (rnrs))

(define (today birds)
  (if (null? birds)
      #f
      (car birds)))

(define (increment-day-count birds)
  (if (null? birds)
      '(1)
      (cons (+ 1 (car birds)) (cdr birds))))

(define (has-day-without-birds? birds)
  (cond ((null? birds) #f)
        ((= 0 (car birds)) #t)
        (else (has-day-without-birds? (cdr birds)))))

(define (total birds)
  (if (null? birds)
      0
      (+ (car birds) (total (cdr birds)))))

(define (busy-days birds)
  (cond ((null? birds) 0)
        ((>= (car birds) 5) (+ 1 (busy-days (cdr birds))))
        (else (busy-days (cdr birds)))))

(define (fix-counts birds)
  (if (null? birds)
      '()
      (cons (+ 1 (car birds))
            (fix-counts (cdr birds)))))
