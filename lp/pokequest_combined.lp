%%%% pokemon.lp %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Pokemon Dataset (Base Facts)
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% POKEMON SPECIES
%%==============================================================

pokemon(bulbasaur)   pokemon(charmander)  pokemon(squirtle)
pokemon(pidgey)      pokemon(rattata)     pokemon(pikachu)
pokemon(geodude)     pokemon(gastly)      pokemon(machop)
pokemon(psyduck)     pokemon(magnemite)   pokemon(vulpix)
pokemon(slowpoke)    pokemon(seel)        pokemon(drowzee)
pokemon(krabby)      pokemon(exeggcute)   pokemon(cubone)
pokemon(goldeen)     pokemon(staryu)

%%==============================================================
%% STARTER OPTIONS
%%==============================================================

starter(bulbasaur)
starter(charmander)
starter(squirtle)

%%==============================================================
%% BASE STATS
%% basehp / baseattack / basedefense / basespecial / basespeed
%%==============================================================

basehp(bulbasaur,45)   baseattack(bulbasaur,49)   basedefense(bulbasaur,49)   basespecial(bulbasaur,65)   basespeed(bulbasaur,45)
basehp(charmander,39)  baseattack(charmander,52)  basedefense(charmander,43)  basespecial(charmander,50)  basespeed(charmander,65)
basehp(squirtle,44)    baseattack(squirtle,48)    basedefense(squirtle,65)    basespecial(squirtle,50)    basespeed(squirtle,43)
basehp(pidgey,40)      baseattack(pidgey,45)      basedefense(pidgey,40)      basespecial(pidgey,35)      basespeed(pidgey,56)
basehp(rattata,30)     baseattack(rattata,56)     basedefense(rattata,35)     basespecial(rattata,25)     basespeed(rattata,72)
basehp(pikachu,35)     baseattack(pikachu,55)     basedefense(pikachu,40)     basespecial(pikachu,50)     basespeed(pikachu,90)
basehp(geodude,40)     baseattack(geodude,80)     basedefense(geodude,100)    basespecial(geodude,30)     basespeed(geodude,20)
basehp(gastly,30)      baseattack(gastly,35)      basedefense(gastly,30)      basespecial(gastly,100)     basespeed(gastly,80)
basehp(machop,70)      baseattack(machop,80)      basedefense(machop,50)      basespecial(machop,35)      basespeed(machop,35)
basehp(psyduck,50)     baseattack(psyduck,52)     basedefense(psyduck,48)     basespecial(psyduck,50)     basespeed(psyduck,55)
basehp(magnemite,25)   baseattack(magnemite,35)   basedefense(magnemite,70)   basespecial(magnemite,95)   basespeed(magnemite,45)
basehp(vulpix,38)      baseattack(vulpix,41)      basedefense(vulpix,40)      basespecial(vulpix,65)      basespeed(vulpix,65)
basehp(slowpoke,90)    baseattack(slowpoke,65)    basedefense(slowpoke,65)    basespecial(slowpoke,40)    basespeed(slowpoke,15)
basehp(seel,65)        baseattack(seel,45)        basedefense(seel,55)        basespecial(seel,70)        basespeed(seel,45)
basehp(drowzee,60)     baseattack(drowzee,48)     basedefense(drowzee,45)     basespecial(drowzee,90)     basespeed(drowzee,42)
basehp(krabby,30)      baseattack(krabby,105)     basedefense(krabby,90)      basespecial(krabby,25)      basespeed(krabby,50)
basehp(exeggcute,60)   baseattack(exeggcute,40)   basedefense(exeggcute,80)   basespecial(exeggcute,60)   basespeed(exeggcute,40)
basehp(cubone,50)      baseattack(cubone,50)      basedefense(cubone,95)      basespecial(cubone,40)      basespeed(cubone,35)
basehp(goldeen,45)     baseattack(goldeen,67)     basedefense(goldeen,60)     basespecial(goldeen,50)     basespeed(goldeen,63)
basehp(staryu,30)      baseattack(staryu,45)      basedefense(staryu,55)      basespecial(staryu,70)      basespeed(staryu,85)

%%==============================================================
%% TYPES
%%==============================================================

type(bulbasaur,grass)    type(bulbasaur,poison)
type(charmander,fire)
type(squirtle,water)
type(pidgey,normal)      type(pidgey,flying)
type(rattata,normal)
type(pikachu,electric)
type(geodude,rock)       type(geodude,ground)
type(gastly,ghost)       type(gastly,poison)
type(machop,fighting)
type(psyduck,water)
type(magnemite,electric)
type(vulpix,fire)
type(slowpoke,water)     type(slowpoke,psychic)
type(seel,water)
type(drowzee,psychic)
type(krabby,water)
type(exeggcute,grass)    type(exeggcute,psychic)
type(cubone,ground)
type(goldeen,water)
type(staryu,water)

