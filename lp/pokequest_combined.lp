%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST: Logic Battle Crawler — Combined Ruleset
%% CS 151 — Logic Programming, Stanford
%%
%% Load order: pokemon.lp → typechart.lp → map.lp →
%%             battle_rules.lp → map_rules.lp → transitions.lp
%%
%% EpilogJS syntax notes:
%%   - Arithmetic uses functional form: plus(), minus(), times(), quotient()
%%     (infix operators get absorbed into symbol names by the scanner)
%%   - Comparisons use leq(A,B) for A<=B, less(A,B) for A<B, distinct(A,B) for A!=B
%%   - Transitions use:  condition ==> ~removedFact & addedFact
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Pokemon Dataset (Base Facts)
%% All symbols fully lowercase (Epilog: uppercase = variable)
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
type(magnemite,electric) type(magnemite,steel)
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Type Chart (Gen 1)
%%
%% effective(AtkType, DefType)  =>  2x
%% resists(DefType, AtkType)    =>  0.5x  (note arg order: defender first)
%% immune(DefType, AtkType)     =>  0x    (note arg order: defender first)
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
resists(steel,normal)     resists(steel,grass)      resists(steel,ice)      resists(steel,flying)
resists(steel,psychic)    resists(steel,bug)        resists(steel,rock)     resists(steel,ghost)
resists(steel,steel)      resists(steel,poison)

%% IMMUNE (0x) — immune(DefenderType, AttackerType)
immune(normal,ghost)
immune(ground,electric)
immune(flying,ground)
immune(ghost,normal)
immune(ghost,fighting)
immune(steel,poison)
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
%%==============================================================

terrain(0,0,grass)  terrain(1,0,grass)  terrain(2,0,grass)  terrain(3,0,water)  terrain(4,0,water)
terrain(0,1,grass)  terrain(1,1,grass)  terrain(2,1,cave)   terrain(3,1,water)  terrain(4,1,water)
terrain(0,2,cave)   terrain(1,2,cave)   terrain(2,2,cave)   terrain(3,2,cave)   terrain(4,2,grass)
terrain(0,3,water)  terrain(1,3,water)  terrain(2,3,grass)  terrain(3,3,grass)  terrain(4,3,grass)
terrain(0,4,water)  terrain(1,4,water)  terrain(2,4,grass)  terrain(3,4,grass)  terrain(4,4,grass)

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
    evaluate(quotient(times(M1,M2),10), CombMult) &
    ~type(Defender, T3) & distinct(T3,T1) & distinct(T3,T2)

%%==============================================================
%% MAX HP — Gen 1 formula: (BaseHP * 2 * Level / 100) + Level + 10
%%==============================================================

maxhp(Pokemon, MaxHP) :-
    playerpokemon(Pokemon) &
    basehp(Pokemon, BaseHP) &
    playerlevel(Level) &
    evaluate(plus(quotient(times(BaseHP,2,Level),100),Level,10), MaxHP)

maxhp(Pokemon, MaxHP) :-
    wildpokemon(Pokemon) &
    basehp(Pokemon, BaseHP) &
    wildlevel(Level) &
    evaluate(plus(quotient(times(BaseHP,2,Level),100),Level,10), MaxHP)

%%==============================================================
%% DAMAGE CALCULATION
%% Physical: RawDmg = (2 * Power * Atk / Def / 5) + 2
%% Special:  RawDmg = (2 * Power * AtkSpc / DefSpc / 5) + 2
%% FinalDmg = RawDmg * CombMult / 10
%% Status:   0 damage
%%==============================================================

damage(Attacker, Move, Defender, 0) :-
    isstatus(Move)

damage(Attacker, Move, Defender, FinalDmg) :-
    isphysical(Move) &
    movepower(Move, Power) &
    movetype(Move, MoveType) &
    currentattack(Attacker, Atk) &
    currentdefense(Defender, Def) &
    pokemontypemult(MoveType, Defender, CombMult) &
    evaluate(plus(quotient(times(2,Power,Atk),Def,5),2), RawDmg) &
    evaluate(quotient(times(RawDmg,CombMult),10), FinalDmg)

