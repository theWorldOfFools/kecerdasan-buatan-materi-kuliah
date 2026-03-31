/* =========================
   SOAL 1 - REPRESENTASI PROLOG
   ========================= */

% ===== FAKTA =====
mahasiswa(andi).
jurusan(andi, elektro).
mata_kuliah(kalkulus).
sulit(kalkulus).
tidak_hadir(andi, kalkulus).

% ===== ATURAN =====

% Setiap mahasiswa elektro adalah mahasiswa teknik
mahasiswa_teknik(X) :-
    jurusan(X, elektro).

% Jika mahasiswa teknik, maka dia bisa suka atau benci kalkulus
% (default kita definisikan dari kondisi)

% Setiap mahasiswa pasti menyukai suatu matakuliah
suka(X, Y) :-
    mahasiswa(X),
    mata_kuliah(Y),
    not(benci(X, Y)).

% Jika mahasiswa tidak hadir pada matakuliah sulit, maka tidak suka
benci(X, Y) :-
    mahasiswa(X),
    sulit(Y),
    tidak_hadir(X, Y).

/* ===== QUERY YANG DIGUNAKAN =====
?- suka(andi, kalkulus).
?- benci(andi, kalkulus).
*/