%%==============================================================
%% MOVES
%% move / movepower / movetype / movecategory / movepp / moveaccuracy
%%==============================================================

move(tackle)        movepower(tackle,40)          movetype(tackle,normal)     movecategory(tackle,physical)   movepp(tackle,35)     moveaccuracy(tackle,100)
move(scratch)       movepower(scratch,40)         movetype(scratch,normal)    movecategory(scratch,physical)  movepp(scratch,35)    moveaccuracy(scratch,100)
move(pound)         movepower(pound,40)           movetype(pound,normal)      movecategory(pound,physical)    movepp(pound,35)      moveaccuracy(pound,100)
move(quickattack)   movepower(quickattack,40)     movetype(quickattack,normal) movecategory(quickattack,physical) movepp(quickattack,30) moveaccuracy(quickattack,100)
move(bite)          movepower(bite,60)            movetype(bite,normal)       movecategory(bite,physical)     movepp(bite,25)       moveaccuracy(bite,100)
move(wingattack)    movepower(wingattack,60)      movetype(wingattack,flying) movecategory(wingattack,physical) movepp(wingattack,35) moveaccuracy(wingattack,100)
move(karatechop)    movepower(karatechop,50)      movetype(karatechop,fighting) movecategory(karatechop,physical) movepp(karatechop,25) moveaccuracy(karatechop,100)
move(rockthrow)     movepower(rockthrow,50)       movetype(rockthrow,rock)    movecategory(rockthrow,physical)  movepp(rockthrow,15)  moveaccuracy(rockthrow,90)
move(earthquake)    movepower(earthquake,100)     movetype(earthquake,ground) movecategory(earthquake,physical) movepp(earthquake,10) moveaccuracy(earthquake,100)

move(ember)         movepower(ember,40)           movetype(ember,fire)        movecategory(ember,special)     movepp(ember,25)      moveaccuracy(ember,100)
move(flamethrower)  movepower(flamethrower,90)    movetype(flamethrower,fire) movecategory(flamethrower,special) movepp(flamethrower,15) moveaccuracy(flamethrower,100)
move(watergun)      movepower(watergun,40)        movetype(watergun,water)    movecategory(watergun,special)  movepp(watergun,25)   moveaccuracy(watergun,100)
move(bubble)        movepower(bubble,40)          movetype(bubble,water)      movecategory(bubble,special)    movepp(bubble,30)     moveaccuracy(bubble,100)
move(surf)          movepower(surf,90)            movetype(surf,water)        movecategory(surf,special)      movepp(surf,15)       moveaccuracy(surf,100)
move(vinewhip)      movepower(vinewhip,45)        movetype(vinewhip,grass)    movecategory(vinewhip,special)  movepp(vinewhip,25)   moveaccuracy(vinewhip,100)
move(thundershock)  movepower(thundershock,40)    movetype(thundershock,electric) movecategory(thundershock,special) movepp(thundershock,30) moveaccuracy(thundershock,100)
move(thunder)       movepower(thunder,110)        movetype(thunder,electric)  movecategory(thunder,special)   movepp(thunder,10)    moveaccuracy(thunder,70)
move(confusion)     movepower(confusion,50)       movetype(confusion,psychic) movecategory(confusion,special) movepp(confusion,25)  moveaccuracy(confusion,100)
move(psychic)       movepower(psychic,90)         movetype(psychic,psychic)   movecategory(psychic,special)   movepp(psychic,10)    moveaccuracy(psychic,100)
move(icebeam)       movepower(icebeam,90)         movetype(icebeam,ice)       movecategory(icebeam,special)   movepp(icebeam,10)    moveaccuracy(icebeam,100)
move(sludge)        movepower(sludge,65)          movetype(sludge,poison)     movecategory(sludge,special)    movepp(sludge,20)     moveaccuracy(sludge,100)
move(nightshade)    movepower(nightshade,60)      movetype(nightshade,ghost)  movecategory(nightshade,special) movepp(nightshade,15) moveaccuracy(nightshade,100)

move(growl)         movepower(growl,0)            movetype(growl,normal)      movecategory(growl,status)      movepp(growl,40)      moveaccuracy(growl,100)
move(leer)          movepower(leer,0)             movetype(leer,normal)       movecategory(leer,status)       movepp(leer,30)       moveaccuracy(leer,100)
move(hypnosis)      movepower(hypnosis,0)         movetype(hypnosis,psychic)  movecategory(hypnosis,status)   movepp(hypnosis,20)   moveaccuracy(hypnosis,60)

%% Status move effects (what they do to the target)
movestatuseffect(growl,lowerattack)
movestatuseffect(leer,lowerdefense)
movestatuseffect(hypnosis,sleep)

%%==============================================================
%% LEARNSETS
%%==============================================================

