print_table(I , _ , M) :-
	I > M , !.

print_table(I , N , M) :-
	Result  is  I * N ,
	write(I) , write(' X ') , write(' N ') , write(' = ') , write(Result) , nl ,
	NextI is  I+1 ,
	print_table(NextI ,N , M).


multi_table :-
	write('Enter the N (multiplier) : '),
	read(N) ,
	write('Enter the M (limit) : '),
	read(M) ,
	print_table(1 , N , M).