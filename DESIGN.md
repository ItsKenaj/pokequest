# PokéQuest — Design & Implementation Notes
**CS 151 Logic Programming — Stanford, Spring 2026**

---

## What the game is

PokéQuest is a Pokémon-inspired grid crawler where the entire game ruleset lives in Epilog (a logic programming language). The player picks a starter Pokémon, traverses a randomly sized 4×4 to 8×8 map, fights wild Pokémon encounters, completes a randomly generated quest, and reaches the goal cell without fainting. All game logic — damage, type matchups, legal moves, AI scoring, turn order, win/loss detection, XP leveling, quest completion, stat boosts — is expressed as LP rules and transitions.

The key architectural claim: **JavaScript only handles randomness, rendering, and turn sequencing. All game logic lives in LP.**

---

## File structure

```
pokequest/
├── index.html              — five screens: starter, map, battle, win, gameover
├── css/style.css           — visual layer
├── js/
│   ├── epilog.js           — EpilogJS library (Stanford LP engine for the browser)
│   ├── engine.js           — thin JS wrapper over EpilogJS (query/operate API)
│   ├── game.js             — screen flow, quest generation, difficulty, starter selection
│   ├── map.js              — grid rendering, movement, encounter rolling, tile XP
│   └── battle.js           — turn loop, AI, status effects, flee, damage variance, boost
└── lp/
    ├── pokemon.lp          — species, base stats, types, moves, learnsets, stagemult (base facts)
    ├── typechart.lp        — Gen 1 type effectiveness chart (base facts)
    ├── map.lp              — tileexpbonus, encounter rates, spawn brackets (base facts + dynamic)
    ├── battle_rules.lp     — damage, type mults, STAB, effectiveatk, legal moves, AI, XP,
    │                         quest rules (view rules)
    ├── map_rules.lp        — adjacency, reachability, encounter/spawn, tile XP (view rules)
    ├── transitions.lp      — all state-mutating operations (transition rules)
    └── pokequest_combined.lp — all six files concatenated (for reference/submission)
```

---

## The LP / JS split

### What lives in LP

**Base facts** (`pokemon.lp`, `typechart.lp`, `map.lp`):
Static world knowledge — species stats, type chart, spawn tables, stage multipliers. Encounter rates, tile XP bonuses, wild level offsets, and XP multiplier are injected dynamically by JS at game start based on difficulty, but thereafter treated as base facts by the LP engine.

**View rules** (`battle_rules.lp`, `map_rules.lp`):

| Rule | Description |
|------|-------------|
| `damage(Attacker,Move,Defender,D)` | Gen 1 formula with level scaling, STAB, type effectiveness |
| `effectiveatk(Pokemon,Atk)` | `currentattack × stagemult(attackstage)` — used by physical damage |
| `attackerlevel(Pokemon,Level)` | Resolves attacker level — player or wild |
| `stabmult(Attacker,Move,Mult)` | 15 if move type matches attacker type, else 10 (×10 scale) |
| `pokemontypemult(AtkType,Defender,Mult)` | Combined type multiplier; handles dual types |
| `maxhp(Pokemon,MaxHP)` | Gen 1 HP formula: `floor(Base×2×Level/100) + Level + 10` |
| `battlexpgain(Gain)` | `wildlevel × xpmultiplier` — XP awarded for a battle win |
| `currenttileexpbonus(B)` | `tileexpbonus(playerpos)` — XP for current cell if unclaimed |
| `legalmove(Pokemon,Move)` | Move known, has PP, pokemon not asleep |
| `aiscore(Move,Score)` | Expected damage for each wild legal move |
| `playergoesfirst` | True when player current speed ≥ wild current speed |
| `legalplayermove(C,R)` | Adjacent cells the player can move to |
| `spawnresult(Pokemon)` | Which pokemon appears given terrain + random roll; excludes player's species |
| `wildencounteroccurs` | True when encounter roll ≤ terrain's encounter rate |
| `distancetogoal(D)` | Manhattan distance from player to goal |
| `battlewon` / `battlelost` | Wild or player HP ≤ 0 |
| `canheal` | Player has heals remaining and is not at full HP |
| `hasboostavail` | `playerboosts(N) & less(0,N)` — enables the Attack Boost button |
| `xptonextlevel(Needed)` | XP threshold = `playerlevel × 3` |
| `shouldlevelup` | True when `playerxp ≥ xptonextlevel` |
| `questcomplete` | Quest-specific win condition |
| `questprogress(K)` | Current quest progress counter for UI display |
| `burndamage(Pokemon,D)` | End-of-turn burn damage: `max(1, floor(maxhp/16))` |