learns(bulbasaur,tackle)    learns(bulbasaur,growl)      learns(bulbasaur,vinewhip)   learns(bulbasaur,sludge)
learns(charmander,scratch)  learns(charmander,growl)     learns(charmander,ember)     learns(charmander,flamethrower)
learns(squirtle,tackle)     learns(squirtle,growl)       learns(squirtle,watergun)    learns(squirtle,bubble)
learns(pidgey,tackle)       learns(pidgey,growl)         learns(pidgey,quickattack)   learns(pidgey,wingattack)
learns(rattata,tackle)      learns(rattata,quickattack)  learns(rattata,bite)         learns(rattata,leer)
learns(pikachu,thundershock) learns(pikachu,quickattack) learns(pikachu,thunder)      learns(pikachu,tackle)
learns(geodude,tackle)      learns(geodude,rockthrow)    learns(geodude,earthquake)   learns(geodude,leer)
learns(gastly,nightshade)   learns(gastly,hypnosis)      learns(gastly,confusion)     learns(gastly,leer)
learns(machop,karatechop)   learns(machop,tackle)        learns(machop,leer)          learns(machop,earthquake)
learns(psyduck,scratch)     learns(psyduck,watergun)     learns(psyduck,confusion)    learns(psyduck,bubble)
learns(magnemite,thundershock) learns(magnemite,thunder) learns(magnemite,tackle)     learns(magnemite,leer)
learns(vulpix,ember)        learns(vulpix,quickattack)   learns(vulpix,flamethrower)  learns(vulpix,leer)
learns(slowpoke,tackle)     learns(slowpoke,watergun)    learns(slowpoke,confusion)   learns(slowpoke,surf)
learns(seel,tackle)         learns(seel,watergun)        learns(seel,icebeam)         learns(seel,bubble)
learns(drowzee,pound)       learns(drowzee,hypnosis)     learns(drowzee,confusion)    learns(drowzee,psychic)
learns(krabby,bubble)       learns(krabby,watergun)      learns(krabby,surf)          learns(krabby,karatechop)
learns(exeggcute,tackle)    learns(exeggcute,confusion)  learns(exeggcute,psychic)    learns(exeggcute,vinewhip)
learns(cubone,tackle)       learns(cubone,leer)          learns(cubone,earthquake)    learns(cubone,rockthrow)
learns(goldeen,tackle)      learns(goldeen,watergun)     learns(goldeen,surf)         learns(goldeen,bubble)
learns(staryu,tackle)       learns(staryu,watergun)      learns(staryu,surf)          learns(staryu,icebeam)

%%==============================================================
%% STAT STAGE MULTIPLIERS (×10 scale, stages 0–3)
%% Used by effectiveatk view rule for Attack boost
%%==============================================================

stagemult(0,10) stagemult(1,20) stagemult(2,40)

%%==============================================================
%% STATUS EFFECT CHANCES (integer %, JS divides by 100)
%%==============================================================

wakeupchance(33)
paralysischance(25)
moveeffectchance(flamethrower,10)
moveeffectchance(thunder,10)

%%%% typechart.lp %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Type Chart (Gen 1)
%%
%% effective(AtkType, DefType)  =>  2x
%% resists(DefType, AtkType)    =>  0.5x
%% immune(DefType, AtkType)     =>  0x
%%
%% Neutral (1x) is the default — no fact needed.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% SUPER EFFECTIVE (2x)
effective(fire,grass)       effective(fire,ice)         effective(fire,bug)
effective(water,fire)       effective(water,rock)       effective(water,ground)
effective(grass,water)      effective(grass,rock)       effective(grass,ground)
effective(electric,water)   effective(electric,flying)
effective(ice,grass)        effective(ice,ground)       effective(ice,flying)     effective(ice,dragon)
effective(fighting,normal)  effective(fighting,ice)     effective(fighting,rock)
effective(poison,grass)     effective(poison,bug)
effective(ground,fire)      effective(ground,electric)  effective(ground,poison)  effective(ground,rock)
effective(flying,grass)     effective(flying,fighting)  effective(flying,bug)
effective(psychic,fighting)  effective(psychic,poison)
effective(rock,fire)        effective(rock,ice)         effective(rock,flying)    effective(rock,bug)
effective(ghost,ghost)
effective(bug,grass)        effective(bug,poison)       effective(bug,psychic)

