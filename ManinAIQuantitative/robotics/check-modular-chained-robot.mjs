import assert from 'node:assert/strict';

function residue(value, modulus) {
  return ((value % modulus) + modulus) % modulus;
}

function attainable(M, N, d, endpoint, horizon) {
  const [x, y, z] = endpoint;
  for (const signX of [1n, -1n]) {
    for (const signY of [1n, -1n]) {
      const a = residue(signX * x, M);
      const b = residue(signY * y, N);
      if (a + b > horizon) continue;
      const extra = (horizon - a - b) / 2n;
      const vertex = b + extra - a;
      const i = vertex <= 0n ? 0n : vertex >= 2n * extra ? extra : vertex / 2n;
      const j = extra - i;
      const upper = (a + i) * (b + j);
      const lower = a * b - upper;
      const target = lower + residue(signX * signY * z - lower, d);
      if (target <= upper) return { a, b, i, j, target, signX, signY };
    }
  }
  return null;
}

function centralHorizon(d) {
  const threshold = 4n * (d / 2n);
  let lo = 0n;
  let hi = d;
  while (lo < hi) {
    const k = (lo + hi) / 2n;
    if (k * k >= threshold) hi = k;
    else lo = k + 1n;
  }
  return 2n * lo;
}

function max(a, b) {
  return a > b ? a : b;
}

function diameter(M, N, d) {
  const x = M / 2n;
  const y = N / 2n;
  if (d === 1n) return x + y;
  const A = x < y ? x : y;
  if (A === 1n) return max(4n, max(x, y) + 2n);
  return max(x + y, centralHorizon(d));
}

function schedule(witness) {
  const { a, b, i, j, target, signX, signY } = witness;
  const P = a + i;
  const Q = b + j;
  const reverse = target < 0n;
  const t = reverse ? a * b - target : target;
  const k = Q === 0n ? 0n : t / Q;
  const r = Q === 0n ? 0n : t % Q;
  const runs = [
    ['Y', -signY, j],
    ['X', signX, k],
    ['Y', signY, Q - r],
  ];
  if (r > 0n) {
    runs.push(['X', signX, 1n], ['Y', signY, r], ['X', signX, P - k - 1n]);
  } else {
    runs.push(['X', signX, P - k]);
  }
  runs.push(['X', -signX, i]);
  const nonempty = runs.filter(([, , count]) => count > 0n);
  return reverse ? nonempty.reverse() : nonempty;
}

function shortestPlan(M, N, d, start, goal, bound) {
  const [sx, sy, sz] = start;
  const [gx, gy, gz] = goal;
  const endpoint = [gx - sx, gy - sy, gz - sz - sx * (gy - sy)];
  let lo = 0n;
  let hi = bound ?? M / 2n + N / 2n + centralHorizon(d);
  while (lo < hi) {
    const mid = (lo + hi) / 2n;
    if (attainable(M, N, d, endpoint, mid)) hi = mid;
    else lo = mid + 1n;
  }
  const witness = attainable(M, N, d, endpoint, lo);
  assert.ok(witness, 'shortest plan must lie within upper bound');
  return { length: lo, runs: schedule(witness) };
}

function applySchedule(M, N, d, start, runs) {
  let [x, y, z] = start;
  for (const [axis, sign, count] of runs) {
    assert.ok(count > 0n);
    if (axis === 'X') {
      x = residue(x + sign * count, M);
    } else {
      y = residue(y + sign * count, N);
      z = residue(z + sign * count * x, d);
    }
  }
  return [x, y, z];
}

function breadthFirstSearch(M, N, d, forwardOnly = false) {
  const count = M * N * d;
  const queue = new Uint32Array(count);
  const distance = new Int32Array(count).fill(-1);
  distance[0] = 0;
  let tail = 1;
  for (let head = 0; head < tail; head++) {
    const index = queue[head];
    const z = index % d;
    const y = Math.floor(index / d) % N;
    const x = Math.floor(index / d / N);
    const neighbors = [
      (((x + 1) % M) * N + y) * d + z,
      (x * N + (y + 1) % N) * d + (z + x) % d,
    ];
    if (!forwardOnly) {
      neighbors.push(
        (((x + M - 1) % M) * N + y) * d + z,
        (x * N + (y + N - 1) % N) * d + (z + M - x) % d,
      );
    }
    for (const next of neighbors) {
      if (distance[next] >= 0) continue;
      distance[next] = distance[index] + 1;
      queue[tail++] = next;
    }
  }
  assert.equal(tail, count);
  return { distance, maximum: distance[queue[tail - 1]] };
}

