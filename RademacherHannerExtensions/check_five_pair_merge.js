// Exact pair-merge certificate for sorted five amplitudes with a >= b+c
// in the nondominant region. Run with Node.js.
'use strict';

const assert = require('node:assert/strict');

function verify(m, gaps) {
  const amplitudes = Array.from({ length: 5 }, (_, i) => m.map(
    (value, k) => gaps.slice(i).reduce((sum, gap) => sum + gap[k], value)));
  const plus = amplitudes[0].map((value, k) => value + amplitudes[1][k]);
  const minus = gaps[0];
  assert(plus.every(value => value >= 0n) && minus.every(value => value >= 0n));

  // Select one sign row from each antipodal pair, then orient its signed sum.
  const rows = [];
  for (let mask = 0; mask < 32; ++mask) {
    let signs = Array.from({ length: 5 }, (_, i) => (mask & (1 << i)) === 0 ? 1n : -1n);
    if (signs.reduce((acc, sign) => acc + sign, 0n) <= 0n) continue;
    let signedSum = m.map((_, k) => amplitudes.reduce(
      (sum, amplitude, i) => sum + amplitude[k] * signs[i], 0n));
    if (signedSum.some(value => value < 0n)) {
      assert(signedSum.every(value => value <= 0n));
      signs = signs.map(value => -value);
      signedSum = signedSum.map(value => -value);
    }
    assert(signedSum.every(value => value >= 0n));
    rows.push({ signs, signedSum });
  }
  assert.equal(rows.length, 16);
  assert.equal(rows.filter(({ signs }) => signs[0] === signs[1]).length, 8);

  const denominators = rows.map(({ signedSum }) =>
    signedSum.map((value, k) => value + (k === 5 ? 1n : 0n)));

  // Degree is at most 17. Radix 18 packs exponents without carry.
  const keys = Array.from({ length: 6 }, (_, i) => 18 ** i);

  function addInto(target, other, factor = 1n) {
    for (const [key, coefficient] of other) {
      const value = (target.get(key) ?? 0n) + factor * coefficient;
      if (value === 0n) target.delete(key);
      else target.set(key, value);
    }
    return target;
  }

  function multiplyLinear(polynomial, coefficients) {
    const output = new Map();
    for (const [key, coefficient] of polynomial) {
      for (const [i, value] of coefficients.entries()) {
        if (value === 0n) continue;
        const target = key + keys[i];
        const next = (output.get(target) ?? 0n) + coefficient * value;
        if (next === 0n) output.delete(target);
        else output.set(target, next);
      }
    }
    return output;
  }

  // The polynomial equals 8AB D [K(B)/B - K(A)/A], where A=a+b,
  // B=a-b, D is the product of the shifted signed-sum denominators.
  const numerator = new Map();
  for (const [k, { signs, signedSum }] of rows.entries()) {
    const cofactor = denominators.reduce((acc, denominator, j) =>
      j === k ? acc : multiplyLinear(acc, denominator), new Map([[0, 1n]]));
    const sameSign = signs[0] === signs[1];
    const term = multiplyLinear(multiplyLinear(cofactor, signedSum), sameSign ? minus : plus);
    addInto(numerator, term, sameSign ? -signs[0] : signs[0]);
  }
  assert(numerator.size > 0);
  for (const coefficient of numerator.values()) assert(coefficient > 0n);
  return numerator.size;
}

const cases = [
  {
    name: 'a+e >= b+c+d',
    // Coordinates R,S,w,z,v,shift. m=R+S, u=3R+S+w+2z.
    m: [1n, 1n, 0n, 0n, 0n, 0n],
    gaps: [
      [3n, 1n, 1n, 2n, 0n, 0n],
      [0n, 0n, 0n, 0n, 1n, 0n],
      [0n, 0n, 1n, 0n, 0n, 0n],
      [0n, 0n, 0n, 1n, 0n, 0n],
    ],
  },
  {
    name: 'a+e <= b+c+d',
    // Coordinates m,w,rho,s,v,shift. u=m+w+2*rho+2*s, z=rho+2*s.
    m: [1n, 0n, 0n, 0n, 0n, 0n],
    gaps: [
      [1n, 1n, 2n, 2n, 0n, 0n],
      [0n, 0n, 0n, 0n, 1n, 0n],
      [0n, 1n, 0n, 0n, 0n, 0n],
      [0n, 0n, 1n, 2n, 0n, 0n],
    ],
  },
];

for (const { name, m, gaps } of cases) {
  console.log(name, 'positive exact pair-merge numerator coefficients:', verify(m, gaps));
}
