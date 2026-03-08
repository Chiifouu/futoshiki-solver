:- use_module(library(clpfd)).

:- op(650, xfy, <).
:- op(650, xfy, >).
:- op(650, xfy, =).

nth0_matrix(X, Y, Matrix, Value) :-
    nth0(Y, Matrix, Row),
    nth0(X, Row, Value).

constraint_holds(Matrix, (X1,Y1)>(X2,Y2)) :-
    nth0_matrix(X1, Y1, Matrix, Elem1),
    nth0_matrix(X2, Y2, Matrix, Elem2),
    Elem1 #> Elem2.
constraint_holds(Matrix, (X1,Y1)<(X2,Y2)) :-
    nth0_matrix(X1, Y1, Matrix, Elem1),
    nth0_matrix(X2, Y2, Matrix, Elem2),
    Elem1 #< Elem2.
constraint_holds(Matrix, (X,Y)=L) :-
    nth0_matrix(X, Y, Matrix, Elem),
    list_to_fdset(L, Set),
    Elem in_set Set.

solve_futoshiki(Size, Constraints, Board) :-
    length(Board, Size),
    maplist(same_length(Board), Board),
    append(Board, Values),
    Values ins 1..Size,
    maplist(all_distinct, Board),
    transpose(Board, BoardRotated),
    maplist(all_distinct, BoardRotated),
    maplist(constraint_holds(Board), Constraints),
    maplist(label, Board).

start :-
    writeln('Enter the size of the Futoshiki grid:'),
    read(Size),
    length(Board, Size),
    maplist(same_length(Board), Board),
    writeln('Enter constraints as a list of terms (e.g., [(0,1)>(0,0), (2,3)<(3,3), (1,2)=[3]]). Enter empty list [] if no constraints.'),
    read(Constraints),
    solve_futoshiki(Size, Constraints, Board),
    maplist(writeln, Board).



/*
  exemple dutilisation : 
start.
Enter the size of the Futoshiki grid:
|: 4.
Enter constraints as a list of terms (e.g., [(0,1)>(0,0), (2,3)<(3,3), (1,2)=[3]]). Enter empty list [] if no constraints.
|: [(0,1)>(0,0), (1,1)<(2,1), (2,2)=[3]].
[1,2,4,3]
[3,1,2,4]
[2,4,3,1]
[4,3,1,2]
true .
*/

