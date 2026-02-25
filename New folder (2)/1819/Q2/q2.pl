% parent_of/2
parent_of('Fedrik', 'Ella').
parent_of('Fedrik', 'Elizabath').
parent_of('Linda', 'Ella').
parent_of('Linda', 'Elizabath').
parent_of('Zelenski', 'Daniel').
parent_of('Barbara', 'Daniel').
parent_of('Prigozhin', 'Thomas').
parent_of('Ella', 'Thomas').
parent_of('Elizabath', 'Bose').
parent_of('Daniel', 'Bose').

% male/1
male('Fedrik').
male('Zelenski').
male('Daniel').
male('Thomas').
male('Bose').
male('Prigozhin').

% female/1
female('Linda').
female('Barbara').
female('Ella').
female('Elizabath').

% (a)
% father_of(Father, Child) and mother_of(Mother, Child)
father_of(Father, Child) :-
    parent_of(Father, Child),
    male(Father).

mother_of(Mother, Child) :-
    parent_of(Mother, Child),
    female(Mother).

% grandfather_of(Grandfather,Child) and grandmother_of(Grandmother,Child)
grandfather_of(Grandfather, Child) :-
    father_of(Grandfather, Parent),
    parent_of(Parent, Child).

grandmother_of(Grandmother, Child) :-
    mother_of(Grandmother, Parent),
    parent_of(Parent, Child).

% sister_of(Sister,Person)
sister_of(Sister, Person) :-
    parent_of(Parent, Sister),
    parent_of(Parent, Person),
    female(Sister),
    Sister \= Person.

% aunt_of(Aunt,Person) and uncle_of(Uncle,Person)
aunt_of(Aunt, Person) :-
    sister_of(Aunt, Parent),
    parent_of(Parent, Person).

uncle_of(Uncle, Person) :-
    parent_of(Parent, Person),
    parent_of(Grandparent, Parent),
    parent_of(Grandparent, Uncle),
    male(Uncle),
    Uncle \= Parent.


%(b)(i) aunt_of(Aunt,'Bose').

%(ii) grandfather_of(Grandfather, 'Bose').
%     grandmother_of(Grandmother, 'Bose').

%(iii) grandmother_of('Linda', Child).
       grandfather_of('Fedrik', Child).

%(iv) sister_of(Sister, 'Daniel').

