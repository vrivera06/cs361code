:- use_module(library(plunit)).

:- begin_tests(arithmetic).

test(is_assignment, true(X == 9)) :- X is 4+5.
test(sin, true(X =:= 1.0)) :- X is sin(pi/2).
test(mod, true(X == 1)) :- X is 7 mod 3.
test(abs, true(X == 5)) :- X is abs(-5).
test(min_max, true(A-B == 2-9)) :- A is min(2,9), B is max(2,9).
test(sqrt, true(X =:= 3.0)) :- X is sqrt(9).
test(power, true(X =:= 8)) :- X is 2^3.

:- end_tests(arithmetic).

:- begin_tests(comparisons).

test(arith_equal) :- 2+2 =:= 4.
test(arith_not_equal) :- 2+2 =\= 5.
test(not_identical) :- a \== b.
test(greater) :- 5 > 3.
test(less) :- 3 < 5.
test(greater_equal) :- 5 >= 5.
test(less_equal) :- 4 =< 5.

:- end_tests(comparisons).

:- begin_tests(type_checks).

test(var) :- var(_).
test(nonvar) :- nonvar(a).
test(integer) :- integer(3).
test(float) :- float(2.5).
test(number) :- number(5).
test(atom) :- atom(hello).
test(string) :- string("Hello").
test(not_integer, [fail]) :- integer(2.5).

:- end_tests(type_checks).

:- begin_tests(builtin_list_predicates).

test(length, true(N == 3)) :- length([a,b,c],N).
test(reverse, true(R == [3,2,1])) :- reverse([1,2,3],R).
test(sort_removes_duplicates, true(S == [1,2,3])) :- sort([3,1,2,3,1],S).

:- end_tests(builtin_list_predicates).
