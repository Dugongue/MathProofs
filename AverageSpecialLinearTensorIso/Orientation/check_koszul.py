from itertools import combinations, permutations


class BinaryField:
    def __init__(self):
        self.q = 1 << 13
        self.polynomial = self.q | 0b11011
        self.log = [-1] * self.q
        self.antilog = [0] * (2 * self.q - 2)
        value = 1
        for exponent in range(self.q - 1):
            assert self.log[value] == -1
            self.log[value] = exponent
            self.antilog[exponent] = value
            self.antilog[exponent + self.q - 1] = value
            value <<= 1
            if value & self.q:
                value ^= self.polynomial
        assert value == 1

    def mul(self, a, b):
        return self.antilog[self.log[a] + self.log[b]] if a and b else 0

    def sub(self, a, b):
        return a ^ b

    def inv(self, a):
        return self.antilog[self.q - 1 - self.log[a]]

    def power(self, a, k):
        return self.antilog[self.log[a] * k % (self.q - 1)]


class PrimeField:
    q = 65521

    def mul(self, a, b):
        return a * b % self.q

    def sub(self, a, b):
        return (a - b) % self.q

    def inv(self, a):
        return pow(a, -1, self.q)

    def power(self, a, k):
        return pow(a, k, self.q)


def determinant(matrix, field):
    m = len(matrix)
    det = 1
    for j in range(m):
        i = next((i for i in range(j, m) if matrix[i][j]), None)
        if i is None:
            return 0
        if i != j:
            matrix[i], matrix[j] = matrix[j], matrix[i]
            det = field.sub(0, det)
        det = field.mul(det, matrix[j][j])
        inverse = field.inv(matrix[j][j])
        for i in range(j + 1, m):
            scalar = field.mul(matrix[i][j], inverse)
            if scalar:
                for k in range(j + 1, m):
                    matrix[i][k] = field.sub(matrix[i][k], field.mul(scalar, matrix[j][k]))
    return det


def sparse_rank(rows, field):
    echelon = {}
    for row in rows:
        while row:
            col = min(row)
            coeff = row[col]
            if col not in echelon:
                inverse = field.inv(coeff)
                echelon[col] = {k: field.mul(v, inverse) for k, v in row.items()}
                break
            for k, v in echelon[col].items():
                new = field.sub(row.get(k, 0), field.mul(coeff, v))
                if new:
                    row[k] = new
                elif k in row:
                    del row[k]
    return len(echelon)


def unmatched(n, demands, direction=1):
    total = 0
    best = 0
    index = None
    for k in range(n):
        v = (direction * k) % n
        total += 1 if v in demands else -1
        if total < best:
            best = total
            index = v
    assert total == -1
    return index


def check(m):
    n = 2 * m + 1
    vertices = set(range(n))
    rows = list(combinations(range(n), m))
    cols = list(combinations(range(n), m + 1))
    col_idx = {col: j for j, col in enumerate(cols)}
    images = set()
    blocks = []
    for I in rows:
        U = sorted(vertices.difference(I))
        u = unmatched(n, I)
        J_star = tuple(sorted((*I, u)))
        images.add(J_star)
        assert unmatched(n, vertices.difference(J_star), direction=-1) == u
        minimum_by_omission = {}
        for v in U:
            supply = [node for node in U if node != v]
            def weight(perm):
                edges = [(i - j) % n for j, i in zip(I, perm)]
                return sum(edges), sum(k*k for k in edges)
            weights = [weight(perm) for perm in permutations(supply)]
            minimum_by_omission[v] = min(weights), weights.count(min(weights))
        target, multiplicity = minimum_by_omission[u]
        assert multiplicity == 1
        for v in U:
            if v != u:
                assert minimum_by_omission[v][0][0] == target[0] + n - (v - u) % n
        blocks.append((I, U))
    assert len(images) == len(rows) == len(cols)

    L = m * (n - 1)**2 + 1
    results = []
    for field in (BinaryField(), PrimeField()):
        for t in range(2, 17):
            powers = {d: field.power(t, L*d + d*d) for d in range(1, n)}
            matrix = []
            for I, U in blocks:
                row = {}
                for k, u in enumerate(U):
                    minor = [[powers[(i-j) % n] for j in I] for i in U if i != u]
                    value = determinant(minor, field)
                    if k % 2:
                        value = field.sub(0, value)
                    if value:
                        row[col_idx[tuple(sorted((*I, u)))]] = value
                matrix.append(row)
            rank = sparse_rank(matrix, field)
            if rank == len(rows):
                results.append((field.q, t, rank))
                break
        else:
            raise AssertionError((m, field.q))
    print(f"m={m} incidence={len(rows)} tropical bijection and unique minors PASS finite ranks {results}")


for m in range(1, 6):
    check(m)
