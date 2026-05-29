// engine.js — EpilogJS integration layer
// Kenaj, Tafara
//
// How EpilogJS works (from the actual epilog.js source):
//   - definefacts(theoryArray, dataArray) — loads facts into a JS array
//   - definerules(theoryArray, dataArray) — loads rules into a JS array
//   - readdata(str) — parses LP text into a JS array of terms
//   - compfinds(aspect, query, facts, rules) — returns all matches
//   - compfindx(aspect, query, facts, rules) — returns first match or false
//   - compfindp(query, facts, rules) — returns true/false
//   - savefact(fact, theoryArray) — adds one fact  (NOTE: arg order reversed!)
//   - dropfact(fact, theoryArray) — removes one fact
//   - compupdate(facts, rules) — fires all transition rules
//
// IMPORTANT: savefact/dropfact take (fact, theory) — fact first, theory second.
// definefacts/definerules take (theory, data) — theory first, data second.

const Engine = (() => {

  // These are plain JS arrays — the actual storage EpilogJS uses
  const facts = [];   // mutable game state (base facts)
  const rules = [];   // view definitions + transition rules (static)

  const LP_FACTS = [
    'lp/pokemon.lp',
    'lp/typechart.lp',
    'lp/map.lp',
  ];

  const LP_RULES = [
    'lp/battle_rules.lp',
    'lp/map_rules.lp',
    'lp/transitions.lp',
  ];

  // ── Load all LP files, then call onReady() ──────────────────
  function load(onReady) {
    const allFiles = [...LP_FACTS, ...LP_RULES];
    let loaded = 0;
    const texts = {};

    allFiles.forEach(path => {
      fetch(path)
        .then(r => { if (!r.ok) throw new Error(`${path}: ${r.status}`); return r.text(); })
        .then(text => {
          texts[path] = text;
          if (++loaded === allFiles.length) initialize(texts, onReady);
        })
        .catch(err => console.error('Failed to load LP file:', err));
    });
  }

  function initialize(texts, onReady) {
    // Parse and load base facts
    const factText = LP_FACTS.map(p => texts[p]).join('\n');
    definefacts(facts, readdata(factText));

    // Parse and load rules (views + transitions)
    const ruleText = LP_RULES.map(p => texts[p]).join('\n');
    definerules(rules, readdata(ruleText));

    console.log('EpilogJS initialized. Facts:', facts.length, 'Rules:', rules.length);
    onReady();
  }

  // ── setofall: all bindings of aspect satisfying goal ────────
  // e.g. setofall('S', 'starter(S)') => ['bulbasaur', 'charmander', 'squirtle']
  function setofall(aspect, goalStr) {
    return compfinds(aspect, read(goalStr), facts, rules);
  }

  // ── setofall2: collect pairs as [v1, v2] arrays ─────────────
  // e.g. setofall2('M','S', 'aiscore(M,S)') => [['ember','40'], ...]
  // Uses a compound aspect term; epilog returns ['answer', val1, val2] arrays
  function setofall2(v1, v2, goalStr) {
    const aspect = read(`answer(${v1},${v2})`);
    const results = compfinds(aspect, read(goalStr), facts, rules);
    return results.map(r => [r[1], r[2]]);
  }

  // ── check: is this ground goal provable? ────────────────────
  function check(goalStr) {
    return compfindp(read(goalStr), facts, rules);
  }

  // ── lookup: get first binding of aspect ─────────────────────
  // e.g. lookup('P', 'playerpokemon(P)') => 'charmander'
  function lookup(aspect, goalStr) {
    const result = compfindx(aspect, read(goalStr), facts, rules);
    return result === false ? null : result;
  }

  // ── operate: fire a transition operation ────────────────────
  // Adds the action fact, runs compupdate (which fires matching
  // handler/transition rules), then removes the action fact.
  function operate(actionStr) {
    const action = read(actionStr);
    savefact(action, facts);      // savefact(fact, theory)
    compupdate(facts, rules);
    dropfact(action, facts);      // dropfact(fact, theory)
  }

  // ── addFact / removeFact for transient state ─────────────────
  function addFact(factStr) {
    savefact(read(factStr), facts);
  }

  function removeFact(factStr) {
    dropfact(read(factStr), facts);
  }

  // ── expose the raw arrays for debugging ─────────────────────
  function getFacts() { return facts; }
  function getRules() { return rules; }

  return { load, setofall, setofall2, check, lookup, operate, addFact, removeFact, getFacts, getRules };

})();