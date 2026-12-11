(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Task 2 sorts a vector in place, so its tests make a fresh vector, call
;; the solution, and return the vector itself.

(define task-1
  `((test-success "1. sort quantities, largest first" equal? sort-quantities
                  '((8 9 5 6)) '(9 8 6 5))
    (test-success "1. equal quantities" equal? sort-quantities
                  '((3 1 3 2)) '(3 3 2 1))
    (test-success "1. a single quantity" equal? sort-quantities
                  '((7)) '(7))
    (test-success "1. no quantities" equal? sort-quantities
                  '(()) '())
    (test-success "1. a new list, with the original unchanged" equal?
                  (lambda () (let* ((quantities (list 8 9 5 6))
                                    (sorted (sort-quantities quantities)))
                               (list sorted quantities)))
                  '() '((9 8 6 5) (8 9 5 6)))))

(define task-2
  `((test-success "2. sort quantities in place, largest first" equal?
                  (lambda () (let ((quantities (vector 8 9 5 6)))
                               (sort-quantities! quantities)
                               quantities))
                  '() '#(9 8 6 5))
    (test-success "2. equal quantities" equal?
                  (lambda () (let ((quantities (vector 3 1 3 2)))
                               (sort-quantities! quantities)
                               quantities))
                  '() '#(3 3 2 1))
    (test-success "2. already sorted" equal?
                  (lambda () (let ((quantities (vector 9 5 1)))
                               (sort-quantities! quantities)
                               quantities))
                  '() '#(9 5 1))
    (test-success "2. no quantities" equal?
                  (lambda () (let ((quantities (vector)))
                               (sort-quantities! quantities)
                               quantities))
                  '() '#())))

(define task-3
  `((test-success "3. orders of different sizes" equal? sort-orders
                  '((("a" . 2) ("b" . 7) ("c" . 4)))
                  '(("b" . 7) ("c" . 4) ("a" . 2)))
    (test-success "3. a tie is broken by customer name" equal? sort-orders
                  '((("b" . 3) ("a" . 3) ("c" . 5) ("d" . 1)))
                  '(("c" . 5) ("a" . 3) ("b" . 3) ("d" . 1)))
    (test-success "3. the example from the instructions" equal? sort-orders
                  '((("bob" . 3) ("ann" . 3) ("cy" . 5)))
                  '(("cy" . 5) ("ann" . 3) ("bob" . 3)))
    (test-success "3. a tie already in order" equal? sort-orders
                  '((("ann" . 2) ("bob" . 2)))
                  '(("ann" . 2) ("bob" . 2)))
    (test-success "3. a three-way tie" equal? sort-orders
                  '((("mia" . 4) ("zoe" . 4) ("ada" . 4)))
                  '(("ada" . 4) ("mia" . 4) ("zoe" . 4)))
    (test-success "3. no orders" equal? sort-orders
                  '(()) '())))

(define task-4
  `((test-success "4. the production schedule" equal? production-schedule
                  '((("b" . 3) ("a" . 3) ("c" . 5) ("d" . 1)))
                  '("c" "a" "b" "d"))
    (test-success "4. empty orders are skipped" equal? production-schedule
                  '((("b" . 3) ("a" . 0) ("c" . 5) ("d" . 0)))
                  '("c" "b"))
    (test-success "4. the example from the instructions" equal? production-schedule
                  '((("bob" . 3) ("ann" . 0) ("cy" . 5) ("dee" . 3)))
                  '("cy" "bob" "dee"))
    (test-success "4. only empty orders" equal? production-schedule
                  '((("a" . 0) ("b" . 0)))
                  '())
    (test-success "4. no orders" equal? production-schedule
                  '(()) '())))

(run-tasks-with-cli "ordering-ordeal.scm" (list task-1 task-2 task-3 task-4))
