(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Results are compared with equal?, which works for strings and for the
;; 'implement-me! placeholder (string=? would fail with an error on a symbol).

(define task-1
  `((test-success "1. a letter is unchanged" equal? transform '(#\a) "a")
    (test-success "1. an underscore is unchanged" equal? transform '(#\_) "_")
    (test-success "1. a hyphen becomes an underscore" equal? transform '(#\-) "_")))

(define task-2
  `((test-success "2. a space is removed" equal? transform '(#\space) "")
    (test-success "2. a tab is removed" equal? transform '(#\tab) "")
    (test-success "2. a newline is removed" equal? transform '(#\newline) "")))

(define task-3
  `((test-success "3. an uppercase letter" equal? transform '(#\D) "-d")
    (test-success "3. an uppercase Greek letter" equal? transform '(#\Γ) "-γ")
    (test-success "3. a lowercase letter is unchanged" equal? transform '(#\d) "d")))

(define task-4
  `((test-success "4. a digit is removed" equal? transform '(#\4) "")
    (test-success "4. a zero is removed" equal? transform '(#\0) "")
    (test-success "4. a digit from another writing system is removed" equal? transform '(#\٣) "")))

(define task-5
  `((test-success "5. the first Greek lowercase letter" equal? transform '(#\α) "?")
    (test-success "5. a Greek lowercase letter" equal? transform '(#\β) "?")
    (test-success "5. the last Greek lowercase letter" equal? transform '(#\ω) "?")
    (test-success "5. a letter from another alphabet is unchanged" equal? transform '(#\ж) "ж")))

(define task-6
  `((test-success "6. an empty identifier" equal? clean '("") "")
    (test-success "6. letters with accents" equal? clean '("àḃç") "àḃç")
    (test-success "6. spaces in the middle" equal? clean '("my   id") "myid")
    (test-success "6. spaces at both ends" equal? clean '("   my   id  ") "myid")
    (test-success "6. camelCase" equal? clean '("myId") "my-id")
    (test-success "6. kebab-case" equal? clean '("my-id") "my_id")
    (test-success "6. everything together" equal? clean '("9 cAbcĐ😀ω") "c-abc-đ😀?")
    (test-success "6. the example from the instructions" equal? clean '("  a2b Cd-ω😀  ") "ab-cd_?😀")))

(run-tasks-with-cli "squeaky-clean.scm" (list task-1 task-2 task-3 task-4 task-5 task-6))