damage(Attacker, Move, Defender, FinalDmg) :-
    isspecial(Move) &
    movepower(Move, Power) &
    movetype(Move, MoveType) &
    currentspecial(Attacker, AtkSpc) &
    currentspecial(Defender, DefSpc) &
    pokemontypemult(MoveType, Defender, CombMult) &
    evaluate(plus(quotient(times(2,Power,AtkSpc),DefSpc,5),2), RawDmg) &
    evaluate(quotient(times(RawDmg,CombMult),10), FinalDmg)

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

alive(Pokemon) :-
    ~fainted(Pokemon)

battlewon :-
    wildpokemon(W) &
    fainted(W)

battlelost :-
    playerpokemon(P) &
    fainted(P)

battleover :- battlewon
battleover :- battlelost

%%==============================================================
%% STATUS CHECKS
%%==============================================================

hasburn(Pokemon)      :- burned(Pokemon)
hasparalysis(Pokemon) :- paralyzed(Pokemon)
hassleep(Pokemon)     :- asleep(Pokemon)

anystatuseffect(Pokemon) :- burned(Pokemon)
anystatuseffect(Pokemon) :- paralyzed(Pokemon)
anystatuseffect(Pokemon) :- asleep(Pokemon)

%% Burn end-of-turn damage: 1/16 max hp, minimum 1
burndamage(Pokemon, BurnDmg) :-
    burned(Pokemon) &
    maxhp(Pokemon, MaxHP) &
    evaluate(quotient(MaxHP,16), Raw) &
    evaluate(max(1,Raw), BurnDmg)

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
%% AI MOVE SCORING — score each legal move by expected damage
%%==============================================================

aiscore(Move, Score) :-
    wildpokemon(W) &
    playerpokemon(P) &
    legalmove(W, Move) &
    damage(W, Move, P, Score)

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
    leq(Roll,Hi)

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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% POKEQUEST — Transitions
%%
%% EpilogJS native transition syntax:
%%   condition ==> delta
%%
%% The action fact (e.g. startgame(Species)) goes IN the condition.
%% Engine.operate() adds it to facts, compupdate fires matching
%% transitions, then removes it. Removals use ~fact in the delta.
%%
%% All arithmetic uses functional form: plus(), minus(), times(),
%% quotient() — infix operators get absorbed into symbol names.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%==============================================================
%% STARTGAME — initialize player at level 5
%%==============================================================

startgame(Species) &
    basehp(Species,BaseHP) & baseattack(Species,BaseAtk) &
    basedefense(Species,BaseDef) & basespecial(Species,BaseSpc) &
    basespeed(Species,BaseSpd) &
    evaluate(plus(quotient(times(BaseHP,2,5),100),15), StartHP) &
    evaluate(plus(quotient(times(BaseAtk,2,5),100),5), StartAtk) &
    evaluate(plus(quotient(times(BaseDef,2,5),100),5), StartDef) &
    evaluate(plus(quotient(times(BaseSpc,2,5),100),5), StartSpc) &
    evaluate(plus(quotient(times(BaseSpd,2,5),100),5), StartSpd)
    ==>
    playerpokemon(Species) &
    playerlevel(5) &
    playerheals(3) &
    playerpos(0,0) &
    currenthp(Species,StartHP) &
    currentattack(Species,StartAtk) &
    currentdefense(Species,StartDef) &
    currentspecial(Species,StartSpc) &
    currentspeed(Species,StartSpd)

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
    evaluate(plus(quotient(times(BaseHP,2,Lvl),100),Lvl,10), WHP) &
    evaluate(plus(quotient(times(BaseAtk,2,Lvl),100),5), WAtk) &
    evaluate(plus(quotient(times(BaseDef,2,Lvl),100),5), WDef) &
    evaluate(plus(quotient(times(BaseSpc,2,Lvl),100),5), WSpc) &
    evaluate(plus(quotient(times(BaseSpd,2,Lvl),100),5), WSpd)
    ==>
    wildpokemon(W) & wildlevel(Lvl) &
    currenthp(W,WHP) & currentattack(W,WAtk) &
    currentdefense(W,WDef) & currentspecial(W,WSpc) & currentspeed(W,WSpd)

