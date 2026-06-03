%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Map Dataset
%% Dynamic grid, terrain, encounter rates, spawn brackets
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% GRID CELLS
%%==============================================================

%% Generated randomly by JS at game start via Engine.addFact().
%% cell(col, row), startcell(col, row), and goalcell(col, row)
%% are based on a random grid size from 4 to 8 inclusive.

%%==============================================================
%% TERRAIN
%% Generated randomly by JS at game start via Engine.addFact().
%% terrain(col, row, type) — type is grass | water | cave
%% Start cell (0,0) and the goal cell are always grass.
%%==============================================================

%%==============================================================
%% TILE XP BONUS — XP awarded for stepping on a new (unvisited) cell
%%==============================================================

%% tileexpbonus(C,R,N) — initialized to 2 per cell by JS at game start.
%% Set to 0 via claimtilexp transition on first visit. Injected dynamically.

%%==============================================================
%% ENCOUNTER RATES (out of 100)
%% Injected dynamically by JS at game start based on difficulty.
%% Easy: grass=20 water=12 cave=30
%% Normal: grass=30 water=20 cave=45
%% Hard: grass=40 water=28 cave=55
%%==============================================================

%%==============================================================
%% SPAWN WEIGHT TABLE (for reference)
%%   grass: none=10, rattata=27, pidgey=22, exeggcute=13, vulpix=10, cubone=9, drowzee=5, bulbasaur=4
%%   water: none=15, goldeen=26, psyduck=17, staryu=17, seel=13, krabby=8, squirtle=4
%%   cave:  none=5,  geodude=33, machop=19, gastly=19, cubone=14, drowzee=10
%%
%% SPAWN BRACKETS
%% spawnbracketlo(Terrain, Pokemon, Lo)
%% spawnbrackethi(Terrain, Pokemon, Hi)
%% JS rolls 1-100; LP finds pokemon s.t. Lo <= Roll <= Hi
%% If result is 'none', JS skips the battle entirely.
%% Brackets are non-overlapping and cover exactly 1-100.
%%==============================================================

%% GRASS (total = 100)
spawnbracketlo(grass, none,       1)   spawnbrackethi(grass, none,      10)
spawnbracketlo(grass, rattata,   11)   spawnbrackethi(grass, rattata,   37)
spawnbracketlo(grass, pidgey,    38)   spawnbrackethi(grass, pidgey,    59)
spawnbracketlo(grass, exeggcute, 60)   spawnbrackethi(grass, exeggcute, 72)
spawnbracketlo(grass, vulpix,    73)   spawnbrackethi(grass, vulpix,    82)
spawnbracketlo(grass, cubone,    83)   spawnbrackethi(grass, cubone,    91)
spawnbracketlo(grass, drowzee,   92)   spawnbrackethi(grass, drowzee,   96)
spawnbracketlo(grass, pikachu,   97)   spawnbrackethi(grass, pikachu,   99)
spawnbracketlo(grass, bulbasaur,100)   spawnbrackethi(grass, bulbasaur,100)

%% WATER (total = 100)
spawnbracketlo(water, none,       1)   spawnbrackethi(water, none,      15)
spawnbracketlo(water, goldeen,   16)   spawnbrackethi(water, goldeen,   41)
spawnbracketlo(water, psyduck,   42)   spawnbrackethi(water, psyduck,   58)
spawnbracketlo(water, staryu,    59)   spawnbrackethi(water, staryu,    75)
spawnbracketlo(water, seel,      76)   spawnbrackethi(water, seel,      88)
spawnbracketlo(water, krabby,    89)   spawnbrackethi(water, krabby,    96)
spawnbracketlo(water, slowpoke,  97)   spawnbrackethi(water, slowpoke,  99)
spawnbracketlo(water, squirtle, 100)   spawnbrackethi(water, squirtle, 100)

%% CAVE (total = 100)
spawnbracketlo(cave, none,        1)   spawnbrackethi(cave, none,        5)
spawnbracketlo(cave, geodude,     6)   spawnbrackethi(cave, geodude,    38)
spawnbracketlo(cave, machop,     39)   spawnbrackethi(cave, machop,     57)
spawnbracketlo(cave, gastly,     58)   spawnbrackethi(cave, gastly,     76)
spawnbracketlo(cave, cubone,     77)   spawnbrackethi(cave, cubone,     90)
spawnbracketlo(cave, drowzee,    91)   spawnbrackethi(cave, drowzee,    97)
spawnbracketlo(cave, magnemite,  98)   spawnbrackethi(cave, magnemite, 100)
