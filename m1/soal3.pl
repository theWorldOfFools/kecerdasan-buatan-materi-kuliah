% ======================
% FAKTA JENIS KELAMIN
% ======================

laki_laki(anto).
laki_laki(budi).
laki_laki(deni).
laki_laki(rudi).
laki_laki(hadi).
laki_laki(andi).

perempuan(wati).
perempuan(ita).
perempuan(ida).
perempuan(dina).
perempuan(rita).

% ======================
% FAKTA ORANG TUA
% ======================

parent(anto, ita).
parent(wati, ita).

parent(anto, budi).
parent(wati, budi).

parent(anto, ida).
parent(wati, ida).

parent(ita, hadi).
parent(deni, hadi).

parent(budi, dina).

parent(ida, andi).
parent(rudi, andi).

parent(ida, rita).
parent(rudi, rita).

% ======================
% ATURAN DASAR
% ======================

anak(X,Y) :- parent(Y,X).

orang_tua(X,Y) :- parent(X,Y).

saudara(X,Y) :-
    parent(Z,X),
    parent(Z,Y),
    X \= Y.

saudara_laki(X,Y) :-
    saudara(X,Y),
    laki_laki(X).

saudara_perempuan(X,Y) :-
    saudara(X,Y),
    perempuan(X).

paman(X,Y) :-
    saudara(X,Z),
    parent(Z,Y),
    laki_laki(X).

bibi(X,Y) :-
    saudara(X,Z),
    parent(Z,Y),
    perempuan(X).

kakek(X,Y) :-
    parent(X,Z),
    parent(Z,Y),
    laki_laki(X).

nenek(X,Y) :-
    parent(X,Z),
    parent(Z,Y),
    perempuan(X).

% ======================
% FUNGSI CETAK POHON KELUARGA
% ======================

print_tree(Person) :-
    write(Person), nl,
    print_children(Person, 1).

print_children(Parent, Level) :-
    parent(Parent, Child),
    indent(Level),
    write('|-- '), write(Child), nl,
    NextLevel is Level + 1,
    print_children(Child, NextLevel),
    fail.
print_children(_, _).

indent(0).
indent(N) :-
    N > 0,
    write('    '),
    N1 is N - 1,
    indent(N1).