(import (rnrs))

(define (log-level line)
  (cond ((string=? (substring line 0 6) "[INFO]") "INFO")
        ((string=? (substring line 0 7) "[ERROR]") "ERROR")
        (else "WARNING")))

(define (message line)
  (substring line
             (+ (string-length (log-level line)) 4)  ; skip "[", the level, "]", ":" and " "
             (string-length line)))

(define (reformat line)
  (string-append (message line)
                 " ("
                 (string-downcase (log-level line))
                 ")"))

(define (level->code level)
  (cond ((string=? level "INFO") 1)
        ((string=? level "WARNING") 2)
        (else 3)))

(define (short-format line)
  (string-append (number->string (level->code (log-level line)))
                 ":"
                 (message line)))

(define (code->level code)
  (cond ((= code 1) "INFO")
        ((= code 2) "WARNING")
        (else "ERROR")))

(define (long-format short-line)
  (string-append "["
                 (code->level (string->number (substring short-line 0 1)))
                 "]: "
                 (substring short-line 2 (string-length short-line))))