/*
:- op(650, xfy, <).
:- op(650, xfy, >).
:- op(650, xfy, =).

nth0_matrix(X, Y, Matrix, Value) :-
    nth0(Y, Matrix, Row),
    nth0(X, Row, Value).

constraint_holds(Matrix, (X1,Y1)>(X2,Y2)) :-
  nth0_matrix(X1, Y1, Matrix, Elem1),
  nth0_matrix(X2, Y2, Matrix, Elem2),
  Elem1 #> Elem2.
constraint_holds(Matrix, (X1,Y1)<(X2,Y2)) :-
  nth0_matrix(X1, Y1, Matrix, Elem1),
  nth0_matrix(X2, Y2, Matrix, Elem2),
  Elem1 #< Elem2.
constraint_holds(Matrix, (X,Y)=L) :-
  nth0_matrix(X, Y, Matrix, Elem),
  list_to_fdset(L, Set),
  Elem in_set Set.

solve_futoshiki(Size, Constraints, Board) :-
  length(Board, Size),
  maplist(same_length(Board), Board),

  append(Board, Values), 
  Values ins 1..Size, 
  maplist(all_distinct, Board), 

  transpose(Board, BoardRotated),
  maplist(all_distinct, BoardRotated), 

  maplist(constraint_holds(Board), Constraints),
  maplist(label, Board).

  start :-
    Board = [
        [_, _, _, _],
        [_, _, _, _],
        [_, _, _, _],
        [_, _, _, _]
    ],
    Constraints = [
        (0,1) > (0,0),
        (2,3) < (3,3),
        (1,2) = [3]
    ],
    solve_futoshiki(4, Constraints, Board),
    maplist(writeln, Board).





:- use_module(library(clpfd)).

:- op(650, xfy, <).
:- op(650, xfy, >).
:- op(650, xfy, =).

start :-
    writeln('Enter the size of the Futoshiki grid:'),
    read(Size),
    length(Board, Size),
    maplist(length_list(Size), Board),
    read_constraints(Size, Constraints),
    solve_futoshiki(Size, Constraints, Board),
    maplist(print_row, Board).

read_constraints(Size, Constraints) :-
    writeln('Enter constraints (enter "done" when finished):'),
    read_constraint(Size, [], Constraints).

read_constraint(Size, Acc, Constraints) :-
    writeln('Enter constraint (format: (X1,Y1)>(X2,Y2), (X1,Y1)<(X2,Y2), or (X,Y)=[Vals] or done.):'),
    read(Term),
    (   Term = done -> Constraints = Acc
    ;   validate_constraint(Term, Size), !,
        read_constraint(Size, [Term|Acc], Constraints)
    ).

validate_constraint((X1,Y1)>(X2,Y2), Size) :-
    within_bounds(X1, Y1, Size),
    within_bounds(X2, Y2, Size).
validate_constraint((X1,Y1)<(X2,Y2), Size) :-
    within_bounds(X1, Y1, Size),
    within_bounds(X2, Y2, Size).
validate_constraint((X,Y)=[_], Size) :-
    within_bounds(X, Y, Size).

within_bounds(X, Y, Size) :-
    X >= 0, X < Size,
    Y >= 0, Y < Size.

solve_futoshiki(Size, Constraints, Board) :-
    append(Board, Values),
    Values ins 1..Size,
    maplist(all_distinct, Board),
    transpose(Board, BoardRotated),
    maplist(all_distinct, BoardRotated),
    maplist(constraint_holds(Board), Constraints),
    maplist(label, Board).

constraint_holds(Matrix, (X1,Y1)>(X2,Y2)) :-
    nth0_matrix(X1, Y1, Matrix, Elem1),
    nth0_matrix(X2, Y2, Matrix, Elem2),
    Elem1 #> Elem2.
constraint_holds(Matrix, (X1,Y1)<(X2,Y2)) :-
    nth0_matrix(X1, Y1, Matrix, Elem1),
    nth0_matrix(X2, Y2, Matrix, Elem2),
    Elem1 #< Elem2.
constraint_holds(Matrix, (X,Y) = L) :-
    nth0_matrix(X, Y, Matrix, Elem),
    Elem in L.

print_row(Row) :-
    writeln(Row).

length_list(Len, List) :-
    length(List, Len).

nth0_matrix(X, Y, Matrix, Value) :-
    nth0(Y, Matrix, Row),
    nth0(X, Row, Value).





 * Nonogram/paint-by-numbers solver in SWI-Prolog. Uses CLP(FD),
 * in particular the automaton/3 (finite-state/RE) constraint.
 * Copyright (c) 2011 Lars Buitinck.
 * Do with this code as you like, but don't remove the copyright notice.
 

:- use_module(library(clpfd)).

nono(RowSpec, ColSpec, Grid) :-
    rows(RowSpec, Grid),
    transpose(Grid, GridT),
    rows(ColSpec, GridT).

rows([], []).
rows([C|Cs], [R|Rs]) :-
    row(C, R),
    rows(Cs, Rs).

row(Ks, Row) :-
    sum(Ks,  #=, Ones),
    sum(Row, #=, Ones),
    arcs(Ks, Arcs, start, Final),
    append(Row, [0], RowZ),
    automaton(RowZ, [source(start), sink(Final)], [arc(start,0,start) | Arcs]).

% Make list of transition arcs for finite-state constraint.
arcs([], [], Final, Final).
arcs([K|Ks], Arcs, CurState, Final) :-
    gensym(state, NextState),
    (K == 0 ->
        Arcs = [arc(CurState,0,CurState), arc(CurState,0,NextState) | Rest],
        arcs(Ks, Rest, NextState, Final)
    ;
        Arcs = [arc(CurState,1,NextState) | Rest],
        K1 #= K-1,
        arcs([K1|Ks], Rest, NextState, Final)
    ).


make_grid(Grid, X, Y, Vars) :-
    length(Grid,X),
    make_rows(Grid, Y, Vars).
make_rows([], _, []).
make_rows([R|Rs], Len, Vars) :-
    length(R, Len),
    make_rows(Rs, Len, Vars0),
    append(R, Vars0, Vars).

print([]).
print([R|Rs]) :-
    print_row(R),
    print(Rs).
print_row([]) :- nl.
print_row([X|R]) :-
    (X == 0 ->
        write(' ')
    ;
        write('x')
    ),
    print_row(R).


go :-
    example1(X, Y, Rows, Cols),
    make_grid(Grid, X, Y, Vars),
    nono(Rows, Cols, Grid),
    label(Vars),
    print(Grid).

    */