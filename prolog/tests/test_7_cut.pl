:- use_module(library(plunit)).
:- consult('../7_cut.pl').

:- begin_tests(f_with_cut).

test(f_of_0, true(Y == 1)) :- f(0,Y).
test(f_of_0_one_answer_only, all(Y == [1])) :- f(0,Y).
test(f_of_3, true(Y == 5)) :- f(3,Y).

:- end_tests(f_with_cut).

:- begin_tests(bubble_sort).

test(slide_example, [true(S == [1,2,3,5]), nondet]) :- bsort([5,2,3,1],S).
test(already_sorted, [true(S == [1,2,3]), nondet]) :- bsort([1,2,3],S).
test(reversed, [true(S == [1,2,3,4,5]), nondet]) :- bsort([5,4,3,2,1],S).
test(duplicates_kept, [true(S == [1,1,2,3,3]), nondet]) :- bsort([3,1,3,2,1],S).
test(empty, [true(S == []), nondet]) :- bsort([],S).
test(single, [true(S == [7]), nondet]) :- bsort([7],S).
test(negatives, [true(S == [-4,-1,0,2]), nondet]) :- bsort([0,-1,2,-4],S).
test(first_answer_is_sorted, true(S == [1,2,3,5])) :- once(bsort([5,2,3,1],S)).

:- end_tests(bubble_sort).
