(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Every combination of inputs is tested.
;; eq? passes only the booleans #t and #f, not other true values.

(define task-1
  `((test-success "1. knight awake" eq? can-fast-attack? '(#t) #f)
    (test-success "1. knight asleep" eq? can-fast-attack? '(#f) #t)))

(define task-2
  `((test-success "2. knight, archer and prisoner awake" eq? can-spy? '(#t #t #t) #t)
    (test-success "2. knight and archer awake, prisoner asleep" eq? can-spy? '(#t #t #f) #t)
    (test-success "2. knight and prisoner awake, archer asleep" eq? can-spy? '(#t #f #t) #t)
    (test-success "2. knight awake, archer and prisoner asleep" eq? can-spy? '(#t #f #f) #t)
    (test-success "2. archer and prisoner awake, knight asleep" eq? can-spy? '(#f #t #t) #t)
    (test-success "2. archer awake, knight and prisoner asleep" eq? can-spy? '(#f #t #f) #t)
    (test-success "2. prisoner awake, knight and archer asleep" eq? can-spy? '(#f #f #t) #t)
    (test-success "2. knight, archer and prisoner asleep" eq? can-spy? '(#f #f #f) #f)))

(define task-3
  `((test-success "3. archer and prisoner awake" eq? can-signal-prisoner? '(#t #t) #f)
    (test-success "3. archer awake, prisoner asleep" eq? can-signal-prisoner? '(#t #f) #f)
    (test-success "3. prisoner awake, archer asleep" eq? can-signal-prisoner? '(#f #t) #t)
    (test-success "3. archer and prisoner asleep" eq? can-signal-prisoner? '(#f #f) #f)))

(define task-4
  `((test-success "4. knight, archer and prisoner awake, dog present" eq? can-free-prisoner? '(#t #t #t #t) #f)
    (test-success "4. knight, archer and prisoner awake, no dog" eq? can-free-prisoner? '(#t #t #t #f) #f)
    (test-success "4. knight and archer awake, prisoner asleep, dog present" eq? can-free-prisoner? '(#t #t #f #t) #f)
    (test-success "4. knight and archer awake, prisoner asleep, no dog" eq? can-free-prisoner? '(#t #t #f #f) #f)
    (test-success "4. knight and prisoner awake, archer asleep, dog present" eq? can-free-prisoner? '(#t #f #t #t) #t)
    (test-success "4. knight and prisoner awake, archer asleep, no dog" eq? can-free-prisoner? '(#t #f #t #f) #f)
    (test-success "4. knight awake, archer and prisoner asleep, dog present" eq? can-free-prisoner? '(#t #f #f #t) #t)
    (test-success "4. knight awake, archer and prisoner asleep, no dog" eq? can-free-prisoner? '(#t #f #f #f) #f)
    (test-success "4. archer and prisoner awake, knight asleep, dog present" eq? can-free-prisoner? '(#f #t #t #t) #f)
    (test-success "4. archer and prisoner awake, knight asleep, no dog" eq? can-free-prisoner? '(#f #t #t #f) #f)
    (test-success "4. archer awake, knight and prisoner asleep, dog present" eq? can-free-prisoner? '(#f #t #f #t) #f)
    (test-success "4. archer awake, knight and prisoner asleep, no dog" eq? can-free-prisoner? '(#f #t #f #f) #f)
    (test-success "4. prisoner awake, knight and archer asleep, dog present" eq? can-free-prisoner? '(#f #f #t #t) #t)
    (test-success "4. prisoner awake, knight and archer asleep, no dog" eq? can-free-prisoner? '(#f #f #t #f) #t)
    (test-success "4. knight, archer and prisoner asleep, dog present" eq? can-free-prisoner? '(#f #f #f #t) #t)
    (test-success "4. knight, archer and prisoner asleep, no dog" eq? can-free-prisoner? '(#f #f #f #f) #f)))

(run-tasks-with-cli "annalyns-infiltration.scm" (list task-1 task-2 task-3 task-4))
