(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; A macro cannot be passed to a test as a procedure, so each test quotes a
;; use of the macro, and run-macro returns a procedure that evaluates it.
;; The macro is expanded only when the test runs, so a use that matches none
;; of its patterns fails that one test, rather than stopping every test.
;; Some tests collect what the code prints with a string port, to count how
;; many times an expression was evaluated.

(define (run-macro form)
  (lambda () (eval form (interaction-environment))))

(define task-1
  `((test-success "1. evaluates the expression twice" string=?
                  (run-macro '(call-with-string-output-port
                               (lambda (port) (twice (display "beep " port)))))
                  '() "beep beep ")
    (test-success "1. returns the value of the expression" =
                  (run-macro '(twice (+ 1 2)))
                  '() 3)
    (test-success "1. twice twice is four times" string=?
                  (run-macro '(call-with-string-output-port
                               (lambda (port) (twice (twice (display "x" port))))))
                  '() "xxxx")))

(define task-2
  `((test-success "2. the example" equal?
                  (run-macro '(collect (x 1 2 3) (* x x)))
                  '() '(1 4 9))
    (test-success "2. no values" equal?
                  (run-macro '(collect (n) n))
                  '() '())
    (test-success "2. another name" equal?
                  (run-macro '(collect (word "red" "green") (string-append word "!")))
                  '() '("red!" "green!"))
    (test-success "2. values are expressions" equal?
                  (run-macro '(collect (x (+ 1 1) (* 2 3)) (- x)))
                  '() '(-2 -6))
    (test-success "2. the name is used more than once" equal?
                  (run-macro '(collect (n 1 2 3) (list n n)))
                  '() '((1 1) (2 2) (3 3)))))

(define task-3
  `((test-success "3. the example" =
                  (run-macro '(chain 5 (+ 1) (* 2) (- 1)))
                  '() 11)
    (test-success "3. no steps" =
                  (run-macro '(chain 5))
                  '() 5)
    (test-success "3. the value goes first" =
                  (run-macro '(chain 2 (expt 3)))
                  '() 8)
    (test-success "3. a step with no other arguments" equal?
                  (run-macro '(chain '(1 2) (append '(3)) (reverse)))
                  '() '(3 2 1))
    (test-success "3. a step with several arguments" =
                  (run-macro '(chain 10 (- 3 2) (* 2 2)))
                  '() 20)))

(define task-4
  `((test-success "4. the example" eq?
                  (run-macro '(signal-case 2 (1 'red) (2 'amber) (3 'green) (otherwise 'off)))
                  '() 'amber)
    (test-success "4. no match" eq?
                  (run-macro '(signal-case 9 (1 'red) (2 'amber) (3 'green) (otherwise 'off)))
                  '() 'off)
    (test-success "4. only otherwise" eq?
                  (run-macro '(signal-case 7 (otherwise 'none)))
                  '() 'none)
    (test-success "4. the first match wins" eq?
                  (run-macro '(signal-case 1 (1 'first) (1 'second) (otherwise 'none)))
                  '() 'first)
    (test-success "4. the code is an expression" eq?
                  (run-macro '(signal-case (+ 1 2) (1 'red) (2 'amber) (3 'green) (otherwise 'off)))
                  '() 'green)
    (test-success "4. only the matching result is evaluated" eq?
                  (run-macro '(signal-case 1 (1 'ok) (2 (car '())) (otherwise (car '()))))
                  '() 'ok)
    (test-success "4. the code is evaluated only once" string=?
                  (run-macro '(call-with-string-output-port
                               (lambda (port)
                                 (signal-case (begin (display "read " port) 3)
                                   (1 'red) (2 'amber) (3 'green) (otherwise 'off)))))
                  '() "read ")
    (test-error "4. the last clause must be otherwise"
                (run-macro '(signal-case 2 (1 'red) (2 'amber)))
                '())))

(run-tasks-with-cli "signal-stencils.scm" (list task-1 task-2 task-3 task-4))