**Transition rules** (`transitions.lp`):

| Transition | Effect |
|------------|--------|
| `startgame(Species)` | Initialize player at level 10, all stats, `playerheals(3)`, `attackstage(Species,0)` |
| `setheals(N)` | Override playerheals — called after startgame to apply difficulty |
| `startbattle(W,Lvl)` | Initialize wild stats, `attackstage(W,0)` |
| `initpp(Pokemon,Move)` | Set PP to move's max PP |
| `playermove(C2,R2)` | Move player, mark old cell visited |
| `claimtilexp` | Sets `tileexpbonus(playerpos,0)` — no coordinates from JS needed |
| `attack(Attacker,Move)` | Decrement PP only |
| `dealdamage(Defender,Amount)` | Apply HP reduction, clamp to 0 |
| `gainxp(Amount)` | Add XP to playerxp |
| `levelup` | Scale all stats to new level, restore HP to new max, carry over XP remainder |
| `useheal` | Restore player to full HP, decrement heal count |
| `usegrowl(A,D)` / `useleer(A,D)` | Lower defender attack/defense by 10% |
| `applysleep(Attacker,Target)` | Set target asleep, decrement PP |
| `wakeup(Pokemon)` | Remove asleep fact |
| `applyburn(Pokemon)` / `applyparalysis(Pokemon)` | Set status, paralysis halves speed |
| `burntick(Pokemon)` | Apply end-of-turn burn damage |
| `boostattack(Pokemon)` | Increment attackstage (max 3), decrement playerboosts |
| `clearattackstage(Pokemon)` | Reset attackstage to 0 |
| `endbattle` | Remove all wild pokemon facts |
| `incrementterrainkill(T)` | Increment terrain-specific battle win counter |
| `incrementtotalwins` | Increment global battle win counter |
| `incrementvisits` | Increment step counter (every move) |

### What lives in JS

- **Randomness** — encounter dice, spawn dice, accuracy checks, wake-up rolls (33%), paralysis rolls (25%), random damage factor (217–255/255), critical hit rolls, flee success rolls, secondary effect rolls (burn/paralyze 10%)
- **Turn sequencing** — checks `playergoesfirst` from LP, sequences player/AI turns via async/await
- **Damage variance** (`applyVariance`) — LP computes deterministic base damage; JS applies crit (basespeed/512, ×2) and random factor (217–255/255); final value passed to `dealdamage`
- **Flee** — Gen 1 formula computed in JS using LP-queried speeds; escape attempts tracked per battle
- **Rendering** — all DOM manipulation
- **Screen transitions** — starter → map → battle → win/gameover
- **Quest generation** — difficulty-scaled parameters injected as LP facts at game start
- **Terrain/grid generation** — cell, terrain, tileexpbonus facts injected at load

### The integration pattern (engine.js)

```javascript
Engine.setofall('M', 'playerlegalmoves(M)')      // all bindings
Engine.setofall2('M','S', 'aiscore(M,S)')         // all pairs
Engine.lookup('H', `currenthp(${player},H)`)     // first binding
Engine.check('battlewon')                         // boolean provability test
Engine.operate(`dealdamage(${wild},${dmg})`)     // fire a transition
Engine.addFact(`encounterrate(grass,30)`)         // inject a base fact
```

All return values are strings — always `parseInt()` / `parseFloat()` before arithmetic in JS.

---

## Quest system

At game start, JS picks one of four quest types, scales its parameters by difficulty, and injects them as LP facts. The win condition requires both `atgoal` AND `questcomplete`. All completion logic is in LP.

### Quest types

| Type | Facts injected | `questcomplete` rule |
|------|---------------|--------------------|
| **Terrain Hunt** | `questtype(hunt)` `questtarget(cave)` `questcount(N)` | `defeatedinterrain(T,K) & leq(N,K)` |
| **Level Target** | `questtype(level)` `questcount(N)` | `playerlevel(L) & leq(N,L)` |
| **Rampage** | `questtype(rampage)` `questcount(N)` | `totalwins(K) & leq(N,K)` |
| **Explorer** | `questtype(explore)` `questcount(N)` | `visitedcount(K) & leq(N,K)` |