%%==============================================================
%% ATTACK — deal damage and decrement PP
%%==============================================================

attack(Attacker,Move,Defender) &
    damage(Attacker,Move,Defender,Dmg) &
    currenthp(Defender,OldHP) &
    currentpp(Attacker,Move,OldPP) &
    evaluate(minus(OldHP,Dmg), NewHP) &
    evaluate(max(0,NewHP), ClampedHP) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currenthp(Defender,OldHP) & currenthp(Defender,ClampedHP) &
    ~currentpp(Attacker,Move,OldPP) & currentpp(Attacker,Move,NewPP)

%%==============================================================
%% STATUS MOVES
%%==============================================================

usegrowl(Attacker,Defender) &
    currentpp(Attacker,growl,OldPP) &
    currentattack(Defender,OldAtk) &
    evaluate(quotient(times(OldAtk,9),10), NewAtk) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currentattack(Defender,OldAtk) & currentattack(Defender,NewAtk) &
    ~currentpp(Attacker,growl,OldPP) & currentpp(Attacker,growl,NewPP)

useleer(Attacker,Defender) &
    currentpp(Attacker,leer,OldPP) &
    currentdefense(Defender,OldDef) &
    evaluate(quotient(times(OldDef,9),10), NewDef) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currentdefense(Defender,OldDef) & currentdefense(Defender,NewDef) &
    ~currentpp(Attacker,leer,OldPP) & currentpp(Attacker,leer,NewPP)

applysleep(Pokemon) &
    currentpp(Pokemon,hypnosis,OldPP) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    asleep(Pokemon) &
    ~currentpp(Pokemon,hypnosis,OldPP) & currentpp(Pokemon,hypnosis,NewPP)

wakeup(Pokemon) & asleep(Pokemon) ==> ~asleep(Pokemon)

applyburn(Pokemon) ==> burned(Pokemon)

applyparalysis(Pokemon) &
    currentspeed(Pokemon,OldSpd) &
    evaluate(quotient(OldSpd,4), NewSpd)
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

clearwildpp(Wild,Move) & currentpp(Wild,Move,PP) ==> ~currentpp(Wild,Move,PP)
clearwildstatus(Wild)   & burned(Wild)    ==> ~burned(Wild)
clearwildparalysis(Wild)& paralyzed(Wild) ==> ~paralyzed(Wild)
clearwildsleep(Wild)    & asleep(Wild)    ==> ~asleep(Wild)

%%==============================================================
%% LEVELUP — increment level, scale all stats, restore HP to new max
%%==============================================================

levelup &
    playerpokemon(P) & playerlevel(OldLvl) &
    currenthp(P,OldHP) & currentattack(P,OldAtk) &
    currentdefense(P,OldDef) & currentspecial(P,OldSpc) & currentspeed(P,OldSpd) &
    basehp(P,BaseHP) & baseattack(P,BaseAtk) & basedefense(P,BaseDef) &
    basespecial(P,BaseSpc) & basespeed(P,BaseSpd) &
    evaluate(plus(OldLvl,1), NewLvl) &
    evaluate(plus(quotient(times(BaseHP,2,NewLvl),100),NewLvl,10), NewMaxHP) &
    evaluate(plus(quotient(times(BaseAtk,2,NewLvl),100),5), NewAtk) &
    evaluate(plus(quotient(times(BaseDef,2,NewLvl),100),5), NewDef) &
    evaluate(plus(quotient(times(BaseSpc,2,NewLvl),100),5), NewSpc) &
    evaluate(plus(quotient(times(BaseSpd,2,NewLvl),100),5), NewSpd)
    ==>
    ~playerlevel(OldLvl) & playerlevel(NewLvl) &
    ~currenthp(P,OldHP) & currenthp(P,NewMaxHP) &
    ~currentattack(P,OldAtk) & currentattack(P,NewAtk) &
    ~currentdefense(P,OldDef) & currentdefense(P,NewDef) &
    ~currentspecial(P,OldSpc) & currentspecial(P,NewSpc) &
    ~currentspeed(P,OldSpd) & currentspeed(P,NewSpd)
