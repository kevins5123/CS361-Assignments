likes(john, mary).
likes(mary, sue).
likes(mary, tom).

f(0, 1).
f(X, 5) :- X > 0.

g(X, Y) :- Y is 2 * X.

speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
speaks(Person1, L),
speaks(Person2, L),
Person1 = Person2.

factorial(0, 1).
factorial(N, Result) :-
N > 0,
M is N - 1,
factorial(M, SubResult),
Result is N * SubResult.

fib(0, 1).
fib(1, 1).
fib(N, R) :-
N > 1,
N1 is N - 1,
N2 is N - 2,
fib(N1, R1),
fib(N2, R2),
R is R1 + R2.

member_slide(X, [X | ]).
member_slide(X, [ | Y]) :-
member_slide(X, Y).

append1([], X, X).
append1([H | T], Y, [H | Z]) :-
append1(T, Y, Z).

f_cut(0, 1) :- !.
f_cut(_, 5).

bsort(L, S) :-
append(U, [A, B | V], L),
B < A, !,
append(U, [B, A | V], M),
bsort(M, S).
bsort(L, L).

/* ============================================================================
Tests
============================================================================ */
test(likes_direct_fact) :-
likes(john, mary).

test(likes_all_solutions_backtracking) :-
findall(X, likes(mary, X), Liked),
assertion(Liked == [sue, tom]).

test(likes_closed_world_false, [fail]) :-
likes(sue, tom).

test(likes_reverse_lookup) :-
findall(Who, likes(Who, mary), Fans),
assertion(Fans == [john]).

test(f_zero_case) :-
findall(Y, f(0, Y), Ys),
assertion(Ys == [1]).

test(f_positive_case) :-
findall(Y, f(3, Y), Ys),
assertion(Ys == [5]).

test(f_negative_case_fails, [fail]) :-
f(-2, _).

test(g_forward_evaluation) :-
g(4, Y),
assertion(Y =:= 8).

test(g_uninstantiated_rhs_throws_error, [throws(error(instantiation_error, ))]) :-
g(, 8).

test(f_cut_determinism) :-
findall(Y, f_cut(0, Y), Ys),
assertion(Ys == [1]).

test(f_cut_fallback) :-
f_cut(10, Y),
assertion(Y == 5).

test(talkswith_no_common_language, [fail]) :-
talkswith(bob, allen).

test(talkswith_variable_query_excludes_self) :-
findall(Who, talkswith(Who, allen), Partners),
assertion(Partners == [mary]).

test(talkswith_mary_partners) :-
findall(Who, talkswith(mary, Who), Partners),
assertion(Partners == [allen, bob]).

test(factorial_base_case) :-
factorial(0, X),
assertion(X =:= 1).

test(factorial_slide_trace_case) :-
factorial(4, X),
assertion(X =:= 24).

test(factorial_negative_fails, [fail]) :-
factorial(-1, _).

test(fib_base_cases) :-
fib(0, R0),
fib(1, R1),
assertion(R0 =:= 1),
assertion(R1 =:= 1).

test(fib_sequence_values) :-
findall(R, (between(0, 6, N), fib(N, R)), Seq),
assertion(Seq == [1, 1, 2, 3, 5, 8, 13]).

test(member_found) :-
member_slide(b, [a, b, c]).

test(member_not_found, [fail]) :-
member_slide(z, [a, b, c]).

test(member_empty_list, [fail]) :-
member_slide(_, []).

test(member_generates_all_elements) :-
findall(X, member_slide(X, [1, 2, 3]), Xs),
assertion(Xs == [1, 2, 3]).

test(append1_slide_example) :-
append1([english, russian], [spanish], L),
assertion(L == [english, russian, spanish]).

test(append1_empty_left) :-
append1([], [a, b], L),
assertion(L == [a, b]).

test(append1_split_mode_backtracking) :-
findall(L1-L2, append1(L1, L2, [1, 2]), Splits),
assertion(Splits == [[]-[1, 2], [1]-[2], [1, 2]-[]]).

test(bsort_slide_example_deterministic) :-
findall(Ans, bsort([5, 2, 3, 1], Ans), Solutions),
assertion(Solutions == [[1, 2, 3, 5]]).

test(bsort_empty_list) :-
bsort([], Ans),
assertion(Ans == []).

test(bsort_single_element) :-
bsort([42], Ans),
assertion(Ans == [42]).

test(bsort_already_sorted) :-
bsort([1, 2, 3, 4], Ans),
assertion(Ans == [1, 2, 3, 4]).

test(bsort_with_duplicates) :-
bsort([3, 1, 3, 2, 1], Ans),
assertion(Ans == [1, 1, 2, 3, 3]).
