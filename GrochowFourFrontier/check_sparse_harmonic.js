"use strict";

const assert = require("node:assert/strict");

function fieldOps(p) {
  const base = ((x) => ((x % p) + p) % p);
  const squares = new Set(Array.from({ length: p }, (_, i) => base(i * i)));
  const nonsquare = Array.from({ length: p }, (_, i) => i)
    .find((i) => !squares.has(i));
  return {
    alpha: [0, 1],
    scalar: (x) => [base(x), 0],
    add: ([a, b], [c, d]) => [base(a + c), base(b + d)],
    sub: ([a, b], [c, d]) => [base(a - c), base(b - d)],
    mul: ([a, b], [c, d]) => [base(a * c + nonsquare * b * d), base(a * d + b * c)],
  };
}

let identities = 0;
let finiteComparisons = 0;
for (const p of [3, 5, 7, 11, 13, 17, 101, 1009]) {
  const { alpha, scalar, add, sub, mul } = fieldOps(p);
  // Linearity in the four entries reduces the polynomial identity to this basis.
  const vectors = Array.from({ length: 4 }, (_, i) =>
    Array.from({ length: 4 }, (_, j) => scalar(Number(i === j))));
  const zero = scalar(0);
  for (const r of Array.from({ length: Math.min(10, p - 1) }, (_, i) => i + 1)) {
    const R = scalar(r);
    for (const orientation of [0, 1]) {
      const slope = orientation === 0 ? R : alpha;
      for (const sign of [1, -1]) {
        const target = mul(orientation === 0 ? alpha : R, scalar(sign));
        const firstBinomial = ([x, y, z, w]) => sub(z, mul(mul(target, slope), y));
        const scaledSecondBinomial = ([x, y, z, w]) => sub(mul(slope, w), mul(target, x));
        for (const v of vectors) {
          const [x, y, z, w] = v;
          const plus = sub(add(z, mul(slope, w)), mul(target, add(x, mul(slope, y))));
          const minus = add(sub(z, mul(slope, w)), mul(target, sub(x, mul(slope, y))));
          assert.deepEqual(add(plus, minus), mul(scalar(2), firstBinomial(v)));
          assert.deepEqual(sub(plus, minus), mul(scalar(2), scaledSecondBinomial(v)));
          identities += 2;
        }
        if (p > 11) continue;
        for (let x = 0; x < p; x++) for (let y = 0; y < p; y++) {
          for (let z = 0; z < p; z++) for (let w = 0; w < p; w++) {
            const v = [x, y, z, w].map(scalar);
            const a = firstBinomial(v);
            const b = scaledSecondBinomial(v);
            const bothZero = [a, b].every((pair) => pair.every((c, i) => c === zero[i]));
            assert.equal(bothZero, x === 0 && y === 0 && z === 0 && w === 0);
            finiteComparisons++;
          }
        }
      }
    }
  }
}

process.stdout.write(JSON.stringify({ identities, finiteComparisons, status: "passed" }) + "\n");
