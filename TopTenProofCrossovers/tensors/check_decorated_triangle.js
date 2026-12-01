function requireEqual(actual, expected, message) {
  if (actual !== expected) throw new Error(message);
}

function matrix(n, entry) {
  return Array.from({ length: n }, (_, i) =>
    Array.from({ length: n }, (_, j) => BigInt(entry(i, j)))
  );
}

function multiply(left, right) {
  return matrix(left.length, (i, j) =>
    left[i].reduce((value, term, k) => value + term * right[k][j], 0n)
  );
}

function rank(input) {
  const a = input.map((row) => row.slice());
  let next = 0;
  for (let col = 0; col < a[0].length && next < a.length; col++) {
    const pivot = a.findIndex((row, i) => i >= next && row[col] !== 0n);
    if (pivot < 0) continue;
    [a[next], a[pivot]] = [a[pivot], a[next]];
    for (let i = next + 1; i < a.length; i++) {
      const scale = a[i][col];
      if (scale === 0n) continue;
      for (let j = col + 1; j < a[i].length; j++) {
        a[i][j] = a[next][col] * a[i][j] - scale * a[next][j];
      }
      a[i][col] = 0n;
    }
    next++;
  }
  return next;
}

function checkBorderWitness(m) {
  const n = m * m;
  const identity = matrix(n, (i, j) => Number(i === j));
  const kronecker = matrix(n, (i, j) =>
    Number(Math.floor(i / m) === 0 && Math.floor(j / m) === 1 && i % m === j % m)
  );
  const boundaryPencil = (t) => matrix(n, (i, j) => {
    if (Math.floor(i / m) !== Math.floor(j / m) || i % m !== 0 || j % m !== 1) return 0n;
    return i < m ? 1n : t;
  });
  for (const t of [-3n, 1n, 2n]) {
    const scaledPermutation = matrix(n, (i, j) => {
      const permuted = (i % m) * m + Math.floor(i / m);
      if (j !== permuted) return 0n;
      return i >= m && i % m === 0 ? t : 1n;
    });
    const left = multiply(boundaryPencil(t), scaledPermutation);
    const right = multiply(scaledPermutation, kronecker);
    requireEqual(String(left), String(right), "Kronecker equivalence");
    requireEqual(rank(scaledPermutation), n, "invertible change of basis");
    requireEqual(rank(boundaryPencil(t)), m, "regular family ranks");
  }
  requireEqual(rank(identity), n, "fixed invertible first slice");
  requireEqual(rank(boundaryPencil(0n)), 1, "rank-one excluded second slice");
}

function checkPath(m, centerSize) {
  const value = (x, y, z) => BigInt(((x + 3) * (y + 1) * 17 + (z + 2) * 7) % 37 - 18);
  const leftCore = (x, a, c) => BigInt(Number(x === a && c === 0));
  const centerCore = (y, a, b) => value(a, y, b);
  const rightCore = (z, b, c) => BigInt(Number(z === b && c === 0));
  for (let x = 0; x < m; x++) {
    for (let y = 0; y < centerSize; y++) {
      for (let z = 0; z < m; z++) {
        let actual = 0n;
        for (let a = 0; a < m; a++) {
          for (let b = 0; b < m; b++) {
            for (let c = 0; c < m; c++) {
              actual += leftCore(x, a, c) * centerCore(y, a, b) * rightCore(z, b, c);
            }
          }
        }
        requireEqual(actual, value(x, y, z), "all path entries recovered");
      }
    }
  }
}

for (let m = 2; m <= 6; m++) {
  checkBorderWitness(m);
  checkPath(m, m);
  checkPath(m, m * m);
}
console.log("Triangle replay passed for widths 2–6, three nonzero specializations per width, and both path dimensions.");

function commutantDimension(slices) {
  const n = slices[0].length;
  const equations = [];
  for (const p of slices) {
    for (let i = 0; i < n; i++) {
      for (let j = 0; j < n; j++) {
        const row = Array(2 * n * n).fill(0n);
        for (let k = 0; k < n; k++) {
          row[i * n + k] = p[k][j];
          row[n * n + k * n + j] = -p[i][k];
        }
        equations.push(row);
      }
    }
  }
  return 2 * n * n - rank(equations);
}

function checkSingularTuples(b) {
  const edges = [[0, 1], [0, 2], [1, 2]];
  const q = edges.map(([u, v]) => matrix(3, (i, j) =>
    Number(i === u && j === v) - Number(i === v && j === u)
  ));
  const zero = matrix(3, () => 0);
  const diagonal = (blocks) => matrix(3 * blocks.length, (i, j) => {
    if (Math.floor(i / 3) !== Math.floor(j / 3)) return 0n;
    return blocks[Math.floor(i / 3)][i % 3][j % 3];
  });
  const common = q.map((p) => diagonal(Array(b).fill(p)));
  const n = 3 * b;
  const repeated = [...common, diagonal(Array(b).fill(zero))];
  const split = [...common, diagonal([q[0], ...Array(b - 1).fill(zero)])];
  for (const tuple of [repeated, split]) {
    const horizontal = Array.from({ length: n }, (_, i) => tuple.flatMap((p) => p[i]));
    requireEqual(rank(horizontal), n, 'saturated column support');
    requireEqual(rank(tuple.flat()), n, 'saturated row support');
    for (const c of [[1n, 1n, 1n, 1n], [2n, 3n, -5n, 7n], [0n, 1n, 0n, 0n]]) {
      const combination = matrix(n, (i, j) => tuple.reduce((v, p, k) => v + c[k] * p[i][j], 0n));
      requireEqual(rank(combination) < n, true, 'sample combination singular');
    }
  }
  requireEqual(commutantDimension(q), 1, 'scalar endomorphisms');
  requireEqual(commutantDimension(repeated), b * b, 'repeated representation');
  requireEqual(commutantDimension(split), 1 + (b - 1) ** 2, 'nonrepeated representation');
}

for (const b of [2, 3, 4]) checkSingularTuples(b);
console.log('Saturated singular exact and nonexact commutant checks passed for widths 2, 3, and 4.');
