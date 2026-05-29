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
