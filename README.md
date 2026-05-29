# PokéQuest — Logic Battle Crawler
**CS 151 Logic Programming — Stanford, Spring 2026**
**Team: Kenaj, Gavin, Tafara**

A Pokémon-inspired dungeon crawler where the entire game ruleset lives in Epilog (a logic programming language). The player picks a starter, traverses a randomly generated 5x5 map, fights turn-based battles against wild Pokémon, levels up on wins, and tries to reach the goal cell without fainting. Three heals available.

---

## Setup

1. **Clone the repo**
   ```bash
   git clone https://github.com/ItsKenaj/pokequest.git
   cd pokequest
   ```

2. **Run a local server** — browsers block `fetch()` on `file://` URLs, so you can't just open `index.html` directly:
   ```bash
   python3 -m http.server 8000
   # then open http://localhost:8000
   ```

---

## Project Structure

```
pokequest/
├── index.html                  — four screens: starter, map, battle, win/gameover
├── css/style.css               — visual layer (terrain colors, HP bars, animations)
├── js/
│   ├── epilog.js               — EpilogJS library
│   ├── engine.js               — LP integration layer: setofall/lookup/check/operate
│   ├── game.js                 — screen flow, starter selection, win/lose
│   ├── map.js                  — grid rendering, movement, encounter/spawn rolling
│   └── battle.js               — turn loop, player input, AI, status effects, animations
└── lp/
    ├── pokemon.lp              — 20 species, base stats, types, moves, learnsets
    ├── typechart.lp            — full Gen 1 type effectiveness chart
    ├── map.lp                  — grid cells, encounter rates, spawn bracket tables
    ├── battle_rules.lp         — damage calc, legal moves, AI scoring, win/lose views
    ├── map_rules.lp            — adjacency, reachability, encounter/spawn resolution
    ├── transitions.lp          — all state-mutating operations (attack, move, heal, etc.)
    └── pokequest_combined.lp   — all six files concatenated (for reference)
```

---

## How It Works

**JavaScript handles:** randomness, rendering, turn ordering, screen transitions.

**Epilog handles:** everything else — damage calculation, type matchups, legal move checking, AI move scoring, win/lose detection, status effects, stat scaling, map adjacency.

The integration pattern in `engine.js`:
```javascript
Engine.setofall('M', 'playerlegalmoves(M)')         // all legal moves
Engine.setofall2('M', 'S', 'aiscore(M,S)')          // AI move scores
Engine.lookup('H', `currenthp(${pokemon},H)`)       // single fact lookup
Engine.check('battlewon')                            // boolean provability
Engine.operate(`attack(${player},${move},${wild})`) // fire a transition
```

All values returned from LP are strings — use `parseInt()` before arithmetic.

---

## LP Architecture

### Key view rules (`battle_rules.lp`, `map_rules.lp`)
- `damage(Attacker, Move, Defender, D)` — Gen 1 formula, integer x10 type scaling
- `pokemontypemult(AtkType, Defender, Mult)` — handles single and dual-type defenders
- `legalmove(Pokemon, Move)` — move known, PP > 0, not asleep
- `aiscore(Move, Score)` — expected damage per wild Pokemon move (feeds JS argmax)
- `legalplayermove(C, R)` — adjacent cells the player can move to
- `spawnresult(Pokemon)` — resolves a random 1-100 roll to a species via bracket facts
- `reachable(C, R)` — recursive reachability from start cell

### Transition rules (`transitions.lp`)
All state changes use `condition ==> delta` syntax:
```prolog
playermove(C2,R2) & playerpos(C,R) ==>
    ~playerpos(C,R) & playerpos(C2,R2) & visited(C,R)
```
JS adds the action fact, `compupdate` fires matching transitions, JS removes it.

### EpilogJS syntax notes
- Arithmetic must use prefix functions: `plus()`, `minus()`, `times()`, `quotient()`
- Comparisons: `less(A,B)` for `A < B`, `leq(A,B)` for `A <= B`
- Inequality: `distinct(A,B)` not `A != B`
- Transitions: `condition ==> delta`, not `op { }` syntax

---

## Work Division

| Component | Owner | Status |
|---|---|---|
| LP dataset, rules, transitions | Kenaj | Done |
| EpilogJS integration + game engine | Kenaj & Tafara | Done |
| Battle loop + AI + animations | Kenaj & Gavin | Done |
| Map rendering + movement | Kenaj & Tafara | Done |
| Visual design + CSS polish | Gavin | In progress |
| Variable board size | Tafara | In progress |
| Written report | All | In progress |
| Video presentation | All | In progress |

---

## Mechanics Provenance
Gen 1 game mechanics referenced from Bulbapedia:
- [Damage formula](https://bulbapedia.bulbagarden.net/wiki/Damage)
- [Stat formula](https://bulbapedia.bulbagarden.net/wiki/Stat#Generation_I)
- [Type chart](https://bulbapedia.bulbagarden.net/wiki/Type/Type_chart#Generation_I)
- [Gen 1 Pokémon Stats](https://pokemondb.net/pokedex/stats/gen1)
- [Pokémon Sprites](https://pokemondb.net/sprites)
