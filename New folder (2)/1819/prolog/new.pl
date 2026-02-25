process_file:-
        read(Line),
        Line \== end_of_file,
        process(Line).

process_file:-
       !.

process(Line):-
       write(Line),
       nl,
       process_file.