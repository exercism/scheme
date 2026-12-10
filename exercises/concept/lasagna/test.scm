(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

(define task-1
  `((test-success "1. expected bake time" = expected-bake-time '() 60)))

(define task-2
  `((test-success "2. preparation time for one layer" = preparation-time '(1) 2)
    (test-success "2. preparation time for no layers" = preparation-time '(0) 0)
    (test-success "2. preparation time for two layers" = preparation-time '(2) 4)
    (test-success "2. preparation time for four layers" = preparation-time '(4) 8)
    (test-success "2. preparation time for eight layers" = preparation-time '(8) 16)))

(define task-3
  `((test-success "3. remaining time after 30 minutes" = remaining-time '(30) 30)
    (test-success "3. remaining time after 50 minutes" = remaining-time '(50) 10)
    (test-success "3. remaining time after 60 minutes" = remaining-time '(60) 0)))

(define task-4
  `((test-success "4. total working time for one layer, 30 minutes in oven" = total-working-time '(1 30) 32)
    (test-success "4. total working time for three layers, 20 minutes in oven" = total-working-time '(3 20) 26)
    (test-success "4. total working time for four layers, 8 minutes in oven" = total-working-time '(4 8) 16)))

(run-tasks-with-cli "lasagna.scm" (list task-1 task-2 task-3 task-4))