%% NOT VERY EFFECTIVE / RESISTS (0.5x)  — resists(DefenderType, AttackerType)
resists(fire,fire)        resists(fire,grass)       resists(fire,ice)       resists(fire,bug)
resists(fire,rock)        resists(fire,water)
resists(water,fire)       resists(water,water)      resists(water,grass)    resists(water,ice)
resists(grass,water)      resists(grass,electric)   resists(grass,grass)    resists(grass,ground)
resists(electric,electric) resists(electric,flying)  resists(electric,grass)
resists(ice,ice)
resists(fighting,bug)     resists(fighting,rock)
resists(poison,grass)     resists(poison,poison)    resists(poison,fighting) resists(poison,bug)
resists(ground,grass)     resists(ground,bug)
resists(flying,fighting)  resists(flying,bug)       resists(flying,grass)
resists(psychic,fighting) resists(psychic,psychic)
resists(rock,normal)      resists(rock,fire)        resists(rock,poison)    resists(rock,flying)
resists(ghost,poison)     resists(ghost,bug)
resists(bug,fighting)     resists(bug,ground)       resists(bug,grass)
resists(dragon,fire)      resists(dragon,water)     resists(dragon,electric) resists(dragon,grass)

%% IMMUNE (0x) — immune(DefenderType, AttackerType)
immune(normal,ghost)
immune(ground,electric)
immune(flying,ground)
immune(ghost,normal)
immune(ghost,fighting)
%%%% map.lp %%%%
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

%%%% map_rules.lp %%%%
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
%% TILE XP BONUS AT CURRENT POSITION
%%==============================================================

currenttileexpbonus(B) :-
    playerpos(C,R) & tileexpbonus(C,R,B)


%%%% battle_rules.lp %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Battle View Definitions
%%
%% No floats — type multipliers are scaled x10
%% (immune=0, resists=5, neutral=10, super=20).
%%
%% EpilogJS requires functional arithmetic throughout:
%% plus(A,B), minus(A,B), times(A,B,...), quotient(A,B,...)
%% Infix operators (+,-,*,/) are absorbed into symbol names by
%% the scanner and do not evaluate correctly.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%==============================================================
%% QUEST TYPES
%% At game start, JS randomply picks one of three quest types and injects its parameters into the LP dataset as facts.
%% The win scren only triggers when atgoal and questcomplete are both true.
%%==============================================================
questcomplete :-
    questtype(hunt) & questtarget(T) &
    defeatedinterrain(T, K) & questcount(N) & leq(N, K)

questcomplete :-
    questtype(level) & questcount(N) &
    playerlevel(L) & leq(N, L)

questcomplete :-
    questtype(rampage) & questcount(N) &
    totalwins(K) & leq(N, K)

questcomplete :-
    questtype(explore) & questcount(N) &
    visitedcount(K) & leq(N, K)

questprogress(K) :-
    questtype(hunt) & questtarget(T) & defeatedinterrain(T, K)

questprogress(K) :-
    questtype(rampage) & totalwins(K)

questprogress(L) :-
    questtype(level) & playerlevel(L)

questprogress(K) :-
    questtype(explore) & visitedcount(K)

%%==============================================================
%% MOVE CATEGORY HELPERS
%%==============================================================

isphysical(Move) :- movecategory(Move, physical)
isspecial(Move)  :- movecategory(Move, special)
isstatus(Move)   :- movecategory(Move, status)

%%==============================================================
%% DUAL TYPE HELPER
%%==============================================================

dualtype(Pokemon) :-
    type(Pokemon, T1) &
    type(Pokemon, T2) &
    distinct(T1, T2)

%%==============================================================
%% TYPE MULTIPLIER (per defending type, scaled x10)
%% Stratification: immune > effective > resists > neutral
%%==============================================================

typemultiplier(AtkType, DefType, 0) :-
    immune(DefType, AtkType)

typemultiplier(AtkType, DefType, 20) :-
    ~immune(DefType, AtkType) &
    effective(AtkType, DefType)

typemultiplier(AtkType, DefType, 5) :-
    ~immune(DefType, AtkType) &
    ~effective(AtkType, DefType) &
    resists(DefType, AtkType)

typemultiplier(AtkType, DefType, 10) :-
    ~immune(DefType, AtkType) &
    ~effective(AtkType, DefType) &
    ~resists(DefType, AtkType)

%%==============================================================
%% COMBINED TYPE MULTIPLIER vs a POKEMON
%% Single-type: CombinedMult = per-type mult
%% Dual-type:   CombinedMult = M1 * M2 / 10  (stays in x10 scale)
%%==============================================================

pokemontypemult(AtkType, Defender, Mult) :-
    ~dualtype(Defender) &
    type(Defender, T1) &
    typemultiplier(AtkType, T1, Mult)

pokemontypemult(AtkType, Defender, CombMult) :-
    dualtype(Defender) &
    type(Defender, T1) &
    type(Defender, T2) &
    distinct(T1, T2) &
    typemultiplier(AtkType, T1, M1) &
    typemultiplier(AtkType, T2, M2) &
    evaluate(floor(quotient(times(M1,M2),10)), CombMult)

%%==============================================================
%% MAX HP — Gen 1 formula: (BaseHP * 2 * Level / 100) + Level + 10
%%==============================================================

