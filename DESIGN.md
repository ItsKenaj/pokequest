# PokéQuest — Design & Implementation Notes
**CS 151 Logic Programming — Stanford, Spring 2026**

---

## What the game is

PokéQuest is a Pokémon-inspired grid crawler where the entire game ruleset lives in Epilog (a logic programming language). The player picks a starter Pokémon, traverses a randomly sized 4×4 to 8×8 map, fights wild Pokémon encounters, and tries to reach the goal cell without fainting. Three heals are available. Winning and losing are determined entirely by LP-derived facts.

The key architectural claim: **JavaScript only handles randomness, rendering, and turn ordering. All game logic — damage, legal moves, type matchups, status conditions, AI scoring — is expressed as LP rules and transitions.**

---

## File structure

```
pokequest/
├── index.html              — four screens: starter, map, battle, win/gameover
├── css/style.css           — visual layer (terrain colors, HP bars, layout)
├── js/
│   ├── epilog.js           — EpilogJS library (Stanford LP engine for the browser)
│   ├── engine.js           — thin JS wrapper over EpilogJS (query/operate API)
│   ├── game.js             — top-level state machine: screen flow, init, win/lose
│   ├── map.js              — grid rendering, movement, encounter rolling
│   └── battle.js           — turn loop, player input, AI, status effects
└── lp/
    ├── pokemon.lp          — species, base stats, types, moves, learnsets (base facts)
    ├── typechart.lp        — Gen 1 type effectiveness chart (base facts)
    ├── map.lp              — grid cells, encounter rates, spawn brackets (base facts)
    ├── battle_rules.lp     — damage calc, legal moves, AI scoring, win/lose (view rules)
    ├── map_rules.lp        — adjacency, reachability, encounter/spawn resolution (view rules)
    ├── transitions.lp      — all state-mutating operations (transition rules)
    └── pokequest_combined.lp — all six files concatenated (for reference/submission)
```

---

## The LP / JS split

### What lives in LP

**Base facts** (`pokemon.lp`, `typechart.lp`, `map.lp`):
Static world knowledge that never changes at runtime — species stats, type chart, grid layout, spawn probability tables.

