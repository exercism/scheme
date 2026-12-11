(import (rnrs))

(define-record-type coach
  (fields name former-player?))

(define-record-type stats
  (fields wins losses))

(define-record-type team
  (fields name (mutable coach) stats))

(define (replace-coach! team new-coach)
  (team-coach-set! team new-coach))

(define (same-team? team-a team-b)
  (and (string=? (team-name team-a) (team-name team-b))
       (string=? (coach-name (team-coach team-a))
                 (coach-name (team-coach team-b)))))

(define (root-for-team? team)
  (or (string=? (coach-name (team-coach team)) "Gregg Popovich")
      (coach-former-player? (team-coach team))
      (string=? (team-name team) "Chicago Bulls")
      (>= (stats-wins (team-stats team)) 60)
      (> (stats-losses (team-stats team)) (stats-wins (team-stats team)))))
