# CoreTileReplayQW.js

Save as CoreTileReplayQW.js.

~~~~javascript
'use strict';

const fs = require('node:fs');
const path = require('node:path');
const rules = JSON.parse(fs.readFileSync(path.join(__dirname, 'CoreTileRulesQW.json'), 'utf8'));
const axes = [1, 2, 4, 8, 16, 32, 64, 128];
const low = axes.slice(0, 4);
const outside = axes.slice(4, 7);
const D = 128, P = 4, Q = 11, T = 1;
const U = low.map(i => P ^ i), V = low.map(i => Q ^ i);
const edges = {0: [49, 113], 3: [113, 241], 5: [112, 113]};
const moves = Array.from({length: 256}, (_, j) => axes.filter(i => i & j));
const wt = j => moves[j].length;
const C = x => x + 1, H = x => x + 257;
const radius = (type, x) => edges[type].some(y => wt(x ^ y) <= 2);

// Each stored rule forbids a connected diagonal with all of its short paths
// absent in a proper four-face. Normalize by translating/compressing its axes.
const key = rule => rule.slice().sort((a, b) => a - b).join(',');
function ruleKey(rule) {
  const vertices = rule.map(lit => Math.abs(lit) - 1);
  const base = vertices[0];
  const free = moves[vertices.reduce((mask, x) => mask | (base ^ x), 0)];
  if (free.length !== 4) throw Error('incorrect rule dimension');
  return vertices.map(origin => key(rule.map((lit, i) => Math.sign(lit) *
    (1 + free.reduce((word, a, j) => word | ((vertices[i] ^ origin) & a ? 1 << j : 0), 0))))).sort()[0];
}
const valid = new Set();
for (const a of low) for (const b of low) if (a < b) {
  for (const e of low) for (const f of low) {
    if (e === f || [a, b].includes(e) || [a, b].includes(f)) continue;
    for (let x = 0; x < 16; ++x) {
      const y = x ^ a ^ b;
      if (x >= y) continue;
      for (const z of [x ^ a ^ e ^ f, x ^ b ^ e ^ f]) {
        valid.add(ruleKey([x, y, x ^ e, y ^ f, z].map(v => -C(v))
          .concat([x ^ a, x ^ b, y ^ e, x ^ f].map(C))));
      }
    }
  }
}
for (const group of Object.values(rules)) for (const rule of group) {
  if (rule.length !== 9 || !valid.has(ruleKey(rule))) throw Error('invalid four-face rule ' + rule);
}

const geodesicCache = new Map();
function geodesics(x, y) {
  const code = 256 * x + y;
  if (geodesicCache.has(code)) return geodesicCache.get(code);
  const paths = [];
  function visit(vertex, remaining, interior) {
    if (remaining === 0) { paths.push(interior); return; }
    for (const a of moves[remaining]) {
      const next = vertex ^ a;
      visit(next, remaining ^ a, remaining === a ? interior : interior.concat(C(next)));
    }
  }
  visit(x, x ^ y, []);
  geodesicCache.set(code, paths);
  return paths;
}

