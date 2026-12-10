(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Decimal results are compared with a tolerance.
(define (approx? actual expected)
  (and (number? actual)
       (< (abs (- actual expected)) 1e-8)))

;; Results that must be exact: 25 passes, but 25.0 fails.
(define (exact=? actual expected)
  (and (number? actual)
       (exact? actual)
       (= actual expected)))

(define task-1
  `((test-success "1. exchange 127.5 at a rate of 1.2" approx? exchange-money '(127.5 1.2) 106.25)
    (test-success "1. exchange 100000 at a rate of 0.8" approx? exchange-money '(100000 0.8) 125000)
    (test-success "1. exchange 700000 at a rate of 10.0" approx? exchange-money '(700000 10.0) 70000)
    (test-success "1. exact amounts give an exact result" exact=? exchange-money '(150 4) 75/2)))

(define task-2
  `((test-success "2. change from 127.5 after exchanging 120" approx? get-change '(127.5 120) 7.5)
    (test-success "2. change from 463000 after exchanging 5000" = get-change '(463000 5000) 458000)
    (test-success "2. change from 1250 after exchanging 120" = get-change '(1250 120) 1130)
    (test-success "2. change from 15000 after exchanging 1380" = get-change '(15000 1380) 13620)))

(define task-3
  `((test-success "3. value of 128 bills of 5" = get-value-of-bills '(5 128) 640)
    (test-success "3. value of 128 bills of 10000" = get-value-of-bills '(10000 128) 1280000)
    (test-success "3. value of 360 bills of 50" = get-value-of-bills '(50 360) 18000)
    (test-success "3. value of no bills" = get-value-of-bills '(200 0) 0)))

(define task-4
  `((test-success "4. bills of 5 in 127.5" exact=? get-number-of-bills '(127.5 5) 25)
    (test-success "4. bills of 50000 in 163270" exact=? get-number-of-bills '(163270 50000) 3)
    (test-success "4. bills of 1000 in 54361" exact=? get-number-of-bills '(54361 1000) 54)
    (test-success "4. bills of 25 in exactly 100" exact=? get-number-of-bills '(100 25) 4)
    (test-success "4. not enough for one bill" exact=? get-number-of-bills '(4.99 5) 0)))

(define task-5
  `((test-success "5. leftover of 127.5 in bills of 20" approx? get-leftover-of-bills '(127.5 20) 7.5)
    (test-success "5. leftover of 10.1 in bills of 10" approx? get-leftover-of-bills '(10.1 10) 0.1)
    (test-success "5. leftover of 654321.0 in bills of 5" approx? get-leftover-of-bills '(654321.0 5) 1.0)
    (test-success "5. leftover of 3.14 in bills of 2" approx? get-leftover-of-bills '(3.14 2) 1.14)
    (test-success "5. no leftover from 100 in bills of 25" = get-leftover-of-bills '(100 25) 0)))

(define task-6
  `((test-success "6. 127.25 at 1.2 with a 10% spread, in bills of 20" exact=? exchangeable-value '(127.25 1.2 10 20) 80)
    (test-success "6. 127.25 at 1.2 with a 10% spread, in bills of 5" exact=? exchangeable-value '(127.25 1.2 10 5) 95)
    (test-success "6. 100000 at 10.61 with a 10% spread, in bills of 1" exact=? exchangeable-value '(100000 10.61 10 1) 8568)
    (test-success "6. 1500 at 0.84 with a 25% spread, in bills of 40" exact=? exchangeable-value '(1500 0.84 25 40) 1400)
    (test-success "6. too little for one bill" exact=? exchangeable-value '(470000 1050 30 10000000000) 0)
    (test-success "6. a very large amount" exact=? exchangeable-value '(470000 0.00000009 30 700) 4017094016600)
    (test-success "6. a very small exchange rate" exact=? exchangeable-value '(425.33 0.0009 30 700) 363300)
    (test-success "6. no spread" exact=? exchangeable-value '(100 1 0 10) 100)))

(run-tasks-with-cli "currency-exchange.scm" (list task-1 task-2 task-3 task-4 task-5 task-6))
