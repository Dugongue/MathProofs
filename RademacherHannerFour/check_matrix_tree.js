// Independent integer-polynomial check using the weighted matrix-tree theorem.
// Run with Node.js. No dependencies or floating-point coefficient arithmetic.
'use strict';

const assert = require('node:assert/strict');

const signRowPrefix = [
  [1, 1, 1, 1], [-1, 1, 1, 1], [1, -1, 1, 1], [1, 1, -1, 1],
  [1, 1, 1, -1], [1, 1, -1, -1], [1, -1, 1, -1],
];

// Exponents are packed in radix 32, with the shift last.
// The largest total degree is 24, so adding keys gives no carry.
const variableKeys = [1, 32, 32 ** 2, 32 ** 3, 32 ** 4];

function linear(coefficients) {
  return new Map(coefficients.flatMap((value, i) =>
    value === 0 ? [] : [[variableKeys[i], BigInt(value)]]));
}

function addInto(target, addend, sign = 1n) {
  for (const [key, coefficient] of addend) {
    const next = (target.get(key) ?? 0n) + sign * coefficient;
    if (next === 0n) target.delete(key);
    else target.set(key, next);
  }
  return target;
}

function multiply(first, second) {
  const result = new Map();
  for (const [i, firstCoefficient] of first) {
    for (const [j, secondCoefficient] of second) {
      const key = i + j;
      result.set(key, (result.get(key) ?? 0n) + firstCoefficient * secondCoefficient);
    }
  }
  for (const [key, coefficient] of result) {
    if (coefficient === 0n) result.delete(key);
  }
  return result;
}

function product(factors) {
  return factors.reduce(multiply, new Map([[0, 1n]]));
}

function checkChamber(amplitudes, finalSignRow) {
  const signRows = [...signRowPrefix, finalSignRow];
  const denominators = signRows.map(row => linear(
    variableKeys.map((_, k) => amplitudes.reduce(
      (sum, amplitude, i) => sum + row[i] * amplitude[k], k === 4 ? 1 : 0)),
  ));
  for (const denominator of denominators) {
    assert(denominator.size > 0);
    for (const coefficient of denominator.values()) assert(coefficient > 0n);
  }
  const cofactors = denominators.map((_, i) =>
    product(denominators.filter((__, j) => j !== i)));
  const amplitudePolynomials = amplitudes.map(linear);

  const edges = [];
  for (let i = 0; i < 4; ++i) {
    for (let j = i + 1; j < 4; ++j) {
      const kernelNumerator = signRows.reduce(
        (sum, row, k) => addInto(sum, cofactors[k], BigInt(-row[i] * row[j])),
        new Map(),
      );
      edges.push({ endpoints: [i, j], kernelNumerator });
    }
  }

  function diagonal(groundedVertex) {
    const result = new Map();
    for (const { endpoints: [i, j], kernelNumerator } of edges) {
      if (i === groundedVertex || j === groundedVertex) {
        const other = i === groundedVertex ? j : i;
        addInto(result, multiply(amplitudePolynomials[other], kernelNumerator));
      }
    }
    return result;
  }

  function secondMinor(i, j) {
    const edge = edges.find(({ endpoints }) => endpoints[0] === i && endpoints[1] === j);
    return addInto(
      multiply(diagonal(i), diagonal(j)),
      product([amplitudePolynomials[i], amplitudePolynomials[j],
        edge.kernelNumerator, edge.kernelNumerator]),
      -1n,
    );
  }

  // Matrix-tree theorem for the determinant after grounding vertex 0.
  // Divide each tree term by a_1 a_2 a_3 before accumulation.
  function determinant() {
    const result = new Map();
    let trees = 0;
    for (let i = 0; i < edges.length; ++i) {
      for (let j = i + 1; j < edges.length; ++j) {
        for (let k = j + 1; k < edges.length; ++k) {
          const candidate = [edges[i], edges[j], edges[k]];
          const degrees = [0, 0, 0, 0];
          for (const edge of candidate) {
            for (const vertex of edge.endpoints) ++degrees[vertex];
          }
          // Three edges on four vertices form a tree iff no vertex is isolated.
          if (degrees.includes(0)) continue;
          ++trees;
          const factors = candidate.map(edge => edge.kernelNumerator);
          degrees.forEach((degree, vertex) => {
            const exponent = degree - (vertex === 0 ? 0 : 1);
            for (let power = 0; power < exponent; ++power) {
              factors.push(amplitudePolynomials[vertex]);
            }
          });
          addInto(result, product(factors));
        }
      }
    }
    assert.equal(trees, 16);
    return result;
  }

  const minors = [diagonal(1), diagonal(2), diagonal(3),
    secondMinor(1, 2), secondMinor(1, 3), secondMinor(2, 3), determinant()];
  const counts = [];
  for (const polynomial of minors) {
    assert(polynomial.size > 0);
    for (const coefficient of polynomial.values()) assert(coefficient > 0n);
    counts.push(polynomial.size);
  }
  return counts;
}

const chambers = [
  {
    name: 'a + d < b + c',
    amplitudes: [ // Variable order d,z,f,v,t.
      [1, 2, 1, 1, 0], [1, 1, 1, 1, 0], [1, 1, 1, 0, 0], [1, 0, 0, 0, 0],
    ],
    finalSignRow: [-1, 1, 1, -1],
    expected: [460, 424, 295, 4299, 3550, 3377, 15538],
  },
  {
    name: 'a + d > b + c, e <= f',
    amplitudes: [ // Substitute (e,f) = (E,E+F), variable order E,F,v,w,t.
      [4, 1, 1, 2, 0], [2, 1, 1, 1, 0], [2, 1, 0, 1, 0], [2, 1, 0, 0, 0],
    ],
    finalSignRow: [1, -1, -1, 1],
    expected: [460, 435, 383, 4356, 4209, 4030, 17700],
  },
  {
    name: 'a + d > b + c, f <= e',
    amplitudes: [ // Substitute (e,f) = (E+F,F), variable order E,F,v,w,t.
      [3, 4, 1, 2, 0], [1, 2, 1, 1, 0], [1, 2, 0, 1, 0], [1, 2, 0, 0, 0],
    ],
    finalSignRow: [1, -1, -1, 1],
    expected: [469, 444, 391, 4396, 4248, 4121, 17912],
  },
];

for (const { name, amplitudes, finalSignRow, expected } of chambers) {
  const counts = checkChamber(amplitudes, finalSignRow);
  assert.deepEqual(counts, expected);
  console.log(name, 'nonzero coefficient counts (all positive):', counts.join(', '));
}
