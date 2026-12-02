'use strict';

// Exact coefficient-matrix certificate for five signs in the chamber
// a+b >= c+d+e, a <= d+e, with a >= b >= c >= d >= e.
// Run with Node.js. No packages or floating-point coefficient arithmetic.

const assert = require('node:assert/strict');
const coefficients = [
  [2, 2, 1, 3, 4, 0],
  [1, 2, 1, 3, 4, 0],
  [1, 2, 1, 2, 2, 0],
  [1, 1, 1, 2, 2, 0],
  [1, 1, 0, 2, 2, 0],
];

// Variables are (a-b, c-d, d-e, (d+e-a), (a+b-c-d-e)/2, t).
// The only negative majority representative has minus signs on a and b.
const rows = Array.from({ length: 32 }, (_, mask) =>
  Array.from({ length: 5 }, (_, i) => (mask & (1 << i)) === 0 ? 1 : -1),
).filter(row => row.reduce((sum, sign) => sum + sign, 0) > 0);
assert.equal(rows.length, 16);

const radix = 22;
const keys = Array.from({ length: 6 }, (_, i) => radix ** i);
const denominators = rows.map(row => {
  const orientation = row[0] === -1 && row[1] === -1 ? -1 : 1;
  return keys.map((_, k) =>
    coefficients.reduce((sum, a, i) => sum + orientation * row[i] * a[k], k === 5 ? 1 : 0),
  );
});
for (const denominator of denominators) {
  assert(denominator.every(coefficient => coefficient >= 0));
  assert.equal(denominator[5], 1);
}

function addInto(target, source, scale = 1n) {
  for (const [key, coefficient] of source) {
    const value = (target.get(key) ?? 0n) + scale * coefficient;
    if (value === 0n) target.delete(key);
    else target.set(key, value);
  }
}

function multiplyLinear(polynomial, form) {
  const result = new Map();
  for (const [i, coefficient] of form.entries()) {
    if (coefficient === 0) continue;
    const jump = keys[i];
    const scale = BigInt(coefficient);
    for (const [key, value] of polynomial) {
      const nextKey = key + jump;
      const nextValue = (result.get(nextKey) ?? 0n) + scale * value;
      if (nextValue === 0n) result.delete(nextKey);
      else result.set(nextKey, nextValue);
    }
  }
  return result;
}

const complements = denominators.map((_, omitted) =>
  denominators.reduce((product, denominator, i) =>
    i === omitted ? product : multiplyLinear(product, denominator),
  new Map([[0, 1n]])),
);

const grounded = [1, 2, 3, 4];
const matrices = new Map();

function addEntry(polynomial, i, j, scale = 1n) {
  for (const [key, coefficient] of polynomial) {
    if (!matrices.has(key)) matrices.set(key, Array(16).fill(0n));
    matrices.get(key)[4 * (i - 1) + j - 1] += scale * coefficient;
  }
}

function multiplyAmplitudes(polynomial, indices) {
  return indices.reduce((product, i) => multiplyLinear(product, coefficients[i]), polynomial);
}

// Ground the direction at amplitude a, write y_i=z_i/a_i on the other
// directions, and multiply by the product of the four grounded amplitudes
// and by all 16 shifted absolute signed sums. This gives degree 19.
for (let i = 0; i < 5; ++i) {
  for (let j = i + 1; j < 5; ++j) {
    const numerator = new Map();
    for (const [rowIndex, row] of rows.entries()) {
      addInto(numerator, complements[rowIndex], BigInt(-row[i] * row[j]));
    }
    addEntry(multiplyAmplitudes(numerator, [i, ...grounded.filter(k => k !== j)]), j, j);
    if (i > 0) {
      addEntry(multiplyAmplitudes(numerator, [j, ...grounded.filter(k => k !== i)]), i, i);
      const cross = multiplyAmplitudes(numerator, grounded);
      addEntry(cross, i, j, -1n);
      addEntry(cross, j, i, -1n);
    }
  }
}

function nonnegativeSchurComplement(entries) {
  const matrix = Array.from({ length: 4 }, (_, i) => entries.slice(4 * i, 4 * i + 4));
  let previousPivot = 1n;
  for (let i = 0; i < 4; ++i) {
    const pivot = matrix[i][i];
    if (pivot < 0n) return false;
    if (pivot === 0n) {
      if (matrix[i].slice(i + 1).some(entry => entry !== 0n)) return false;
      continue;
    }
    for (let j = i + 1; j < 4; ++j) {
      for (let k = j; k < 4; ++k) {
        const next = pivot * matrix[j][k] - matrix[i][j] * matrix[i][k];
        assert.equal(next % previousPivot, 0n);
        matrix[j][k] = matrix[k][j] = next / previousPivot;
      }
    }
    previousPivot = pivot;
  }
  return true;
}

let checked = 0;
for (const [key, entries] of matrices) {
  if (entries.every(entry => entry === 0n)) continue;
  checked++;
  const degree = keys.reduce((sum, jump) => sum + Math.floor(key / jump) % radix, 0);
  assert.equal(degree, 19);
  for (let i = 0; i < 4; ++i) {
    for (let j = i + 1; j < 4; ++j) assert.equal(entries[4 * i + j], entries[4 * j + i]);
  }
  assert(nonnegativeSchurComplement(entries), `Indefinite coefficient at key ${key}`);
}
assert.equal(checked, 41835);
console.log(`All ${checked} nonzero degree-19 coefficient matrices are positive semidefinite.`);
