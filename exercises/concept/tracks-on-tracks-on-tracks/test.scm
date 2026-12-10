(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

(define task-1
  `((test-success "1. new list is empty" equal? new-list '() '())))

(define task-2
  `((test-success "2. existing list" equal? existing-list '() '("Scheme" "Clojure" "Haskell"))))

(define task-3
  `((test-success "3. add a language to an empty list" equal? add-language '("Elm" ()) '("Elm"))
    (test-success "3. add a language to a list of one" equal? add-language '("Racket" ("Scheme")) '("Racket" "Scheme"))
    (test-success "3. add a language to the front of a longer list" equal? add-language
                  '("TypeScript" ("JavaScript" "CoffeeScript"))
                  '("TypeScript" "JavaScript" "CoffeeScript"))))

(define task-4
  `((test-success "4. first language of a list of one" equal? first-language '(("Prolog")) "Prolog")
    (test-success "4. first language of a list of two" equal? first-language '(("Haskell" "Python")) "Haskell")
    (test-success "4. first language of a longer list" equal? first-language '(("Common Lisp" "Racket" "Scheme")) "Common Lisp")))

(define task-5
  `((test-success "5. remove the only language" equal? remove-language '(("Prolog")) '())
    (test-success "5. remove the first of two languages" equal? remove-language '(("Haskell" "Python")) '("Python"))
    (test-success "5. remove the first of three languages" equal? remove-language
                  '(("Common Lisp" "Racket" "Scheme"))
                  '("Racket" "Scheme"))))

(define task-6
  `((test-success "6. count an empty list" equal? count-languages '(()) 0)
    (test-success "6. count a list of one" equal? count-languages '(("Scheme")) 1)
    (test-success "6. count a list of four" equal? count-languages '(("C#" "Racket" "Rust" "Ruby")) 4)))

(define task-7
  `((test-success "7. reverse an empty list" equal? reverse-list '(()) '())
    (test-success "7. reverse a list of one" equal? reverse-list '(("Scheme")) '("Scheme"))
    (test-success "7. reverse a list of four" equal? reverse-list
                  '(("Prolog" "C" "Idris" "Assembly"))
                  '("Assembly" "Idris" "C" "Prolog"))))

(define task-8
  `((test-success "8. not learning anything yet" eq? learning? '("Scheme" ()) #f)
    (test-success "8. learning the first language in the list" eq? learning? '("Scheme" ("Scheme" "Clojure" "Haskell")) #t)
    (test-success "8. learning a language in the middle of the list" eq? learning? '("Clojure" ("Scheme" "Clojure" "Haskell")) #t)
    (test-success "8. learning the last language in the list" eq? learning? '("Haskell" ("Scheme" "Clojure" "Haskell")) #t)
    (test-success "8. not learning a language" eq? learning? '("Cobol" ("Scheme" "Clojure" "Haskell")) #f)))

(run-tasks-with-cli "tracks-on-tracks-on-tracks.scm"
                    (list task-1 task-2 task-3 task-4 task-5 task-6 task-7 task-8))
