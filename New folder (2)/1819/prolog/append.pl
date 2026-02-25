append_example :-
    open('test.txt', append, Stream),
    nl(Stream),
    write(Stream, 'This is a new line added later.'),
    close(Stream),
    write('Text appended to test.txt'), nl.