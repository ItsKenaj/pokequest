%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Map / Grid View Definitions
%%
%% Grid state dataset facts:
%%   playerpos(col, row)
%%   visited(col, row)
%%   encounterroll(n)    ; 1..100, set by JS before querying wildencounteroccurs
%%   spawnroll(n)        ; 1..100, set by JS before querying spawnresult
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% ADJACENCY — cardinal directions only
%% EpilogJS requires functional arithmetic: plus/minus not infix
%%==============================================================

adjacent(C, R, C2, R) :-
    cell(C, R) &
    evaluate(plus(C,1), C2) &
    cell(C2, R)

adjacent(C, R, C2, R) :-
    cell(C, R) &
    evaluate(minus(C,1), C2) &
    cell(C2, R)

adjacent(C, R, C, R2) :-
    cell(C, R) &
    evaluate(plus(R,1), R2) &
    cell(C, R2)

adjacent(C, R, C, R2) :-
    cell(C, R) &
    evaluate(minus(R,1), R2) &
    cell(C, R2)

%%==============================================================
%% LEGAL PLAYER MOVES FROM CURRENT POSITION
%%==============================================================

legalplayermove(C2, R2) :-
    playerpos(C, R) &
    adjacent(C, R, C2, R2)

%%==============================================================
%% REACHABILITY (recursive view)
%% reachable(C, R) — cell reachable from the start cell
%% Demonstrates recursive LP: base case + inductive step
%%==============================================================

reachable(C, R) :-
    startcell(C, R)

reachable(C2, R2) :-
    reachable(C, R) &
    adjacent(C, R, C2, R2)

%%==============================================================
%% GOAL STATUS
%%==============================================================

atgoal :-
    playerpos(C, R) &
    goalcell(C, R)

goalreachable :-
    goalcell(C, R) &
    reachable(C, R)

%%==============================================================
%% TERRAIN AT PLAYER POSITION
%%==============================================================

playerterrain(T) :-
    playerpos(C, R) &
    terrain(C, R, T)

%%==============================================================
%% WILD ENCOUNTER CHECK
%% JS sets encounterroll(N) in the dataset before querying this.
%% wildencounteroccurs is true when the roll falls within the
%% encounter rate for the current terrain.
%%==============================================================

wildencounteroccurs :-
    playerterrain(T) &
    encounterrate(T, Rate) &
    encounterroll(Roll) &
    leq(Roll,Rate)

%%==============================================================
%% SPAWN RESOLUTION
%% spawnresult(Pokemon) — which pokemon appears in the encounter.
%%==============================================================

spawnresult(Pokemon) :-
    playerterrain(T) &
    spawnroll(Roll) &
    spawnbracketlo(T, Pokemon, Lo) &
    spawnbrackethi(T, Pokemon, Hi) &
    leq(Lo,Roll) &
    leq(Roll,Hi) &
    playerpokemon(Player) &
    distinct(Pokemon, Player)

%%==============================================================
%% DISTANCE TO GOAL (Manhattan distance)
%%==============================================================

distancetogoal(D) :-
    playerpos(PC, PR) &
    goalcell(GC, GR) &
    evaluate(minus(GC,PC), DC) &
    evaluate(minus(GR,PR), DR) &
    evaluate(plus(abs(DC),abs(DR)), D)

%%==============================================================
%% VISITED / UNVISITED
%%==============================================================

cellvisited(C, R) :- visited(C, R)

cellunvisited(C, R) :-
    cell(C, R) &
    ~visited(C, R)
