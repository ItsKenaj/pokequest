// map.js — grid rendering, player movement, encounter rolling, spawn resolution
// Kenaj; random grid size by Tafara

const MapScreen = (() => {

  const gridSize = randInt(4, 8);

  // ── Render the grid from LP facts ─────────────────────────────
  // Called once at game start and after each player move.
  function render() {
    const container = document.getElementById('grid-container');
    container.innerHTML = '';   // wipe the old grid before redrawing
    container.style.gridTemplateColumns = `repeat(${gridSize}, 80px)`;
    container.style.gridTemplateRows = `repeat(${gridSize}, 80px)`;

    // Build the grid. For each cell, create a <div> and add
    // the right CSS classes so it looks correct.
    //   Get all [col, row] pairs from LP:
    //   const cells = Engine.setofall2('C', 'R', 'cell(C,R)');
    //   cells is now an array like [['0','0'], ['1','0'], ...]
    //
    const cells = Engine.setofall2('C','R','cell(C,R)');
    cells.forEach(([c, r]) => {
      const terrain = Engine.lookup('T', `terrain(${c},${r},T)`);
      const visited = Engine.check(`visited(${c},${r})`);
      const isPlayer = Engine.check(`playerpos(${c},${r})`);
      const isGoal = Engine.check(`goalcell(${c},${r})`);
      const isLegal = Engine.check(`legalplayermove(${c},${r})`);
      // create the div and add classes:
      const div = document.createElement('div')
      div.classList.add('cell');
      div.classList.add(`terrain-${terrain}`);
      if (visited) div.classList.add('visited');
      if (isPlayer) {
        div.classList.add('player');
        const pokemon = Engine.lookup('P', 'playerpokemon(P)');
        const img = document.createElement('img');
        img.src = `https://img.pokemondb.net/sprites/black-white/normal/${pokemon}.png`;
        img.style.cssText = 'width:128px;height:128px;object-fit:contain;image-rendering:pixelated;';
        div.appendChild(img);
      }
      if (isGoal) { div.classList.add('goal'); div.textContent = 'GOAL'; }
      if (isLegal) {
        div.classList.add('legal-move');
        div.onclick = () => MapScreen.movePlayer(c, r)
      }
      // position it in the CSS grid (col/row are 0-based, grid is 1-based):
      div.style.gridColumn = parseInt(c) + 1;
      div.style.gridRow = parseInt(r) + 1;
      container.appendChild(div);
    });
    console.log('MapScreen.render: grid rendered');
  }

  // ── Move player to (col, row) ──────────────────────────────────
  function movePlayer(col, row) {
    // 1. Gate incrementvisits before the move changes visited facts
    Engine.operate(`playermove(${col},${row})`);
    Engine.operate('incrementvisits');
    const tileBonus = parseInt(Engine.lookup('B', 'currenttileexpbonus(B)')) || 0;
    if (tileBonus > 0) {
      Engine.operate('claimtilexp');
      Engine.operate(`gainxp(${tileBonus})`);
      while (Engine.check('shouldlevelup')) Engine.operate('levelup');
    }

    // 2. Check if player is at the goal — only win if quest is complete
    if (Engine.check('atgoal')) {
      if (Engine.check('questcomplete')) {
        Game.triggerWin();
      } else {
        const progress = Engine.lookup('K', 'questprogress(K)') ?? '0';
        const needed   = Engine.lookup('N', 'questcount(N)') ?? '?';
        showQuestReminder(`Quest incomplete! (${progress}/${needed}) — keep going.`);
        render();
        updateHeader();
      }
      return;
    }

    // 3. Roll for encounter
    const roll = rollEncounterDie();
    Engine.operate(`setencounterroll(${roll})`);
    const encounter = Engine.check('wildencounteroccurs');
    Engine.operate('clearencounterroll');

    if (encounter) {
      // 4. Resolve which pokemon spawns
      const spawnRoll = rollSpawnDie();
      Engine.operate(`setspawnroll(${spawnRoll})`);
      const wildSpecies = Engine.lookup('P', 'spawnresult(P)');
      Engine.operate('clearspawnroll');

      // 5. Wild level: 4 below player ± 2, so early fights are winnable
      //    (at player level 10: wild is 6-8; scales up as player levels)
      const playerLevel = parseInt(Engine.lookup('L', 'playerlevel(L)'));
      const offLo = parseInt(Engine.lookup('L', 'wildleveloffsetlo(L)'));
      const offHi = parseInt(Engine.lookup('H', 'wildleveloffsethi(H)'));
      const wildLevel = Math.max(3, playerLevel + randInt(offLo, offHi));

      // 6. Hand off to Battle — skip if spawn rolled a no-encounter bracket
      if (!wildSpecies || wildSpecies === 'none') {
        render();
        updateHeader();
        return;
      }
      Battle.start(wildSpecies, wildLevel);
    } else {
      // No encounter — just re-render the map
      render();
      updateHeader();
    }
  }

  // ── Update the map header (pokemon name, HP, level, heals) ────
  function updateHeader() {
    // read facts from LP and write them into the header DOM elements.
    const pokemon = Engine.lookup('P', 'playerpokemon(P)');
    const hp = Engine.lookup('H', `currenthp(${pokemon},H)`);
    const maxhp = Engine.lookup('M', `maxhp(${pokemon},M)`);
    const level = Engine.lookup('L', 'playerlevel(L)');
    const heals = Engine.lookup('N', 'playerheals(N)');
    const dist   = Engine.lookup('D', 'distancetogoal(D)');
    const xp     = Engine.lookup('X', 'playerxp(X)');
    const needed = Engine.lookup('N', 'xptonextlevel(N)');
    document.getElementById('map-pokemon-name').textContent = pokemon;
    document.getElementById('map-hp').textContent = `${hp}/${maxhp}`;
    document.getElementById('map-level').textContent = `Lv.${level}`;
    document.getElementById('map-xp').textContent = `XP ${xp ?? 0}/${needed ?? '?'}`;
    document.getElementById('heals-count').textContent = heals;
    document.getElementById('map-distance').textContent = `${dist} steps to goal`;
    const healBtn = document.getElementById('btn-map-heal');
    if (healBtn) {
      healBtn.textContent = `Use Heal (${heals} left)`;
      healBtn.disabled = !Engine.check('canheal');
    }
    const questEl = document.getElementById('map-quest-progress');
    if (questEl) {
      const qProgress = Engine.lookup('K', 'questprogress(K)') ?? '0';
      const qCount    = Engine.lookup('N', 'questcount(N)') ?? '?';
      const qDone     = Engine.check('questcomplete');
      questEl.textContent = qDone ? 'Quest complete! Reach the GOAL.' : `Quest: ${qProgress}/${qCount}`;
      questEl.style.color = qDone ? '#3adb3a' : '';
    }
  }

  // ── Generate random terrain and inject into LP ────────────────
  // Called once after LP loads. Start (0,0) and the goal corner are
  // always grass; all other cells are weighted random.
  function generateTerrain() {
    // weighted pool: ~50% grass, ~25% water, ~25% cave
    const pool = ['grass','grass','grass','water','water','cave','cave'];
    const goalCoord = gridSize - 1;

    Engine.addFact('startcell(0,0)');
    Engine.addFact(`goalcell(${goalCoord},${goalCoord})`);

    for (let r = 0; r < gridSize; r++) {
      for (let c = 0; c < gridSize; c++) {
        Engine.addFact(`cell(${c},${r})`);
        const isStart = c === 0 && r === 0;
        const isGoal  = c === goalCoord && r === goalCoord;
        const terrain = (isStart || isGoal)
          ? 'grass'
          : pool[Math.floor(Math.random() * pool.length)];
        Engine.addFact(`terrain(${c},${r},${terrain})`);
        Engine.addFact(`tileexpbonus(${c},${r},2)`);
      }
    }
  }

  // ── Flash a one-liner quest reminder in the header ───────────
  function showQuestReminder(msg) {
    const el = document.getElementById('map-quest-progress');
    if (!el) return;
    const prev = el.textContent;
    el.textContent = msg;
    el.style.color = '#e24444';
    setTimeout(() => { el.textContent = prev; el.style.color = ''; }, 2500);
  }

  // ── Use a heal from the map screen ───────────────────────────
  function healPlayer() {
    if (!Engine.check('canheal')) return;
    Engine.operate('useheal');
    updateHeader();
  }

  // ── Helpers ───────────────────────────────────────────────────
  function rollEncounterDie() { return Math.floor(Math.random() * 100) + 1; }
  function rollSpawnDie()     { return Math.floor(Math.random() * 100) + 1; }
  function randInt(min, max)  { return Math.floor(Math.random() * (max - min + 1)) + min; }

  return { render, movePlayer, updateHeader, healPlayer, generateTerrain, getGridSize: () => gridSize };

})();
