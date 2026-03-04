% Fakta orang tua
parent(hari, agus).
parent(agus, budi).
parent(agus, ani).
parent(budi, ria).
parent(budi, ita).
parent(ani, rudi).

% Aturan saudara
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Aturan kakek/nenek
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Aturan leluhur
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

    % Menampilkan pohon keluarga dari seseorang
print_tree(Person) :-
    write(Person), nl,
    print_children(Person, 1).

% Mencetak anak dengan indentasi
print_children(Parent, Level) :-
    parent(Parent, Child),
    indent(Level),
    write('|-- '), write(Child), nl,
    NextLevel is Level + 1,
    print_children(Child, NextLevel),
    fail.
print_children(_, _).

% Membuat indentasi
indent(0).
indent(N) :-
    N > 0,
    write('    '),
    N1 is N - 1,
    indent(N1).