function forwardDistance(M, N, x, y, z) {
  let shortest = Infinity;
  for (const a of [x, x + M]) {
    for (const b of [y, y + N]) {
      if (a * b >= z) shortest = Math.min(shortest, a + b);
    }
  }
  return shortest;
}

function checkSmall(M, N, d) {
  const { distance, maximum } = breadthFirstSearch(M, N, d);
  const forward = breadthFirstSearch(M, N, d, true);
  const [periodX, periodY, periodZ] = [M, N, d].map(BigInt);
  const claimedDiameter = diameter(periodX, periodY, periodZ);
  const start = [0n, 0n, 0n];
  assert.equal(claimedDiameter, BigInt(maximum), 'diameter agrees with BFS');
  assert.equal(forward.maximum, d === 1 ? M + N - 2 : M + N);

  for (let index = 0; index < distance.length; index++) {
    const x = Math.floor(index / d / N);
    const y = Math.floor(index / d) % N;
    const z = index % d;
    assert.equal(forwardDistance(M, N, x, y, z), forward.distance[index]);
    const goal = [BigInt(x), BigInt(y), BigInt(z)];
    const { length, runs } = shortestPlan(periodX, periodY, periodZ, start, goal, claimedDiameter);
    assert.equal(length, BigInt(distance[index]), 'length agrees with BFS');
    assert.ok(runs.length <= 6);
    assert.equal(runs.reduce((sum, [, , count]) => sum + count, 0n), length);
    assert.deepEqual(applySchedule(periodX, periodY, periodZ, start, runs), goal);
  }
  return distance.length;
}

function checkHugePeriods() {
  let total = 0;
  for (const d of [2n, 5n, 10n ** 60n + 31n]) {
    const M = d * (10n ** 100n + 1n);
    const N = d * (10n ** 100n + 3n);
    const start = [M / 3n, N / 5n, 0n];
    const goals = [[M / 2n, N / 2n, d / 2n], [1n, N - 1n, d - 1n], start];
    for (const goal of goals) {
      const { length, runs } = shortestPlan(M, N, d, start, goal);
      const [sx, sy, sz] = start;
      const [gx, gy, gz] = goal;
      const endpoint = [gx - sx, gy - sy, gz - sz - sx * (gy - sy)];
      assert.ok(length <= diameter(M, N, d));
      if (length > 0n) assert.equal(attainable(M, N, d, endpoint, length - 1n), null);
      assert.ok(runs.length <= 6);
      assert.equal(runs.reduce((sum, [, , count]) => sum + count, 0n), length);
      assert.deepEqual(applySchedule(M, N, d, start, runs), goal);
      total++;
    }
  }
  return total;
}

function checkSharpRunCount() {
  const start = [0n, 0n, 0n];
  const goal = [0n, 0n, 11n];
  const { length, runs } = shortestPlan(24n, 24n, 24n, start, goal);
  assert.equal(length, 14n);
  assert.equal(runs.length, 6);
  assert.deepEqual(applySchedule(24n, 24n, 24n, start, runs), goal);

  const commands = [['X', 1], ['X', -1], ['Y', 1], ['Y', -1]];
  function realizable(x, y, z, remaining, blocks, previous) {
    if (remaining === 0) return x === 0 && y === 0 && z === 11;
    if (blocks === 0) return false;
    for (const [id, [axis, direction]] of commands.entries()) {
      if (id === previous) continue;
      for (let count = 1; count <= remaining; count++) {
        const change = direction * count;
        const nextX = axis === 'X' ? (x + 24 + change) % 24 : x;
        const nextY = axis === 'Y' ? (y + 24 + change) % 24 : y;
        const nextZ = axis === 'Y' ? (z + 24 * 14 + change * x) % 24 : z;
        if (realizable(nextX, nextY, nextZ, remaining - count, blocks - 1, id)) {
          return true;
        }
      }
    }
    return false;
  }
  assert.equal(realizable(0, 0, 0, 14, 5, -1), false);
}

