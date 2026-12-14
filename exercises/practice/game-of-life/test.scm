; These tests are auto-generated with test data from:
; https://github.com/exercism/problem-specifications/blob/main/exercises/game-of-life/canonical-data.json
; File last updated on 2026-12-14T02:45:10+00:00

(load "test-util.ss")

(define test-cases
  `(
    (test-success "1. empty matrix"
        equal? tick
        '(())
         '())
    (test-success "2. live cells with zero live neighbors die"
        equal? tick
        '(((0 0 0)
           (0 1 0)
           (0 0 0)))
         '((0 0 0)
           (0 0 0)
           (0 0 0)))
    (test-success "3. live cells with only one live neighbor die"
        equal? tick
        '(((0 0 0)
           (0 1 0)
           (0 1 0)))
         '((0 0 0)
           (0 0 0)
           (0 0 0)))
    (test-success "4. live cells with two live neighbors stay alive"
        equal? tick
        '(((1 0 1)
           (1 0 1)
           (1 0 1)))
         '((0 0 0)
           (1 0 1)
           (0 0 0)))
    (test-success "5. live cells with three live neighbors stay alive"
        equal? tick
        '(((0 1 0)
           (1 0 0)
           (1 1 0)))
         '((0 0 0)
           (1 0 0)
           (1 1 0)))
    (test-success "6. dead cells with three live neighbors become alive"
        equal? tick
        '(((1 1 0)
           (0 0 0)
           (1 0 0)))
         '((0 0 0)
           (1 1 0)
           (0 0 0)))
    (test-success "7. live cells with four or more neighbors die"
        equal? tick
        '(((1 1 1)
           (1 1 1)
           (1 1 1)))
         '((1 0 1)
           (0 0 0)
           (1 0 1)))
    (test-success "8. bigger matrix"
        equal? tick
        '(((1 1 0 1 1 0 0 0)
           (1 0 1 1 0 0 0 0)
           (1 1 1 0 0 1 1 1)
           (0 0 0 0 0 1 1 0)
           (1 0 0 0 1 1 0 0)
           (1 1 0 0 0 1 1 1)
           (0 0 1 0 1 0 0 1)
           (1 0 0 0 0 0 1 1)))
         '((1 1 0 1 1 0 0 0)
           (0 0 0 0 0 1 1 0)
           (1 0 1 1 1 1 0 1)
           (1 0 0 0 0 0 0 1)
           (1 1 0 0 1 0 0 1)
           (1 1 0 1 0 0 0 1)
           (1 0 0 0 0 0 0 0)
           (0 0 0 0 0 0 1 1)))
    ))

(run-with-cli "game-of-life.scm" (list test-cases))
