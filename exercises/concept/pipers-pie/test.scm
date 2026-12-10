(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; pipers-pi must return an inexact number close to the expected value.
(define (close-to? actual expected)
  (and (number? actual)
       (inexact? actual)
       (< (abs (- actual expected)) 1e-10)))

(define task-1
  `((test-success "1. factorial of 0" = factorial '(0) 1)
    (test-success "1. factorial of 1" = factorial '(1) 1)
    (test-success "1. factorial of 4" = factorial '(4) 24)
    (test-success "1. factorial of 10" = factorial '(10) 3628800)
    (test-success "1. factorial of 25" = factorial '(25) 15511210043330985984000000)))

(define task-2
  `((test-success "2. double factorial of 0" = double-factorial '(0) 1)
    (test-success "2. double factorial of 1" = double-factorial '(1) 1)
    (test-success "2. double factorial of 5" = double-factorial '(5) 15)
    (test-success "2. double factorial of 6" = double-factorial '(6) 48)
    (test-success "2. double factorial of 9" = double-factorial '(9) 945)
    (test-success "2. double factorial of 30" = double-factorial '(30) 42849873690624000)))

(define task-3
  `((test-success "3. no terms after the first" close-to? pipers-pi '(0) 2.0)
    (test-success "3. one more term" close-to? pipers-pi '(1) 2.6666666666666665)
    (test-success "3. two more terms" close-to? pipers-pi '(2) 2.933333333333333)
    (test-success "3. ten more terms" close-to? pipers-pi '(10) 3.1411060216013778)
    (test-success "3. close to pi" close-to? pipers-pi '(50) 3.141592653589793)))

(run-tasks-with-cli "pipers-pie.scm" (list task-1 task-2 task-3))
