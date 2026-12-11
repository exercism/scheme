(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; The record types of tasks 1 to 3 are not defined in the stub, since
;; defining them is the point of the exercise.  So every test calls the
;; solution's procedures inside a lambda: an undefined name then fails only
;; the tests that use it, rather than stopping the whole run.

;; Predicates are expected to return #t or #f, so they are compared with eq?.

(define task-1
  `((test-success "1. a coach's name" equal?
                  (lambda () (coach-name (make-coach "Steve Kerr" #t)))
                  '() "Steve Kerr")
    (test-success "1. a coach who was a former player" eq?
                  (lambda () (coach-former-player? (make-coach "Steve Kerr" #t)))
                  '() #t)
    (test-success "1. a coach who was not a former player" eq?
                  (lambda () (coach-former-player? (make-coach "Erik Spoelstra" #f)))
                  '() #f)
    (test-success "1. a coach is a coach" eq?
                  (lambda () (coach? (make-coach "Erik Spoelstra" #f)))
                  '() #t)
    (test-success "1. a string is not a coach" eq?
                  (lambda () (coach? "Erik Spoelstra"))
                  '() #f)))

(define task-2
  `((test-success "2. the wins of a winning team" =
                  (lambda () (stats-wins (make-stats 55 27)))
                  '() 55)
    (test-success "2. the losses of a losing team" =
                  (lambda () (stats-losses (make-stats 39 43)))
                  '() 43)
    (test-success "2. the all-time season record" equal?
                  (lambda () (let ((s (make-stats 73 9)))
                               (list (stats-wins s) (stats-losses s))))
                  '() '(73 9))
    (test-success "2. stats are stats" eq?
                  (lambda () (stats? (make-stats 73 9)))
                  '() #t)
    (test-success "2. a coach is not stats" eq?
                  (lambda () (stats? (make-coach "Steve Kerr" #t)))
                  '() #f)))

(define task-3
  `((test-success "3. a team's name" equal?
                  (lambda () (team-name (make-team "Boston Celtics"
                                                   (make-coach "Red Auerbach" #f)
                                                   (make-stats 58 22))))
                  '() "Boston Celtics")
    (test-success "3. a team's coach" equal?
                  (lambda () (coach-name (team-coach (make-team "Boston Celtics"
                                                                (make-coach "Red Auerbach" #f)
                                                                (make-stats 58 22)))))
                  '() "Red Auerbach")
    (test-success "3. a team's stats" =
                  (lambda () (stats-wins (team-stats (make-team "Dallas Mavericks"
                                                                (make-coach "Rick Carlisle" #f)
                                                                (make-stats 57 25)))))
                  '() 57)
    (test-success "3. a team is a team" eq?
                  (lambda () (team? (make-team "Dallas Mavericks"
                                               (make-coach "Rick Carlisle" #f)
                                               (make-stats 57 25))))
                  '() #t)
    (test-success "3. stats are not a team" eq?
                  (lambda () (team? (make-stats 57 25)))
                  '() #f)
    (test-success "3. a team's coach can be changed" equal?
                  (lambda () (let ((t (make-team "Dallas Mavericks"
                                                 (make-coach "Rick Carlisle" #f)
                                                 (make-stats 57 25))))
                               (team-coach-set! t (make-coach "Jason Kidd" #t))
                               (coach-name (team-coach t))))
                  '() "Jason Kidd")
    (test-error "3. a team's name cannot be changed"
                (lambda () team-name-set!)
                '())
    (test-error "3. a team's stats cannot be changed"
                (lambda () team-stats-set!)
                '())))

(define task-4
  `((test-success "4. replace the coach mid-season" equal?
                  (lambda () (let ((t (make-team "New York Knicks"
                                                 (make-coach "Willis Reed" #t)
                                                 (make-stats 6 8))))
                               (replace-coach! t (make-coach "Red Holzman" #t))
                               (coach-name (team-coach t))))
                  '() "Red Holzman")
    (test-success "4. replace the coach after the season" equal?
                  (lambda () (let ((t (make-team "Houston Rockets"
                                                 (make-coach "Rudy Tomjanovich" #t)
                                                 (make-stats 43 39))))
                               (replace-coach! t (make-coach "Jeff van Gundy" #f))
                               (list (coach-name (team-coach t))
                                     (coach-former-player? (team-coach t)))))
                  '() '("Jeff van Gundy" #f))
    (test-success "4. the name and stats stay the same" equal?
                  (lambda () (let ((t (make-team "Houston Rockets"
                                                 (make-coach "Rudy Tomjanovich" #t)
                                                 (make-stats 43 39))))
                               (replace-coach! t (make-coach "Jeff van Gundy" #f))
                               (list (team-name t)
                                     (stats-wins (team-stats t))
                                     (stats-losses (team-stats t)))))
                  '() '("Houston Rockets" 43 39))))

(define task-5
  `((test-success "5. a team is the same as itself" eq?
                  (lambda () (let ((t (make-team "Los Angeles Lakers"
                                                 (make-coach "Pat Riley" #t)
                                                 (make-stats 57 25))))
                               (same-team? t t)))
                  '() #t)
    (test-success "5. two entries made separately for the same team" eq?
                  (lambda () (same-team? (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 57 25))
                                         (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 57 25))))
                  '() #t)
    (test-success "5. the same team with different stats" eq?
                  (lambda () (same-team? (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 57 25))
                                         (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 62 20))))
                  '() #t)
    (test-success "5. a different coach" eq?
                  (lambda () (same-team? (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 33 39))
                                         (make-team "Los Angeles Lakers"
                                                    (make-coach "John Kundla" #t)
                                                    (make-stats 33 39))))
                  '() #f)
    (test-success "5. a different team with the same coach" eq?
                  (lambda () (same-team? (make-team "Los Angeles Lakers"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 57 25))
                                         (make-team "Miami Heat"
                                                    (make-coach "Pat Riley" #t)
                                                    (make-stats 57 25))))
                  '() #f)))

(define task-6
  `((test-success "6. root for Gregg Popovich's team" eq?
                  (lambda () (root-for-team? (make-team "San Antonio Spurs"
                                                        (make-coach "Gregg Popovich" #f)
                                                        (make-stats 56 26))))
                  '() #t)
    (test-success "6. root for a team whose coach was a former player" eq?
                  (lambda () (root-for-team? (make-team "Golden State Warriors"
                                                        (make-coach "Steve Kerr" #t)
                                                        (make-stats 53 29))))
                  '() #t)
    (test-success "6. root for the Chicago Bulls" eq?
                  (lambda () (root-for-team? (make-team "Chicago Bulls"
                                                        (make-coach "Jim Boylen" #f)
                                                        (make-stats 41 41))))
                  '() #t)
    (test-success "6. root for a team with 60 wins" eq?
                  (lambda () (root-for-team? (make-team "Milwaukee Bucks"
                                                        (make-coach "Mike Budenholzer" #f)
                                                        (make-stats 60 22))))
                  '() #t)
    (test-success "6. root for a team with more losses than wins" eq?
                  (lambda () (root-for-team? (make-team "Charlotte Hornets"
                                                        (make-coach "James Borrego" #f)
                                                        (make-stats 39 43))))
                  '() #t)
    (test-success "6. do not root for a team with 59 wins" eq?
                  (lambda () (root-for-team? (make-team "Dallas Mavericks"
                                                        (make-coach "Rick Carlisle" #f)
                                                        (make-stats 59 23))))
                  '() #f)
    (test-success "6. do not root for a team with as many wins as losses" eq?
                  (lambda () (root-for-team? (make-team "Orlando Magic"
                                                        (make-coach "Steve Clifford" #f)
                                                        (make-stats 41 41))))
                  '() #f)))

(run-tasks-with-cli "bandwagoner.scm" (list task-1 task-2 task-3 task-4 task-5 task-6))
