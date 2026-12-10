(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Tasks 2 and 5 change the stack they are given, so their tests make a new
;; stack with vector, call the procedure, and return the stack.
;; A quoted vector literal is a constant, so it is used only for stacks that
;; the procedure must not change.

(define task-1
  `((test-success "1. a card from the middle" equal? get-card '(#(1 2 4 1) 2) 4)
    (test-success "1. the bottom card" equal? get-card '(#(5 9 7 1) 0) 5)
    (test-success "1. the top card" equal? get-card '(#(5 9 7 1) 3) 1)
    (test-success "1. the only card" equal? get-card '(#(10) 0) 10)))

(define task-2
  `((test-success "2. exchange a card in the middle" equal?
                  (lambda ()
                    (let ((stack (vector 1 2 4 1)))
                      (set-card! stack 2 6)
                      stack))
                  '() '#(1 2 6 1))
    (test-success "2. exchange the bottom card" equal?
                  (lambda ()
                    (let ((stack (vector 5 9 7 1)))
                      (set-card! stack 0 3)
                      stack))
                  '() '#(3 9 7 1))
    (test-success "2. exchange the top card" equal?
                  (lambda ()
                    (let ((stack (vector 5 9 7 1)))
                      (set-card! stack 3 8)
                      stack))
                  '() '#(5 9 7 8))
    (test-success "2. exchange the only card" equal?
                  (lambda ()
                    (let ((stack (vector 2)))
                      (set-card! stack 0 9)
                      stack))
                  '() '#(9))))

(define task-3
  `((test-success "3. a stack of three cards" equal? make-stack '(7 3) '#(7 7 7))
    (test-success "3. a stack of one card" equal? make-stack '(10 1) '#(10))
    (test-success "3. a stack of no cards" equal? make-stack '(4 0) '#())))

(define task-4
  `((test-success "4. enchant a stack" equal? enchant '(#(1 2 4 1)) '#(2 4 8 2))
    (test-success "4. enchant a single card" equal? enchant '(#(5)) '#(10))
    (test-success "4. enchant an empty stack" equal? enchant '(#()) '#())
    (test-success "4. the original stack is unchanged" equal?
                  (lambda ()
                    (let ((stack (vector 3 1 4)))
                      (enchant stack)
                      stack))
                  '() '#(3 1 4))))

(define task-5
  `((test-success "5. swap the top and bottom cards" equal?
                  (lambda ()
                    (let ((stack (vector 5 9 7 1)))
                      (swap-top-and-bottom! stack)
                      stack))
                  '() '#(1 9 7 5))
    (test-success "5. swap two cards" equal?
                  (lambda ()
                    (let ((stack (vector 3 8)))
                      (swap-top-and-bottom! stack)
                      stack))
                  '() '#(8 3))
    (test-success "5. a single card stays where it is" equal?
                  (lambda ()
                    (let ((stack (vector 6)))
                      (swap-top-and-bottom! stack)
                      stack))
                  '() '#(6))
    (test-success "5. the cards in between do not move" equal?
                  (lambda ()
                    (let ((stack (vector 1 2 3 4 5 6)))
                      (swap-top-and-bottom! stack)
                      stack))
                  '() '#(6 2 3 4 5 1))))

(define task-6
  `((test-success "6. a card in the middle" equal? find-card '(#(5 9 7 1) 7) 2)
    (test-success "6. the bottom card" equal? find-card '(#(5 9 7 1) 5) 0)
    (test-success "6. the top card" equal? find-card '(#(5 9 7 1) 1) 3)
    (test-success "6. the first of several copies" equal? find-card '(#(2 4 6 4) 4) 1)
    (test-success "6. a card that is not there" equal? find-card '(#(5 9 7 1) 10) #f)
    (test-success "6. an empty stack" equal? find-card '(#() 3) #f)))

(define task-7
  `((test-success "7. add up a stack" equal? stack-total '(#(1 2 4 1)) 8)
    (test-success "7. a single card" equal? stack-total '(#(10)) 10)
    (test-success "7. an empty stack" equal? stack-total '(#()) 0)))

(run-tasks-with-cli "elyses-enchantments.scm" (list task-1 task-2 task-3 task-4 task-5 task-6 task-7))
