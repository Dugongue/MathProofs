'use strict';

// Exact pair-merge certificate for the additional five-sign region
// a<b+c, a>=b+c-4(d-e)/5, with a>=b>=c>=d>=e>=0.
const assert = require('node:assert/strict');

// Variables m=e, w=c-d, q, r, v=b-c, t. The two gaps
// are a-b=m+w+q+r and d-e=q+5r.
const amplitudes = [
  [2, 2, 2, 6, 1, 0],
  [1, 1, 1, 5, 1, 0],
  [1, 1, 1, 5, 0, 0],
  [1, 0, 1, 5, 0, 0],
  [1, 0, 0, 0, 0, 0],
];
const plus = amplitudes[0].map((value, i) => value + amplitudes[1][i]);
const minus = amplitudes[0].map((value, i) => value - amplitudes[1][i]);
assert(plus.every(value => value >= 0));
assert(minus.every(value => value >= 0));

const rows = Array.from({ length: 32 }, (_, mask) => Array.from({ length: 5 }, (_, i) =>
  mask & (1 << i) ? -1 : 1)).filter(row => row.reduce((a, b) => a + b, 0) > 0);
assert.equal(rows.length, 16);
const signedSums = rows.map(row => amplitudes[0].map((_, k) =>
  amplitudes.reduce((sum, a, i) => sum + a[k] * row[i], 0)));
const denominators = signedSums.map(form => {
  const orientation = form.some(c => c < 0) ? -1 : 1;
  const oriented = form.map((c, k) => orientation * c + Number(k === 5));
  assert(oriented.every(c => c >= 0));
  assert.equal(oriented[5], 1);
  return oriented;
});

// The degree is at most 17, so radix 18 packs the exponent vectors
// without carry and all packed keys are exactly representable.
const keys = Array.from({ length: 6 }, (_, i) => 18 ** i);
function addInto(target, source, scale) {
  for (const [key, c] of source) {
    const next = (target.get(key) ?? 0n) + scale * c;
    if (next === 0n) target.delete(key);
    else target.set(key, next);
  }
}
function multiplyLinear(source, form) {
  const target = new Map();
  for (const [i, c] of form.entries()) {
    if (!c) continue;
    for (const [key, value] of source) {
      const nextKey = key + keys[i];
      const next = (target.get(nextKey) ?? 0n) + BigInt(c) * value;
      if (next === 0n) target.delete(nextKey);
      else target.set(nextKey, next);
    }
  }
  return target;
}

const numerator = new Map();
for (let i = 0; i < rows.length; ++i) {
  const cofactor = denominators.reduce((poly, denominator, j) =>
    i === j ? poly : multiplyLinear(poly, denominator), new Map([[0, 1n]]));
  const agreement = rows[i][0] === rows[i][1];
  const term = multiplyLinear(multiplyLinear(cofactor, signedSums[i]), agreement ? minus : plus);
  addInto(numerator, term, BigInt(agreement ? -rows[i][0] : rows[i][0]));
}
assert.equal(numerator.size, 24708);
function encode(powers) {
  assert.equal(powers.length, keys.length);
  assert(powers.every(power => Number.isInteger(power) && power >= 0 && power < 18));
  return powers.reduce((sum, power, i) => sum + power * keys[i], 0);
}
const groups = [
  [[13,0,0,2,1,1], [13,0,0,1,1,2], [13,0,0,0,1,3]],
  [[0,13,0,3,0,1], [0,13,0,2,0,2], [0,13,0,1,0,3]],
];
for (const [left, middle, right] of groups) {
  assert(middle.every((power, i) => 2 * power === left[i] + right[i]));
  const [a,b,c] = [left,middle,right].map(powers => numerator.get(encode(powers)));
  assert(a > 0n && b < 0n && c > 0n && 4n * a * c >= b * b);
  for (const powers of [left,middle,right]) numerator.delete(encode(powers));
}
assert.equal(numerator.size, 24702);
for (const [key, coefficient] of numerator) {
  const degree = keys.reduce((sum, base) => sum + Math.floor(key / base) % 18, 0);
  assert.equal(degree, 17);
  assert(coefficient > 0n);
}
console.log('Verified 24,702 positive coefficients and two nonnegative three-term groups.');
