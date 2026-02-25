% Left side connections
path(gate, fas, 100).
path(fas, gate, 100).

path(gate, library, 120).
path(library, gate, 120).

path(gate, fcbs, 200).
path(fcbs, gate, 200).

% Right side connections
path(gate, siddha, 90).
path(siddha, gate, 90).

path(siddha, canteen, 150).
path(canteen, siddha, 150).

path(canteen, medic, 70).
path(medic, canteen, 70).

path(medic, sports_room, 60).
path(sports_room, medic, 60).

path(sports_room, ground, 100).
path(ground, sports_room, 100).

path(ground, girls_hostel, 50).
path(girls_hostel, ground, 50).

path(ground, boys_hostel, 80).
path(boys_hostel, ground, 80).


% DFS travel from Start to Destination
travel(Start, End, Visited, [End|Visited], Dist) :-
    path(Start, End, Dist).

travel(Start, End, Visited, Path, Dist) :-
    path(Start, Next, D1),
    Next \== End,
    \+ member(Next, Visited),
    travel(Next, End, [Next|Visited], Path, D2),
    Dist is D1 + D2.
