# Prolog

Prolog examples from the CS 361 Predicate Logic and Prolog slides, split up by topic.

## How to run

Install SWI-Prolog from https://www.swi-prolog.org, or use https://swish.swi-prolog.org.

```
swipl 1_likes.pl
?- likes(mary, X).
```

Type `;` (or `n`) after an answer to see the next one.

## Files

| File | What's in it |
|------|--------------|
| `1_likes.pl` | The `likes` facts and simple queries |
| `2_logic_programs.pl` | The propositional program (`e`, `f`, `b`, `c`, `a`) and the royal family program with the grandparent rule `g` |
| `3_explicit_definitions.pl` | `f(x) = if x=0 then 1 else 5` and `g(x) = 2*x` written in Prolog |
| `4_speaks.pl` | The `speaks` facts and the `talkswith` rule |
| `5_recursion.pl` | `factorial` and `fib` |
| `6_lists.pl` | `member` and `append` written by hand |
| `7_cut.pl` | `f` using the cut (`!`) and bubble sort `bsort` |

## Tests

Each file has a matching `tests/test_<file>.pl` written with SWI-Prolog's built-in test library (plunit).
`tests/test_builtins.pl` also checks the built-ins from the "Prolog language" slide: arithmetic, comparisons, type checks, and list predicates.

```
sh tests/run_tests.sh
```

The output is saved to `tests/results.txt`.

## Notes

- Fixes from the slides:
  - The `append` slide names the second clause `append1`. Both clauses are named `append` here so it works.
  - The cut slide writes `f(X,5) :- .`, which is a syntax error. It is written as `f(_,5).` here.
- The slide's `fib` starts at `fib(0,1)`, so `fib(10)` is 89, not 55 like the SML version.
- `talkswith(bob, allen)` fails because they share no language. The slides walk through this as the backtracking example.
