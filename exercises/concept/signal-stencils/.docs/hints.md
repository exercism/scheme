# Hints

## General

- Write each macro as `define-syntax` with `syntax-rules`, and replace the placeholder clause in the stub with your own.
- A pattern describes a use of the macro, and its template is the code that replaces it.
  Write out the code from the `; becomes` line of the example, then turn it into a template.
- [Syntax-Rules Transformers][web-tspl-syntax-rules] in The Scheme Programming Language has many examples.

## 1. Twice over

- One pattern variable is enough.
- Which form evaluates several expressions in order, and returns the value of the last?

## 2. Collect readings

- The pattern needs an ellipsis after the values, inside the parentheses with the name.
- In the template, an ellipsis after a sub-template repeats it once for each value.
- A pattern variable that matched only once, such as the name or the body, can appear inside a repeated sub-template.

## 3. Chain the steps

- This macro needs two clauses: one for no steps, and one for at least one step.
- A step is a list, so its pattern can be a list too, with a pattern variable for the procedure and an ellipsis for its arguments.
- The second clause can rewrite one step, then use `chain` again on the result and the remaining steps.

## 4. Read the signal

- `otherwise` is a literal: put it in the list after `syntax-rules`.
- In a pattern, an ellipsis can be followed by more pattern, such as the last clause.
- `cond` already returns the first result whose test is true, and evaluates no others.
- Bind the code to a local name with `let`, so that it is evaluated once.
  Hygiene keeps that name from clashing with any name in the clauses.

[web-tspl-syntax-rules]: https://www.scheme.com/tspl4/syntax.html#./syntax:h2
