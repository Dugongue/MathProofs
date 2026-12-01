import assert from 'node:assert/strict';

const moves = [[1, 0], [-1, 0], [0, 1], [0, -1]];

function mod(a, m) {
  return ((a % m) + m) % m;
}

function centralHorizon(m) {
  return 2 * Math.ceil(2 * Math.sqrt(Math.floor(m / 2)));
}

function saturationRadius(m) {
  return m === 1 ? 0 : Math.max(Math.floor(m / 2) + 3, centralHorizon(m));
}

function sparseDeficit(m, n) {
  const R = Math.min(Math.floor((n - 1) / 2), Math.ceil(2 * (m - 1) / n));
  let deficit = 0;
  for (let r = 0; r <= R; r++) {
    deficit += (4 * r + 4) * Math.max(0, m - 1 - (n - r) * r);
    deficit += 4 * r * Math.max(0, m - 1 - (n - r) * (r - 1));
  }
  return deficit;
}

function lateProjection(m, n) {
  const k = Math.max(0, 2 * Math.floor(m / 2) - n);
  if (k === 0) return m * m;
  const complement = m % 2 ? 2 * k * (k + 1) : 2 * k * (k - 1) + 1;
  return m * m - complement;
}

function transitionDeficit(m, n) {
  const h = Math.floor(m / 2);
  const deficits = m % 2 ? [32 * h + 144, 24 * h + 80, 24, 0]
    : [28 * h + 98, 12 * h + 46, 12, 0];
  return deficits[n - h];
}

function breadthFirstHistograms(m) {
  const states = m ** 3;
  const distance = new Int16Array(states).fill(-1);
  const queue = new Uint32Array(states);
  const sphere = [1];
  let tail = 1;
  distance[0] = 0;
  for (let head = 0; head < tail; head++) {
    const index = queue[head];
    const x = Math.floor(index / m / m);
    const y = Math.floor(index / m) % m;
    const z = index % m;
    for (const [dx, dy] of moves) {
      const next = (((x + m + dx) % m) * m + (y + m + dy) % m) * m
        + (z + m + dy * x) % m;
      if (distance[next] >= 0) continue;
      const radius = distance[index] + 1;
      distance[next] = radius;
      queue[tail++] = next;
      sphere[radius] = (sphere[radius] ?? 0) + 1;
    }
  }
  assert.equal(tail, states);
  const center = distance.subarray(0, m);
  assert.equal(Math.max(...center), centralHorizon(m));
  const volume = [];
  for (const [r, size] of sphere.entries()) volume[r] = (volume[r - 1] ?? 0) + size;
  const horizontal = [0];
  for (let x = 0; x < m; x++) {
    for (let y = 0; y < m; y++) {
      const radius = Math.min(x, m - x) + Math.min(y, m - y);
      horizontal[radius] = (horizontal[radius] ?? 0) + 1;
    }
  }
  const projection = [];
  for (const [r, size] of horizontal.entries()) projection[r] = (projection[r - 1] ?? 0) + size;
  return { volume, projection };
}

function integralBalls(maxRadius) {
  const points = [[0, 0, 0]];
  const seen = new Set(['0,0,0']);
  const lengths = [1];
  let head = 0;
  for (let radius = 1; radius <= maxRadius; radius++) {
    const end = points.length;
    for (; head < end; head++) {
      const [x, y, z] = points[head];
      for (const [dx, dy] of moves) {
        const point = [x + dx, y + dy, z + x * dy];
        const key = point.join(',');
        if (seen.has(key)) continue;
        seen.add(key);
        points.push(point);
      }
    }
    lengths.push(points.length);
  }
  return { points, lengths };
}

function fullLocalSum(m, n) {
  let volume = 0;
  for (let a = 0; a <= n; a++) {
    for (let b = 0; a + b <= n; b++) {
      const spare = Math.floor((n - a - b) / 2);
      const total = a + b + spare;
      const first = Math.min(total - b, Math.max(a, Math.floor(total / 2)));
      const upper = first * (total - first);
      const signs = (a ? 2 : 1) * (b ? 2 : 1);
      volume += signs * Math.min(m, 2 * upper - a * b + 1);
    }
  }
  return volume;
}

const cases = [];
let states = 0;
let sparseBfsChecks = 0;
let transitionChecks = 0;
for (let m = 1; m <= 60; m++) {
  const { volume, projection } = breadthFirstHistograms(m);
  cases[m] = volume;
  states += m ** 3;
  let lastDeficient = -1;
  for (const [n, size] of volume.entries()) {
    const horizontal = projection[n] ?? m * m;
    if (size !== m * horizontal) lastDeficient = n;
    if (n >= saturationRadius(m)) {
      assert.equal(horizontal, lateProjection(m, n));
      assert.equal(size, m * horizontal);
    }
    if (m > 1 && n >= centralHorizon(m) && n < m / 2) {
      assert.equal(m * (2 * n * n + 2 * n + 1) - sparseDeficit(m, n), size);
      sparseBfsChecks++;
    }
    const h = Math.floor(m / 2);
    if (h >= 20 && h <= n && n <= h + 3) {
      assert.equal(m * horizontal - size, transitionDeficit(m, n));
      transitionChecks++;
    }
  }
  assert.equal(lastDeficient + 1, saturationRadius(m));
  for (let n = 8; n <= m; n++) assert.ok((volume[n] ?? m ** 3) >= n ** 3);
  if (m >= 8) assert.equal(volume[m] ?? m ** 3, m ** 3);
}

const { points, lengths } = integralBalls(7);
const minimum = [1, 5, 25, 59, 123, 211, 341];
let smallCases = 0;
for (let n = 1; n <= 7; n++) {
  let least = Infinity;
  const cutoff = 1 + Math.max(2 * n, 2 * Math.floor(n * n / 4));
  for (let m = n; m <= cutoff; m++) {
    const residues = new Set(points.slice(0, lengths[n])
      .map((point) => point.map((coordinate) => mod(coordinate, m)).join(',')));
    assert.equal(residues.size, cases[m][n] ?? m ** 3);
    if (m === cutoff) assert.equal(residues.size, lengths[n]);
    least = Math.min(least, residues.size);
    smallCases++;
  }
  assert.equal(least, minimum[n - 1]);
  assert.equal(cases[n][n] ?? n ** 3, least);
}

let largeChecks = 0;
for (const m of [101, 160, 257, 513, 1000, 2000]) {
  for (const n of new Set([centralHorizon(m), Math.floor(m / 4),
    Math.floor(m / 3), Math.ceil(m / 2) - 1])) {
    if (n < centralHorizon(m) || n >= m / 2) continue;
    assert.equal(m * (2 * n * n + 2 * n + 1) - sparseDeficit(m, n), fullLocalSum(m, n));
    largeChecks++;
  }
}

console.log('Checked %d states over 60 moduli, %d small-radius cases by integral projection, %d sparse-deficit BFS comparisons, %d transition radii and %d larger full-fiber sums.', states, smallCases, sparseBfsChecks, transitionChecks, largeChecks);
