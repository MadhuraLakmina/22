pascal(R , 1 , 1 ) .
pascal(R , R , 1 ) .


pascal(R , N ,V ) :- 
	R > 1 ,
	N > 1 ,
	N < R ,
	R1 is  R -1 ,
	N1 is N - 1  ,
	pascal(R1 ,N1 ,V1) ,
	pascal(R1 ,N ,V2) ,
	V is V1 + V2 , !.


	

spaces(0).
spaces(N) :-
    N > 0,
    write(' '),
    N1 is N - 1,
    spaces(N1).


print_row(R, N) :-
    N =< R,
    pascal(R, N, V),
    write(V), write(' '),
    N1 is N + 1,
    print_row(R, N1).
print_row(_, _).


pascal_tree(R) :-
    pascal_tree(R, 1).

pascal_tree(R, I) :-
    I =< R,
    S is R - I,
    spaces(S),
    print_row(I, 1),
    nl,
    I1 is I + 1,
    pascal_tree(R, I1).
pascal_tree(_, _).
