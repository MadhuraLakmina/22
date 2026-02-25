animal(dog).
animal(cat).
animal(whale).
animal(bat).

mammal(dog).
mammal(cat).
mammal(whale).
mammal(bat).

lives_in_water(whale).

can_fly(bat).

cannot_fly(X) :- mammal(X), lives_in_water(X).

warm_blooded(X) :- mammals(X).

