/* =========================
   SOAL 2 - KANIBAL & VEGETARIAN
   ========================= */

% State: state(VKiri, KKiri, PerahuPosisi)
% PerahuPosisi: kiri / kanan

% ===== KONDISI AWAL =====
initial_state(state(2,2,kiri)).

% ===== KONDISI TUJUAN =====
goal_state(state(0,0,kanan)).

% ===== ATURAN VALID =====
valid(V, K) :-
    V >= K ; V = 0.

% ===== PERPINDAHAN =====
move(state(VK, KK, kiri), state(VK2, KK2, kanan)) :-
    member((DV, DK), [(2,0),(0,2),(1,1),(1,0),(0,1)]),
    VK2 is VK - DV,
    KK2 is KK - DK,
    VK2 >= 0, KK2 >= 0,
    valid(VK2, KK2),
    Vkanan is 2 - VK2,
    Kkanan is 2 - KK2,
    valid(Vkanan, Kkanan).

move(state(VK, KK, kanan), state(VK2, KK2, kiri)) :-
    member((DV, DK), [(2,0),(0,2),(1,1),(1,0),(0,1)]),
    VK2 is VK + DV,
    KK2 is KK + DK,
    VK2 =< 2, KK2 =< 2,
    valid(VK2, KK2),
    Vkanan is 2 - VK2,
    Kkanan is 2 - KK2,
    valid(Vkanan, Kkanan).

% ===== SEARCH (DFS sederhana) =====
solve(Path) :-
    initial_state(Start),
    dfs(Start, [Start], Path).

dfs(State, Visited, Visited) :-
    goal_state(State).

dfs(State, Visited, Path) :-
    move(State, Next),
    not(member(Next, Visited)),
    dfs(Next, [Next|Visited], Path).

/* ===== QUERY =====
?- solve(Path).
*/