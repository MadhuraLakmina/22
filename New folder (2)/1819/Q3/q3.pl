% Maze
path(square(1, 1), square(9, 1)).
path(square(1, 1), square(1, 2)).

path(square(9, 1), square(9, 3)).

path(square(1, 2), square(8, 2)).

path(square(8, 2), square(8, 8)).
path(square(8, 2), square(8, 6)).
path(square(8, 2), square(8, 5)).

path(square(8, 6), square(9, 6)).

path(square(9, 6), square(9, 4)).
path(square(9, 6), square(9, 7)).

path(square(8, 5), square(7, 5)).

path(square(7, 5), square(7, 6)).
path(square(7, 5), square(7, 3)).

path(square(7, 3), square(1, 3)).
path(square(7, 3), square(2, 3)).

path(square(7, 6), square(2, 6)).
path(square(7, 6), square(3, 6)).
path(square(7, 6), square(4, 6)).
path(square(7, 6), square(5, 6)).
path(square(7, 6), square(6, 6)).

path(square(6, 6), square(6, 8)).
path(square(6, 8), square(5, 8)).
path(square(5, 8), square(5, 7)).

path(square(5, 6), square(5, 5)).
path(square(5, 5), square(6, 5)).

path(square(4, 6), square(4, 8)).

path(square(3, 6), square(3, 4)).

path(square(2, 6), square(2, 3)).

path(square(1, 3), square(1, 9)).
path(square(1, 3), square(1, 8)).

path(square(1, 9), square(2, 9)).

path(square(1, 8), square(3, 8)).

path(square(3, 8), square(3, 7)).
path(square(3, 8), square(3, 9)).  

path(square(3, 7), square(2, 7)).

path(square(3, 9), square(9, 9)).
path(square(3, 9), square(7, 9)).

path(square(9, 9), square(9, 8)).

path(square(7, 9), square(7, 7)).

path(square(4, 4), square(6, 4)).
path(square(4, 4), square(4, 5)).

% Bidirectional paths
connected(X, Y) :- path(X, Y).
connected(X, Y) :- path(Y, X).

travel(End, End, Visited, [End | Visited]).
travel(Current, End, Visited, Route) :- 
    connected(Current, Next),
    \+ member(Next, Visited),
    travel(Next, End, [Next | Visited], Route).

route :-
    travel(square(1, 1), square(9, 9), [square(1, 1)], Path),
    reverse(Path, CorrectPath),
    write(CorrectPath), nl.