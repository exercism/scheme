(load "test-util.ss")

;; One suite per task, in task order.
;; The task number starts each description.

;; The order of the entries in an inventory does not matter, so two inventories
;; are the same if they have the same length and every expected entry is in
;; the actual one.
;; Each item appears once, so equal lengths rule out extra entries.
(define (same-inventory? actual expected)
  (and (list? actual)
       (= (length actual) (length expected))
       (for-all (lambda (entry) (if (member entry actual) #t #f))
                expected)))

(define task-1
  `((test-success "1. one of each item" same-inventory? create-inventory
                  '((coal wood diamond))
                  '((coal . 1) (wood . 1) (diamond . 1)))
    (test-success "1. repeated items" same-inventory? create-inventory
                  '((coal wood wood diamond diamond diamond))
                  '((coal . 1) (wood . 2) (diamond . 3)))
    (test-success "1. repeats that are not next to each other" same-inventory? create-inventory
                  '((iron gold iron gold iron))
                  '((iron . 3) (gold . 2)))
    (test-success "1. no items" same-inventory? create-inventory
                  '(()) '())))

(define task-2
  `((test-success "2. add new and existing items" same-inventory? add-items
                  '(((coal . 1)) (wood iron coal wood))
                  '((coal . 2) (wood . 2) (iron . 1)))
    (test-success "2. add only new items" same-inventory? add-items
                  '(((coal . 1)) (wood diamond))
                  '((coal . 1) (wood . 1) (diamond . 1)))
    (test-success "2. add to an empty inventory" same-inventory? add-items
                  '(() (iron iron))
                  '((iron . 2)))
    (test-success "2. add no items" same-inventory? add-items
                  '(((coal . 3) (gold . 1)) ())
                  '((coal . 3) (gold . 1)))))

(define task-3
  `((test-success "3. decrement items" same-inventory? decrement-items
                  '(((coal . 3) (diamond . 1) (iron . 5)) (diamond coal iron iron))
                  '((coal . 2) (diamond . 0) (iron . 3)))
    (test-success "3. counts do not go below zero" same-inventory? decrement-items
                  '(((coal . 2) (wood . 1) (diamond . 2)) (coal coal wood wood diamond))
                  '((coal . 0) (wood . 0) (diamond . 1)))
    (test-success "3. items not in the inventory are ignored" same-inventory? decrement-items
                  '(((coal . 2)) (gold coal))
                  '((coal . 1)))
    (test-success "3. decrement no items" same-inventory? decrement-items
                  '(((coal . 2) (iron . 4)) ())
                  '((coal . 2) (iron . 4)))))

(define task-4
  `((test-success "4. remove an item" same-inventory? remove-item
                  '(((coal . 2) (wood . 1) (diamond . 2)) coal)
                  '((wood . 1) (diamond . 2)))
    (test-success "4. remove an item with a count of zero" same-inventory? remove-item
                  '(((coal . 2) (wood . 0)) wood)
                  '((coal . 2)))
    (test-success "4. remove an item that is not there" same-inventory? remove-item
                  '(((coal . 2) (wood . 1) (diamond . 2)) gold)
                  '((coal . 2) (wood . 1) (diamond . 2)))
    (test-success "4. remove the only item" same-inventory? remove-item
                  '(((coal . 2)) coal)
                  '())))

(define task-5
  `((test-success "5. list the available items" same-inventory? list-inventory
                  '(((coal . 7) (wood . 11) (diamond . 2) (iron . 7) (silver . 0)))
                  '((coal . 7) (wood . 11) (diamond . 2) (iron . 7)))
    (test-success "5. every item available" same-inventory? list-inventory
                  '(((coal . 1) (gold . 4)))
                  '((coal . 1) (gold . 4)))
    (test-success "5. nothing available" same-inventory? list-inventory
                  '(((coal . 0) (wood . 0)))
                  '())
    (test-success "5. an empty inventory" same-inventory? list-inventory
                  '(())
                  '())))

(run-tasks-with-cli "inventory-management.scm" (list task-1 task-2 task-3 task-4 task-5))
