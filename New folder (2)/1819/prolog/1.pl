write_example :-
    open('test.txt', write, Stream),
    write(Stream, 'Hello Prolog!'),
    close(Stream).