# Exercism Scheme Track

Welcome to the home of the [Scheme track][track] on [Exercism][exercism].

Exercises are written in portable [R6RS][r6rs] Scheme.
Every exercise must pass under [GNU Guile][guile], which the test runner uses.
Most also pass under [Chez Scheme][chez].

## Repository layout

- `config.json`: the track configuration: concepts, concept exercises and practice exercises.
- `concepts/<slug>/`: one directory per concept, with `introduction.md`, `about.md`, `links.json` and `.meta/config.json`.
- `exercises/concept/<slug>/`: concept exercises, which teach one concept each.
- `exercises/practice/<slug>/`: practice exercises, most of them based on [problem-specifications][problem-specifications].
- `exercises/shared/`: the master copies of `Makefile`, `test-util.ss`, a stub and a test template for new exercises, and in `.docs/` the documentation shown with every exercise.
- `docs/`: student-facing documentation for the track.
- `bin/`: scripts for maintaining the track.

Each exercise directory contains:

- `<slug>.scm`: the stub the student starts from.
- `test.scm`: the tests, which load `test-util.ss`.
- `test-util.ss` and `Makefile`: copies of those in `exercises/shared/`, identical in every exercise, so a change to either must be made in every copy.
- `.docs/`: the instructions, and for concept exercises the hints and the introduction.
- `.meta/`: the reference solution (`exemplar.scm` for a concept exercise, `example.scm` for a practice exercise) and `config.json`.

## Setup

To work on the track you need:

- [GNU Guile][guile] 3.0, and preferably [Chez Scheme][chez] too.
- `bash` and [`jq`][jq], for the scripts in `bin/`.
- Python 3.11 or later, with [Jinja2][jinja2], to generate tests from templates.
- [configlet][configlet], Exercism's track tool, which `bin/fetch-configlet` downloads to `bin/configlet`.

## Running the tests

From an exercise directory, run the tests against the stub:

```sh
make guile
make chez
```

To run them against another file, such as the reference solution, pass it as `solution`:

```sh
make guile solution=.meta/example.scm
```

From the repository root, verify every reference solution:

```sh
bin/verify-exercises         # under Guile, as CI does (also: make ci)
bin/verify-exercises-chez    # under Chez Scheme, skipping the Guile-only exercises it lists
```

Either script takes `-e <slug>` to verify a single exercise.
`bin/verify-exercises-in-docker [<slug>...]` verifies them with the test runner's Docker image.

## Adding a practice exercise

1. Run `bin/add-practice-exercise <slug>`, which adds the exercise to `config.json` and creates its files from `exercises/shared/`.
   It prints the steps that remain.
2. Write the stub and `.meta/example.scm`.
3. Write the tests: either edit `.meta/template.j2` and generate `test.scm` from the canonical data in problem-specifications with `python3 bin/generate_tests <slug>`, or write `test.scm` by hand and delete the template.
4. Check the exercise with `bin/verify-exercises -e <slug>` and `bin/configlet lint`.

## Scheme icon

The Scheme logo was created by [Matthias.f][logo-author] and released under the [Creative Commons Attribution-Share Alike 3.0 Unported][cc-by-sa] license.
We adapted the logo, creating a pink/black version to use on Exercism.

[cc-by-sa]: https://creativecommons.org/licenses/by-sa/3.0/
[chez]: https://cisco.github.io/ChezScheme/
[configlet]: https://exercism.org/docs/building/configlet
[exercism]: https://exercism.org
[guile]: https://www.gnu.org/software/guile/
[jinja2]: https://jinja.palletsprojects.com/
[jq]: https://jqlang.org/
[logo-author]: https://en.wikipedia.org/wiki/User:Matthias.f
[problem-specifications]: https://github.com/exercism/problem-specifications
[r6rs]: https://www.r6rs.org/
[track]: https://exercism.org/tracks/scheme
