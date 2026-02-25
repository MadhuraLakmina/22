%John did not study but he is lucky.
person(john). 
not(study(john)).
lucky(john).

%R1 Anyone passing his history exams and winning the lottery is happy.
happy(Person) :- pass_history_exam(Person), win_lottery(Person).

%R2 But anyone who studies or is lucky can pass all his exams.
pass_all_exam(Person) :-  study(Person) ; lucky(Person).

%R3 Anyone who is lucky wins the lottery.
win_lottery(Person) :- lucky(Person).

%R4 Assume that passing all exams implies passing history exams.
pass_history_exam(Person) :- pass_all_exam(Person).