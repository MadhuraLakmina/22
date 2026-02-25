student(alice).
student(bob).
student(carol).

course(maths).
course(cs).
course(physics).

enrolled(alice, maths).
enrolled(bob, maths).
enrolled(bob, cs).
enrolled(carol, physics).
enrolled(carol,maths).

marks(alice, maths, 75).
marks(bob, maths, 45).
marks(bob, cs, 60).
marks(carol, physics, 55).
marks(carol,maths,68).

pass(X, Y) :-
    enrolled(X, Y),
    marks(X, Y, M),
    M > 50.

take_phy(X) :-
    pass(X, maths).