function checkSharedCenter(k, modulus) {
  const count = modulus ** (2 * k + 1);
  const strides = Array.from({ length: 2 * k }, (_, i) => modulus ** (i + 1));
  const distance = new Int32Array(count).fill(-1);
  const queue = new Uint32Array(count);
  distance[0] = 0;
  let tail = 1;
  for (let head = 0; head < tail; head++) {
    const index = queue[head];
    const z = index % modulus;
    let x = 0;
    for (const [i, stride] of strides.entries()) {
      const digit = Math.floor(index / stride) % modulus;
      const isXAxis = i % 2 === 0;
      if (isXAxis) x = digit;
      for (const sign of [1, -1]) {
        const nextDigit = (digit + modulus + sign) % modulus;
        const nextZ = isXAxis ? z : (z + modulus + sign * x) % modulus;
        const next = index + (nextDigit - digit) * stride + nextZ - z;
        if (distance[next] >= 0) continue;
        distance[next] = distance[index] + 1;
        queue[tail++] = next;
      }
    }
  }
  assert.equal(tail, count);
  assert.equal(distance[queue[tail - 1]], 2 * k * Math.floor(modulus / 2));
  return count;
}

let cases = 0;
let endpoints = 0;
for (let d = 1; d <= 30; d++) {
  const multipleLimit = d <= 10 ? 3 : 1;
  for (let i = 1; i <= multipleLimit; i++) {
    for (let j = i; j <= multipleLimit; j++) {
      endpoints += checkSmall(i * d, j * d, d);
      cases++;
    }
  }
}
for (const [M, N, d] of [[2, 100, 2], [3, 99, 3], [10, 5, 5], [40, 12, 4]]) {
  endpoints += checkSmall(M, N, d);
  cases++;
}
console.log("Modulus | Lemma 4.1 upper bound | Exact diameter");
for (const m of [8n, 9n, 10n, 12n, 14n, 15n, 16n, 18n]) {
  console.log('%s | %s | %s', String(m), String(m + 2n), String(diameter(m, m, m)));
}
console.log('Checked forward and reversible distances for %d endpoints over %d modular graphs and %d large-period reversible schedules.', endpoints, cases, checkHugePeriods());
checkSharpRunCount();
let sharedCenterStates = 0;
let sharedCenterGraphs = 0;
for (const [k, largestModulus] of [[2, 12], [3, 7], [4, 4]]) {
  for (let m = 2; m <= largestModulus; m++) {
    sharedCenterStates += checkSharedCenter(k, m);
    sharedCenterGraphs++;
  }
}
console.log('Checked %d states across %d shared-center graphs.', sharedCenterStates, sharedCenterGraphs);

function checkGrowthBreakpoints() {
  const layers = [[[0, 0, 0]]];
  const seen = new Set(['0,0,0']);
  for (let i = 0; i < 16; i++) {
    const next = [];
    for (const [x, y, z] of layers[i]) {
      for (const state of [[x + 1, y, z], [x - 1, y, z], [x, y + 1, z + x], [x, y - 1, z - x]]) {
        const key = state.join(',');
        if (seen.has(key)) continue;
        seen.add(key);
        next.push(state);
      }
    }
    layers.push(next);
  }
  for (let m = 2; m <= 64; m++) {
    const projected = new Set();
    const firstCollision = layers.findIndex(layer => layer.some(state => {
      const key = state.map(coordinate => residue(coordinate, m)).join(',');
      if (projected.has(key)) return true;
      projected.add(key);
      return false;
    }));
    assert.equal(firstCollision, Math.min(Math.ceil(m / 2), Math.ceil(Math.sqrt(4 * m))));
  }
  console.log('Checked the first differing sphere coefficient for all 63 moduli from 2 through 64.');
}

checkGrowthBreakpoints();
