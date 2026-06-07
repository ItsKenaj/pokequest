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