maxhp(Pokemon, MaxHP) :-
    playerpokemon(Pokemon) &
    basehp(Pokemon, BaseHP) &
    playerlevel(Level) &
    evaluate(plus(floor(quotient(times(BaseHP,2,Level),100)),Level,10), MaxHP)

maxhp(Pokemon, MaxHP) :-
    wildpokemon(Pokemon) &
    basehp(Pokemon, BaseHP) &
    wildlevel(Level) &
    evaluate(plus(floor(quotient(times(BaseHP,2,Level),100)),Level,10), MaxHP)

%%==============================================================
%% DAMAGE CALCULATION
%% Physical: RawDmg = (2 * Power * Atk / Def / 5) + 2
%% Special:  RawDmg = (2 * Power * AtkSpc / DefSpc / 5) + 2
%% FinalDmg = RawDmg * CombMult / 10
%% Status:   0 damage
%%==============================================================

%%==============================================================
%% EFFECTIVE ATTACK — currentattack scaled by boost stage
%% Physical damage uses this instead of currentattack directly.
%% Stage 0 = ×1.0, Stage 1 = ×1.5, Stage 2 = ×2.0, Stage 3 = ×2.5
%%==============================================================

effectiveatk(Pokemon, EffAtk) :-
    currentattack(Pokemon, Atk) &
    attackstage(Pokemon, Stage) &
    stagemult(Stage, Mult) &
    evaluate(floor(quotient(times(Atk,Mult),10)), EffAtk)

hasboostavail :-
    playerboosts(N) & less(0,N)

%%==============================================================
%% BATTLE XP GAIN — wildlevel × xpmultiplier, computed in LP
%%==============================================================

battlexpgain(Gain) :-
    wildlevel(WL) & xpmultiplier(M) &
    evaluate(times(WL,M), Gain)

%%==============================================================
%% ATTACKER LEVEL — determines who is attacking for level scaling
%%==============================================================

attackerlevel(Pokemon, Level) :-
    playerpokemon(Pokemon) & playerlevel(Level)

attackerlevel(Pokemon, Level) :-
    wildpokemon(Pokemon) & wildlevel(Level)

%%==============================================================
%% STAB — Same Type Attack Bonus (1.5x if move type matches attacker type)
%% Scaled x10: 15 = STAB, 10 = no STAB
%%==============================================================

stabmult(Attacker, Move, 15) :-
    movetype(Move, MoveType) &
    type(Attacker, MoveType)

stabmult(Attacker, Move, 10) :-
    movetype(Move, MoveType) &
    ~type(Attacker, MoveType)

%%==============================================================
%% DAMAGE CALCULATION — Gen 1 formula
%%
%% Official formula: floor(((2*Level/5+2) * Power * Atk / Def) / 50) + 2
%% then x STAB x type effectiveness
%%
%% All divisions truncated (floor). STAB and type are scaled x10 each,
%% so the combined multiplier denominator is 100.
%%==============================================================

damage(Attacker, Move, Defender, 0) :-
    isstatus(Move)

damage(Attacker, Move, Defender, FinalDmg) :-
    isphysical(Move) &
    movepower(Move, Power) &
    movetype(Move, MoveType) &
    effectiveatk(Attacker, Atk) &
    currentdefense(Defender, Def) &
    pokemontypemult(MoveType, Defender, CombMult) &
    attackerlevel(Attacker, Level) &
    stabmult(Attacker, Move, Stab) &
    evaluate(plus(floor(quotient(times(2,Level),5)),2), LvlFactor) &
    evaluate(plus(floor(quotient(times(LvlFactor,Power,Atk),Def,50)),2), RawDmg) &
    evaluate(floor(quotient(times(RawDmg,Stab,CombMult),100)), FinalDmg)

damage(Attacker, Move, Defender, FinalDmg) :-
    isspecial(Move) &
    movepower(Move, Power) &
    movetype(Move, MoveType) &
    currentspecial(Attacker, AtkSpc) &
    currentspecial(Defender, DefSpc) &
    pokemontypemult(MoveType, Defender, CombMult) &
    attackerlevel(Attacker, Level) &
    stabmult(Attacker, Move, Stab) &
    evaluate(plus(floor(quotient(times(2,Level),5)),2), LvlFactor) &
    evaluate(plus(floor(quotient(times(LvlFactor,Power,AtkSpc),DefSpc,50)),2), RawDmg) &
    evaluate(floor(quotient(times(RawDmg,Stab,CombMult),100)), FinalDmg)

%%==============================================================
%% LEGAL MOVE — knows the move AND has PP remaining AND not asleep
%%==============================================================

legalmove(Pokemon, Move) :-
    learns(Pokemon, Move) &
    currentpp(Pokemon, Move, PP) &
    less(0,PP) &
    ~asleep(Pokemon)

