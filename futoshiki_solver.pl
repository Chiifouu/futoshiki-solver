% Importation de la bibliothèque clpfd pour les contraintes.
:- use_module(library(clpfd)).

% Définition des opérateurs(>,<,=) pour les contraintes entre les cases.
:- op(650, xfy, <).
:- op(650, xfy, >).
:- op(650, xfy, =).

% Récupération de lélément à la position (X, Y) dans la grille pour obtenir la valeur.
get_value(X, Y, Grid, Value) :-
    nth0(Y, Grid, Row),
    nth0(X, Row, Value).

% Prédicats imposant les contraintes de supériorité entre deux cases spécifiques de la grille.
apply_constraint(Grid, (X1,Y1)>(X2,Y2)) :-
    get_value(X1, Y1, Grid, Val1),
    get_value(X2, Y2, Grid, Val2),
    Val1 #> Val2.

% Prédicats imposant les contraintes dinfériorité entre deux cases spécifiques de la grille.
apply_constraint(Grid, (X1,Y1)<(X2,Y2)) :-
    get_value(X1, Y1, Grid, Val1),
    get_value(X2, Y2, Grid, Val2),
    Val1 #< Val2.

% Contrainte dégalité fixant la valeur possible dune case à une liste spécifique.
apply_constraint(Grid, (X,Y)=L) :-
    get_value(X, Y, Grid, Val),
    list_to_fdset(L, Set),
    Val in_set Set.

% Résolution du puzzle Futoshiki : configuration de la grille et application des contraintes.
solve_puzzle(Size, Constraints, Grid) :-
    length(Grid, Size), % Définit la taille de la grille.
    maplist(same_length(Grid), Grid),  % Sassure que toutes les lignes ont la meme longueur.
    append(Grid, Values),
    Values ins 1..Size, % Affecte les valeurs possibles pour chaque case.
    maplist(all_distinct, Grid), % Toutes les valeurs dans une ligne doivent être distinctes.
    transpose(Grid, GridRotated),  % Transpose la grille pour traiter les colonnes.
    maplist(all_distinct, GridRotated), % Toutes les valeurs dans une colonne doivent être distinctes.
    maplist(apply_constraint(Grid), Constraints), % Applique toutes les contraintes spécifiques.
    maplist(label, Grid).  % Cherche des valeurs spécifiques pour satisfaire toutes les contraintes données.

% Demande faite à lutilisateur afin dobtenir la taille et les contraintes pour résoudre le jeu.
start :-
    writeln('Entrez la taille de la grille Futoshiki:'),
    read(Size), % Lecture de la taille de la grille.
    length(Grid, Size),
    maplist(same_length(Grid), Grid),
    writeln('Saisir les contraintes sous forme de liste de termes ex : [(0,1)>(0,0), (2,3)<(3,3), (1,2)=[3]]. Entrez une liste vide [] si aucune contrainte.'),
    read(Constraints), % Lecture des contraintes imposées par lutilisateur.
    solve_puzzle(Size, Constraints, Grid),
    maplist(writeln, Grid). % Affichage de la grille finale résolue.


/*
  exemple dutilisation : 

start.

Entrez la taille de la grille Futoshiki:
|: 4.

Saisir les contraintes sous forme de liste de termes ex : [(1,1)>(0,0), (2,1)<(1,0), (3,2)=[4]]. Entrez une liste vide [] si aucune contrainte.'),
|: [(1,1)>(0,0), (2,1)<(1,0), (3,2)=[4]].

[1,2,4,3]
[3,4,1,2]
[2,1,3,4]
[4,3,2,1]

*/