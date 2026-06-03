// game.js — top-level state machine: screen management, game init, win/lose
// Kenaj

const Game = (() => {

  let difficulty = 'easy';

  const DIFFICULTY_SETTINGS = {
    easy: {
      hunt: [3, 5], rampage: [6, 9], level: [12, 14], exploreRatio: 0.3,
      heals: 5, boosts: 2, xpMult: 3,
      wildOffset: [-3, 0],
      encounterRates: { grass: 20, water: 12, cave: 30 },
    },
    normal: {
      hunt: [5, 8], rampage: [7, 12], level: [13, 15], exploreRatio: 0.5,
      heals: 3, boosts: 1, xpMult: 2,
      wildOffset: [-2, 2],
      encounterRates: { grass: 30, water: 20, cave: 45 },
    },
    hard: {
      hunt: [8, 12], rampage: [12, 16], level: [14, 16], exploreRatio: 0.7,
      heals: 2, boosts: 0, xpMult: 1,
      wildOffset: [0, 3],
      encounterRates: { grass: 40, water: 28, cave: 55 },
    },
  };

  // ── Show a screen, hide all others ────────────────────────────
  function showScreen(name) {
    document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
    document.getElementById(`screen-${name}`).classList.add('active');
  }

  // ── Player picks a starter ────────────────────────────────────
  function buildQuestDescription(type, target, count) {
    if (type === 'hunt')    return `Defeat ${count} Pokémon in ${target} terrain, then reach the GOAL.`;
    if (type === 'level')   return `Reach level ${count}, then reach the GOAL.`;
    if (type === 'rampage') return `Defeat ${count} wild Pokémon, then reach the GOAL.`;
    if (type === 'explore') return `Take ${count} steps on the map, then reach the GOAL.`;
  }

  function selectStarter(species) {
    // 1. Fire startgame operation — initializes all player facts in LP
    Engine.operate(`startgame(${species})`);

    // 2. Initialize PP for each of the starter's moves
    const moves = Engine.setofall('M', `learns(${species},M)`);
    moves.forEach(move => Engine.operate(`initpp(${species},${move})`));

    // 3. Generate quest — pick type and params, inject into LP
    const questTypes  = ['hunt', 'level', 'rampage', 'explore'];
    const huntTargets = ['grass', 'water', 'cave'];
    const qType   = questTypes[Math.floor(Math.random() * questTypes.length)];
    const qTarget = huntTargets[Math.floor(Math.random() * huntTargets.length)];
    const gridSize = MapScreen.getGridSize();
    const s = DIFFICULTY_SETTINGS[difficulty];
    const randInRange = ([lo, hi]) => lo + Math.floor(Math.random() * (hi - lo + 1));
    const qCount  = qType === 'level'   ? randInRange(s.level)
                  : qType === 'rampage' ? randInRange(s.rampage)
                  : qType === 'hunt'    ? randInRange(s.hunt)
                  : Math.floor(gridSize * gridSize * s.exploreRatio);

    Engine.addFact(`questtype(${qType})`);
    Engine.addFact(`questcount(${qCount})`);
    if (qType === 'hunt') Engine.addFact(`questtarget(${qTarget})`);

    Engine.addFact('totalwins(0)');
    Engine.addFact('visitedcount(0)');
    ['grass', 'water', 'cave'].forEach(t =>
      Engine.addFact(`defeatedinterrain(${t},0)`)
    );

    // 4. Inject all difficulty parameters as LP facts
    Engine.operate(`setheals(${s.heals})`);
    Engine.addFact(`playerboosts(${s.boosts})`);
    Engine.addFact(`xpmultiplier(${s.xpMult})`);
    Engine.addFact(`wildleveloffsetlo(${s.wildOffset[0]})`);
    Engine.addFact(`wildleveloffsethi(${s.wildOffset[1]})`);
    Object.entries(s.encounterRates).forEach(([t, r]) =>
      Engine.addFact(`encounterrate(${t},${r})`)
    );

    const desc = buildQuestDescription(qType, qTarget, qCount);
    const el = document.getElementById('quest-description');
    if (el) el.textContent = desc;

    // 5. Go to map screen
    showScreen('map');
    MapScreen.render();
    MapScreen.updateHeader();
  }

  // ── Game over ─────────────────────────────────────────────────
  function triggerGameOver() {
    const player = Engine.lookup('P', 'playerpokemon(P)') || 'Your pokemon';
    document.getElementById('gameover-title').textContent = `${player} fainted...`;
    document.getElementById('gameover-message').textContent =
      'You were defeated on the path to the goal.';
    showScreen('gameover');
  }

  // ── Win ───────────────────────────────────────────────────────
  function triggerWin() {
    const level = Engine.lookup('L', 'playerlevel(L)') || '?';
    const defeated = Battle.getWins();
    const pokemon = Engine.lookup('P', 'playerpokemon(P)') || 'Your pokemon';
    document.getElementById('win-message').textContent =
      `${pokemon} reached level ${level} and defeated ${defeated} wild Pokémon!`;
    showScreen('win');
  }

  // ── Restart — reload the page ─────────────────────────────────
  function restart() {
    window.location.reload();
  }

  const TYPE_COLORS = {
    normal: '#A8A878', fire: '#F08030', water: '#6890F0', grass: '#78C850',
    electric: '#F8D030', ice: '#98D8D8', fighting: '#C03028', poison: '#A040A0',
    ground: '#E0C068', flying: '#A890F0', psychic: '#F85888', bug: '#A8B820',
    rock: '#B8A038', ghost: '#705898', dragon: '#7038F8',
  };

  function buildStarterCard(species, opts) {
    const card = document.createElement('div');
    card.className = 'starter-card';

    const img = document.createElement('img');
    img.src = `https://img.pokemondb.net/sprites/black-white/normal/${species}.png`;
    img.alt = species;
    card.appendChild(img);

    const nameEl = document.createElement('div');
    nameEl.className = 'starter-name';
    nameEl.textContent = species.charAt(0).toUpperCase() + species.slice(1);
    card.appendChild(nameEl);

    const types = Engine.setofall('T', `type(${species},T)`);
    const typeRow = document.createElement('div');
    typeRow.className = 'type-row';
    types.forEach(t => {
      const badge = document.createElement('span');
      badge.className = 'type-badge';
      badge.textContent = t;
      badge.style.background = TYPE_COLORS[t] || '#666';
      typeRow.appendChild(badge);
    });
    card.appendChild(typeRow);

    const strongVs = new Set();
    const weakTo   = new Set();
    types.forEach(t => {
      Engine.setofall('D', `effective(${t},D)`).forEach(d => strongVs.add(d));
      Engine.setofall('A', `effective(A,${t})`).forEach(a => weakTo.add(a));
    });

    const eff = document.createElement('div');
    eff.className = 'starter-eff';
    eff.innerHTML =
      `<span class="eff-strong">Strong vs:</span> ${[...strongVs].join(', ') || '—'}<br>` +
      `<span class="eff-weak">Weak to:</span> ${[...weakTo].join(', ') || '—'}`;
    card.appendChild(eff);

    const btn = document.createElement('button');
    btn.textContent = 'Choose';
    btn.onclick = () => Game.selectStarter(species);
    card.appendChild(btn);

    opts.appendChild(card);
  }

  // None-bracket sizes per terrain (from map.lp, fixed regardless of difficulty)
  const NONE_CHANCE = { grass: 10, water: 15, cave: 5 };

  const DIFF_SUMMARY = {
    easy:   '5 heals · 2 Attack Boosts · ×3 XP per battle · fewer encounters · lighter quests',
    normal: '3 heals · 1 Attack Boost · ×2 XP per battle · standard encounters · standard quests',
    hard:   '2 heals · no Attack Boosts · ×1 XP per battle · more encounters · harder quests — wilds always at or above your level',
  };

  function updateDifficultyUI() {
    const s = DIFFICULTY_SETTINGS[difficulty];

    // Update terrain encounter percentages for current difficulty
    ['grass', 'water', 'cave'].forEach(t => {
      const pct = Math.round(s.encounterRates[t] * (1 - NONE_CHANCE[t] / 100));
      const el = document.getElementById(`${t}-label`);
      if (el) el.textContent = `${t.charAt(0).toUpperCase() + t.slice(1)} (~${pct}%)`;
    });

    // Update difficulty summary line
    const info = document.getElementById('difficulty-info');
    if (info) info.textContent = DIFF_SUMMARY[difficulty];
  }

  // ── Init: load LP files then show starter screen ─────────────
  function init() {
    // Wire up difficulty buttons before LP loads
    document.querySelectorAll('.diff-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        difficulty = btn.dataset.diff;
        document.querySelectorAll('.diff-btn').forEach(b => b.classList.remove('diff-active'));
        btn.classList.add('diff-active');
        updateDifficultyUI();
      });
    });

    Engine.load(() => {
      console.log('All LP files loaded. Ready.');
      MapScreen.generateTerrain();

      // Populate terrain type badges from LP spawn brackets
      ['grass', 'water', 'cave'].forEach(terrain => {
        const spawns = Engine.setofall('P', `spawnbracketlo(${terrain},P,Lo)`).filter(p => p !== 'none');
        const types = new Set();
        spawns.forEach(p => Engine.setofall('T', `type(${p},T)`).forEach(t => types.add(t)));
        const container = document.getElementById(`${terrain}-types`);
        if (container) {
          [...types].forEach(t => {
            const badge = document.createElement('span');
            badge.className = 'type-badge';
            badge.textContent = t;
            badge.style.background = TYPE_COLORS[t] || '#666';
            container.appendChild(badge);
          });
        }
      });

      updateDifficultyUI();

      const starters = Engine.setofall('S', 'starter(S)');
      const opts = document.getElementById('starter-options');
      starters.forEach(s => buildStarterCard(s, opts));

      const randomCard = document.createElement('div');
      randomCard.className = 'starter-card starter-card-random';
      randomCard.innerHTML = `
        <div class="starter-name">Random</div>
        <div class="starter-eff">Any of the 20 species —<br>discover your type in battle!</div>
        <button>Choose</button>
      `;
      randomCard.querySelector('button').onclick = () => {
        const all = Engine.setofall('P', 'pokemon(P)');
        const pick = all[Math.floor(Math.random() * all.length)];
        Game.selectStarter(pick);
      };
      opts.appendChild(randomCard);

      showScreen('starter');
    });
  }

  // Auto-start when DOM is ready
  document.addEventListener('DOMContentLoaded', init);

  return { showScreen, selectStarter, triggerGameOver, triggerWin, restart, getDifficulty: () => difficulty };

})();
