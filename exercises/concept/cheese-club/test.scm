(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

(define customers
  '(("c1" (2 3 5 1 1))
    ("c2" (1 1 5 5 1))
    ("c3" (4 5 5 3 2))
    ("c4" (5 5 1 1 5))))

(define task-1
  `((test-success "1. ratings of only 1 and 5" eq? emphatic? '((1 5 5 1 5)) #t)
    (test-success "1. ratings with nuance" eq? emphatic? '((2 3 4 4 1)) #f)
    (test-success "1. only one rating that is not 1 or 5" eq? emphatic? '((1 5 3 5 1)) #f)
    (test-success "1. all ratings of 1" eq? emphatic? '((1 1 1)) #t)
    (test-success "1. a single rating of 4" eq? emphatic? '((4)) #f)))

(define task-2
  `((test-success "2. some emphatic customers" equal? emphatics (list customers)
                  '(("c2" (1 1 5 5 1)) ("c4" (5 5 1 1 5))))
    (test-success "2. no emphatic customers" equal? emphatics
                  '((("c1" (2 3 5 1 1)) ("c3" (4 5 5 3 2)))) '())
    (test-success "2. every customer emphatic" equal? emphatics
                  '((("c2" (1 1 5 5 1)) ("c4" (5 5 1 1 5))))
                  '(("c2" (1 1 5 5 1)) ("c4" (5 5 1 1 5))))
    (test-success "2. no customers" equal? emphatics '(()) '())))

(define task-3
  `((test-success "3. mixed ratings" equal? to-binary '((1 1 5 5 1)) '(0 0 1 1 0))
    (test-success "3. all ratings of 5" equal? to-binary '((5 5 5)) '(1 1 1))
    (test-success "3. a single rating of 1" equal? to-binary '((1)) '(0))
    (test-success "3. no ratings" equal? to-binary '(()) '())))

(define task-4
  `((test-success "4. two customers" equal? to-binary-matrix
                  '(((1 1 5 5 1) (5 5 1 1 5)))
                  '((0 0 1 1 0) (1 1 0 0 1)))
    (test-success "4. one customer" equal? to-binary-matrix
                  '(((5 1 5))) '((1 0 1)))
    (test-success "4. three customers" equal? to-binary-matrix
                  '(((1 5) (5 5) (1 1)))
                  '((0 1) (1 1) (0 0)))
    (test-success "4. no customers" equal? to-binary-matrix '(()) '())))

(define task-5
  `((test-success "5. three customers" equal? cheese-scores
                  '(((0 0 1 1 0) (1 1 0 0 1) (1 0 1 0 1)))
                  '(2 1 2 1 2))
    (test-success "5. two customers" equal? cheese-scores
                  '(((0 0 1 1 0) (1 1 0 0 1)))
                  '(1 1 1 1 1))
    (test-success "5. one customer" equal? cheese-scores
                  '(((1 0 1))) '(1 0 1))
    (test-success "5. nobody likes any cheese" equal? cheese-scores
                  '(((0 0) (0 0) (0 0))) '(0 0))
    (test-success "5. a single cheese" equal? cheese-scores
                  '(((1) (1) (0) (1))) '(3))))

(run-tasks-with-cli "cheese-club.scm" (list task-1 task-2 task-3 task-4 task-5))
