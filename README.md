CS 361: Programming Languages

Code from the CS 361 slides at Pace University, written out, organized by topic, and tested. The repo covers two languages from the course:

SML (Standard ML): functional programming
Prolog: logic programming
Repo layout
cs361/
├── README.md
├── sml/
│   ├── 1_basics.sml ... 6_binary_trees.sml
│   └── tests/          test files, test runner, results.txt
└── prolog/
    ├── 1_likes.pl ... 7_cut.pl
    └── tests/          test files, test runner, results.txt

Each folder has its own README with a list of what each file covers.

Testing

Every source file has a matching test file in its tests/ folder.

Language	Interpreter	Tests	Result
SML	SOSML 1.6.11	111	111 passed
Prolog	SWI-Prolog 10.1.21	109	109 passed

What the tests check:

Every example from the slides gives the answer shown on the slides.
Edge cases: empty lists, empty trees, 0, negative numbers, duplicates.
Queries that should fail do fail (for example, talkswith(bob, allen)).
Queries with variables return every answer in the right order (for example, all grandchildren of Victoria).
Different versions of the same function agree with each other (for example, exp vs exp1, apply vs map).

The full output of each run is saved in sml/tests/results.txt and prolog/tests/results.txt.

How to run

SML: paste any .sml file into https://sosml.org/editor. To run the tests:

cd sml/tests
npm install
npm test

Prolog: install SWI-Prolog from https://www.swi-prolog.org, or use https://swish.swi-prolog.org. To load a file, run swipl 1_likes.pl. To run the tests:

cd prolog
sh tests/run_tests.sh
