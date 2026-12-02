"use strict";
const assert = require("node:assert/strict");

function verify(prime, radical, thickness) {
  const degree = radical.length - 1;
  const mod = value => ((value % prime) + prime) % prime;
  const basis = Array.from({ length: degree }, (_, index) =>
    Array.from({ length: degree }, (_, entry) => Number(entry === index)));
  const zero = Array(degree).fill(0);
  const one = basis[0];
  const lift = value => one.map(entry => mod(value * entry));
  const add = (left, right) => left.map((entry, index) => mod(entry + right[index]));
  const neg = element => element.map(entry => mod(-entry));
  const equal = (left, right) => left.every((entry, index) => entry === right[index]);

  function multiply(left, right) {
    const coefficient = Array(2 * degree - 1).fill(0);
    for (let i = 0; i < degree; i++) {
      for (let j = 0; j < degree; j++) {
        coefficient[i + j] = mod(coefficient[i + j] + left[i] * right[j]);
      }
    }
    for (let index = coefficient.length - 1; index >= degree; index--) {
      for (let j = 0; j < degree; j++) {
        const position = index - degree + j;
        coefficient[position] = mod(coefficient[position] - coefficient[index] * radical[j]);
      }
    }
    return coefficient.slice(0, degree);
  }

  function inverse(element) {
    for (let ordinal = 0; ordinal < prime ** degree; ordinal++) {
      let index = ordinal;
      const candidate = Array.from({ length: degree }, () => {
        const digit = index % prime;
        index = Math.floor(index / prime);
        return digit;
      });
      if (equal(multiply(element, candidate), one)) return candidate;
    }
    throw Error("Expected a unit in the reduced root algebra");
  }

  function trim(poly) {
    while (poly.length > 0 && equal(poly[poly.length - 1], zero)) poly.pop();
    return poly;
  }

  function plus(left, right) {
    return trim(Array.from({ length: Math.max(left.length, right.length) }, (_, index) =>
      add(left[index] || zero, right[index] || zero)));
  }

  function product(left, right) {
    if (left.length === 0 || right.length === 0) return [];
    const coefficients = Array(left.length + right.length - 1).fill(zero);
    for (let i = 0; i < left.length; i++) {
      for (let j = 0; j < right.length; j++) {
        coefficients[i + j] = add(coefficients[i + j], multiply(left[i], right[j]));
      }
    }
    return trim(coefficients);
  }

  function power(poly, exponent) {
    let answer = [one];
    for (let i = 0; i < exponent; i++) answer = product(answer, poly);
    return answer;
  }

  function compose(poly, argument) {
    let answer = [];
    for (let i = poly.length - 1; i >= 0; i--) {
      answer = plus(product(answer, argument), [poly[i]]);
    }
    return answer;
  }

  function remainder(poly, monic) {
    poly = poly.map(element => element.slice());
    while (poly.length >= monic.length) {
      const exponent = poly.length - monic.length;
      const high = poly[poly.length - 1];
      for (let j = 0; j < monic.length; j++) {
        poly[exponent + j] = add(poly[exponent + j], neg(multiply(high, monic[j])));
      }
      trim(poly);
    }
    return poly;
  }

  const mu = basis[1] || lift(-radical[0]);
  const linear = [neg(mu), one];
  const rootPolynomial = radical.map(lift);
  const quotient = Array(degree).fill(zero);
  quotient[degree - 1] = one;
  for (let i = degree - 2; i >= 0; i--) {
    quotient[i] = add(rootPolynomial[i + 1], multiply(mu, quotient[i + 1]));
  }
  assert.deepEqual(product(linear, quotient), rootPolynomial);

  const complementaryPower = power(quotient, thickness);
  const shifted = compose(complementaryPower, [mu, one]);
  const constantInverse = inverse(shifted[0]);
  const back = [constantInverse];
  for (let i = 1; i < thickness; i++) {
    let next = zero;
    for (let j = 1; j <= i; j++) {
      next = add(next, multiply(shifted[j] || zero, back[i - j]));
    }
    back.push(neg(multiply(next, constantInverse)));
  }
  const selector = product(compose(back, linear), complementaryPower);
  const modulus = power(rootPolynomial, thickness);
  assert.deepEqual(remainder(plus(product(selector, selector), selector.map(neg)), modulus), []);
  assert.deepEqual(remainder(product(selector, power(linear, thickness)), modulus), []);
  const trace = element => mod(basis.reduce((sum, vector, index) =>
    sum + multiply(element, vector)[index], 0));
  const traceCoefficients = selector.map(trace);
  assert.equal(traceCoefficients[0], 1);
  assert(traceCoefficients.slice(1).every(coefficient => coefficient === 0));
  return 4;
}

const controls = [
  [2, [0, 1, 1]],
  [2, [1, 1, 1]],
  [2, [0, 1, 0, 0, 1]],
  [3, [1, 0, 1]],
  [3, [0, 2, 0, 1]],
  [5, [3, 0, 1]],
  [5, [0, 4, 0, 1]],
  [7, [1, 1]]
];

let checks = 0;
for (const [prime, radical] of controls) {
  for (const thickness of [1, 2, 3, 4]) checks += verify(prime, radical, thickness);
}
process.stdout.write(JSON.stringify({ checks, status: "passed" }) + "\n");
