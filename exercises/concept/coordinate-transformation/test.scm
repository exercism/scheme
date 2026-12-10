(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Each task returns a procedure, so each test calls the procedure that the
;; solution returns.
;; call-if-procedure passes 'implement-me! through unchanged, so an
;; unfinished task reports "actual: implement-me!" rather than an error.

(define (call-if-procedure f x y)
  (if (procedure? f) (f x y) f))

;; Transforms written here, so that tasks 3 and 4 do not depend on tasks 1 and 2.
(define (move-right-2 x y) (list (+ x 2) y))
(define (double x y) (list (* 2 x) (* 2 y)))
(define (move-left-5 x y) (list (- x 5) y))
(define (move-down-5 x y) (list x (- y 5)))

(define task-1
  `((test-success "1. returns a procedure" eq?
                  (lambda (dx dy) (procedure? (translate2d dx dy))) '(2 0) #t)
    (test-success "1. move right" equal?
                  (lambda (x y) (call-if-procedure (translate2d 2 0) x y)) '(4 8) '(6 8))
    (test-success "1. move left and down" equal?
                  (lambda (x y) (call-if-procedure (translate2d -1 3) x y)) '(0 0) '(-1 3))
    (test-success "1. no movement" equal?
                  (lambda (x y) (call-if-procedure (translate2d 0 0) x y)) '(5 5) '(5 5))))

(define task-2
  `((test-success "2. returns a procedure" eq?
                  (lambda (sx sy) (procedure? (scale2d sx sy))) '(2 2) #t)
    (test-success "2. double both" equal?
                  (lambda (x y) (call-if-procedure (scale2d 2 2) x y)) '(6 -3) '(12 -6))
    (test-success "2. scale each direction differently" equal?
                  (lambda (x y) (call-if-procedure (scale2d 1/2 3) x y)) '(4 1) '(2 3))
    (test-success "2. no scaling" equal?
                  (lambda (x y) (call-if-procedure (scale2d 1 1) x y)) '(7 8) '(7 8))))

(define task-3
  `((test-success "3. returns a procedure" eq?
                  (lambda () (procedure? (compose-transform move-right-2 double))) '() #t)
    (test-success "3. move, then double" equal?
                  (lambda (x y) (call-if-procedure (compose-transform move-right-2 double) x y)) '(0 1) '(4 2))
    (test-success "3. double, then move" equal?
                  (lambda (x y) (call-if-procedure (compose-transform double move-right-2) x y)) '(0 1) '(2 2))
    (test-success "3. move twice" equal?
                  (lambda (x y) (call-if-procedure (compose-transform move-right-2 move-right-2) x y)) '(0 0) '(4 0))))

(define task-4
  `((test-success "4. returns a procedure" eq?
                  (lambda () (procedure? (bounded-transform double 10 10))) '() #t)
    (test-success "4. a move that stays on the canvas" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-right-2 10 10) x y)) '(3 4) '(5 4))
    (test-success "4. a move to the edge of the canvas" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-right-2 10 10) x y)) '(8 4) '(10 4))
    (test-success "4. a move to the left edge of the canvas" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-left-5 10 10) x y)) '(5 2) '(0 2))
    (test-success "4. a move off the right of the canvas" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-right-2 10 10) x y)) '(9 4) '(9 4))
    (test-success "4. a move off the left of the canvas" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-left-5 10 10) x y)) '(2 2) '(2 2))
    (test-success "4. a move below 0 along y" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform move-down-5 10 10) x y)) '(2 2) '(2 2))
    (test-success "4. a scale past the height along y" equal?
                  (lambda (x y) (call-if-procedure (bounded-transform double 20 10) x y)) '(3 6) '(3 6))))

(run-tasks-with-cli "coordinate-transformation.scm" (list task-1 task-2 task-3 task-4))