%%==============================================================
%% FAINT AND BATTLE OUTCOME
%%==============================================================

fainted(Pokemon) :-
    currenthp(Pokemon, HP) &
    leq(HP,0)

battlewon :-
    wildpokemon(W) &
    fainted(W)

battlelost :-
    playerpokemon(P) &
    fainted(P)

%% Burn end-of-turn damage: 1/16 max hp, minimum 1
burndamage(Pokemon, BurnDmg) :-
    burned(Pokemon) &
    maxhp(Pokemon, MaxHP) &
    evaluate(floor(quotient(MaxHP,16)), Raw) &
    evaluate(max(1,Raw), BurnDmg)

%%==============================================================
%% XP AND LEVEL-UP RULES
%% XP needed = playerlevel * 5
%% shouldlevelup fires when accumulated XP reaches the threshold
%%==============================================================

xptonextlevel(Needed) :-
    playerlevel(L) &
    evaluate(times(L,3), Needed)

shouldlevelup :-
    playerxp(XP) &
    xptonextlevel(Needed) &
    leq(Needed,XP)

%%==============================================================
%% HEAL CHECK
%%==============================================================

canheal :-
    playerheals(N) &
    less(0,N) &
    playerpokemon(P) &
    currenthp(P, HP) &
    maxhp(P, MaxHP) &
    less(HP,MaxHP)

%%==============================================================
%% EFFECTIVENESS LABEL (for display)
%%==============================================================

effectivenesslabel(0,  immune)
effectivenesslabel(5,  notveryeffective)
effectivenesslabel(10, normal)
effectivenesslabel(20, supereffective)

%%==============================================================
%% TURN ORDER — player goes first if their speed >= wild speed
%% Ties go to the player.
%%==============================================================

playergoesfirst :-
    playerpokemon(P) & wildpokemon(W) &
    currentspeed(P, PS) & currentspeed(W, WS) &
    leq(WS, PS)

%%==============================================================
%% AI MOVE SCORING — score each legal move by expected damage
%%==============================================================

aiscore(Move, Score) :-
    wildpokemon(W) &
    playerpokemon(P) &
    legalmove(W, Move) &
    damage(W, Move, P, Score)

hasbetterscore(Score) :-
    aiscore(Other, OtherScore) &
    less(Score, OtherScore)

aibestmove(Move) :-
    aiscore(Move, Score) &
    ~hasbetterscore(Score)

playermovescore(Move, Score) :-
    playerpokemon(P) &
    wildpokemon(W) &
    legalmove(P, Move) &
    damage(P, Move, W, Score)

%%==============================================================
%% LEGAL MOVE COLLECTIONS (for JS to query)
%%==============================================================

wildlegalmoves(Move) :-
    wildpokemon(W) &
    legalmove(W, Move)

playerlegalmoves(Move) :-
    playerpokemon(P) &
    legalmove(P, Move)

%%%% transitions.lp %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Transitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% STARTGAME — initialize player at level 10
%%==============================================================

startgame(Species) &
    basehp(Species,BaseHP) & baseattack(Species,BaseAtk) &
    basedefense(Species,BaseDef) & basespecial(Species,BaseSpc) &
    basespeed(Species,BaseSpd) &
    evaluate(plus(floor(quotient(times(BaseHP,2,10),100)),20), StartHP) &
    evaluate(plus(floor(quotient(times(BaseAtk,2,10),100)),5), StartAtk) &
    evaluate(plus(floor(quotient(times(BaseDef,2,10),100)),5), StartDef) &
    evaluate(plus(floor(quotient(times(BaseSpc,2,10),100)),5), StartSpc) &
    evaluate(plus(floor(quotient(times(BaseSpd,2,10),100)),5), StartSpd)
    ==>
    playerpokemon(Species) &
    playerlevel(10) &
    playerxp(0) &
    playerheals(3) &
    playerpos(0,0) &
    currenthp(Species,StartHP) &
    currentattack(Species,StartAtk) &
    currentdefense(Species,StartDef) &
    currentspecial(Species,StartSpc) &
    currentspeed(Species,StartSpd) &
    attackstage(Species,0)

%%==============================================================
%% INITPP — initialize PP for one move
%%==============================================================

initpp(Pokemon,Move) & movepp(Move,MaxPP) ==> currentpp(Pokemon,Move,MaxPP)

%%==============================================================
%% PLAYERMOVE — move player to (C2,R2)
%%==============================================================

playermove(C2,R2) & playerpos(C,R) ==>
    ~playerpos(C,R) & playerpos(C2,R2) & visited(C,R)

%%==============================================================
%% CLAIM TILE XP — sets current cell's bonus to 0
%% Uses playerpos so JS passes no coordinates.
%%==============================================================

claimtilexp & playerpos(C,R) & tileexpbonus(C,R,Old) & less(0,Old) ==>
    ~tileexpbonus(C,R,Old) & tileexpbonus(C,R,0)