function model(type, e, f) {
  const clauses = rules[type].slice();
  const pin = (...literals) => literals.forEach(lit => clauses.push([lit]));
  for (let x = 0; x < 256; ++x) {
    clauses.push([-H(x), -C(x)]);
    for (const a of axes) {
      const y = x ^ a;
      clauses.push([-C(y), C(x), H(x)]);
      if (x < y) clauses.push([-H(x), -H(y)]);
    }
    if (radius(type, x)) pin(-C(x));
  }
  const core = new Set([P, Q, ...U, ...V]);
  for (let x = 0; x < 16; ++x) pin(core.has(x) ? C(x) : -C(x));
  for (const k of [...outside, D]) {
    if (k !== D) pin(C(P ^ k), C(Q ^ k));
    for (let i = 0; i < 4; ++i) for (let j = 0; j < 4; ++j) {
      if (i !== j) clauses.push([-C(U[i] ^ k), -C(V[j] ^ k)]);
    }
  }
  pin(C(P ^ D), C(Q ^ D), C(P ^ D ^ e), C(Q ^ D ^ f));
  for (const u of U) pin(-C(u ^ D), C(u ^ D ^ e));
  for (const v of V) pin(-C(v ^ D), C(v ^ D ^ f));
  for (let b = 0; b < 16; ++b) if (wt(b ^ P) === 2) {
    pin(-C(b ^ D ^ e), -C(b ^ D ^ f), -H(b ^ D ^ e ^ f));
  }
  pin(C(P ^ D ^ e ^ f), C(Q ^ D ^ e ^ f));
  if (type === 3) for (const g of outside) {
    if (g !== e) pin(C(P ^ D ^ e ^ g));
    if (g !== f) pin(C(Q ^ D ^ f ^ g));
  }
  const occurrences = Array.from({length: 1026}, () => []);
  for (let k = 0; k < clauses.length; ++k) {
    for (const lit of clauses[k]) occurrences[513 - lit].push(k);
  }
  return {
    clauses, occurrences,
    units: clauses.filter(c => c.length === 1).map(c => c[0]),
    sizes: Int8Array.from(clauses, c => c.length),
  };
}

function compatible(data, route) {
  const {clauses, occurrences, units, sizes} = data;
  const values = new Int8Array(513), left = sizes.slice();
  let pending = units.concat(route.map(C));
  let cursor = 0;
  const shorter = [], bridges = [];
  const M = route.length - 1;
  for (let i = 0; i <= M; ++i) {
    for (const p of U) if (wt(p ^ route[i]) <= Math.min(i, 4)) {
      shorter.push(...geodesics(p, route[i]));
    }
    for (const q of V) if (wt(q ^ route[i]) <= Math.min(M - i, 4)) {
      shorter.push(...geodesics(q, route[i]));
    }
    for (let j = i + 1; j <= M; ++j) {
      const distance = wt(route[i] ^ route[j]);
      if (distance < j - i && distance <= 3) shorter.push(...geodesics(route[i], route[j]));
    }
    if (i + 4 <= M && wt(route[i] ^ route[i + 4]) === 2) {
      const mask = route[i] ^ route[i + 4];
      bridges.push(axes.filter(k => !(k & mask)).map(k => [C(route[i] ^ k), C(route[i + 4] ^ k)]));
    }
  }
  function value(lit) { return Math.sign(lit) * values[Math.abs(lit)]; }

  for (;;) {
    while (cursor < pending.length) {
      const lit = pending[cursor++];
      const old = value(lit);
      if (old < 0) return false;
      if (old > 0) continue;
      values[Math.abs(lit)] = Math.sign(lit);
      for (const k of occurrences[513 + lit]) {
        if (--left[k] === 0) return false;
        if (left[k] === 1) {
          const unit = clauses[k].find(other => value(other) >= 0);
          if (value(unit) === 0) pending.push(unit);
        }
      }
    }
    for (const g of shorter) {
      if (g.some(lit => value(lit) < 0)) continue;
      const unknown = g.filter(lit => value(lit) === 0);
      if (unknown.length === 0) return false;
      if (unknown.length === 1) pending.push(-unknown[0]);
    }
    for (const bridge of bridges) {
      const options = bridge.filter(pair => pair.every(lit => value(lit) >= 0));
      if (options.length === 0) return false;
      if (options.length === 1) {
        for (const lit of options[0]) if (value(lit) === 0) pending.push(lit);
      }
    }
    if (pending.length === cursor) break;
  }

  // In each listed proper facet, the indicated connected pair would yield
  // a short diagonal and contradict the original minimum distance.
  function connected(x, y, omit) {
    const queue = [x], visited = new Set(queue);
    for (const u of queue) {
      if (u === y) return true;
      for (const k of axes) if (k !== omit) {
        const v = u ^ k;
        if (values[C(v)] > 0 && !visited.has(v)) { visited.add(v); queue.push(v); }
      }
    }
    return false;
  }
  for (const k of [...outside, D]) if (connected(P, Q, k)) return false;
  for (let i = 0; i < 4; ++i) {
    if (connected(P, V[i], low[i]) || connected(Q, U[i], low[i])) return false;
  }
  return true;
}

