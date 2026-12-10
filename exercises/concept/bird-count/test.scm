(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Expected lists are quoted, because each test is evaluated.

(define task-1
  `((test-success "1. today's count" equal? today '((2 5 1)) 2)
    (test-success "1. today's count when it is zero" equal? today '((0 5 1)) 0)
    (test-success "1. today's count with only one day" equal? today '((7)) 7)
    (test-success "1. no count for an empty list" eq? today '(()) #f)))

(define task-2
  `((test-success "2. increment today's count" equal? increment-day-count '((4 0 2)) '(5 0 2))
    (test-success "2. increment today's count from zero" equal? increment-day-count '((0 3)) '(1 3))
    (test-success "2. increment with only one day" equal? increment-day-count '((8)) '(9))
    (test-success "2. increment an empty list" equal? increment-day-count '(()) '(1))))

(define task-3
  `((test-success "3. a day without birds" eq? has-day-without-birds? '((2 0 4)) #t)
    (test-success "3. no day without birds" eq? has-day-without-birds? '((3 8 1 5)) #f)
    (test-success "3. today without birds" eq? has-day-without-birds? '((0 8 1 5)) #t)
    (test-success "3. only the oldest day without birds" eq? has-day-without-birds? '((3 8 1 0)) #t)
    (test-success "3. an empty list" eq? has-day-without-birds? '(()) #f)))

(define task-4
  `((test-success "4. total of several days" equal? total '((4 0 9 0 5)) 18)
    (test-success "4. total of one day" equal? total '((7)) 7)
    (test-success "4. total of days without birds" equal? total '((0 0 0)) 0)
    (test-success "4. total of an empty list" equal? total '(()) 0)))

(define task-5
  `((test-success "5. some busy days" equal? busy-days '((4 5 0 0 6)) 2)
    (test-success "5. no busy days" equal? busy-days '((4 3 0 0 1)) 0)
    (test-success "5. only busy days" equal? busy-days '((5 9 12 6)) 4)
    (test-success "5. exactly five birds is busy" equal? busy-days '((5)) 1)
    (test-success "5. no days at all" equal? busy-days '(()) 0)))

(define task-6
  `((test-success "6. fix several days" equal? fix-counts '((4 0 9)) '(5 1 10))
    (test-success "6. fix one day" equal? fix-counts '((0)) '(1))
    (test-success "6. fix a longer list" equal? fix-counts '((3 8 1 5 0 2)) '(4 9 2 6 1 3))
    (test-success "6. fix an empty list" equal? fix-counts '(()) '())))

(run-tasks-with-cli "bird-count.scm" (list task-1 task-2 task-3 task-4 task-5 task-6))
