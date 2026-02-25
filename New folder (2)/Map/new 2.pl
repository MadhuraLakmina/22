Path(gate, sport room, 180).
Path (library, Siddha, 40).

      Path (IT, canteen, 40).
      Path (Hostel, gate, 200) .

      Path (gate, fcbs, 400).
      Path (Hostel, sport room, 100).

      Path (fcbs, sport room, 220).
      Path (FAS, canteen, 60).

      Path (fas, CBS, 200).
      Path (gate, library, 120).

5.	travel (Start, Goal, Visited, Path, Distance) :-
path (Start, Next, Dist),
\+ member (Next, Visited),
(
Next = Goal -> Path = [Goal|Visited],
Distance is Dist
;
travel(Next, Goal, [Next|Visited], P, D1),
Path = P,
Distance is D1 + Dist
).
