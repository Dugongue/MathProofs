import assert from 'node:assert/strict';

const q = 5;
const length = 8;
const outputSize = 10;
const gates = 11;
const inverse = [0, 1, 3, 2, 4];

function projectivePoints(dimension) {
  const points = [];
  for (let code = 1; code < q ** dimension; code++) {
    const point = Array.from({length: dimension}, (_, i) => Math.floor(code / q ** i) % q);
    if (point.find(Boolean) === 1) points.push(point);
  }
  return points;
}

const points = projectivePoints(3);
const linear = projectivePoints(2);
const incident = points.map(u => points.flatMap((a, i) =>
  a.reduce((sum, x, j) => sum + x * u[j], 0) % q === 0 ? [i] : []));

function multiply(a, b) {
  const product = Array(a.length + b.length - 1).fill(0);
  a.forEach((x, i) => b.forEach((y, j) => { product[i + j] = (product[i + j] + x * y) % q; }));
  return product;
}

const factors = linear.flatMap(factor => [factor, factor]);
const split = new Map();
for (const [i, f] of linear.entries()) {
  for (let j = i; j < linear.length; j++) {
    const polynomial = multiply(f, linear[j]);
    const scale = inverse[polynomial.find(Boolean)];
    split.set(polynomial.map(x => x * scale % q).join(','), (1 << (2 * i)) | (1 << (2 * j + Number(i === j))));
  }
}
const factorMasks = points.map(point => {
  const key = point.join(',');
  if (split.has(key)) return split.get(key);
  const mask = 1 << factors.length;
  factors.push(point);
  return mask;
});
const degree = mask => factors.reduce((d, f, i) => d + ((mask >> i) & 1) * (f.length - 1), 0);
const productForMask = mask => factors.reduce((f, g, i) => (mask >> i) & 1 ? multiply(f, g) : f, [1]);

function quotientTensor(u, polynomial) {
  const vector = Array.from({length: 3 * outputSize}, (_, i) =>
    u[Math.floor(i / outputSize)] * (polynomial[i % outputSize] ?? 0) % q);
  for (let j = 0; j < length; j++) {
    const coefficient = vector[j];
    vector[j] = 0;
    for (const shift of [outputSize + 1, 2 * outputSize + 2]) {
      vector[shift + j] = (vector[shift + j] + q - coefficient) % q;
    }
  }
  return vector;
}

// The returned slot is the only change to the basis.
function insert(v, basis) {
  for (let i = length; i < v.length; i++) {
    if (!v[i]) continue;
    if (!basis[i]) {
      const scale = inverse[v[i]];
      basis[i] = v.map(x => x * scale % q);
      return i;
    }
    const coefficient = v[i];
    for (let j = i; j < v.length; j++) v[j] = (v[j] + q * q - coefficient * basis[i][j]) % q;
  }
  return -1;
}

let profiles = 0;
let compatibleDegrees = 0;
const visited = Array(gates + 1).fill(0);
const counts = Array(points.length).fill(0);
const selected = [];
const basis = [];

function check() {
  profiles++;
  const saturated = counts.flatMap((count, i) => count === gates - length ? [i] : []);
  const masks = selected.map(u => saturated.reduce((mask, a) =>
    incident[u].includes(a) ? mask : mask | factorMasks[a], 0));
  if (masks.some(mask => degree(mask) >= outputSize)) return;
  compatibleDegrees++;
  const groups = masks.map((mask, i) => {
    const divisor = productForMask(mask);
    return projectivePoints(outputSize - (divisor.length - 1)).map(f =>
      quotientTensor(points[selected[i]], multiply(divisor, f)));
  }).sort((a, b) => a.length - b.length);

  function descend(depth, used) {
    visited[depth]++;
    assert.ok(depth < groups.length, 'A complete choice survived the quotient-dimension bound.');
    for (const vector of groups[depth]) {
      const slot = insert(vector.slice(), basis);
      const next = used + Number(slot >= 0);
      if (next <= gates - length) descend(depth + 1, next);
      if (slot >= 0) basis[slot] = undefined;
    }
  }
  descend(0, 0);
}

function choose(first, remaining) {
  if (!remaining) return check();
  for (let i = first; i <= points.length - remaining; i++) {
    const lines = incident[i];
    if (lines.some(line => counts[line] === gates - length)) continue;
    for (const line of lines) counts[line]++;
    selected.push(i);
    choose(i + 1, remaining - 1);
    selected.pop();
    for (const line of lines) counts[line]--;
  }
}

choose(0, gates);
assert.equal(profiles, 65100);
assert.equal(compatibleDegrees, 15);
assert.deepEqual(visited, [15, 15, 15, 15, 15, 15, 15, 90, 30, 0, 0, 0]);
console.log('F5', {profiles, compatibleDegrees, visited});
