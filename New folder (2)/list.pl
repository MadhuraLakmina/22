list_length([], 0). 
list_length([_ | T], N) :- list_length(T, N1), N is N1 + 1.

my_sum_list([], 0). 
my_sum_list([H | T], S) :- sum_list(T, S1), S is H + S1.


last_element([X], X). 
last_element([_ | T], X) :- last_element(T, X). 

list_head([H|_],H).
list_tail([_|T],T).


second_element([_,X,_],X).


remove_first([_|X],X).

count_occurance([],X,0).
count_occurance([H|T],X,C):-count_occurance(T,X,C1),C is C1+1.
count_occurance([Y|T],X,C):-X\=Y,count_occurance(Y,X,C1).


max(X, Y, X) :- X >= Y. 
max(X, Y, Y) :- Y > X. 



max_cut(X, Y, X) :- X >= Y, !. 
max_cut(_, Y, Y). 

member_cut(X, [X | _]) :- !. 
member_cut(X, [_ | T]) :- member_cut(X, T).


sign(Number,positive):-Number>0,!.
sign(Number,negative):-Number<0,!.
sign(0,zero).


grade(Mark,distinction):-Mark>=75,!.
grade(Mark,pass):-Mark>=50,!.
grade(_,fail).