Terrain Hunt targets are `grass`, `water`, or `cave` — visible on the map, so the player can strategize. `defeatedinterrain(T,K)` is incremented by querying `playerterrain(T)` from LP after each battle win, before `endbattle` removes wild facts.

`questprogress(K)` is a parallel view rule that exposes the progress counter for the UI.

### Win condition

```javascript
if (Engine.check('atgoal')) {
  if (Engine.check('questcomplete')) Game.triggerWin();
  else showQuestReminder(`Quest incomplete! (${progress}/${needed})`);
}
```

---

## Difficulty system

Difficulty is selected on the starter screen and stored as a JS variable. All scaling parameters are injected into LP as facts at game start — JS reads them back via queries rather than hardcoding them.

### LP facts injected per difficulty

| Fact | Easy | Normal | Hard |
|------|------|--------|------|
| `playerheals(N)` (via `setheals`) | 5 | 3 | 2 |
| `playerboosts(N)` | 2 | 1 | 0 |
| `xpmultiplier(M)` | 3 | 2 | 1 |
| `wildleveloffsetlo(Lo)` | −3 | −2 | 0 |
| `wildleveloffsethi(Hi)` | 0 | 2 | 3 |
| `encounterrate(grass,N)` | 20 | 30 | 40 |
| `encounterrate(water,N)` | 12 | 20 | 28 |
| `encounterrate(cave,N)` | 30 | 45 | 55 |

### Quest count ranges per difficulty

| | Easy | Normal | Hard |
|--|------|--------|------|
| Terrain Hunt | 3–5 | 5–8 | 8–12 |
| Rampage | 6–9 | 7–12 | 12–16 |
| Level Target | Lv.12–14 | Lv.13–15 | Lv.14–16 |
| Explorer | 30% of steps | 50% of steps | 70% of steps |

Counts are calibrated against ~6–8 natural battles in a typical run. Easy targets are completable with light detours; Normal requires intentional grinding; Hard requires sustained effort. Level Target is capped at Lv.16 across all difficulties — Hard's ×1 XP rate and above-player-level wilds mean Lv.18+ would require 25+ battles, which crosses from challenge into grind. Hard mode also removes Attack Boosts entirely, raises encounter rates, and ensures wilds are always at or above player level.

---

## Damage formula

**Source:** https://bulbapedia.bulbagarden.net/wiki/Damage (Generation I)

**Gen 1 formula:**
```
Damage = floor(((2×Level/5 + 2) × Power × A / D) / 50) + 2  ×  STAB  ×  Type
```

All divisions truncated (floor at each step).

**LP implementation** — STAB and type scaled ×10 to stay integer:

```prolog
%% Level factor
evaluate(plus(floor(quotient(times(2,Level),5)),2), LvlFactor)

%% Physical: Atk from effectiveatk (applies boost stage); Special: currentspecial directly
evaluate(plus(floor(quotient(times(LvlFactor,Power,Atk),Def,50)),2), RawDmg)

%% Apply STAB (15=1.5×, 10=1.0×) and type (0/5/10/20), denominator=100
evaluate(floor(quotient(times(RawDmg,Stab,CombMult),100)), FinalDmg)
```

Dual-type defenders: `CombMult = floor(M1 × M2 / 10)`.

**JS variance** (after LP base damage):
1. Critical hit: `Math.random() < basespeed/512` → ×2
2. Random factor: `floor(dmg × roll/255)` where roll = random 217–255

**HP formula (Gen 1):**
```
MaxHP = floor(BaseHP × 2 × Level / 100) + Level + 10
```

All stat formulas wrap `quotient()` in `floor()` throughout — `startgame`, `startbattle`, `levelup`, `maxhp` — producing integer values.

**Omissions vs authentic Gen 1:** no stat overflow (÷4 if stat > 255), no move-specific crit rates.

---

## XP and leveling

### Sources

| Source | Amount | LP-driven? |
|--------|--------|-----------|
| Battle win | `battlexpgain(Gain)` — `wildlevel × xpmultiplier` | ✓ fully LP |
| New tile stepped on | `tileexpbonus(C,R,N)` — queried via `currenttileexpbonus(B)` | ✓ fully LP |

