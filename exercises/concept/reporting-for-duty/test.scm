(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Tasks 2 and 3 write to a port, so their tests collect the output in a string.

(define task-1
  `((test-success "1. a decimal value" string=? format-quarter-value
                  '("last" 3.14) "The value last quarter: 3.14")
    (test-success "1. zero" string=? format-quarter-value
                  '("this" 0) "The value this quarter: 0")
    (test-success "1. a fraction" string=? format-quarter-value
                  '("first" 1/2) "The value first quarter: 1/2")
    (test-success "1. a list" string=? format-quarter-value
                  '("next" (1 2 3)) "The value next quarter: (1 2 3)")
    (test-success "1. a string, without quotes" string=? format-quarter-value
                  '("this" "high") "The value this quarter: high")
    (test-success "1. a string with quote marks" string=? format-quarter-value
                  '("previous" "say \"hi\"") "The value previous quarter: say \"hi\"")
    (test-success "1. a boolean" string=? format-quarter-value
                  '("ultimate" #f) "The value ultimate quarter: #f")))

(define task-2
  `((test-success "2. the example" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters port args))))
                  '("last" 3.14 "this" 0)
                  "\nThe value last quarter: 3.14\nThe value this quarter: 0\n")
    (test-success "2. negative and list values" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters port args))))
                  '("last" 5 "next" (-2 4))
                  "\nThe value last quarter: 5\nThe value next quarter: (-2 4)\n")
    (test-success "2. string values, without quotes" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters port args))))
                  '("penultimate" "low" "ultimate" "high")
                  "\nThe value penultimate quarter: low\nThe value ultimate quarter: high\n")))

(define task-3
  `((test-success "3. the example" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters-for-reading port args))))
                  '("last" 3.14 "this" 0)
                  "(\"The value last quarter: 3.14\" \"The value this quarter: 0\")")
    (test-success "3. negative and list values" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters-for-reading port args))))
                  '("last" 5 "next" (-2 4))
                  "(\"The value last quarter: 5\" \"The value next quarter: (-2 4)\")")
    (test-success "3. a value with quote marks" string=?
                  (lambda args
                    (call-with-string-output-port
                      (lambda (port) (apply format-two-quarters-for-reading port args))))
                  '("first" "say \"hi\"" "second" "bye")
                  "(\"The value first quarter: say \\\"hi\\\"\" \"The value second quarter: bye\")")))

(define task-4
  `((test-success "4. the example" equal? read-two-quarters
                  '("(\"The value last quarter: 3.14\" \"The value this quarter: 0\")")
                  '("The value last quarter: 3.14" "The value this quarter: 0"))
    (test-success "4. with spaces and newlines around it" equal? read-two-quarters
                  '("\n  (\"The value last quarter: 5\" \"The value next quarter: (-2 4)\")\n")
                  '("The value last quarter: 5" "The value next quarter: (-2 4)"))
    (test-success "4. a value with quote marks" equal? read-two-quarters
                  '("(\"The value first quarter: say \\\"hi\\\"\" \"The value second quarter: bye\")")
                  '("The value first quarter: say \"hi\"" "The value second quarter: bye"))))

(run-tasks-with-cli "reporting-for-duty.scm" (list task-1 task-2 task-3 task-4))
