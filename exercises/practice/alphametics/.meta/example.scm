(import (rnrs))


(define-record-type digit
  (fields letter leading rank weight (mutable value)))


(define (digit<? a b)
  (if (= (digit-rank a) (digit-rank b))
    (char<? (digit-letter a) (digit-letter b))
    (< (digit-rank a) (digit-rank b))))


(define (split-words puzzle)
  (let loop ((acc '())
             (end (string-length puzzle))
             (current (- (string-length puzzle) 1)))
    (cond
      ((< current 0)
        (cons (substring puzzle (+ 1 current) end) acc))
      ((char=? (string-ref puzzle current) #\space)
        (loop
          (cons (substring puzzle (+ 1 current) end) acc)
          current
          (- current 1)))
      (else
        (loop
          acc
          end
          (- current 1))))))


(define (build-digit letter words max-word-length)
  (define (update-sign sign word)
    (if (string=? word "==")
      (- sign)
      sign))
  (define (update-leading old-leading word)
    (define len (string-length word))
    (if (and (< 1 len) (char=? letter (string-ref word 0)))
      1
      old-leading))
  (define (update-rank old-rank word)
    (define len (string-length word))
    (define end (min len old-rank))
    (let loop ((index 0))
      (cond
        ((= index end) old-rank)
        ((char=? letter (string-ref word (- len 1 index))) index)
        (else (loop (+ 1 index))))))
  (define (update-weight weight sign word)
    (define len (string-length word))
    (let loop ((index 0))
      (when (< index len)
        (when (char=? letter (string-ref word (- len 1 index)))
          (vector-set! weight index (+ sign (vector-ref weight index))))
        (loop (+ 1 index))))
    weight)

  (let loop ((words words)
             (sign 1)
             (leading 0)
             (rank (+ 1 max-word-length))
             (weight (make-vector max-word-length 0)))
    (if (null? words)
      (make-digit letter leading rank weight 15)
      (let ((word (car words)))
        (loop
          (cdr words)
          (update-sign sign word)
          (update-leading leading word)
          (update-rank rank word)
          (update-weight weight sign word))))))


(define (total-column-value digits depth column)
  (let loop ((index 0)
             (acc 0))
    (if (= index depth)
      acc
      (let ((digit (vector-ref digits index)))
        (loop
          (+ 1 index)
          (+
            acc
            (*
              (vector-ref (digit-weight digit) column)
              (digit-value digit))))))))


(define (build-solution puzzle digits depth)
  (define translation (make-eqv-hashtable))
  (define (find-value letter)
    (if (char-upper-case? letter)
      (hashtable-ref translation letter #\?)
      letter))

  (let loop ((index 0))
    (when (< index depth)
      (let ((digit (vector-ref digits index)))
        (hashtable-set!
          translation
          (digit-letter digit)
          (integer->char (+ 48 (digit-value digit))))
        (loop (+ 1 index)))))
  (list->string (map find-value (string->list puzzle))))


(define (search puzzle digits depth exclusions column carry)
  (define columns (vector-length (digit-weight (vector-ref digits 0))))
  (define digit (vector-ref digits depth))

  (cond
    ((= column (digit-rank digit))
      (let loop ((value (digit-leading digit)))
        (when (<= value 9)
          (unless (bitwise-bit-set? exclusions value)
            (digit-value-set! digit value)
            (search
              puzzle
              digits
              (+ 1 depth)
              (bitwise-ior exclusions (bitwise-arithmetic-shift-left 1 value))
              column
              carry))
          (loop (+ 1 value)))))
    ((< column columns)
      (let ((carry (+ carry (total-column-value digits depth column))))
        (when (= 0 (mod carry 10))
          (search
            puzzle
            digits
            depth
            exclusions
            (+ 1 column)
            (div carry 10)))))
    ((= carry 0)
      (raise (build-solution puzzle digits depth)))))


(define (solve puzzle)
  (define words (split-words puzzle))
  (define max-word-length (apply max (map string-length words)))
  (define digits (make-vector 26))

  (let loop ((index 25))
    (vector-set!
      digits
      index
      (build-digit (integer->char (+ 65 index)) words max-word-length))
    (when (< 0 index)
      (loop (- index 1))))
  (vector-sort! digit<? digits)
  (guard
    (e
      ((string? e) e))
    (search
      puzzle
      digits
      0
      0
      0
      0)
    (raise 'no-solution)))
