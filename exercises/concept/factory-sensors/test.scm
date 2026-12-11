(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; Tests that check what was raised wrap the call in a guard, which returns
;; 'no-exception if nothing was raised, so that a solution that returns
;; normally cannot pass by accident.

;; The machine-error record type of task 3 is not defined in the stub, since
;; defining it is the task.  So every test calls the solution inside a lambda:
;; an undefined name then fails only the tests that use it.

(define task-1
  `((test-success "1. an acceptable humidity" eq?
                  (lambda () (humidity-check 60))
                  '() #t)
    (test-success "1. the highest acceptable humidity" eq?
                  (lambda () (humidity-check 70))
                  '() #t)
    (test-error "1. humidity too high"
                (lambda () (humidity-check 100))
                '())
    (test-success "1. humidity too high raises an error" eq?
                  (lambda () (guard (e ((error? e) 'error)
                                       (else 'something-else))
                               (humidity-check 71)
                               'no-exception))
                  '() 'error)
    (test-success "1. the who of the error" eq?
                  (lambda () (guard (e ((who-condition? e) (condition-who e))
                                       (else 'no-who))
                               (humidity-check 100)
                               'no-exception))
                  '() 'humidity-check)
    (test-success "1. the irritants of the error" equal?
                  (lambda () (guard (e ((irritants-condition? e) (condition-irritants e))
                                       (else 'no-irritants))
                               (humidity-check 100)
                               'no-exception))
                  '() '(100))))

(define task-2
  `((test-success "2. an acceptable temperature" eq?
                  (lambda () (temperature-check 450))
                  '() #t)
    (test-success "2. the highest acceptable temperature" eq?
                  (lambda () (temperature-check 500))
                  '() #t)
    (test-success "2. a broken sensor raises an assertion violation" eq?
                  (lambda () (guard (e ((assertion-violation? e) 'assertion-violation)
                                       ((error? e) 'error)
                                       (else 'something-else))
                               (temperature-check #f)
                               'no-exception))
                  '() 'assertion-violation)
    (test-success "2. the who of the assertion violation" eq?
                  (lambda () (guard (e ((who-condition? e) (condition-who e))
                                       (else 'no-who))
                               (temperature-check #f)
                               'no-exception))
                  '() 'temperature-check)
    (test-success "2. overheating raises an error" eq?
                  (lambda () (guard (e ((assertion-violation? e) 'assertion-violation)
                                       ((error? e) 'error)
                                       (else 'something-else))
                               (temperature-check 800)
                               'no-exception))
                  '() 'error)
    (test-success "2. the who of the error" eq?
                  (lambda () (guard (e ((who-condition? e) (condition-who e))
                                       (else 'no-who))
                               (temperature-check 800)
                               'no-exception))
                  '() 'temperature-check)
    (test-success "2. the irritants of the error" equal?
                  (lambda () (guard (e ((irritants-condition? e) (condition-irritants e))
                                       (else 'no-irritants))
                               (temperature-check 501)
                               'no-exception))
                  '() '(501))))

(define task-3
  `((test-success "3. the humidity problem" eq?
                  (lambda () (machine-error-humidity-problem
                              (make-machine-error 'humidity-too-high #f)))
                  '() 'humidity-too-high)
    (test-success "3. the temperature problem" eq?
                  (lambda () (machine-error-temperature-problem
                              (make-machine-error #f 'overheating)))
                  '() 'overheating)
    (test-success "3. a machine error is a machine error" eq?
                  (lambda () (machine-error? (make-machine-error #f 'sensor-broken)))
                  '() #t)
    (test-success "3. a symbol is not a machine error" eq?
                  (lambda () (machine-error? 'overheating))
                  '() #f)))

(define task-4
  `((test-success "4. all is well" eq?
                  (lambda () (machine-monitor 42 450))
                  '() #t)
    (test-success "4. overheating" equal?
                  (lambda () (guard (e ((machine-error? e)
                                        (list (machine-error-humidity-problem e)
                                              (machine-error-temperature-problem e)))
                                       (else 'something-else))
                               (machine-monitor 42 550)
                               'no-exception))
                  '() '(#f overheating))
    (test-success "4. a broken sensor" equal?
                  (lambda () (guard (e ((machine-error? e)
                                        (list (machine-error-humidity-problem e)
                                              (machine-error-temperature-problem e)))
                                       (else 'something-else))
                               (machine-monitor 42 #f)
                               'no-exception))
                  '() '(#f sensor-broken))
    (test-success "4. humidity too high" equal?
                  (lambda () (guard (e ((machine-error? e)
                                        (list (machine-error-humidity-problem e)
                                              (machine-error-temperature-problem e)))
                                       (else 'something-else))
                               (machine-monitor 82 450)
                               'no-exception))
                  '() '(humidity-too-high #f))
    (test-success "4. humidity too high and overheating" equal?
                  (lambda () (guard (e ((machine-error? e)
                                        (list (machine-error-humidity-problem e)
                                              (machine-error-temperature-problem e)))
                                       (else 'something-else))
                               (machine-monitor 82 521)
                               'no-exception))
                  '() '(humidity-too-high overheating))
    (test-success "4. humidity too high and a broken sensor" equal?
                  (lambda () (guard (e ((machine-error? e)
                                        (list (machine-error-humidity-problem e)
                                              (machine-error-temperature-problem e)))
                                       (else 'something-else))
                               (machine-monitor 82 #f)
                               'no-exception))
                  '() '(humidity-too-high sensor-broken))))

(run-tasks-with-cli "factory-sensors.scm" (list task-1 task-2 task-3 task-4))
