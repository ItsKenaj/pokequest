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
