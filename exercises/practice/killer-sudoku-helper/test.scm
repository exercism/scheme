; These tests are auto-generated with test data from:
; https://github.com/exercism/problem-specifications/blob/main/exercises/killer-sudoku-helper/canonical-data.json
; File last updated on 2026-12-14T00:07:08+00:00

(load "test-util.ss")

(define test-cases
  `(
    (test-success "1. Trivial 1-digit cages - 1"
        equal? combinations '(1 1 ())
        '((1)))
    (test-success "2. Trivial 1-digit cages - 2"
        equal? combinations '(2 1 ())
        '((2)))
    (test-success "3. Trivial 1-digit cages - 3"
        equal? combinations '(3 1 ())
        '((3)))
    (test-success "4. Trivial 1-digit cages - 4"
        equal? combinations '(4 1 ())
        '((4)))
    (test-success "5. Trivial 1-digit cages - 5"
        equal? combinations '(5 1 ())
        '((5)))
    (test-success "6. Trivial 1-digit cages - 6"
        equal? combinations '(6 1 ())
        '((6)))
    (test-success "7. Trivial 1-digit cages - 7"
        equal? combinations '(7 1 ())
        '((7)))
    (test-success "8. Trivial 1-digit cages - 8"
        equal? combinations '(8 1 ())
        '((8)))
    (test-success "9. Trivial 1-digit cages - 9"
        equal? combinations '(9 1 ())
        '((9)))
    (test-success "10. Cage with sum 45 contains all digits 1:9"
        equal? combinations '(45 9 ())
        '((1 2 3 4 5 6 7 8 9)))
    (test-success "11. Cage with only 1 possible combination"
        equal? combinations '(7 3 ())
        '((1 2 4)))
    (test-success "12. Cage with several combinations"
        equal? combinations '(10 2 ())
        '((1 9) (2 8) (3 7) (4 6)))
    (test-success "13. Cage with several combinations that is restricted"
        equal? combinations '(10 2 (1 4))
        '((2 8) (3 7)))
    ))

(run-with-cli "killer-sudoku-helper.scm" (list test-cases))
