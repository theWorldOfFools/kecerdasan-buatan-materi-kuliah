% ============================================
% PROGRAM PROLOG - STRUKTUR ORGANISASI
% ============================================

% --------------------------------------------
% FAKTA: BAWAHAN LANGSUNG
% bawahan_langsung(Bawahan, Atasan).
% --------------------------------------------

bawahan_langsung(burhan, adi).

bawahan_langsung(bahrun, burhan).
bawahan_langsung(bisrin, burhan).

bawahan_langsung(fahri, bahrun).
bawahan_langsung(farah, bahrun).

bawahan_langsung(ferdi, bisrin).


% --------------------------------------------
% RULE: ATASAN LANGSUNG
% --------------------------------------------

atasan_langsung(Atasan, Bawahan) :-
    bawahan_langsung(Bawahan, Atasan).


% --------------------------------------------
% RULE REKURSIF: ANAK BUAH
% (langsung maupun tidak langsung)
% --------------------------------------------

anak_buah(X, Y) :-
    bawahan_langsung(X, Y).

anak_buah(X, Y) :-
    bawahan_langsung(X, Z),
    anak_buah(Z, Y).


% --------------------------------------------
% RULE REKURSIF: ATASAN (langsung & tidak)
% --------------------------------------------

atasan(X, Y) :-
    atasan_langsung(X, Y).

atasan(X, Y) :-
    atasan_langsung(X, Z),
    atasan(X, Z).