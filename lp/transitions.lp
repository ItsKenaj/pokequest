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
