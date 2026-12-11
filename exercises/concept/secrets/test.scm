(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

(define task-1
  `((test-success "1. the example" = shift-back '(#b1001 2) #b0010)
    (test-success "1. shift back 8 by 2" = shift-back '(8 2) 2)
    (test-success "1. a large value" = shift-back '(2150633639 3) 268829204)
    (test-success "1. no shift" = shift-back '(13 0) 13)
    (test-success "1. every bit shifted off" = shift-back '(7 3) 0)))

(define task-2
  `((test-success "2. the example" = set-bits '(#b0110 #b0101) #b0111)
    (test-success "2. set bits in 5" = set-bits '(5 3) 7)
    (test-success "2. a larger value" = set-bits '(5652 26150) 30262)
    (test-success "2. an empty mask" = set-bits '(13 0) 13)
    (test-success "2. bits already set" = set-bits '(#b1111 #b0101) #b1111)))

(define task-3
  `((test-success "3. the example" = flip-bits '(#b1100 #b0101) #b1001)
    (test-success "3. flip bits in 5" = flip-bits '(5 11) 14)
    (test-success "3. a larger value" = flip-bits '(38460 15471) 43603)
    (test-success "3. an empty mask" = flip-bits '(13 0) 13)
    (test-success "3. flip every bit" = flip-bits '(#b1010 #b1111) #b0101)))

(define task-4
  `((test-success "4. the example" = clear-bits '(#b0110 #b0101) #b0010)
    (test-success "4. clear bits in 5" = clear-bits '(5 11) 4)
    (test-success "4. a mask wider than the value" = clear-bits '(90 240) 10)
    (test-success "4. an empty mask" = clear-bits '(13 0) 13)
    (test-success "4. bits already clear" = clear-bits '(#b1000 #b0011) #b1000)))

(define task-5
  `((test-success "5. a bit that is on" eq? bit-on? '(#b1010 1) #t)
    (test-success "5. a bit that is off" eq? bit-on? '(#b1010 0) #f)
    (test-success "5. the highest bit" eq? bit-on? '(#b1010 3) #t)
    (test-success "5. beyond the highest bit" eq? bit-on? '(#b1010 10) #f)
    (test-success "5. zero has no bits on" eq? bit-on? '(0 0) #f)))

(run-tasks-with-cli "secrets.scm" (list task-1 task-2 task-3 task-4 task-5))
