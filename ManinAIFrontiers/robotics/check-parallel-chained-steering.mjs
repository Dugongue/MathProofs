import assert from 'node:assert/strict';

const moves = [];
for (const dx of [-1, 0, 1]) {
  for (const dy of [-1, 0, 1]) {
    moves.push([dx, dy, 0]);
    if (dx && dy) moves.push([dx, dy, dx * dy]);
  }
}

function areaLimit(n) {
  return Math.max(0, Math.floor(n * n / 8 + n / 2 - n % 2));
}

function fullHorizon(m) {
  if (m === 1) return 0;
  if (m === 4 || m === 5) return 4;
  return Math.floor(m / 2) + 1;
}

function checkModularGraph(m) {
  const states = m ** 3;
  const distance = new Int16Array(states).fill(-1);
  const queue = new Uint32Array(states);
  let tail = 1;
  distance[0] = 0;
  for (let head = 0; head < tail; head++) {
    const index = queue[head];
    const x = Math.floor(index / m / m);
    const y = Math.floor(index / m) % m;
    const z = index % m;
    for (const [dx, dy, dz] of moves) {
      const next = (((x + m + dx) % m) * m + (y + m + dy) % m) * m
        + (z + 2 * m + x * dy + dz) % m;
      if (distance[next] >= 0) continue;
      distance[next] = distance[index] + 1;
      queue[tail++] = next;
    }
  }
  assert.equal(tail, states);
  assert.equal(distance[queue[tail - 1]], fullHorizon(m));
  for (let z = 0; z < m; z++) {
    const demand = Math.min(z, m - z);
    let expected = 0;
    while (areaLimit(expected) < demand) expected++;
    assert.equal(distance[z], expected, 'individual center distance');
  }
  return states;
}

function checkCentralMaximum(maxSlots) {
  const side = 2 * maxSlots + 1;
  const center = maxSlots * side + maxSlots;
  const absent = -1_000_000;
  let values = new Int32Array(side * side).fill(absent);
  values[center] = 0;
  for (let n = 1; n <= maxSlots; n++) {
    const nextValues = new Int32Array(side * side).fill(absent);
    for (let x = 1 - n; x < n; x++) {
      for (let y = 1 - n; y < n; y++) {
        const index = center + x * side + y;
        const z = values[index];
        if (z === absent) continue;
        for (const [dx, dy, dz] of moves) {
          const next = index + dx * side + dy;
          nextValues[next] = Math.max(nextValues[next], z + x * dy + dz);
        }
      }
    }
    values = nextValues;
    assert.equal(values[center], areaLimit(n), 'exact integral central maximum');
  }
}

function checkSmallIntegralFibers(maxSlots) {
  const side = 2 * maxSlots + 1;
  const center = maxSlots * side + maxSlots;
  let fibers = new Map([[center, new Set([0])]]);
  for (let n = 1; n <= maxSlots; n++) {
    const nextFibers = new Map();
    for (const [index, areas] of fibers) {
      const x = Math.floor(index / side) - maxSlots;
      for (const [dx, dy, dz] of moves) {
        const next = index + dx * side + dy;
        if (!nextFibers.has(next)) nextFibers.set(next, new Set());
        const nextAreas = nextFibers.get(next);
        for (const z of areas) nextAreas.add(z + x * dy + dz);
      }
    }
    fibers = nextFibers;
    const centered = fibers.get(center);
    assert.equal(centered.size, 2 * areaLimit(n) + 1);
    for (let z = -areaLimit(n); z <= areaLimit(n); z++) assert.ok(centered.has(z));
    if (n < 4) continue;
    for (let a = 0; a < n; a++) {
      for (let b = 0; b <= a; b++) {
        const areas = [...fibers.get(center + a * side + b)].sort((x, y) => x - y);
        let longest = 1;
        let consecutive = 1;
        for (let j = 1; j < areas.length; j++) {
          consecutive = areas[j] === areas[j - 1] + 1 ? consecutive + 1 : 1;
          longest = Math.max(longest, consecutive);
        }
        assert.ok(longest >= 2 * n - 1, 'guaranteed area width');
      }
    }
  }
}

let states = 0;
for (let m = 1; m <= 60; m++) states += checkModularGraph(m);
checkCentralMaximum(100);
checkSmallIntegralFibers(10);
console.log('Checked %d modular states over 60 moduli, exact central maxima through 100 slots, and complete integral fibers through 10 slots.', states);
