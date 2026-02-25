%John can read and is wealthy.
can_read(john).
not(poor(john)).

%R1 Those people who read are not stupid.
smart(Person) :- can_read(Person).

%R2 All people who are not poor and are smart are happy.
happy(Person) :- not(poor(Person)), smart(Person).

%R3 Happy people have exciting lives.
exciting_life(Person) :- happy(Person).

%Can anyone be found with an exciting life?