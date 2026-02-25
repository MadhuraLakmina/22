dog(fido).
animal(X):-dog(X).
died(fido).

% Facts
dog(fido).
animal(fido).
animal(cat).

% Rule
die(X) :- animal(X).