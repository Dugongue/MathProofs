import assert from 'node:assert/strict';

// All coefficients are exact. In F4 the bits encode a + b*t with t^2=t+1.
function exercise(q) {
  const add = (a, b) => q === 4 ? a ^ b : (a + b) % q;
  const neg = a => q === 4 ? a : (q - a) % q;
  const multiply = (a, b) => {
    if (q === 3) return a * b % q;
    const product = (b & 1 ? a : 0) ^ (b & 2 ? a << 1 : 0);
    return product & 4 ? product ^ 7 : product;
  };
  const inverse = a => {
    for (let b = 1; b < q; b++) if (multiply(a, b) === 1) return b;
    throw new Error('zero denominator');
  };

  const projective = size => {
    const points = [];
    for (let code = 1; code < q ** size; code++) {
      const point = Array.from({length: size}, (_, i) => Math.floor(code / q ** i) % q);
      if (point.find(x => x !== 0) === 1) points.push(point);
    }
    return points;
  };
  const polynomialProduct = (a, b) => {
    const c = Array(a.length + b.length - 1).fill(0);
    a.forEach((x, i) => b.forEach((y, j) => { c[i + j] = add(c[i + j], multiply(x, y)); }));
    return c;
  };

  const directions = projective(3);
  const linearFactors = projective(2);
  const factorByBit = linearFactors.flatMap(factor => [factor, factor]);
  const factorMasks = new Map();
  for (const [i, f] of linearFactors.entries()) {
    for (let j = i; j < linearFactors.length; j++) {
      const quadratic = polynomialProduct(f, linearFactors[j]);
      const unit = inverse(quadratic.find(x => x !== 0));
      const key = quadratic.map(x => multiply(unit, x)).join(',');
      const secondBit = 2 * j + Number(i === j);
      factorMasks.set(key, (1 << (2 * i)) | (1 << secondBit));
    }
  }
  assert.equal(factorMasks.size, (q + 1) * (q + 2) / 2);
  const filters = directions.map(quadratic => {
    const key = quadratic.join(',');
    if (factorMasks.has(key)) return factorMasks.get(key);
    const bit = 1 << factorByBit.length;
    factorByBit.push(quadratic);
    return bit;
  });
  const hyperplanes = directions.map(a => directions.reduce((mask, u, i) => {
    const dot = a.reduce((sum, x, j) => add(sum, multiply(x, u[j])), 0);
    return dot === 0 ? mask | (1 << i) : mask;
  }, 0));
  assert.equal(directions.length, q * q + q + 1);

  const count = mask => {
    let size = 0;
    for (; mask !== 0; mask &= mask - 1) size++;
    return size;
  };
  const lcm = mask => factorByBit.reduce((p, f, i) => (mask >> i) & 1 ? polynomialProduct(p, f) : p, [1]);
  const pureTensor = (u, c) => Array.from({length: 24}, (_, i) => multiply(u[Math.floor(i / 8)], c[i % 8] ?? 0));
  const targets = Array.from({length: 6}, (_, b) => Array.from({length: 24}, (_, i) =>
    Number(i % 8 === b + Math.floor(i / 8))));

  // Return true exactly when the vector was already in the span.
  function insert(vector, pivots) {
    for (let i = 0; i < vector.length; i++) {
      const coefficient = vector[i];
      if (coefficient === 0) continue;
      if (!pivots[i]) {
        const scale = inverse(coefficient);
        pivots[i] = vector.map(x => multiply(x, scale));
        return false;
      }
      for (let j = i; j < vector.length; j++) {
        vector[j] = add(vector[j], neg(multiply(coefficient, pivots[i][j])));
      }
    }
    return true;
  }

  const totals = {profiles: 0, divisibility: 0, span: 0, choices: 0};
  function examine(profile) {
    const weights = hyperplanes.map(mask => 9 - count(profile & mask));
    if (weights.some(weight => weight < 6)) return;
    totals.profiles++;
    const saturated = weights.flatMap((weight, i) => weight === 6 ? [i] : []);
    const groups = [];
    for (const [i, u] of directions.entries()) {
      if (!(profile & (1 << i))) continue;
      let factorMask = 0;
      for (const a of saturated) if (!(hyperplanes[a] & (1 << i))) factorMask |= filters[a];
      const divisor = lcm(factorMask);
      if (divisor.length > 8) return;
      groups.push({u, divisor});
    }
    totals.divisibility++;
    const relaxedSpan = [];
    for (const {u, divisor} of groups) {
      for (let shift = 0; shift <= 8 - divisor.length; shift++) {
        insert(pureTensor(u, [...Array(shift).fill(0), ...divisor]), relaxedSpan);
      }
    }
    if (!targets.every(target => insert(target.slice(), relaxedSpan))) return;
    totals.span++;
    const choices = groups.map(({u, divisor}) => projective(9 - divisor.length)
      .map(factor => pureTensor(u, polynomialProduct(divisor, factor))))
      .sort((a, b) => a.length - b.length);

    function choose(index, pivots) {
      if (index === choices.length) {
        totals.choices++;
        assert.equal(targets.every(target => insert(target.slice(), pivots)), false, 'rank-nine decomposition');
        return;
      }
      for (const vector of choices[index]) {
        const next = pivots.slice();
        insert(vector.slice(), next);
        choose(index + 1, next);
      }
    }
    choose(0, []);
  }

  function select(first, remaining, mask) {
    if (remaining === 0) return examine(mask);
    for (let i = first; i <= directions.length - remaining; i++) {
      select(i + 1, remaining - 1, mask | (1 << i));
    }
  }
  select(0, 9, 0);
  return totals;
}

const ternary = exercise(3);
const quaternary = exercise(4);
assert.deepEqual(ternary, {profiles: 13, divisibility: 0, span: 0, choices: 0});
assert.deepEqual(quaternary, {profiles: 11480, divisibility: 100, span: 80, choices: 210000});
console.log('F3:', ternary);
console.log('F4:', quaternary);
console.log('No length-3 by length-6 rank-nine decomposition over F3 or F4.');
