(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Every key must return #t or #f, so results are compared with eq?.

;; Tests that need two separate objects with the same contents make them
;; with string-copy, list or vector, so that they cannot be the same object.
;; Likewise, the inexact and large numbers in task 2 are computed separately:
;; Guile can make two equal quoted numbers the same object, so that eq? would
;; pass the test.

(define task-1
  `((test-success "1. the same string" eq?
                  (lambda () (let ((s (string-copy "pizza"))) (key-object-identity s s)))
                  '() #t)
    (test-success "1. two strings with the same characters" eq?
                  (lambda () (key-object-identity (string-copy "pizza") (string-copy "pizza")))
                  '() #f)
    (test-success "1. the same symbol" eq? key-object-identity '(pizza pizza) #t)
    (test-success "1. the same list" eq?
                  (lambda () (let ((l (list 1 2))) (key-object-identity l l)))
                  '() #t)
    (test-success "1. two lists with the same elements" eq?
                  (lambda () (key-object-identity (list 1 2) (list 1 2)))
                  '() #f)))

(define task-2
  `((test-success "2. strictly equal numbers" eq? key-numbers '(13 13) #t)
    (test-success "2. an exact and an inexact number" eq? key-numbers '(13 13.0) #f)
    (test-success "2. different numbers" eq? key-numbers '(13 23) #f)
    (test-success "2. inexact numbers" eq?
                  (lambda () (key-numbers (/ 5.0 2) (+ 2.0 0.5)))
                  '() #t)
    (test-success "2. large numbers" eq?
                  (lambda () (key-numbers (* 10000000000 10000000000) (+ 99999999999999999999 1)))
                  '() #t)
    (test-success "2. different types, same value" eq? key-numbers-of-different-types '(13 13.0) #t)
    (test-success "2. a fraction and a decimal" eq? key-numbers-of-different-types '(1/2 0.5) #t)
    (test-success "2. different values" eq? key-numbers-of-different-types '(13 13.5) #f)))

(define task-3
  `((test-success "3. the same character" eq? key-characters '(#\X #\X) #t)
    (test-success "3. different case" eq? key-characters '(#\X #\x) #f)
    (test-success "3. different characters" eq? key-characters '(#\a #\b) #f)
    (test-success "3. different case, ignoring case" eq? key-characters-case-insensitively '(#\X #\x) #t)
    (test-success "3. the same character, ignoring case" eq? key-characters-case-insensitively '(#\q #\q) #t)
    (test-success "3. different characters, ignoring case" eq? key-characters-case-insensitively '(#\a #\B) #f)))

(define task-4
  `((test-success "4. two strings with the same characters" eq?
                  (lambda () (key-strings (string-copy "pizza") (string-copy "pizza")))
                  '() #t)
    (test-success "4. different case" eq? key-strings '("pizza" "PIZZA") #f)
    (test-success "4. different strings" eq? key-strings '("pizza" "pasta") #f)
    (test-success "4. different case, ignoring case" eq? key-strings-case-insensitively '("pizza" "PIZZA") #t)
    (test-success "4. mixed case, ignoring case" eq? key-strings-case-insensitively '("PiZzA" "pIzZa") #t)
    (test-success "4. different strings, ignoring case" eq? key-strings-case-insensitively '("pizza" "PASTA") #f)))

(define task-5
  `((test-success "5. pairs of the same symbols" eq? key-pairs-of-symbols
                  '((left . right) (left . right)) #t)
    (test-success "5. pairs of different symbols" eq? key-pairs-of-symbols
                  '((left . right) (up . down)) #f)
    (test-success "5. pairs of the same characters" eq? key-pairs-of-characters
                  '((#\x . #\y) (#\x . #\y)) #t)
    (test-success "5. pairs of characters in different case" eq? key-pairs-of-characters
                  '((#\x . #\y) (#\x . #\Y)) #f)
    (test-success "5. pairs of the same numbers" eq? key-pairs-of-numbers
                  '((13 . 23) (13 . 23)) #t)
    (test-success "5. pairs of exact and inexact numbers" eq? key-pairs-of-numbers
                  '((13 . 23) (13 . 23.0)) #f)
    (test-success "5. pairs of characters, ignoring case" eq? key-pairs-of-characters-case-insensitively
                  '((#\x . #\y) (#\X . #\Y)) #t)
    (test-success "5. pairs of different characters, ignoring case" eq? key-pairs-of-characters-case-insensitively
                  '((#\x . #\y) (#\x . #\z)) #f)
    (test-success "5. only the first characters differ, ignoring case" eq? key-pairs-of-characters-case-insensitively
                  '((#\a . #\y) (#\b . #\y)) #f)
    (test-success "5. pairs of numbers of different types" eq? key-pairs-of-numbers-of-different-types
                  '((13 . 23) (13 . 23.0)) #t)
    (test-success "5. pairs of different numbers" eq? key-pairs-of-numbers-of-different-types
                  '((13 . 23) (13 . 24)) #f)
    (test-success "5. only the first numbers differ" eq? key-pairs-of-numbers-of-different-types
                  '((12 . 23) (13 . 23.0)) #f)))

(define task-6
  `((test-success "6. the same vector" eq?
                  (lambda () (let ((v (vector 13 23))) (key-vectors v v)))
                  '() #t)
    (test-success "6. two vectors with the same elements" eq?
                  (lambda () (key-vectors (vector 13 23) (vector 13 23)))
                  '() #f)
    (test-success "6. two vectors with the same elements, loosely" eq? key-vectors-loosely
                  '(#(13 23) #(13 23)) #t)
    (test-success "6. exact and inexact elements, loosely" eq? key-vectors-loosely
                  '(#(13 23) #(13 23.0)) #t)
    (test-success "6. different elements, loosely" eq? key-vectors-loosely
                  '(#(13 23) #(13 24)) #f)
    (test-success "6. different lengths, loosely" eq? key-vectors-loosely
                  '(#(13) #(13 23)) #f)
    (test-success "6. two empty vectors, loosely" eq? key-vectors-loosely
                  '(#() #()) #t)))

(run-tasks-with-cli "key-comparison.scm" (list task-1 task-2 task-3 task-4 task-5 task-6))
