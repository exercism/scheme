(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Every result is an exact integer, so the tests compare with equal?,
;; which fails for an inexact result such as 2.0, and for 'implement-me!.

(define task-1
  `((test-success "1. three layers, ten minutes in" equal? remaining-time '(3 10) 36)
    (test-success "1. one layer, just started" equal? remaining-time '(1 0) 42)
    (test-success "1. two layers, twenty minutes in" equal? remaining-time '(2 20) 24)
    (test-success "1. five layers, just ready" equal? remaining-time '(5 50) 0)))

(define task-2
  `((test-success "2. one layer uses part of one jar" equal? leftover-sauce '(1) 250)
    (test-success "2. two layers use most of one jar" equal? leftover-sauce '(2) 100)
    (test-success "2. three layers need two jars" equal? leftover-sauce '(3) 350)
    (test-success "2. eight layers use exactly three jars" equal? leftover-sauce '(8) 0)
    (test-success "2. nine layers need four jars" equal? leftover-sauce '(9) 250)))

(define task-3
  `((test-success "3. one layer" equal? shopping-cost '(1) 550)
    (test-success "3. three layers" equal? shopping-cost '(3) 850)
    (test-success "3. four layers use exactly one pack of noodles" equal? shopping-cost '(4) 850)
    (test-success "3. five layers need two packs of noodles" equal? shopping-cost '(5) 1100)
    (test-success "3. eight layers" equal? shopping-cost '(8) 1400)))

(run-tasks-with-cli "marios-marvellous-lasagna.scm" (list task-1 task-2 task-3))