%%==============================================================
%% ENCOUNTER ROLL — transient facts for encounter/spawn checks
%%==============================================================

setencounterroll(N) ==> encounterroll(N)
clearencounterroll & encounterroll(N) ==> ~encounterroll(N)

setspawnroll(N) ==> spawnroll(N)
clearspawnroll & spawnroll(N) ==> ~spawnroll(N)

%%==============================================================
%% STARTBATTLE — initialize wild pokemon at given level
%%==============================================================

startbattle(W,Lvl) &
    basehp(W,BaseHP) & baseattack(W,BaseAtk) &
    basedefense(W,BaseDef) & basespecial(W,BaseSpc) & basespeed(W,BaseSpd) &
    evaluate(plus(floor(quotient(times(BaseHP,2,Lvl),100)),Lvl,10), WHP) &
    evaluate(plus(floor(quotient(times(BaseAtk,2,Lvl),100)),5), WAtk) &
    evaluate(plus(floor(quotient(times(BaseDef,2,Lvl),100)),5), WDef) &
    evaluate(plus(floor(quotient(times(BaseSpc,2,Lvl),100)),5), WSpc) &
    evaluate(plus(floor(quotient(times(BaseSpd,2,Lvl),100)),5), WSpd)
    ==>
    wildpokemon(W) & wildlevel(Lvl) &
    currenthp(W,WHP) & currentattack(W,WAtk) &
    currentdefense(W,WDef) & currentspecial(W,WSpc) & currentspeed(W,WSpd) &
    attackstage(W,0)

%%==============================================================
%% ATTACK — decrement PP only
%% JS queries damage view rule, applies random factor + crit in JS,
%% then calls dealdamage(Defender, FinalAmount) for HP reduction.
%%==============================================================

attack(Attacker,Move) &
    currentpp(Attacker,Move,OldPP) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currentpp(Attacker,Move,OldPP) & currentpp(Attacker,Move,NewPP)

%%==============================================================
%% DEALDAMAGE — apply final damage to a pokemon's HP
%%==============================================================

dealdamage(Defender,Amount) &
    currenthp(Defender,OldHP) &
    evaluate(max(0,minus(OldHP,Amount)), NewHP)
    ==>
    ~currenthp(Defender,OldHP) & currenthp(Defender,NewHP)

%%==============================================================
%% STATUS MOVES
%%==============================================================

usegrowl(Attacker,Defender) &
    currentpp(Attacker,growl,OldPP) &
    currentattack(Defender,OldAtk) &
    evaluate(floor(quotient(times(OldAtk,9),10)), NewAtk) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currentattack(Defender,OldAtk) & currentattack(Defender,NewAtk) &
    ~currentpp(Attacker,growl,OldPP) & currentpp(Attacker,growl,NewPP)

useleer(Attacker,Defender) &
    currentpp(Attacker,leer,OldPP) &
    currentdefense(Defender,OldDef) &
    evaluate(floor(quotient(times(OldDef,9),10)), NewDef) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currentdefense(Defender,OldDef) & currentdefense(Defender,NewDef) &
    ~currentpp(Attacker,leer,OldPP) & currentpp(Attacker,leer,NewPP)

%% applysleep(Attacker, Target) — decrements attacker PP, sets target asleep
applysleep(Attacker,Target) &
    currentpp(Attacker,hypnosis,OldPP) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    asleep(Target) &
    ~currentpp(Attacker,hypnosis,OldPP) & currentpp(Attacker,hypnosis,NewPP)

wakeup(Pokemon) & asleep(Pokemon) ==> ~asleep(Pokemon)

applyburn(Pokemon) ==> burned(Pokemon)

applyparalysis(Pokemon) &
    currentspeed(Pokemon,OldSpd) &
    evaluate(floor(quotient(OldSpd,4)), NewSpd)
    ==>
    paralyzed(Pokemon) &
    ~currentspeed(Pokemon,OldSpd) & currentspeed(Pokemon,NewSpd)

%%==============================================================
%% BURNTICK — end-of-turn burn damage
%%==============================================================

burntick(Pokemon) &
    burned(Pokemon) &
    burndamage(Pokemon,BurnDmg) &
    currenthp(Pokemon,OldHP) &
    evaluate(minus(OldHP,BurnDmg), NewHP) &
    evaluate(max(0,NewHP), ClampedHP)
    ==>
    ~currenthp(Pokemon,OldHP) & currenthp(Pokemon,ClampedHP)

%%==============================================================
%% USEHEAL — restore player to full HP, use one heal charge
%%==============================================================

useheal &
    playerheals(N) & less(0,N) &
    playerpokemon(P) & maxhp(P,MaxHP) & currenthp(P,OldHP) &
    evaluate(minus(N,1), NNew)
    ==>
    ~playerheals(N) & playerheals(NNew) &
    ~currenthp(P,OldHP) & currenthp(P,MaxHP)