**View rules** (`battle_rules.lp`, `map_rules.lp`):
Derived facts computed on demand from the current state. These are the core LP showcase:
- `damage(Attacker, Move, Defender, D)` — Gen 1 damage formula (includes level scaling and STAB)
- `attackerlevel(Pokemon, Level)` — resolves attacker's level for damage formula
- `stabmult(Attacker, Move, Mult)` — 15 if move type matches attacker type, else 10 (×10 scale)
- `pokemontypemult(AtkType, Defender, Mult)` — combined type multiplier (handles dual types)
- `legalmove(Pokemon, Move)` — move is known, has PP, pokemon is not asleep
- `aiscore(Move, Score)` — expected damage for each of the wild pokemon's legal moves
- `playergoesfirst` — true when player's current speed ≥ wild's current speed
- `legalplayermove(C, R)` — adjacent cells the player can move to
- `spawnresult(Pokemon)` — which pokemon appears given a random roll (excludes player's species)
- `wildencounteroccurs` — true if the encounter roll is within the terrain's encounter rate
- `distancetogoal(D)` — Manhattan distance from player to goal
- `battlewon` / `battlelost` / `canheal` / `fainted(P)` — battle outcome checks
- `xptonextlevel(Needed)` — XP threshold = `playerlevel × 5`
- `shouldlevelup` — true when `playerxp ≥ xptonextlevel`

**Transition rules** (`transitions.lp`):
State-mutating operations triggered by JS. Each transition:
1. JS adds an action fact (e.g. `startgame(bulbasaur)`) to the dataset
2. `compupdate` fires all matching transitions
3. JS removes the action fact

Key transitions: `startgame`, `startbattle`, `attack` (PP only), `dealdamage` (HP), `gainxp`, `levelup`, `usegrowl`, `useleer`, `applysleep`, `burntick`, `useheal`, `endbattle`, `playermove`.

Note: `attack` only decrements PP. HP damage is applied by `dealdamage(Defender, Amount)` which JS calls after computing the final damage with random factor and crit multiplier (see JS section below).

### What lives in JS

- **Randomness**: encounter dice rolls, spawn dice rolls, accuracy checks, wake-up rolls, paralysis rolls, random damage factor, critical hit rolls — LP cannot generate random numbers
- **Turn execution**: JS checks `playergoesfirst` from LP, then sequences turns accordingly. If wild is faster, AI goes first, then the player. Turn ORDER is decided by LP; turn EXECUTION is sequenced by JS async/await.
- **Damage variance** (`applyVariance` in battle.js): after LP computes the deterministic base damage via the `damage` view rule, JS applies: (1) critical hit check — `Math.random() < basespeed / 512` — damage ×2 on crit; (2) random factor — `floor(baseDmg * roll / 255)` where roll is 217–255. Final damage is passed to `dealdamage` transition.
- **Rendering**: all DOM manipulation — HP bars, move buttons, grid cells
- **Screen transitions**: starter → map → battle → win/gameover

### The integration pattern (engine.js)

```javascript
Engine.setofall('M', 'playerlegalmoves(M)')    // find all bindings
Engine.setofall2('M','S', 'aiscore(M,S)')       // find all pairs
Engine.lookup('H', `currenthp(${player},H)`)   // find first binding
Engine.check('battlewon')                       // boolean provability test
Engine.operate(`attack(${player},${move},${wild})`)  // fire a transition
```

Everything returns strings (LP has no types). Use `parseInt()` before arithmetic.

---

## LP techniques demonstrated

### 1. Base relations vs. view definitions
`pokemon.lp`, `typechart.lp`, `map.lp` define **base relations** — stored facts that are the source of truth. `battle_rules.lp` and `map_rules.lp` define **view relations** — derived facts computed on demand, never stored. `transitions.lp` defines **transition rules** that mutate the dataset. This three-layer architecture keeps logic separate from data and state management separate from both.

### 2. Recursive view definitions (transitive closure)
`reachable(C,R)` in `map_rules.lp` — base case (start cell) plus recursive step. The evaluation engine computes the fixpoint by applying rules until no new facts appear. Demonstrates transitive closure in two rules.

### 3. Stratified negation
`typemultiplier` uses three strata: immune fires first, effective second, resists third. The neutral rule fires only when all three fail. Guarantees exactly one multiplier per type pair.

### 4. setofall as aggregate query
The AI calls `aiscore(Move, Score)` (a view rule chaining into `legalmove` → `damage` → type multipliers), then JavaScript calls `setofall` to collect all move-score pairs and takes the argmax. No hardcoded strategy.
```javascript
const scores = Engine.setofall2('M', 'S', 'aiscore(M,S)');
const [bestMove] = scores.reduce(([bm,bs],[m,s]) =>
  parseInt(s) > parseInt(bs) ? [m,s] : [bm,bs]
);
```

### 5. Transition rules for state mutation
All state changes use the `condition ==> delta` pattern. Removals use `~fact` in the delta. Example — the attack transition queries the damage view rule inline in its own precondition, then atomically updates HP and PP:
```prolog
attack(Attacker,Move,Defender) &
    damage(Attacker,Move,Defender,Dmg) &
    currenthp(Defender,OldHP) & currentpp(Attacker,Move,OldPP) &
    evaluate(max(0,minus(OldHP,Dmg)), ClampedHP) &
    evaluate(minus(OldPP,1), NewPP)
    ==>
    ~currenthp(Defender,OldHP) & currenthp(Defender,ClampedHP) &
    ~currentpp(Attacker,Move,OldPP) & currentpp(Attacker,Move,NewPP)
```

### 6. XP-based leveling via view rules
`xptonextlevel(Needed) :- playerlevel(L) & evaluate(times(L,5), Needed)` is a view rule that computes the XP threshold dynamically from the current level. `shouldlevelup` queries both `playerxp` and `xptonextlevel` to decide when to fire the `levelup` transition. JS loops while `shouldlevelup` is true to handle multi-level gains.

### 7. STAB (Same Type Attack Bonus)
```prolog
stabmult(Attacker, Move, 15) :- movetype(Move, T) & type(Attacker, T)
stabmult(Attacker, Move, 10) :- movetype(Move, T) & ~type(Attacker, T)
```
Scaled ×10 (15 = 1.5×, 10 = 1.0×) to stay in integer arithmetic throughout.

### 8. Probabilistic fact selection
JS rolls 1–100; LP resolves which Pokémon spawns via non-overlapping bracket facts covering exactly 1–100 per terrain type.

---

## Damage formula

**Source:** Bulbapedia — https://bulbapedia.bulbagarden.net/wiki/Damage (Generation I section)

**Gen 1 official formula:**
```
Damage = floor(((2×Level/5 + 2) × Power × A / D) / 50) + 2
         × STAB × Type1 × Type2
```

Variable definitions:
- `Level` — attacking Pokémon's level
- `Power` — move's base power
- `A` — attacker's effective Attack (physical) or Special (special)
- `D` — defender's effective Defense (physical) or Special (special)
- `STAB` — 1.5× if move type matches attacker's type, else 1×
- `Type1`, `Type2` — type effectiveness per defending type (0×, 0.5×, 1×, 2×)

All division is truncated integer division (floor at each step).

**Our LP implementation:**

To avoid floats entirely, STAB and type effectiveness are scaled ×10:
- No STAB: `Stab = 10` (= 1.0×)
- STAB: `Stab = 15` (= 1.5×)
- Type immune/resists/neutral/super: `CombMult = 0/5/10/20`

Combined denominator is 100 (10 × 10).

```prolog
%% Step 1: level factor = floor(2*Level/5) + 2
evaluate(plus(floor(quotient(times(2,Level),5)),2), LvlFactor)

%% Step 2: base damage = floor(LvlFactor * Power * Atk / Def / 50) + 2
evaluate(plus(floor(quotient(times(LvlFactor,Power,Atk),Def,50)),2), RawDmg)

%% Step 3: apply STAB and type (both ×10 scaled, divide by 100)
evaluate(floor(quotient(times(RawDmg,Stab,CombMult),100)), FinalDmg)
```

Omissions vs. authentic Gen 1: no random factor (217–255/255), no critical hits, no stat overflow handling (÷4 if A or D > 255). These are intentional simplifications.

**HP formula (Gen 1):**
```
MaxHP = floor(BaseHP × 2 × Level / 100) + Level + 10
```

---

## Transition syntax note

CS 151 Chapter 12 defines operation definitions using the `::` syntax:
```
action :: conditions ==> effects
```
EpilogJS does not implement this — `::` parses as `handler(action, conditions)`, and since `handler` is undefined, `compupdate` returns empty and no transitions fire. Our transitions use the Chapter 6 form instead, placing the action fact directly in the conditions:
```prolog
attack(Attacker,Move,Defender) & preconditions... ==> effects...
```
JS calls `Engine.operate('attack(...)')` which temporarily adds the action fact to the dataset, fires `compupdate`, then removes it.
This keeps randomness in JS while letting LP own the probability distribution.

---

## Key implementation decisions

### Integer arithmetic only (×10 type scaling)
Epilog's `quotient` does real division, which would require floats for type multipliers (0.5×, 2×). Instead all multipliers are scaled ×10: immune=0, resists=5, neutral=10, super effective=20. Combined dual-type multipliers stay in the same scale: `M1 × M2 / 10`.

### Player-first turn order
Rather than implementing speed-based priority (complex to represent in LP), the player always moves first. The speed stat is still tracked and scaled on level-up — it matters for the AI scoring (higher speed = more damage via the Gen 1 special formula quirks) but doesn't affect turn order in this implementation.

### HP carries over between battles
Player HP and PP persist across encounters. The `endbattle` transition only removes wild Pokémon facts. This means a player who enters a battle at low HP is in real danger, and the three heals become meaningful resource decisions.

### Terrain is generated randomly per session
At game load, `MapScreen.generateTerrain()` injects `terrain(C,R,T)` facts into the LP dataset via `Engine.addFact()`. The start cell (0,0) and goal cell (4,4) are always grass; all other cells are weighted random (50% grass, 25% water, 25% cave). The LP encounter system reads these facts exactly as it would read hardcoded ones.

### No wildcards in LP removes
EpilogJS's `dropfact` requires a fully ground term — you cannot remove `currenthp(P,_)`. Every transition that removes a fact first binds the old value in the precondition:
```prolog
attack(Attacker,Move,Defender) &
    currenthp(Defender,OldHP) & ...
    ==>
    ~currenthp(Defender,OldHP) & currenthp(Defender,NewHP)
```

---

## EpilogJS syntax gotchas (things we hit during implementation)

| Issue | Wrong | Correct |
|---|---|---|
| Infix arithmetic | `evaluate(X*2+1, R)` | `evaluate(plus(times(X,2),1), R)` |
| Comparison operators | `X > 0` | `less(0,X)` |
| Inequality | `X != Y` | `distinct(X,Y)` |
| Transition syntax | `op name(Args) { + fact }` | `name(Args) & precond ==> fact` |
| Module name conflict | `const Map = ...` | `const MapScreen = ...` (conflicts with JS built-in `Map`) |
| Template literals | `'goal(${x})'` | `` `goal(${x})` `` |

---

## Bugs found and fixed during development

### Unsafe negation on unbound variable breaks dual-type damage (`battle_rules.lp`)

**Symptom:** All battles against dual-type Pokémon (Pidgey, Bulbasaur, Geodude, Gastly, etc.) showed `null dmg` on every attack, and the wild AI used Growl every single turn.

**Root cause:** The `pokemontypemult` rule for dual-type defenders had a deduplication guard intended to prevent the rule from firing twice (once per ordering of T1/T2):
```prolog
pokemontypemult(AtkType, Defender, CombMult) :-
    dualtype(Defender) & type(Defender,T1) & type(Defender,T2) &
    distinct(T1,T2) & typemultiplier(AtkType,T1,M1) &
    typemultiplier(AtkType,T2,M2) &
    evaluate(quotient(times(M1,M2),10), CombMult) &
    ~type(Defender,T3) & distinct(T3,T1) & distinct(T3,T2)  ← BUG
```

`T3` is unbound when it enters `~type(Defender,T3)`. Epilog evaluates this by trying to prove `type(Defender,T3)` — which succeeds (T3 unifies with any of the defender's actual types). So `~type(Defender,T3)` is always **false** for any pokemon that actually has a type, making the entire dual-type rule fail silently.

**Cascading effect on AI:** `aiscore(Move,Score)` calls `damage(Wild,Move,Player,Score)`. With `pokemontypemult` failing, all physical and special damage rules return nothing. Only status moves (hardcoded 0 damage) produce a score — so the AI scores Growl at 0 and picks it every turn.

**Fix:** Removed the unsafe guard. Our dataset has no Pokémon with more than two types, so deduplication isn't needed. The rule fires twice (T1/T2 and T2/T1 orderings) but produces identical results both times, and `Engine.lookup` returns the first.

**Safety rule violated:** Every variable in a negative subgoal (`~p(X)`) must appear in a positive subgoal **earlier** in the body. `T3` appeared nowhere positive before `~type(Defender,T3)`.

### EpilogJS `::` handler transition syntax doesn't fire (`transitions.lp`)

**Symptom:** Clicking a starter did nothing — game state never updated, header showed `null/null`.

**Root cause:** EpilogJS's `::` operator (e.g. `action :: precond ==> delta`) parses as `transition(handler(action, precond), delta)`. `compupdate` looks for `transition` nodes and calls `compfinds(delta, handler(action,precond), facts, rules)`. Since `handler` is not a defined predicate in either facts or rules, the query always returns empty and no transitions ever fire.

**Fix:** Rewrote all transitions to direct `==>` form with the action fact included in the condition:
```prolog
startgame(Species) & basehp(Species,BaseHP) & ... ==> playerpokemon(Species) & ...
```
When `Engine.operate('startgame(bulbasaur)')` temporarily adds `startgame(bulbasaur)` to facts, `compfinds` can satisfy the condition and fire the delta.

### Infix arithmetic silently wrong (`battle_rules.lp`, `transitions.lp`, `map_rules.lp`)

**Symptom:** Rules loaded (Rules > 0) but all stat calculations produced garbage — HP values were literal strings like `"BaseHP*2*5/100+5+10"` instead of numbers.

**Root cause:** EpilogJS's scanner includes `*`, `+`, `-`, `/` in `idcharp()` (valid identifier characters). When `scansymbol` reads a token starting with a letter, it consumes all consecutive `idcharp` characters — including operators. So `BaseHP*2*5/100` becomes one symbol token `"BaseHP*2*5/100"`, treated as an unbound variable. `evaluate` saw an unbound variable, returned false, and the rule failed silently or bound the result to the literal string.

**Fix:** All arithmetic rewritten to functional prefix form: `plus()`, `minus()`, `times()`, `quotient()`, `abs()`, `max()`. Separately, `>`, `<`, `>=`, `<=` are not scanner tokens at all (throw error) — replaced with `less()` and `leq()`. `!=` causes `scanthussym` to throw on the bare `=` — replaced with `distinct()`.

### `applysleep` put the wrong Pokémon to sleep

**Symptom:** Using Hypnosis put the player's own Pokémon to sleep, not the wild one.

**Root cause:** `Engine.operate(`applysleep(${attacker})`)` passed the attacker, but the LP transition `applysleep(Pokemon) ==> asleep(Pokemon)` set `asleep` on whoever was passed in.

**Fix:** Added a target argument: `applysleep(Attacker,Target) ==> asleep(Target) & ~pp...`. JS call updated to `applysleep(${attacker},${target})`.

---

## Game flow walkthrough

1. **Load** — `Engine.load()` fetches all 6 LP files, parses with EpilogJS. `MapScreen.generateTerrain()` injects random terrain facts. Starter screen shown.

2. **Pick starter** — `Game.selectStarter('charmander')`:
   - `Engine.operate('startgame(charmander)')` → fires transition → adds `playerpokemon`, `playerlevel(5)`, `playerpos(0,0)`, all current stats
   - `Engine.setofall('M', 'learns(charmander,M)')` → for each move: `Engine.operate('initpp(charmander,ember)')`
   - Map screen shown, `MapScreen.render()` + `MapScreen.updateHeader()` called

3. **Move** — `MapScreen.movePlayer(1,0)`:
   - `Engine.operate('playermove(1,0)')` → removes old `playerpos`, adds new one + `visited`
   - Check `atgoal` → if yes, win
   - Roll encounter die → if ≤ terrain rate, roll spawn die → `spawnresult` LP query → `Battle.start(species, level)`

4. **Battle turn** — `Battle.playerAttack('ember')`:
   - `Engine.operate('attack(charmander,ember,rattata)')` → damage calculated in LP precondition, HP updated
   - `Engine.lookup('D', 'damage(charmander,ember,rattata,D)')` → get damage for log
   - Check `battlewon` → if yes, `handleWin()`: cleanup wild facts, `levelup` transition, return to map
   - Else: `aiTurn()` → `setofall2('M','S','aiscore(M,S)')` → argmax → operate attack

5. **Win** — player reaches the generated `goalcell(C,R)` → `atgoal` is true → `Game.triggerWin()`

---

## Team contributions

| Component | Owner(s) |
|---|---|
| LP dataset (species, moves, type chart, map, spawn tables) | Kenaj |
| LP rules (damage calc, type multipliers, legal moves, win/lose, AI scoring, adjacency) | Kenaj |
| LP transitions (all state-mutating operations) | Kenaj |
| EpilogJS integration layer (`engine.js`) | Kenaj |
| Battle turn loop + animations (`battle.js`) | Kenaj |
| Map rendering and movement (`map.js`) | Kenaj; random grid size by Tafara |
| Top-level game flow (`game.js`) | Kenaj |
| Visual design and CSS | Kenaj |
| Variable board size | Tafara |
| Written report | Kenaj |
| Video presentation | All |
