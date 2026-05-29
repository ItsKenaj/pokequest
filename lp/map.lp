%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Map Dataset
%% 5x5 grid, terrain, encounter rates, spawn brackets
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% GRID CELLS
%%==============================================================

cell(0,0)  cell(1,0)  cell(2,0)  cell(3,0)  cell(4,0)
cell(0,1)  cell(1,1)  cell(2,1)  cell(3,1)  cell(4,1)
cell(0,2)  cell(1,2)  cell(2,2)  cell(3,2)  cell(4,2)
cell(0,3)  cell(1,3)  cell(2,3)  cell(3,3)  cell(4,3)
cell(0,4)  cell(1,4)  cell(2,4)  cell(3,4)  cell(4,4)

startcell(0,0)
goalcell(4,4)

%%==============================================================
%% TERRAIN
%% Generated randomly by JS at game start via Engine.addFact().
%% terrain(col, row, type) — type is grass | water | cave
%% Start cell (0,0) and goal cell (4,4) are always grass.
%%==============================================================

%%==============================================================
%% ENCOUNTER RATES (out of 100)
%%==============================================================

encounterrate(grass, 30)
encounterrate(water, 20)
encounterrate(cave,  45)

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
spawnbracketlo(grass, bulbasaur, 97)   spawnbrackethi(grass, bulbasaur,100)

%% WATER (total = 100)
spawnbracketlo(water, none,       1)   spawnbrackethi(water, none,      15)
spawnbracketlo(water, goldeen,   16)   spawnbrackethi(water, goldeen,   41)
spawnbracketlo(water, psyduck,   42)   spawnbrackethi(water, psyduck,   58)
spawnbracketlo(water, staryu,    59)   spawnbrackethi(water, staryu,    75)
spawnbracketlo(water, seel,      76)   spawnbrackethi(water, seel,      88)
spawnbracketlo(water, krabby,    89)   spawnbrackethi(water, krabby,    96)
spawnbracketlo(water, squirtle,  97)   spawnbrackethi(water, squirtle, 100)

%% CAVE (total = 100)
spawnbracketlo(cave, none,        1)   spawnbrackethi(cave, none,        5)
spawnbracketlo(cave, geodude,     6)   spawnbrackethi(cave, geodude,    38)
spawnbracketlo(cave, machop,     39)   spawnbrackethi(cave, machop,     57)
spawnbracketlo(cave, gastly,     58)   spawnbrackethi(cave, gastly,     76)
spawnbracketlo(cave, cubone,     77)   spawnbrackethi(cave, cubone,     90)
spawnbracketlo(cave, drowzee,    91)   spawnbrackethi(cave, drowzee,   100)
