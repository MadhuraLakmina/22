grade(M , 'A'):-
	M >= 80 , !.
grade(M , 'B'):-
	M >= 65 , !.
grade(M , 'C'):-
	M >= 50 , !.
grade(M , 'D'):-
	M >= 35 , !.
grade(_, 'F').


find_grade :-
	write('Enter the grade : ') ,
	read(M) ,
	grade(M , G) ,
	write('The Grade for ') ,
	write(M) ,
	write(' Marks is : '),
	write(G) , nl.
	
