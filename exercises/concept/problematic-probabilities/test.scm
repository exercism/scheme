(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Results are compared with equal?, which tells exact and inexact numbers
;; apart: an inexact result never passes a test that expects a fraction.

(define task-1
  `((test-success "1. a single ratio" equal? success-ratios
                  '((2) (4)) '(1/2))
    (test-success "1. several ratios" equal? success-ratios
                  '((1 2 3 4) (2 3 4 5)) '(1/2 2/3 3/4 4/5))
    (test-success "1. ratios in lowest terms" equal? success-ratios
                  '((1 2 3) (4 5 6)) '(1/4 2/5 1/2))
    (test-success "1. whole-number ratios" equal? success-ratios
                  '((0 3) (5 3)) '(0 1))
    (test-success "1. no studies" equal? success-ratios
                  '(() ()) '())))

(define task-2
  `((test-success "2. a single probability" equal? probabilities
                  '((2) (4)) '(0.5))
    (test-success "2. several probabilities" equal? probabilities
                  '((1 2 3 4) (2 3 4 5)) '(0.5 0.6666666666666666 0.75 0.8))
    (test-success "2. more probabilities" equal? probabilities
                  '((1 2 3) (4 5 6)) '(0.25 0.4 0.5))
    (test-success "2. no studies" equal? probabilities
                  '(() ()) '())))

(define task-3
  `((test-success "3. the means agree" equal? check-mean
                  '((5 8 6 1 5) (11 16 17 22 18)) #t)
    (test-success "3. the means agree again" equal? check-mean
                  '((9 2 3 9 6) (23 10 15 23 10)) #t)
    (test-success "3. the means agree a third time" equal? check-mean
                  '((9 4 7 8 6) (22 22 11 17 12)) #t)
    (test-success "3. the means differ" equal? check-mean
                  '((7 8 1 4 1) (18 25 19 12 23)) 223853/983250)
    (test-success "3. the means differ again" equal? check-mean
                  '((6 3 1 1 1) (12 10 21 11 10)) 2399/11550)
    (test-success "3. the means differ a third time" equal? check-mean
                  '((6 5 9 8 9) (21 19 13 25 22)) 1873629/4754750)))

(define task-4
  `((test-success "4. the probabilities agree" equal? check-probability
                  '((4 2 4 3 2) (18 20 18 25 22)) #t)
    (test-success "4. the probabilities agree again" equal? check-probability
                  '((2 3 4 6 2) (14 24 24 16 23)) #t)
    (test-success "4. the probabilities agree a third time" equal? check-probability
                  '((2 9 4 4 5) (15 11 17 19 15)) #t)
    (test-success "4. the probabilities differ" equal? check-probability
                  '((6 2 2 9 8) (18 23 12 18 16)) 1/828)
    (test-success "4. the probabilities differ again" equal? check-probability
                  '((9 3 7 6 7) (11 17 13 13 17)) 7938/537251)
    (test-success "4. the probabilities differ a third time" equal? check-probability
                  '((9 8 5 4 3) (22 14 19 25 18)) 12/7315)))

(define task-5
  `((test-success "5. close to a third" equal? simplest-ratio
                  '(0.3 1/10) 1/3)
    (test-success "5. very close to a third" equal? simplest-ratio
                  '(0.333 1/100) 1/3)
    (test-success "5. close to two thirds" equal? simplest-ratio
                  '(0.66 1/100) 2/3)
    (test-success "5. a smaller denominator than expected" equal? simplest-ratio
                  '(0.1 1/20) 1/7)
    (test-success "5. no tolerance" equal? simplest-ratio
                  '(0.25 0) 1/4)
    (test-success "5. a tight tolerance" equal? simplest-ratio
                  '(0.7 1/100) 7/10)))

(run-tasks-with-cli "problematic-probabilities.scm" (list task-1 task-2 task-3 task-4 task-5))