%%==============================================================
%% ENDBATTLE — remove wild pokemon facts after battle
%%==============================================================

endbattle &
    wildpokemon(W) & wildlevel(WL) &
    currenthp(W,WHP) & currentattack(W,WAtk) &
    currentdefense(W,WDef) & currentspecial(W,WSpc) & currentspeed(W,WSpd)
    ==>
    ~wildpokemon(W) & ~wildlevel(WL) &
    ~currenthp(W,WHP) & ~currentattack(W,WAtk) &
    ~currentdefense(W,WDef) & ~currentspecial(W,WSpc) & ~currentspeed(W,WSpd)

%%==============================================================
%% GAINXP — add XP after a battle win
%%==============================================================

gainxp(Amount) &
    playerxp(OldXP) &
    evaluate(plus(OldXP,Amount), NewXP)
    ==>
    ~playerxp(OldXP) & playerxp(NewXP)

%%==============================================================
%% DIFFICULTY INIT
%%==============================================================

setheals(N) & playerheals(Old) ==> ~playerheals(Old) & playerheals(N)

%%==============================================================
%% STAT BOOST (X Attack)
%%==============================================================

boostattack(Pokemon) &
    attackstage(Pokemon,Old) &
    playerboosts(N) & less(0,N) &
    evaluate(min(2,plus(Old,1)), New) &
    evaluate(minus(N,1), NNew)
    ==>
    ~attackstage(Pokemon,Old) & attackstage(Pokemon,New) &
    ~playerboosts(N) & playerboosts(NNew)

clearattackstage(Pokemon) & attackstage(Pokemon,Old) ==>
    ~attackstage(Pokemon,Old) & attackstage(Pokemon,0)

%%==============================================================
%% QUEST COUNTERS
%%==============================================================

incrementterrainkill(T) & defeatedinterrain(T,Old) &
    evaluate(plus(Old,1),New)
    ==> ~defeatedinterrain(T,Old) & defeatedinterrain(T,New)

incrementtotalwins & totalwins(Old) &
    evaluate(plus(Old,1),New)
    ==> ~totalwins(Old) & totalwins(New)

incrementvisits & visitedcount(Old) &
    evaluate(plus(Old,1),New)
    ==> ~visitedcount(Old) & visitedcount(New)

clearwildpp(Wild,Move) & currentpp(Wild,Move,PP) ==> ~currentpp(Wild,Move,PP)
clearwildstatus(Wild)   & burned(Wild)    ==> ~burned(Wild)
clearwildparalysis(Wild)& paralyzed(Wild) ==> ~paralyzed(Wild)
clearwildsleep(Wild)    & asleep(Wild)    ==> ~asleep(Wild)

%%==============================================================
%% LEVELUP — fires when shouldlevelup is true
%% Stats scale, HP stays as-is, XP carries over remainder
%%==============================================================

levelup &
    shouldlevelup &
    playerpokemon(P) & playerlevel(OldLvl) &
    playerxp(OldXP) &
    currenthp(P,OldHP) &
    currentattack(P,OldAtk) &
    currentdefense(P,OldDef) & currentspecial(P,OldSpc) & currentspeed(P,OldSpd) &
    basehp(P,BaseHP) & baseattack(P,BaseAtk) & basedefense(P,BaseDef) &
    basespecial(P,BaseSpc) & basespeed(P,BaseSpd) &
    evaluate(plus(OldLvl,1), NewLvl) &
    evaluate(times(OldLvl,3), Threshold) &
    evaluate(max(0,minus(OldXP,Threshold)), NewXP) &
    evaluate(plus(floor(quotient(times(BaseHP,2,NewLvl),100)),NewLvl,10), NewMaxHP) &
    evaluate(plus(floor(quotient(times(BaseAtk,2,NewLvl),100)),5), NewAtk) &
    evaluate(plus(floor(quotient(times(BaseDef,2,NewLvl),100)),5), NewDef) &
    evaluate(plus(floor(quotient(times(BaseSpc,2,NewLvl),100)),5), NewSpc) &
    evaluate(plus(floor(quotient(times(BaseSpd,2,NewLvl),100)),5), NewSpd)
    ==>
    ~playerlevel(OldLvl) & playerlevel(NewLvl) &
    ~playerxp(OldXP) & playerxp(NewXP) &
    ~currenthp(P,OldHP) & currenthp(P,NewMaxHP) &
    ~currentattack(P,OldAtk) & currentattack(P,NewAtk) &
    ~currentdefense(P,OldDef) & currentdefense(P,NewDef) &
    ~currentspecial(P,OldSpc) & currentspecial(P,NewSpc) &
    ~currentspeed(P,OldSpd) & currentspeed(P,NewSpd)

