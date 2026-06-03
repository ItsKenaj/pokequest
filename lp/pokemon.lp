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
