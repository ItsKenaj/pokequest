// battle.js — battle initialization, turn loop, AI, status effects, animations
// Kenaj

const Battle = (() => {

  // ── Timing helpers ────────────────────────────────────────────
  const delay = ms => new Promise(resolve => setTimeout(resolve, ms));

  let busy = false;
  let wins = 0;
  let escapeAttempts = 0;

  // ── Damage helpers ────────────────────────────────────────
  // Apply random factor (Gen 1: multiply by rand(217-255)/255)
  // and critical hit (Gen 1: base speed / 512 crit chance, 2× damage on crit).
  // Returns { finalDmg, crit }.
  function applyVariance(baseDmg, attacker) {
    if (!baseDmg || baseDmg === '0') return { finalDmg: 0, crit: false };
    const base = parseFloat(baseDmg);
    const baseSpeed = parseInt(Engine.lookup('S', `basespeed(${attacker},S)`)) || 45;
    const crit = Math.random() < baseSpeed / 512;
    const roll  = 217 + Math.floor(Math.random() * 39); // 217–255
    const final = Math.floor(Math.floor(base * (crit ? 2 : 1)) * roll / 255);
    return { finalDmg: Math.max(1, final), crit };
  }

  function lungeSprite(pokemonName) {
    const wildName = Engine.lookup('W', 'wildpokemon(W)');
    const isWild = pokemonName === wildName;
    const el = document.getElementById(isWild ? 'wild-sprite' : 'player-sprite');
    if (!el) return;
    const cls = isWild ? 'lunge-left' : 'lunge-right';
    el.classList.remove(cls);
    void el.offsetWidth;
    el.classList.add(cls);
    el.addEventListener('animationend', () => el.classList.remove(cls), { once: true });
  }

  function shakeSprite(pokemonName) {
    const wildName = Engine.lookup('W', 'wildpokemon(W)');
    const el = document.getElementById(pokemonName === wildName ? 'wild-sprite' : 'player-sprite');
    if (!el) return;
    el.classList.remove('shake');
    void el.offsetWidth; // force reflow so animation restarts if hit twice fast
    el.classList.add('shake');
    el.addEventListener('animationend', () => el.classList.remove('shake'), { once: true });
  }

  // ── Start a new battle ────────────────────────────────────────
  function start(wildSpecies, wildLevel) {
    busy = false;
    escapeAttempts = 0;
    // Reset player attack stage between battles
    const playerName = Engine.lookup('P', 'playerpokemon(P)');
    if (playerName) Engine.operate(`clearattackstage(${playerName})`);
    // 1. Fire startbattle operation — initializes wild pokemon stats in LP
    Engine.operate(`startbattle(${wildSpecies},${wildLevel})`);

    // 2. Initialize PP for each of the wild pokemon's moves
    const wildMoves = Engine.setofall('M', `learns(${wildSpecies},M)`);
    wildMoves.forEach(move => Engine.operate(`initpp(${wildSpecies},${move})`));

    // 3. Set sprites from pokemondb
    const player = Engine.lookup('P', 'playerpokemon(P)');
    const spriteBase = 'https://img.pokemondb.net/sprites/black-white/normal';
    document.getElementById('wild-sprite').src   = `${spriteBase}/${wildSpecies}.png`;
    document.getElementById('player-sprite').src = `${spriteBase}/${player}.png`;

    // 4. Switch to battle screen, clear previous log, render initial state
    Game.showScreen('battle');
    document.getElementById('battle-log').innerHTML = '';
    renderBattleState();
    log(`A wild ${wildSpecies} (Lv.${wildLevel}) appeared!`);
  }

  // ── Execute the player's action for their turn ───────────────
  async function executePlayerTurn(move) {
    const player = Engine.lookup('P', 'playerpokemon(P)');
    const wild   = Engine.lookup('W', 'wildpokemon(W)');
    if (!wild) return false;

    const isStatus = Engine.check(`isstatus(${move})`);
    if (isStatus) {
      applyStatusMove(player, move, wild);
    } else {
      const accuracy = parseInt(Engine.lookup('A', `moveaccuracy(${move},A)`)) || 100;
      if (Math.random() * 100 >= accuracy) {
        log(`${player} used ${move}... but it missed!`);
      } else {
        lungeSprite(player);
        const baseDmg = Engine.lookup('D', `damage(${player},${move},${wild},D)`);
        const { finalDmg, crit } = applyVariance(baseDmg, player);
        Engine.operate(`attack(${player},${move})`);
        Engine.operate(`dealdamage(${wild},${finalDmg})`);
        const eff = Engine.lookup('L', `effectivenesslabel(${getMultiplier(player, move, wild)},L)`);
        const effLabel = (eff && eff !== 'normal') ? ` — ${eff}!` : '';
        const critLabel = crit ? ' — critical hit!' : '';
        log(`${player} used ${move}! (${finalDmg} dmg${effLabel}${critLabel})`);
        shakeSprite(wild);

        const burnChance = parseInt(Engine.lookup('C', 'moveeffectchance(flamethrower,C)')) / 100;
        const parMoveChance = parseInt(Engine.lookup('C', 'moveeffectchance(thunder,C)')) / 100;
        if (move === 'flamethrower' && !Engine.check(`burned(${wild})`) && Math.random() < burnChance) {
          Engine.operate(`applyburn(${wild})`);
          log(`${wild} was burned!`);
        }
        if (move === 'thunder' && !Engine.check(`paralyzed(${wild})`) && Math.random() < parMoveChance) {
          Engine.operate(`applyparalysis(${wild})`);
          log(`${wild} was paralyzed!`);
        }
      }
    }
    renderBattleState();
    await delay(600);

    if (Engine.check(`burned(${player})`)) {
      const burnDmg = Engine.lookup('D', `burndamage(${player},D)`);
      Engine.operate(`burntick(${player})`);
      log(`${player} is hurt by its burn! (-${burnDmg} HP)`);
      shakeSprite(player);
      renderBattleState();
      await delay(500);
    }
    return Engine.check('battlewon');
  }

  // ── Player uses a move ────────────────────────────────────────
  async function playerAttack(move) {
    if (busy) return;
    busy = true;
    setActionsEnabled(false);

    const playerFirst = Engine.check('playergoesfirst');

    // Wild goes first if faster
    if (!playerFirst) {
      log('The wild pokemon moves first!');
      await aiTurn();
      if (Engine.check('battlelost')) return;
    }

    const won = await executePlayerTurn(move);
    if (won) { handleWin(); return; }

    // Wild's turn (if player was faster)
    if (playerFirst) {
      await aiTurn();
    }

    busy = false;
    setActionsEnabled(true);
  }

  // ── Use a heal ────────────────────────────────────────────────
  async function useHeal() {
    if (busy) return;
    if (!Engine.check('canheal')) {
      log("Can't use a heal right now.");
      return;
    }
    busy = true;
    setActionsEnabled(false);
    const player = Engine.lookup('P', 'playerpokemon(P)');
    Engine.operate('useheal');
    const healedHp  = Engine.lookup('H', `currenthp(${player},H)`);
    const healedMax = Engine.lookup('M', `maxhp(${player},M)`);
    log(`${player} was healed to full HP! (${healedHp}/${healedMax})`);
    renderBattleState();
    await delay(400);
    busy = false;
    setActionsEnabled(true);
  }

  // ── AI selects and uses its best move ─────────────────────────
  async function aiTurn() {
    const wild = Engine.lookup('W', 'wildpokemon(W)');
    if (!wild) return; // battle already ended (should not happen with busy flag)

    const wakeChance    = parseInt(Engine.lookup('C', 'wakeupchance(C)'))    / 100;
    const parChance     = parseInt(Engine.lookup('C', 'paralysischance(C)')) / 100;

    // Check if wild is asleep
    if (Engine.check(`asleep(${wild})`)) {
      if (Math.random() < wakeChance) {
        Engine.operate(`wakeup(${wild})`);
        log(`${wild} woke up!`);
        renderBattleState();
      } else {
        log(`${wild} is fast asleep.`);
        renderBattleState();
        return;
      }
    }

    // Check paralysis
    if (Engine.check(`paralyzed(${wild})`) && Math.random() < parChance) {
      log(`${wild} is fully paralyzed and can't move!`);
      renderBattleState();
      return;
    }

    // get all [move, score] pairs from LP, pick the highest scoring move
    const scores = Engine.setofall2('M', 'S', 'aiscore(M,S)');
    if (scores.length === 0) {
      log(`${wild} has no moves — it struggles!`);
    } else {
      // argmax: reduce to the [move, score] pair with the biggest score
      const [bestMove] = scores.reduce(
        ([bm, bs], [m, s]) => parseInt(s) > parseInt(bs) ? [m, s] : [bm, bs]
      );
      const player = Engine.lookup('P', 'playerpokemon(P)');
      if (Engine.check(`isstatus(${bestMove})`)) {
        applyStatusMove(wild, bestMove, player);
      } else {
        const accuracy = parseInt(Engine.lookup('A', `moveaccuracy(${bestMove},A)`)) || 100;
        if (Math.random() * 100 >= accuracy) {
          log(`${wild} used ${bestMove}... but it missed!`);
        } else {
          lungeSprite(wild);
          const baseDmg = Engine.lookup('D', `damage(${wild},${bestMove},${player},D)`);
          const { finalDmg, crit } = applyVariance(baseDmg, wild);
          Engine.operate(`attack(${wild},${bestMove})`);
          Engine.operate(`dealdamage(${player},${finalDmg})`);
          const eff = Engine.lookup('L', `effectivenesslabel(${getMultiplier(wild, bestMove, player)},L)`);
          const effLabel = (eff && eff !== 'normal') ? ` — ${eff}!` : '';
          const critLabel = crit ? ' — critical hit!' : '';
          log(`${wild} used ${bestMove}! (${finalDmg} dmg${effLabel}${critLabel})`);
          shakeSprite(player);

          const burnC = parseInt(Engine.lookup('C', 'moveeffectchance(flamethrower,C)')) / 100;
          const parC  = parseInt(Engine.lookup('C', 'moveeffectchance(thunder,C)'))      / 100;
          if (bestMove === 'flamethrower' && !Engine.check(`burned(${player})`) && Math.random() < burnC) {
            Engine.operate(`applyburn(${player})`);
            log(`${player} was burned!`);
          }
          if (bestMove === 'thunder' && !Engine.check(`paralyzed(${player})`) && Math.random() < parC) {
            Engine.operate(`applyparalysis(${player})`);
            log(`${player} was paralyzed!`);
          }
        }
      }
    }
    renderBattleState();
    await delay(600);

    // Apply burn tick to wild if burned
    if (Engine.check(`burned(${wild})`)) {
      const burnDmg = Engine.lookup('D', `burndamage(${wild},D)`);
      Engine.operate(`burntick(${wild})`);
      log(`${wild} is hurt by its burn! (-${burnDmg} HP)`);
      shakeSprite(wild);
      renderBattleState();
      await delay(500);
    }

    // Check if player fainted
    if (Engine.check('battlelost')) {
      handleLoss();
      return;
    }

    renderBattleState();
  }

  // ── Apply a status-category move ──────────────────────────────
  function applyStatusMove(attacker, move, target) {
    // accuracy check — hypnosis is 60%, growl/leer are 100%
    const accuracy = parseInt(Engine.lookup('A', `moveaccuracy(${move},A)`)) || 100;
    if (Math.random() * 100 >= accuracy) {
      log(`${attacker} used ${move}... but it missed!`);
      return;
    }

    const effect = Engine.lookup('E', `movestatuseffect(${move},E)`);
    switch (effect) {
      case 'lowerattack':
        Engine.operate(`usegrowl(${attacker},${target})`);
        log(`${target}'s attack fell!`);
        break;
      case 'lowerdefense':
        Engine.operate(`useleer(${attacker},${target})`);
        log(`${target}'s defense fell!`);
        break;
      case 'sleep':
        if (!Engine.check(`asleep(${target})`)) {
          Engine.operate(`applysleep(${attacker},${target})`); // decrement PP + set target asleep
          log(`${target} fell asleep!`);
        } else {
          log(`${target} is already asleep.`);
        }
        break;
      default:
        log(`${attacker} used ${move}.`);
    }
  }

  // ── Skip turn when player has no legal moves (asleep / PP gone) ─
  async function skipTurn() {
    if (busy) return;
    busy = true;
    setActionsEnabled(false);

    const player = Engine.lookup('P', 'playerpokemon(P)');
    const wakeChance = parseInt(Engine.lookup('C', 'wakeupchance(C)')) / 100;
    if (Engine.check(`asleep(${player})`)) {
      if (Math.random() < wakeChance) {
        Engine.operate(`wakeup(${player})`);
        log(`${player} woke up!`);
      } else {
        log(`${player} is fast asleep.`);
      }
      renderBattleState();
      await delay(600);
    }

    await aiTurn();
    busy = false;
    setActionsEnabled(true);
  }

  // ── Win: player beat the wild pokemon ─────────────────────────
  function handleWin() {
    wins++;
    const wild = Engine.lookup('W', 'wildpokemon(W)');
    const wildLevel = parseInt(Engine.lookup('L', 'wildlevel(L)'));
    const terrain = Engine.lookup('T', 'playerterrain(T)');
    log(`${wild} fainted!`);
    renderBattleState();

    // Clean up wild pokemon facts from LP
    const wildMoves = Engine.setofall('M', `learns(${wild},M)`);
    wildMoves.forEach(m => Engine.operate(`clearwildpp(${wild},${m})`));
    if (Engine.check(`burned(${wild})`))    Engine.operate(`clearwildstatus(${wild})`);
    if (Engine.check(`paralyzed(${wild})`)) Engine.operate(`clearwildparalysis(${wild})`);
    if (Engine.check(`asleep(${wild})`))    Engine.operate(`clearwildsleep(${wild})`);

    // Query XP gain before endbattle removes wildlevel fact
    const xpGain = parseInt(Engine.lookup('G', 'battlexpgain(G)'));

    // Update quest counters before endbattle removes wild facts
    Engine.operate('incrementtotalwins');
    if (terrain) Engine.operate(`incrementterrainkill(${terrain})`);

    Engine.operate('endbattle');
    Engine.operate(`gainxp(${xpGain})`);

    // Level up if threshold reached — loop in case of multiple level-ups
    let leveled = false;
    while (Engine.check('shouldlevelup')) {
      Engine.operate('levelup');
      leveled = true;
    }

    if (leveled) {
      const newLevel = Engine.lookup('L', 'playerlevel(L)');
      const player   = Engine.lookup('P', 'playerpokemon(P)');
      const newHp    = Engine.lookup('H', `currenthp(${player},H)`);
      const newMax   = Engine.lookup('M', `maxhp(${player},M)`);
      log(`+${xpGain} XP — Level up! Now Lv.${newLevel}, HP restored (${newHp}/${newMax})!`);
    } else {
      const xp     = Engine.lookup('X', 'playerxp(X)');
      const needed = Engine.lookup('N', 'xptonextlevel(N)');
      log(`+${xpGain} XP  (${xp}/${needed} to next level)`);
    }

    setTimeout(() => {
      Game.showScreen('map');
      MapScreen.render();
      MapScreen.updateHeader();
    }, 1800);
  }

  // ── Use Attack Boost boost ────────────────────────────────────────
  async function useBoost() {
    if (busy) return;
    if (!Engine.check('hasboostavail')) return;
    busy = true;
    setActionsEnabled(false);
    const player = Engine.lookup('P', 'playerpokemon(P)');
    Engine.operate(`boostattack(${player})`);
    const stage = Engine.lookup('S', `attackstage(${player},S)`);
    const mult = parseInt(Engine.lookup('M', `stagemult(${stage},M)`)) / 10;
    log(`${player} used Attack Boost! (Attack ×${mult})`);
    renderBattleState();
    await delay(400);
    busy = false;
    setActionsEnabled(true);
  }

  // ── Flee attempt ──────────────────────────────────────────────
  function fleeChance() {
    const player = Engine.lookup('P', 'playerpokemon(P)');
    const wild   = Engine.lookup('W', 'wildpokemon(W)');
    const ps = parseInt(Engine.lookup('S', `currentspeed(${player},S)`)) || 1;
    const ws = parseInt(Engine.lookup('S', `currentspeed(${wild},S)`))   || 1;
    const F = Math.floor((ps * 150) / ws) + 30 * escapeAttempts;
    return Math.min(1, F / 256);
  }

  async function flee() {
    if (busy) return;
    busy = true;
    setActionsEnabled(false);

    if (Math.random() < fleeChance()) {
      const wild = Engine.lookup('W', 'wildpokemon(W)');
      const wildMoves = Engine.setofall('M', `learns(${wild},M)`);
      wildMoves.forEach(m => Engine.operate(`clearwildpp(${wild},${m})`));
      if (Engine.check(`burned(${wild})`))    Engine.operate(`clearwildstatus(${wild})`);
      if (Engine.check(`paralyzed(${wild})`)) Engine.operate(`clearwildparalysis(${wild})`);
      if (Engine.check(`asleep(${wild})`))    Engine.operate(`clearwildsleep(${wild})`);
      Engine.operate('endbattle');
      log('Got away safely!');
      setTimeout(() => {
        Game.showScreen('map');
        MapScreen.render();
        MapScreen.updateHeader();
      }, 800);
    } else {
      escapeAttempts++;
      log("Couldn't flee! The wild pokémon attacks!");
      await aiTurn();
      if (!Engine.check('battlelost')) {
        busy = false;
        setActionsEnabled(true);
      }
    }
  }

  // ── Loss: player pokemon fainted ──────────────────────────────
  function handleLoss() {
    log('Your pokemon fainted...');
    renderBattleState();
    setTimeout(() => Game.triggerGameOver(), 1500);
  }

  // ── Render current battle state to the DOM ────────────────────
  function renderBattleState() {
    // player side
    const player = Engine.lookup('P', 'playerpokemon(P)');
    const hp     = Engine.lookup('H', `currenthp(${player},H)`);
    const maxhp  = Engine.lookup('M', `maxhp(${player},M)`);
    const level  = Engine.lookup('L', 'playerlevel(L)');
    document.getElementById('player-name').textContent = `${player} Lv.${level}`;
    document.getElementById('player-hp-text').textContent = `${hp}/${maxhp}`;
    const pct = Math.max(0, Math.min(100, parseInt(hp) / parseInt(maxhp) * 100));
    const playerFill = document.getElementById('player-hp-fill');
    playerFill.style.width = pct + '%';
    playerFill.style.background = pct > 50 ? '#3adb3a' : pct > 25 ? '#e2c93b' : '#e24444';
    const status = Engine.check(`burned(${player})`)    ? 'BRN' :
                   Engine.check(`paralyzed(${player})`) ? 'PAR' :
                   Engine.check(`asleep(${player})`)    ? 'SLP' : '';
    document.getElementById('player-status').textContent = status;
    
    // ── WILD SIDE (same pattern) ──
    const wild = Engine.lookup('W', 'wildpokemon(W)');
    const wildHp = Engine.lookup('H', `currenthp(${wild},H)`);
    const wildMaxhp = Engine.lookup('M', `maxhp(${wild},M)`);
    const wildLevel = Engine.lookup('L', 'wildlevel(L)');
    document.getElementById('wild-name').textContent = `${wild} Lv.${wildLevel}`;
    document.getElementById('wild-hp-text').textContent = `${wildHp}/${wildMaxhp}`;
    const pctWild = Math.max(0, Math.min(100, parseInt(wildHp) / parseInt(wildMaxhp) * 100));
    const wildFill = document.getElementById('wild-hp-fill');
    wildFill.style.width = pctWild + '%';
    wildFill.style.background = pctWild > 50 ? '#3adb3a' : pctWild > 25 ? '#e2c93b' : '#e24444';
    const wildStatus = Engine.check(`burned(${wild})`)   ? 'BRN' : 
    Engine.check(`paralyzed(${wild})`)? 'PAR' : Engine.check(`asleep(${wild})`)? 'SLP' : '';
    document.getElementById('wild-status').textContent = wildStatus;

    // ── MOVE BUTTONS ──
    // clear the old buttons, then build one button per legal move
    const moveButtons = document.getElementById('move-buttons');
    moveButtons.innerHTML = '';
    const moves = Engine.setofall('M', 'playerlegalmoves(M)');
    moves.forEach(move => {
      const pp  = Engine.lookup('PP', `currentpp(${player},${move},PP)`);
      const btn = document.createElement('button');
      btn.textContent = `${move} (${pp})`;
      btn.disabled = busy || parseInt(pp) === 0;
      btn.onclick = () => Battle.playerAttack(move);
      moveButtons.appendChild(btn);
    });
    // if no legal moves (asleep or PP exhausted), show a skip-turn button
    if (moves.length === 0) {
      const btn = document.createElement('button');
      const asleep = Engine.check(`asleep(${player})`);
      btn.textContent = asleep ? `${player} is asleep...` : 'No moves — skip turn';
      btn.disabled = busy;
      btn.onclick = () => Battle.skipTurn();
      moveButtons.appendChild(btn);
    }
    // ── HEAL BUTTON ──
    const heals = Engine.lookup('N', 'playerheals(N)');
    const healBtn = document.getElementById('btn-heal');
    healBtn.disabled = busy || !Engine.check('canheal');
    healBtn.textContent = `Heal (${heals} left)`;

    // ── BOOST BUTTON ──
    const boostBtn = document.getElementById('btn-boost');
    if (boostBtn) {
      const boosts   = Engine.lookup('N', 'playerboosts(N)') ?? '0';
      const stage    = parseInt(Engine.lookup('S', `attackstage(${player},S)`)) || 0;
      const available = Engine.check('hasboostavail');
      boostBtn.disabled = busy || !available;
      const stageMult = parseInt(Engine.lookup('M', `stagemult(${stage},M)`)) / 10;
      boostBtn.textContent = `Attack Boost (${boosts} left) Atk ×${stageMult}`;
    }

    // ── FLEE BUTTON ──
    const fleeBtn = document.getElementById('btn-flee');
    const chance = fleeChance();
    const risky  = chance < 0.5;
    fleeBtn.disabled = busy;
    fleeBtn.textContent = `Flee (${Math.round(chance * 100)}%)`;
    fleeBtn.classList.toggle('flee-risky', risky);
  }

  // ── Helpers ───────────────────────────────────────────────────
  function log(msg) {
    const logEl = document.getElementById('battle-log');
    const line = document.createElement('p');
    line.textContent = msg;
    logEl.appendChild(line);
    logEl.scrollTop = logEl.scrollHeight;
  }

  // disable/enable all battle action buttons during an animation sequence
  function setActionsEnabled(enabled) {
    document.querySelectorAll('#battle-actions button, #move-buttons button')
      .forEach(btn => btn.disabled = !enabled);
  }

  function getMultiplier(attacker, move, defender) {
    const moveType = Engine.lookup('T', `movetype(${move},T)`);
    const mult = Engine.lookup('M', `pokemontypemult(${moveType},${defender},M)`);
    return parseInt(mult) || 10;
  }

  return { start, playerAttack, useHeal, useBoost, skipTurn, flee, renderBattleState, getWins: () => wins };

})();
