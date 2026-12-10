(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Results are compared with equal?, which works for strings and for the
;; 'implement-me! placeholder (string=? would fail with an error on a symbol).

(define task-1
  `((test-success "1. info level" equal? log-level '("[INFO]: Operation completed") "INFO")
    (test-success "1. warning level" equal? log-level '("[WARNING]: Disk almost full") "WARNING")
    (test-success "1. error level" equal? log-level '("[ERROR]: Invalid operation") "ERROR")
    (test-success "1. level of a short message" equal? log-level '("[INFO]: OK") "INFO")))

(define task-2
  `((test-success "2. info message" equal? message '("[INFO]: Operation completed") "Operation completed")
    (test-success "2. warning message" equal? message '("[WARNING]: Disk almost full") "Disk almost full")
    (test-success "2. error message" equal? message '("[ERROR]: Invalid operation") "Invalid operation")
    (test-success "2. message with a colon" equal? message '("[ERROR]: Stack overflow: too deep") "Stack overflow: too deep")
    (test-success "2. message with quotes" equal? message '("[INFO]: User said \"hi\"") "User said \"hi\"")))

(define task-3
  `((test-success "3. reformat info" equal? reformat '("[INFO]: Operation completed") "Operation completed (info)")
    (test-success "3. reformat warning" equal? reformat '("[WARNING]: Disk almost full") "Disk almost full (warning)")
    (test-success "3. reformat error" equal? reformat '("[ERROR]: Invalid operation") "Invalid operation (error)")
    (test-success "3. reformat a short message" equal? reformat '("[INFO]: OK") "OK (info)")))

(define task-4
  `((test-success "4. short format of info" equal? short-format '("[INFO]: Operation completed") "1:Operation completed")
    (test-success "4. short format of warning" equal? short-format '("[WARNING]: Disk almost full") "2:Disk almost full")
    (test-success "4. short format of error" equal? short-format '("[ERROR]: Invalid operation") "3:Invalid operation")
    (test-success "4. short format keeps a colon in the message" equal? short-format '("[ERROR]: Stack overflow: too deep") "3:Stack overflow: too deep")))

(define task-5
  `((test-success "5. long format of info" equal? long-format '("1:Operation completed") "[INFO]: Operation completed")
    (test-success "5. long format of warning" equal? long-format '("2:Disk almost full") "[WARNING]: Disk almost full")
    (test-success "5. long format of error" equal? long-format '("3:Invalid operation") "[ERROR]: Invalid operation")
    (test-success "5. long format keeps a colon in the message" equal? long-format '("2:Low memory: 5% free") "[WARNING]: Low memory: 5% free")))

(run-tasks-with-cli "log-levels.scm" (list task-1 task-2 task-3 task-4 task-5))
