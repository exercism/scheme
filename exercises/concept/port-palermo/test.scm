(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.
;; Each test is evaluated, so expected symbols are quoted, as in 'PALE.
;; Arguments are already inside a quoted list, as in '(OIL123).

(define task-1
  `((test-success "1. the identifier of Palermo" eq? palermo-identifier '() 'PALE)))

(define task-2
  `((test-success "2. identifier of Hamburg" eq? port-identifier '("Hamburg") 'HAMB)
    (test-success "2. identifier of Rotterdam" eq? port-identifier '("Rotterdam") 'ROTT)
    (test-success "2. identifier of a four-letter name" eq? port-identifier '("Oslo") 'OSLO)
    (test-success "2. identifier of a name in lowercase" eq? port-identifier '("antwerp") 'ANTW)
    (test-success "2. identifier of a name in uppercase" eq? port-identifier '("LISBON") 'LISB)))

(define task-3
  `((test-success "3. cargo of an oil ship" eq? ship-cargo '(OIL123) 'OIL)
    (test-success "3. cargo of a gas ship" eq? ship-cargo '(GAS674) 'GAS)
    (test-success "3. cargo of a car ship" eq? ship-cargo '(CAR786) 'CAR)
    (test-success "3. cargo of a clothes ship" eq? ship-cargo '(CLO019) 'CLO)))

(define task-4
  `((test-success "4. terminal for oil" eq? terminal '(OIL123) 'A)
    (test-success "4. terminal for gas" eq? terminal '(GAS674) 'A)
    (test-success "4. terminal for cars" eq? terminal '(CAR786) 'B)
    (test-success "4. terminal for clothes" eq? terminal '(CLO019) 'B)
    (test-success "4. terminal for a cargo that starts like oil" eq? terminal '(OIM123) 'B)))

(define task-5
  `((test-success "5. a valid identifier" eq? valid-identifier? '(PALE) #t)
    (test-success "5. a string is not an identifier" eq? valid-identifier? '("PALE") #f)
    (test-success "5. a number is not an identifier" eq? valid-identifier? '(42) #f)
    (test-success "5. an identifier must be uppercase" eq? valid-identifier? '(Pale) #f)
    (test-success "5. an identifier must have four characters" eq? valid-identifier? '(PALERMO) #f)
    (test-success "5. an identifier cannot be too short" eq? valid-identifier? '(PAL) #f)))

(run-tasks-with-cli "port-palermo.scm" (list task-1 task-2 task-3 task-4 task-5))
