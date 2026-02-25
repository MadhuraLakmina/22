% super(supervisor, phd_student)
super(daniel, lisa).
super(daniel, stewie).
super(lisa, peter).
super(lisa, marge).
super(lisa, maggie).
super(stewie, lois).
super(stewie, peter).
super(lois, meg).
super(peter, brian).
super(marge, chris).
super(marge, bart).

%(a)Procedure to list supervisor-student pairs
supervisor_student(Supervisor, Student) :-
    super(Supervisor, Student).

% (b) Rule for joint supervision
joint_supervision(Supervisor_1, Supervisor_2, Student) :-
    super(Supervisor_1, Student),
    super(Supervisor_2, Student),
    Supervisor_1 @< Supervisor_2.

% (c) Rule for students with the same supervisor
shared_supervisor(Student1, Student2, Supervisor) :-
    super(Supervisor, Student1),
    super(Supervisor, Student2),
    Student1 @< Student2.

% (d) Rule for students whose supervisors share the same supervisor
great_students(Student1, Student2, GreatSupervisor) :-
    super(Supervisor1, Student1),
    super(Supervisor2, Student2),
    Supervisor1 @< Supervisor2,
    super(GreatSupervisor, Supervisor1),
    super(GreatSupervisor, Supervisor2),
    Student1 @< Student2.