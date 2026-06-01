// game.js — top-level state machine: screen management, game init, win/lose
// Kenaj

const Game = (() => {

  // ── Show a screen, hide all others ────────────────────────────
  function showScreen(name) {
    document.querySelectorAll('.screen').forEach(s => s.classList.remove('active'));
    document.getElementById(`screen-${name}`).classList.add('active');
  }

  // ── Player picks a starter ────────────────────────────────────
  function selectStarter(species) {
    // 1. Fire startgame operation — initializes all player facts in LP
    Engine.operate(`startgame(${species})`);

    // 2. Initialize PP for each of the starter's moves
    const moves = Engine.setofall('M', `learns(${species},M)`);
    moves.forEach(move => Engine.operate(`initpp(${species},${move})`));

    // 3. Go to map screen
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

  // ── Init: load LP files then show starter screen ─────────────
  function init() {
    Engine.load(() => {
      console.log('All LP files loaded. Ready.');
      MapScreen.generateTerrain();

      const starters = Engine.setofall('S', 'starter(S)');
      const opts = document.getElementById('starter-options');
      starters.forEach(s => {
        const btn = document.createElement('button');
        btn.textContent = s.charAt(0).toUpperCase() + s.slice(1);
        btn.onclick = () => Game.selectStarter(s);
        opts.appendChild(btn);
      });

      const randomBtn = document.createElement('button');
      randomBtn.textContent = 'Random';
      randomBtn.onclick = () => {
        const all = Engine.setofall('P', 'pokemon(P)');
        const pick = all[Math.floor(Math.random() * all.length)];
        Game.selectStarter(pick);
      };
      opts.appendChild(randomBtn);

      showScreen('starter');
    });
  }

  // Auto-start when DOM is ready
  document.addEventListener('DOMContentLoaded', init);

  return { showScreen, selectStarter, triggerGameOver, triggerWin, restart };

})();
