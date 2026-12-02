// Exact shifted-reciprocal PSD certificate for the five-amplitude majority chamber.
// Run with Node.js. All coefficient arithmetic uses BigInt.
'use strict';

const assert = require('node:assert/strict');

// Variables: slack, four adjacent amplitude gaps, then the shift.
// In the majority chamber a0+a1 <= a2+a3+a4, so the minimum amplitude
// equals slack plus g1 + 2*g2 + g3.
const minimum = [1n, 1n, 2n, 1n, 0n, 0n];
const amplitudes = Array.from({ length: 5 }, (_, i) => minimum.map((coefficient, k) =>
  coefficient + (k >= i + 1 && k <= 4 ? 1n : 0n)));
const signRows = Array.from({ length: 32 }, (_, mask) =>
  Array.from({ length: 5 }, (_, i) => (mask & (1 << i)) === 0 ? 1n : -1n),
).filter(row => row.reduce((sum, sign) => sum + sign, 0n) > 0n);
assert.equal(signRows.length, 16);

// All degrees are at most 21, so adding radix-22 keys has no carry.
const keys = Array.from({ length: 6 }, (_, i) => 22 ** i);

function addInto(target, other, factor = 1n) {
  for (const [key, coefficient] of other) {
    const value = (target.get(key) ?? 0n) + factor * coefficient;
    if (value === 0n) target.delete(key);
    else target.set(key, value);
  }
  return target;
}

function multiplyLinear(polynomial, coefficients) {
  const result = new Map();
  for (const [key, coefficient] of polynomial) {
    for (const [i, linearCoefficient] of coefficients.entries()) {
      if (linearCoefficient === 0n) continue;
      const outputKey = key + keys[i];
      const value = (result.get(outputKey) ?? 0n) + coefficient * linearCoefficient;
      if (value === 0n) result.delete(outputKey);
      else result.set(outputKey, value);
    }
  }
  return result;
}

const denominators = signRows.map(row => keys.map((_, i) =>
  amplitudes.reduce((sum, amplitude, j) => sum + row[j] * amplitude[i],
    i === 5 ? 1n : 0n),
));
for (const denominator of denominators) {
  assert(denominator.every(coefficient => coefficient >= 0n));
  assert.equal(denominator[5], 1n);
}
const cofactors = denominators.map((_, omitted) =>
  denominators.reduce((acc, denominator, j) =>
    j === omitted ? acc : multiplyLinear(acc, denominator), new Map([[0, 1n]])),
);

// First take y_i=z_i/a_i for grounded vertices i=1,2,3,4, and
// multiply by the product of those four amplitudes.
const grounded = [1, 2, 3, 4];
const normalized = new Map();

function addEntry(matrixPolynomial, polynomial, i, j, sign) {
  for (const [key, coefficient] of polynomial) {
    if (!matrixPolynomial.has(key)) matrixPolynomial.set(key, Array(16).fill(0n));
    matrixPolynomial.get(key)[4 * i + j] += sign * coefficient;
  }
}

function multiplyAmplitudes(polynomial, indices) {
  return indices.reduce((product, i) => multiplyLinear(product, amplitudes[i]), polynomial);
}

for (let i = 0; i < 5; ++i) {
  for (let j = i + 1; j < 5; ++j) {
    const edgeNumerator = new Map();
    for (const [k, row] of signRows.entries()) {
      addInto(edgeNumerator, cofactors[k], -row[i] * row[j]);
    }
    const jDiagonal = multiplyAmplitudes(edgeNumerator, [
      i, ...grounded.filter(vertex => vertex !== j),
    ]);
    addEntry(normalized, jDiagonal, j - 1, j - 1, 1n);
    if (i > 0) {
      const iDiagonal = multiplyAmplitudes(edgeNumerator, [
        j, ...grounded.filter(vertex => vertex !== i),
      ]);
      addEntry(normalized, iDiagonal, i - 1, i - 1, 1n);
      const cross = multiplyAmplitudes(edgeNumerator, grounded);
      addEntry(normalized, cross, i - 1, j - 1, -1n);
      addEntry(normalized, cross, j - 1, i - 1, -1n);
    }
  }
}

// In each first-four balanced sign pair, delta = sum_{i>0} r_i(a_i-a_0).
// The congruence z_i = h*u_i + (a_i-a_0)*u_4 for i=1,2,3 and z_4=h*u_4
// aligns all three pairs, where h=a_4+shift.
const h = minimum.map((value, k) => value + (k === 5 ? 1n : 0n));
const rows = grounded.map((vertex, i) => vertex === 4 ? [[3, h]] : [
  [i, h], [3, amplitudes[vertex].map((value, k) => value - amplitudes[0][k])],
]);
const coefficientMatrices = new Map();
for (let i = 0; i < 4; ++i) {
  for (let j = 0; j < 4; ++j) {
    const entry = new Map();
    for (const [key, matrix] of normalized) {
      if (matrix[4 * i + j] !== 0n) entry.set(key, matrix[4 * i + j]);
    }
    for (const [targetRow, left] of rows[i]) {
      for (const [targetColumn, right] of rows[j]) {
        const product = multiplyLinear(multiplyLinear(entry, left), right);
        addEntry(coefficientMatrices, product, targetRow, targetColumn, 1n);
      }
    }
  }
}

function schurPsd(matrix) {
  const block = matrix.slice();
  for (let i = 0; i < 4; ++i) {
    const pivot = block[5 * i];
    if (pivot < 0n) return false;
    if (pivot === 0n) {
      // A zero diagonal can belong to a PSD matrix only with a zero row.
      for (let j = i + 1; j < 4; ++j) if (block[4 * i + j] !== 0n) return false;
      continue;
    }
    // Replace the remaining block by pivot times its Schur complement.
    for (let j = i + 1; j < 4; ++j) {
      for (let k = i + 1; k < 4; ++k) {
        block[4 * j + k] = pivot * block[4 * j + k] - block[4 * j + i] * block[4 * i + k];
      }
    }
  }
  return true;
}

function determinant(matrix) {
  if (matrix.length === 0) return 1n;
  let value = 0n;
  for (let j = 0; j < matrix.length; ++j) {
    const minor = matrix.slice(1).map(row => row.filter((_, k) => k !== j));
    value += (j % 2 === 0 ? 1n : -1n) * matrix[0][j] * determinant(minor);
  }
  return value;
}

function principalMinorPsd(matrix) {
  for (let mask = 1; mask < 16; ++mask) {
    const vertices = [0, 1, 2, 3].filter(i => (mask & (1 << i)) !== 0);
    const minor = vertices.map(i => vertices.map(j => matrix[4 * i + j]));
    if (determinant(minor) < 0n) return false;
  }
  return true;
}

for (const [key, matrix] of coefficientMatrices) {
  assert(schurPsd(matrix), 'Schur test failed at key ' + key);
  assert(principalMinorPsd(matrix), 'Principal-minor test failed at key ' + key);
}
assert.equal(coefficientMatrices.size, 64543);
console.log('Exact PSD coefficient matrices verified by two tests:', coefficientMatrices.size);
