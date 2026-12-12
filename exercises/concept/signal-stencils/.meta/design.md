# Design

## Goal

Teach the `macros` concept: defining new syntax with `define-syntax` and `syntax-rules`.

## Learning objectives

- Write a macro with `define-syntax` and `syntax-rules`, with a pattern and a template.
- See why some forms can't be procedures: a macro controls when, and how often, code is evaluated, and can introduce names.
- Match any number of pieces with an ellipsis, in a pattern and in a template.
- Write a recursive macro with more than one clause.
- Use a literal in a pattern.
- Rely on hygiene when a template introduces a local name.

## Out of scope

- `syntax-case`, `identifier-syntax`, `let-syntax` and `letrec-syntax`.
- Guile's non-hygienic `define-macro`, and quasiquote.
- Nested ellipses.

## Concepts

- `macros`: `define-syntax` and `syntax-rules`.

## Prerequisites

- `equality`, only to set the syllabus order: no task needs more than `eq?` or `=`.
- Through `equality`: `lambda`, and the concepts up its chain: `let`, `conditionals` (`cond`), `lists` and `numbers`; and `symbols`, for the signal names of task 4 and the results in the introduction's examples.

## Notes for maintainers

- Adapted from Factor's `signal-stencils`, whose macros run Factor code at compile time to build quotations.
  `syntax-rules` fills in templates instead, so the tasks are reworked:
  - Factor's task 1, `twice`, is kept, but on an expression rather than a quotation.
  - Factor's `repeat-quot` takes a literal count, which `syntax-rules` can't count with, so it is dropped.
  - Factor's task 3, `compose-many`, becomes `chain`, a recursive macro that threads a value through steps; its example gives Factor's result, 11.
  - Factor's task 4, `each-literal`, unrolls a loop over literal values; `collect` does the same, and introduces a name.
  - Task 4, `signal-case`, is new, to practise literals and hygiene.
- `quasiquote` is also a prerequisite in the roadmap, but it is docs only, so it can't be listed, and the exercise doesn't need it.
  `symbols`, which `quasiquote` needs, is listed directly instead, since the introduction and task 4 use symbols.
- A macro can't be passed to `test-success` as a procedure, so each test quotes a use of the macro, and `run-macro` in `test.scm` returns a procedure that evaluates it with `eval`.
  The macro is then expanded only when the test runs, inside the test's error handler, so a use that matches none of the student's patterns fails that one test.
  Written directly in the test, the same use would raise a syntax error while the whole test form is expanded, which stops the run, and on the website shows a single error instead of results per task.
- Tests that count evaluations collect output with `call-with-string-output-port`, from the String Ports concept; the student never needs it.
- The test "the last clause must be otherwise" checks that `otherwise` is a literal: without it, `otherwise` would be a pattern variable that matches anything, and every other test would pass.
- The stub's placeholder pattern, `(_ . anything)`, matches every use, so each task's tests fail cleanly until it is written.