function enumerate(type) {
  const endChoices = type === 0 ? [[16, 32], [16, 64], [64, 16]] : [[16, 32]];
  const totals = {prefixes: 0, retained: 0, open: 0};
  for (const [e, f] of endChoices) {
    const shared = D | e | f;
    const high = x => x & 240;
    const distanceT = x => wt((x & 15) ^ T);
    const good = x => !!(x & D) && wt(high(x)) >= 3 && distanceT(x) >= 2 &&
      !radius(type, x) && !(type === 3 && high(x) === shared && wt((x & 15) ^ P) === 2);
    function neighbors(x) {
      return axes.map(k => x ^ k).filter(y => good(y) &&
        (high(x) !== 240 || high(y) !== 240 || (x & 15) === 14 || (y & 15) === 14));
    }
    function options(prefix) {
      const x = prefix.at(-1);
      if (prefix.length === 3) {
        return neighbors(x).concat(low.map(a => x ^ a).filter(y => distanceT(y) >= 2 && !radius(type, y)));
      }
      return neighbors(x).filter(y => good(x) || !!(high(y) ^ high(x)));
    }
    const first = [P, P ^ D, P ^ D ^ e], last = [Q, Q ^ D, Q ^ D ^ f];
    const visited = new Set([...first, ...last]);
    const data = model(type, e, f);
    function bound(fwd, back, used) {
      const difference = fwd.at(-1) ^ back.at(-1);
      return Math.max(12, fwd.length + back.length - 2 + wt(difference) +
        2 * wt(255 & ~(used | difference)));
    }
    function maxTime(distance) { return [3, 4, 7][distance] ?? Infinity; }
    function visit(used) {
      ++totals.prefixes;
      const lower = bound(first, last, used);
      const length = first.length + last.length - 1;
      if (lower > 52) return;
      if (wt(first.at(-1) ^ last.at(-1)) === 1) {
        if (length >= lower) {
          ++totals.retained;
          const route = first.concat(last.slice().reverse());
          if (compatible(data, route)) {
            ++totals.open;
            console.log('unresolved route', type, route.join(' '));
          }
        }
        return;
      }
      const fromLeft = first.length <= last.length;
      const forward = fromLeft ? first : last, backward = fromLeft ? last : first;
      const sideAxis = fromLeft ? e : f, otherAxis = fromLeft ? f : e;
      const sidePole = fromLeft ? P : Q, otherPole = fromLeft ? Q : P;
      const i = forward.length;
      const old = forward.at(-1);
      for (const x of options(forward)) {
        if (visited.has(x)) continue;
        const updated = used | (x ^ old);
        forward.push(x);
        const newLower = bound(forward, backward, updated);
        forward.pop();
        if (type === 3 && wt(high(x)) === 3) {
          if ((x & sideAxis) && i > maxTime(wt((x & 15) ^ sidePole))) continue;
          if ((x & otherAxis) && newLower - i > maxTime(wt((x & 15) ^ otherPole))) continue;
        }
        if (forward.some((v, j) => {
          const d = wt(x ^ v); return (d === 1 && i-j > 1) || (d === 2 && i-j > 4);
        })) continue;
        if (backward.some((v, j) => {
          const d = wt(x ^ v); return (d === 1 && newLower-i-j > 1) || (d === 2 && newLower-i-j > 4);
        })) continue;
        visited.add(x);
        forward.push(x);
        visit(updated);
        forward.pop();
        visited.delete(x);
      }
    }
    visit(D | e | f);
  }
  return totals;
}

const expected = {0: [40887, 6156, 0], 3: [2585, 372, 0], 5: [9103, 1268, 0]};
for (const type of [0, 3, 5]) {
  const result = enumerate(type);
  console.log('edge', type, JSON.stringify(result));
  if (Object.values(result).join() !== expected[type].join()) {
    throw Error('unexpected replay counts');
  }
}
~~~~
