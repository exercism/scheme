(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; The procedures change a table rather than return a result, so each test
;; makes a table, calls the procedures, and returns what it finds in the table.
;; Tasks 2 to 7 make their tables with new-table rather than with the
;; learner's make-high-score-table, so they do not depend on task 1.
(define (new-table . entries)
  (let ((table (make-hashtable equal-hash equal?)))
    (for-each (lambda (entry) (hashtable-set! table (car entry) (cdr entry)))
              entries)
    table))

;; Passes 'implement-me! through unchanged, so an unfinished task 1 reports
;; "actual: implement-me!" rather than crashing on a hashtable procedure:
;; Guile's hashtable procedures raise conditions without a message, which
;; test-util.ss cannot report.
(define (if-table table proc)
  (if (hashtable? table) (proc table) table))

;; players returns the names in any order.
(define (same-names? actual expected)
  (and (list? actual)
       (for-all string? actual)
       (equal? (list-sort string<? actual)
               (list-sort string<? expected))))

(define task-1
  `((test-success "1. makes a hash table" eq?
                  (lambda () (hashtable? (make-high-score-table))) '() #t)
    (test-success "1. the table starts empty" equal?
                  (lambda () (if-table (make-high-score-table) hashtable-size)) '() 0)
    (test-success "1. the table finds a name built from other strings" equal?
                  (lambda ()
                    (if-table (make-high-score-table)
                              (lambda (table)
                                (hashtable-set! table "louis" 1234)
                                (hashtable-ref table (string-append "lou" "is") 0))))
                  '() 1234)
    (test-success "1. each call makes a new table" equal?
                  (lambda ()
                    (let ((first-table (make-high-score-table))
                          (second-table (make-high-score-table)))
                      (if-table first-table
                                (lambda (table)
                                  (hashtable-set! table "louis" 1)
                                  (hashtable-size second-table)))))
                  '() 0)))

(define task-2
  `((test-success "2. a new player has a score of 0" equal?
                  (lambda (player)
                    (let ((table (new-table)))
                      (add-player table player)
                      (hashtable-ref table player #f)))
                  '("louis") 0)
    (test-success "2. add two players" equal?
                  (lambda ()
                    (let ((table (new-table)))
                      (add-player table "louis")
                      (add-player table "lilly")
                      (list (hashtable-size table)
                            (hashtable-ref table "louis" #f)
                            (hashtable-ref table "lilly" #f))))
                  '() '(2 0 0))
    (test-success "2. other players are unchanged" equal?
                  (lambda ()
                    (let ((table (new-table '("lilly" . 50))))
                      (add-player table "louis")
                      (hashtable-ref table "lilly" #f)))
                  '() 50)))

(define task-3
  `((test-success "3. set a new player's score" equal?
                  (lambda ()
                    (let ((table (new-table)))
                      (set-score table "louis" 1234)
                      (hashtable-ref table "louis" #f)))
                  '() 1234)
    (test-success "3. replace a player's score" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 10))))
                      (set-score table "louis" 99)
                      (list (hashtable-ref table "louis" #f)
                            (hashtable-size table))))
                  '() '(99 1))
    (test-success "3. set a score of 0" equal?
                  (lambda ()
                    (let ((table (new-table '("lilly" . 7))))
                      (set-score table "lilly" 0)
                      (hashtable-ref table "lilly" #f)))
                  '() 0)))

(define task-4
  `((test-success "4. get a player's score" equal?
                  (lambda () (get-score (new-table '("louis" . 1234)) "louis"))
                  '() 1234)
    (test-success "4. get the score of a player with 0" equal?
                  (lambda () (get-score (new-table '("louis" . 1234) '("lilly" . 0)) "lilly"))
                  '() 0)
    (test-success "4. a player not in the table has a score of 0" equal?
                  (lambda () (get-score (new-table '("louis" . 1234)) "ghost"))
                  '() 0)
    (test-success "4. an empty table" equal?
                  (lambda () (get-score (new-table) "louis"))
                  '() 0)))

(define task-5
  `((test-success "5. remove a player" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 1234) '("lilly" . 5))))
                      (remove-player table "louis")
                      (list (hashtable-contains? table "louis")
                            (hashtable-size table))))
                  '() '(#f 1))
    (test-success "5. remove a player who is not there" equal?
                  (lambda ()
                    (let ((table (new-table '("lilly" . 5))))
                      (remove-player table "ghost")
                      (list (hashtable-ref table "lilly" #f)
                            (hashtable-size table))))
                  '() '(5 1))
    (test-success "5. remove the only player" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 1234))))
                      (remove-player table "louis")
                      (hashtable-size table)))
                  '() 0)))

(define task-6
  `((test-success "6. add points to a player's score" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 100))))
                      (add-points table "louis" 25)
                      (hashtable-ref table "louis" #f)))
                  '() 125)
    (test-success "6. add points twice" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 100))))
                      (add-points table "louis" 25)
                      (add-points table "louis" 5)
                      (hashtable-ref table "louis" #f)))
                  '() 130)
    (test-success "6. a player not in the table starts from 0" equal?
                  (lambda ()
                    (let ((table (new-table)))
                      (add-points table "lilly" 40)
                      (hashtable-ref table "lilly" #f)))
                  '() 40)
    (test-success "6. other players are unchanged" equal?
                  (lambda ()
                    (let ((table (new-table '("louis" . 100) '("lilly" . 7))))
                      (add-points table "louis" 1)
                      (hashtable-ref table "lilly" #f)))
                  '() 7)))

(define task-7
  `((test-success "7. list the players" same-names?
                  (lambda () (players (new-table '("louis" . 1234) '("lilly" . 0) '("lamont" . 42))))
                  '() '("lamont" "lilly" "louis"))
    (test-success "7. a single player" same-names?
                  (lambda () (players (new-table '("louis" . 1))))
                  '() '("louis"))
    (test-success "7. no players" same-names?
                  (lambda () (players (new-table)))
                  '() '())))

(run-tasks-with-cli "high-score-board.scm" (list task-1 task-2 task-3 task-4 task-5 task-6 task-7))
