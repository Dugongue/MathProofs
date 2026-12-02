"use strict";

const assert = require("node:assert/strict");

function binomial(n, k) {
  if (n < BigInt(k)) return 0n;
  let result = 1n;
  for (let i = 1; i <= k; i++) {
    result = result * (n - BigInt(i - 1)) / BigInt(i);
  }
  return result;
}

function truncatedRing(prime, order) {
  const modulus = BigInt(prime);
  const coefficients = () => Array(order).fill(0n);
  const reduce = (integer) => ((integer % modulus) + modulus) % modulus;
  const add = (left, right) => left.map((item, index) => reduce(item + right[index]));
  const negate = (value) => value.map((item) => reduce(-item));
  const scale = (value, factor) => value.map((item) => reduce(item * factor));
  const multiply = (left, right) => left.map((_, index) => {
    let total = 0n;
    for (let k = 0; k <= index; k++) total += left[k] * right[index - k];
    return reduce(total);
  });
  const zero = coefficients();
  const one = coefficients();
  one[0] = 1n;

  function power(value, exponent) {
    assert(exponent >= 0n);
    let result = one;
    while (exponent > 0n) {
      if (exponent % 2n === 1n) result = multiply(result, value);
      value = multiply(value, value);
      exponent /= 2n;
    }
    return result;
  }

  function truncate(base, difference, exponent) {
    let result = zero;
    for (let i = 0; i < order && BigInt(i) <= exponent; i++) {
      const term = multiply(power(base, exponent - BigInt(i)), power(difference, BigInt(i)));
      result = add(result, scale(term, binomial(exponent, i)));
    }
    return result;
  }

  function matrixProduct(left, right) {
    return left.map((row) => right[0].map((_, column) => {
      let result = zero;
      for (let k = 0; k < row.length; k++) {
        result = add(result, multiply(row[k], right[k][column]));
      }
      return result;
    }));
  }

  return { add, negate, multiply, power, truncate, matrixProduct, zero, one };
}

let checks = 0;
for (const prime of [2, 3, 5, 17, 65537]) {
  for (const order of [1, 2, 3, 4, 8]) {
    const ring = truncatedRing(prime, order);
    const base = Array.from({ length: order }, (_, index) => BigInt((index + 1) % prime));
    const difference = Array.from({ length: order }, (_, index) => BigInt(index % prime));
    const left = ring.add(base, difference);
    const exponents = [0n, 1n, 2n, 3n, 10n, 30n, BigInt(prime) ** 3n];

    for (const exponent of exponents) {
      const before = ring.truncate(base, difference, exponent);
      const doubled = ring.truncate(base, difference, 2n * exponent);
      const next = ring.truncate(base, difference, 2n * exponent + 1n);
      assert.deepEqual(ring.power(left, exponent), before);
      assert.deepEqual(ring.multiply(before, before), doubled);
      assert.deepEqual(ring.multiply(left, doubled), next);
      checks += 3;
    }

    const frobeniusExponent = BigInt(prime) ** 3n;
    assert.deepEqual(ring.truncate(base, difference, frobeniusExponent),
      ring.power(base, frobeniusExponent));
    checks++;

    const { one, zero } = ring;
    const f = left;
    const g = ring.power(base, frobeniusExponent + 1n);
    const matrixA = [[one, g], [zero, one]];
    const matrixB = [[ring.add(one, f), ring.negate(g)], [zero, one]];
    assert.deepEqual(ring.matrixProduct(matrixA, matrixB), [[ring.add(one, f), zero], [zero, one]]);
    assert.deepEqual(ring.matrixProduct(matrixB, matrixA)[0][1], ring.multiply(g, f));
    checks += 2;
  }
}

process.stdout.write(JSON.stringify({ checks, status: "passed" }) + "\n");