**Battle XP view rule:**
```prolog
battlexpgain(Gain) :- wildlevel(WL) & xpmultiplier(M) & evaluate(times(WL,M), Gain)
```
JS looks up `battlexpgain(G)` — the formula itself lives in LP.

**Tile XP:**
Each cell starts with `tileexpbonus(C,R,2)`. On entering a cell, JS queries `currenttileexpbonus(B)` (a view rule joining `playerpos` with `tileexpbonus`). If B > 0, JS fires `claimtilexp` (a no-arg transition that uses `playerpos` internally to find and zero the cell's bonus), then `gainxp(B)`. The cell can never give XP again.

`tileexpbonus(2)` is a global fact in `map.lp` declaring the initial bonus value — changing it to `1` or `3` changes the reward across all cells with no other edits.

### Leveling

- **Threshold:** `xptonextlevel(Needed) :- playerlevel(L) & evaluate(times(L,3), Needed)`
- **Level-up:** Stats scale to new level; HP fully restored to new max; XP remainder carries over
- **Multi-level:** JS loops `while (shouldlevelup) operate('levelup')`

---

## Stat boost (Attack Boost)

Players get a limited number of Attack Boost uses per game (Easy: 2, Normal: 1, Hard: 0).

**Stage multipliers** (base facts in `pokemon.lp`, ×10 scale):
```prolog
stagemult(0,10)  stagemult(1,20)  stagemult(2,40)
```
Stage 0 = ×1 (base), Stage 1 = ×2, Stage 2 = ×4 (max). Capped at 2 in the `boostattack` transition.

**Effective attack view rule** (`battle_rules.lp`):
```prolog
effectiveatk(Pokemon, EffAtk) :-
    currentattack(Pokemon, Atk) &
    attackstage(Pokemon, Stage) &
    stagemult(Stage, Mult) &
    evaluate(floor(quotient(times(Atk,Mult),10)), EffAtk)
```

The physical `damage` clause uses `effectiveatk(Attacker, Atk)` instead of `currentattack` directly. Special moves use `currentspecial` and are unaffected by the stage.

**Boost transition:**
```prolog
boostattack(Pokemon) &
    attackstage(Pokemon,Old) & playerboosts(N) & less(0,N) &
    evaluate(min(3,plus(Old,1)), New) & evaluate(minus(N,1), NNew)
    ==>
    ~attackstage(Pokemon,Old) & attackstage(Pokemon,New) &
    ~playerboosts(N) & playerboosts(NNew)
```

`attackstage` resets to 0 at the start of each new battle via `clearattackstage`. `hasboostavail :- playerboosts(N) & less(0,N)` is the boolean view rule JS checks to enable/disable the button.

---

## Flee mechanic

Gen 1 escape formula:
```
F = floor((playerSpeed × 32) / opponentSpeed) + 30 × escapeAttempts
P(escape) = min(1, F / 256)
```

`escapeAttempts` resets to 0 at each battle start and increments on each failed attempt. A failed flee costs the player a turn — the wild gets a free attack. The flee button shows the current probability and turns dark red when below 50%.

---

## Secondary move effects

| Move | Effect | Probability | Applies to |
|------|--------|-------------|-----------|
| Flamethrower | Burn target | 10% | Both sides |
| Thunder | Paralyze target | 10% | Both sides |

Burn: `max(1, floor(maxhp/16))` damage per end of turn (LP `burndamage` view rule).
Paralysis: speed ÷ 4 (LP `applyparalysis` transition), 25% chance to skip turn each turn.

---

## Encounter and spawn system

**Two-roll system:**
1. **Encounter roll** (1–100 vs terrain's `encounterrate`) — does anything happen at all?
2. **Spawn roll** (1–100 vs spawn brackets) — which Pokémon appears, or `none`

Effective battle probability = `encounterRate × (1 − noneChance)`:

| Terrain | Enc. rate (Normal) | None bracket | Actual battle rate |
|---------|-------------------|--------------|--------------------|
| Grass | 30% | 10% (1–10) | ~27% |
| Water | 20% | 15% (1–15) | ~17% |
| Cave | 45% | 5% (1–5) | ~43% |

Rates are higher on Hard, lower on Easy (injected as LP facts).

`spawnresult(Pokemon)` includes `distinct(Pokemon,Player)` to prevent same-species collisions (which would cause `currenthp` key collision since it uses species as the key).

---

## LP techniques demonstrated

### 1. Base relations / view definitions / transitions
Three-layer architecture: stored facts, derived facts, state mutations. Keeps logic separate from data and state management separate from both.

### 2. Recursive view definitions
`reachable(C,R)` — transitive closure in two rules. Also verifies `goalreachable` at load.

### 3. Stratified negation
`typemultiplier` — four strata (immune, super effective, resists, neutral), each guarded with negation of higher-priority conditions. Exactly one multiplier per type pair.

### 4. setofall as aggregate query
AI collects all `(move, score)` pairs via `setofall2`, JS takes argmax. No hardcoded strategy.

### 5. Transition rules for state mutation
`condition ==> delta` pattern throughout. Every removal binds old value in precondition first.

### 6. Quest completion as compound LP query
`questcomplete` is a 0-arity view rule. JS calls `Engine.check('questcomplete')` — all the join logic (quest type, target, progress counter, threshold) lives in LP.

### 7. Difficulty parameters as LP facts
All scaling values (`xpmultiplier`, encounter rates, wild level offsets, heals, boosts) are LP facts injected at game start. JS queries them back rather than storing them as JS constants — the LP dataset is the single source of truth for game parameters.

### 8. Per-cell state as LP facts
`tileexpbonus(C,R,N)` tracks whether each cell has been claimed for XP. `claimtilexp` is a no-argument transition that uses `playerpos` to find and zero the current cell's bonus — JS never passes coordinates. `currenttileexpbonus(B)` is a view rule joining `playerpos` with the per-cell fact.

### 9. Stat boost through view rule chain
Physical damage queries `effectiveatk` → `attackstage` → `stagemult`. Boosting a stat only changes the `attackstage` fact; the damage formula automatically reflects it without any JS changes.

### 10. LP-derived starter screen tips
Type effectiveness cards and terrain spawn type badges are built by querying the LP type chart and spawn bracket facts at init time. No hardcoded strings.

---

## Transition syntax note

CS 151 Chapter 12 defines the `::` syntax. EpilogJS does not implement it — `::` parses as `handler(action, precond)` and `compupdate` never fires. All transitions use the Chapter 6 direct form:
```prolog
startgame(Species) & basehp(Species,BaseHP) & ... ==> playerpokemon(Species) & ...
```
JS calls `Engine.operate('startgame(...)')` which temporarily adds the action fact, fires `compupdate`, then removes it.

---

## Key implementation decisions

### Integer arithmetic only (×10 type scaling)
`quotient` returns real division. All type multipliers scaled ×10: immune=0, resists=5, neutral=10, super=20. Dual-type: `floor(M1 × M2 / 10)`. All stat formulas wrap `quotient()` in `floor()`.

### HP restored on level-up
`levelup` transition binds `currenthp(P,OldHP)` and `basehp(P,BaseHP)`, computes `NewMaxHP` at `NewLvl`, sets `currenthp(P,NewMaxHP)` in the delta.

### Attack/HP split in battle
`attack(A,M)` decrements PP only. HP damage applied separately by `dealdamage(D,Amount)` after JS variance. LP computes deterministic base; JS applies stochastic variance; LP applies the final value.

### Terrain-based hunt quest
Terrain is visible on the map; types require entering battle to discover. LP `defeatedinterrain(T,K)` incremented after each battle win using `playerterrain(T)` queried before `endbattle` removes wild facts.

### Explore quest counts total steps
`visitedcount` increments on every move. Tile XP (`tileexpbonus`) only pays out once per cell — cannot be farmed. Visited cells dim to 0.75 opacity as an implicit visual signal.

### No wildcard removes
EpilogJS `dropfact` requires fully ground terms. Every removal binds the old value in the precondition:
```prolog
~currenthp(Defender,OldHP) & currenthp(Defender,NewHP)
```

### Same-species spawn exclusion
`spawnresult` includes `distinct(Pokemon,Player)`. Without this, a Bulbasaur player encountering a Bulbasaur would cause `currenthp(bulbasaur,HP)` key collision.

---

## Gen 1 accuracy

| Feature | Our behavior |
|---------|-------------|
| Damage formula | ✓ Gen 1 match |
| STAB | ✓ 1.5× (×10 scaled) |
| Type chart | ✓ Gen 1 (Steel removed — Gen 2 type) |
| Critical hits | ✓ basespeed/512 |
| Random damage factor | ✓ 217–255/255 |
| Speed-based turn order | ✓ |
| Flee formula | ✓ Gen 1 formula |
| Burn damage | ✓ 1/16 max HP/turn |
| Paralysis speed | ✓ speed ÷ 4 |
| Stat overflow (÷4 if stat > 255) | Omitted |
| Move-specific crit rates | Omitted — all use basespeed/512 |
| Ghost vs. Psychic (Gen 1 bug: immune) | Treated as neutral |

Magnemite is Electric-only (Steel type is Gen 2).

---

## EpilogJS syntax gotchas

| Issue | Wrong | Correct |
|-------|-------|---------|
| Infix arithmetic | `evaluate(X*2+1, R)` | `evaluate(plus(times(X,2),1), R)` |
| Comparison | `X > 0` | `less(0,X)` |
| Inequality | `X != Y` | `distinct(X,Y)` |
| Transition syntax | `op name(Args) { +fact }` | `name(Args) & precond ==> fact` |
| JS name conflict | `const Map = ...` | `const MapScreen = ...` |
| Unbound negation | `~type(P,T3)` with T3 free | Bind T3 positively first |
| Browser cache | Edit .lp, reload normally | Cmd+Shift+R after any .lp change |
| All values are strings | use directly | Always `parseInt()` before arithmetic |

---

## Bugs found and fixed

### Unsafe negation on unbound variable (dual-type damage)
`~type(Defender,T3)` with T3 unbound — Epilog proved `type(Defender,T3)` successfully for any actual type, so the negation was always false, silently killing the dual-type damage rule and cascading into the AI always using Growl. **Fix:** removed the unsafe guard.

### `::` transition syntax doesn't fire in EpilogJS
`::` parses as `handler(action, precond)` — `compupdate` returns empty since `handler` is undefined. **Fix:** direct `==>` form with action fact in condition body.

### Infix arithmetic silently wrong
EpilogJS scanner treats `*`, `+`, `-`, `/` as valid identifier characters — `BaseHP*2*5/100` becomes one symbol token. **Fix:** all arithmetic in functional prefix form.

### `applysleep` put the wrong Pokémon to sleep
Single-argument `applysleep(Attacker)` set the attacker asleep. **Fix:** two-argument form `applysleep(Attacker,Target)`.

### `levelup` stat formula parenthesis error
`evaluate(plus(floor(quotient(times(Base,2,Lvl),100),5)), Stat)` — the `,5` was inside `floor()` as a third arg to `quotient`. **Fix:** `evaluate(plus(floor(quotient(times(Base,2,Lvl),100)),5), Stat)`.

---

## Game flow

1. **Load** — LP files loaded, terrain + tileexpbonus facts injected, starter screen shown with LP-derived type tips and terrain spawn badges.

2. **Difficulty + starter** — difficulty stored as JS variable; all parameters injected as LP facts (`setheals`, `xpmultiplier`, `encounterrate`, `wildleveloffsetlo/hi`, `playerboosts`). Quest type + count picked and injected.

3. **Move** — `playermove` fires; `incrementvisits` fires; `currenttileexpbonus` queried — if > 0, `claimtilexp` fires (no-arg, uses `playerpos` internally), `gainxp` fires. Check `atgoal` AND `questcomplete`.

4. **Battle** — `playergoesfirst` checked; player/AI turns sequenced. Physical damage chains through `effectiveatk` → `attackstage` → `stagemult`. `battlexpgain` queried before `endbattle`. `levelup` loops while `shouldlevelup`.

5. **Win** — `atgoal` AND `questcomplete` both true → `triggerWin()`.

---

## Team contributions

| Component | Owner(s) |
|-----------|-------|
| LP dataset (species, moves, type chart, map, spawn tables) | Kenaj |
| LP rules (damage, type mults, effectiveatk, legal moves, AI, quest system, tile XP) | Kenaj |
| LP transitions (all state-mutating operations) | Kenaj |
| EpilogJS integration layer (`engine.js`) | Kenaj |
| Battle turn loop, flee, boost, animations (`battle.js`) | Kenaj |
| Map rendering, movement, encounter rolling (`map.js`) | Kenaj; random grid size by Tafara |
| Top-level game flow, quest generation, difficulty (`game.js`) | Kenaj |
| Visual design, CSS, starter screen cards | Kenaj |
| Variable board size | Tafara |
| Written report | Kenaj |
| Video presentation | All |
