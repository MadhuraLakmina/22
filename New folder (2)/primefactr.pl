prime_factors(1, []) :- !.

prime_factors(N, [F|L]) :-
    N > 1,
    smallest_factor(N, 2, F),
    N1 is N // F,
    prime_factors(N1, L).

smallest_factor(N, F, F) :-
    N mod F =:= 0, !.

smallest_factor(N, F, R) :-
    F1 is F + 1,
    smallest_factor(N, F1, R).
