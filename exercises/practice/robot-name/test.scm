; These tests are auto-generated with test data from:
; .meta/additional-test-cases.json
; File last updated on 2026-12-22T11:12:43+00:00

(load "test-util.ss")

;; Two uppercase letters, then three digits.
(define (well-formed? name)
  (and (string? name)
       (= 5 (string-length name))
       (char<=? #\A (string-ref name 0) #\Z)
       (char<=? #\A (string-ref name 1) #\Z)
       (char<=? #\0 (string-ref name 2) #\9)
       (char<=? #\0 (string-ref name 3) #\9)
       (char<=? #\0 (string-ref name 4) #\9)))

(define (name-of-new-robot)
  (robot-name (make-robot)))

(define (name-after-reset)
  (let ([robot (make-robot)])
    (robot-name robot)
    (reset-robot! robot)
    (robot-name robot)))

(define (keeps-name?)
  (let ([robot (make-robot)])
    (string=? (robot-name robot) (robot-name robot))))

(define (different-robots-differ?)
  (not (string=? (name-of-new-robot) (name-of-new-robot))))

(define (reset-changes-name?)
  (let* ([robot (make-robot)]
         [before (robot-name robot)])
    (reset-robot! robot)
    (not (string=? before (robot-name robot)))))

(define (reset-leaves-other-alone?)
  (let* ([robot (make-robot)]
         [other (make-robot)]
         [before (robot-name other)])
    (robot-name robot)
    (reset-robot! robot)
    (string=? before (robot-name other))))

;; How many different names `next-name` gives when called `count` times.
(define (count-different-names next-name count)
  (let ([names (make-hashtable string-hash string=?)])
    (do ([i 0 (+ i 1)])
        ((= i count) (hashtable-size names))
      (hashtable-set! names (next-name) #t))))

;; The first badly formed name among those of `count` new robots, or #f.
;; A name is seldom badly formed if only one letter or digit in the range
;; is wrong, so many names are checked.
(define (first-malformed-name count)
  (and (> count 0)
       (let ([name (name-of-new-robot)])
         (if (well-formed? name)
             (first-malformed-name (- count 1))
             name))))

;; How many different characters appear in `count` names: 26 letters and
;; 10 digits, if none is left out.
(define (count-characters-of-names count)
  (let ([characters (make-eqv-hashtable)])
    (do ([i 0 (+ i 1)])
        ((= i count) (hashtable-size characters))
      (for-each (lambda (c) (hashtable-set! characters c #t))
                (string->list (name-of-new-robot))))))

;; With 676,000 names to choose from, five thousand chosen at random
;; would almost certainly include a repeat.
(define (count-names-of-new-robots count)
  (count-different-names name-of-new-robot count))

;; The names of one robot: its first, and one more after each reset.
(define (count-names-of-reset-robot count)
  (let ([robot (make-robot)])
    (count-different-names
     (lambda ()
       (let ([name (robot-name robot)])
         (reset-robot! robot)
         name))
     (+ count 1))))

(define test-cases
  `(
    (test-success "1. five thousand robots all have names of two uppercase letters then three digits"
        (lambda (malformed expected) (not malformed)) first-malformed-name '(5000) "two uppercase letters then three digits")

    (test-success "2. a robot keeps its name"
        equal? keeps-name? '() #t)

    (test-success "3. two robots have different names"
        equal? different-robots-differ? '() #t)

    (test-success "4. a reset robot has a well formed name"
        (lambda (name expected) (well-formed? name)) name-after-reset '() "two uppercase letters then three digits")

    (test-success "5. a reset robot has a new name"
        equal? reset-changes-name? '() #t)

    (test-success "6. resetting one robot leaves another alone"
        equal? reset-leaves-other-alone? '() #t)

    (test-success "7. five thousand names use every letter and every digit"
        equal? count-characters-of-names '(5000) 36)

    (test-success "8. five thousand robots all have different names"
        equal? count-names-of-new-robots '(5000) 5000)

    (test-success "9. a robot reset five thousand times never repeats a name"
        equal? count-names-of-reset-robot '(5000) 5001)
    ))

(run-with-cli "robot-name.scm" (list test-cases))
