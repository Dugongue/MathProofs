import assert from 'node:assert/strict';

const length = 8;
const outputSize = length + 2;
const directions = [1, 2, 3, 4, 5, 6, 7];
const parity = n => (n ^ (n >>> 1) ^ (n >>> 2)) & 1;

function polynomialProduct(a, b) {
  let c = 0;
  for (let j = 0; a; j++, a >>>= 1) if (a & 1) c ^= b << j;
  return c;
}

const pack = (u, c) => ((u & 1) ? c : 0) ^ ((u & 2) ? c << outputSize : 0) ^
  ((u & 4) ? c << (2 * outputSize) : 0);

const targets = Array.from({length}, (_, j) =>
  (1 << j) ^ (1 << (outputSize + j + 1)) ^ (1 << (2 * outputSize + j + 2)));

function quotient(v) {
  for (let j = 0; j < length; j++) if (v & (1 << j)) v ^= targets[j];
  return v;
}

const images = directions.map(a => new Set(Array.from({length: 1 << length}, (_, b) => polynomialProduct(a, b))));
const groups = directions.map(u => {
  const active = directions.map((a, i) => parity(a & u) ? i : -1).filter(i => i !== -1);
  const allowed = Array.from({length: (1 << outputSize) - 1}, (_, i) => i + 1)
    .filter(c => active.every(i => images[i].has(c)));
  const choices = [];
  for (const [i, a] of allowed.entries()) {
    for (const b of allowed.slice(i + 1)) {
      if ((a ^ b) < b) continue; // Canonical basis of the two-dimensional subspace.
      choices.push([a, b, quotient(pack(u, a)), quotient(pack(u, b))]);
    }
  }
  return {u, active, choices};
}).sort((a, b) => a.choices.length - b.choices.length);

function insert(v, pivots) {
  while (v) {
    const i = 31 - Math.clz32(v);
    if (pivots[i]) v ^= pivots[i];
    else {
      pivots[i] = v;
      return i;
    }
  }
  return -1;
}

const seen = Array(directions.length + 1).fill(0);
const slicePivots = directions.map(() => new Int32Array(outputSize));
const quotientPivots = new Int32Array(3 * outputSize);
const selection = [];

function search(depth, quotientRank) {
  seen[depth]++;
  if (depth === groups.length) return true;
  const {u, active, choices} = groups[depth];
  for (const [a, b, qa, qb] of choices) {
    const i = insert(qa, quotientPivots);
    const j = insert(qb, quotientPivots);
    const nextRank = quotientRank + Number(i >= 0) + Number(j >= 0);
    if (nextRank <= 6) {
      const changes = [];
      let independent = true;
      for (const s of active) {
        const pa = insert(a, slicePivots[s]);
        const pb = insert(b, slicePivots[s]);
        changes.push([s, pa, pb]);
        if (pa < 0 || pb < 0) {
          independent = false;
          break;
        }
      }
      if (independent) {
        selection.push([u, a, b]);
        if (search(depth + 1, nextRank)) return true;
        selection.pop();
      }
      for (const [s, pa, pb] of changes) {
        if (pa >= 0) slicePivots[s][pa] = 0;
        if (pb >= 0) slicePivots[s][pb] = 0;
      }
    }
    if (i >= 0) quotientPivots[i] = 0;
    if (j >= 0) quotientPivots[j] = 0;
  }
  return false;
}

const groupSizes = groups.map(({u, choices}) => [u, choices.length]);
assert.deepEqual(groupSizes, [[1, 35], [4, 35], [7, 35], [2, 155], [3, 155], [5, 155], [6, 155]]);
console.log('group sizes', groupSizes);
const found = search(0, 0);
console.log('profile counts by depth', seen);
console.log(found ? JSON.stringify(selection) : 'no rank-fourteen decomposition');
assert.equal(found, false);
assert.deepEqual(seen, [1, 35, 1080, 29056, 17558, 11, 0, 0]);
