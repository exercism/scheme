(import (rnrs))

(define (make-high-score-table)
  (make-hashtable equal-hash equal?))

(define (add-player table player)
  (hashtable-set! table player 0))

(define (set-score table player score)
  (hashtable-set! table player score))

(define (get-score table player)
  (hashtable-ref table player 0))

(define (remove-player table player)
  (hashtable-delete! table player))

(define (add-points table player points)
  (hashtable-update! table
                     player
                     (lambda (score) (+ score points))
                     0))

(define (players table)
  (vector->list (hashtable-keys table)))
