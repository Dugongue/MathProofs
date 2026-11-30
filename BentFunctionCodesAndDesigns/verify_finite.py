"""Finite replays for the bent-code proof notes. Python standard library only."""
from collections import Counter, deque
from itertools import combinations, product
from math import gcd
from random import Random


def require(condition, reason):
    if not condition:
        raise RuntimeError(reason)


class Field:
    moduli = {1: 0b11, 2: 0b111, 3: 0b1011, 4: 0b10011, 5: 0b100101,
              6: 0b1000011, 7: 0b10000011, 8: 0b100011011}

    def __init__(self, m):
        self.m = m
        self.size = 1 << m
        self.modulus = self.moduli[m]

    def mul(self, x, y):
        answer = 0
        while y:
            if y & 1:
                answer ^= x
            y >>= 1
            x <<= 1
            if x & self.size:
                x ^= self.modulus
        return answer

    def pow(self, x, power):
        answer = 1
        while power:
            if power & 1:
                answer = self.mul(answer, x)
            x = self.mul(x, x)
            power >>= 1
        return answer

    def trace(self, x):
        answer = 0
        for _ in range(self.m):
            answer ^= x
            x = self.mul(x, x)
        require(answer in (0, 1), "field trace escaped the prime field")
        return answer

    def inv(self, x):
        require(x != 0, "inverse of zero")
        return self.pow(x, self.size - 2)


def span(basis):
    result = {0}
    for v in basis:
        result |= {u ^ v for u in result}
    return result


def xor_all(items):
    answer = 0
    for item in items:
        answer ^= item
    return answer


def linear_rank(vectors):
    pivots = {}
    for original in vectors:
        vector = original
        while vector:
            i = vector.bit_length() - 1
            if i in pivots:
                vector ^= pivots[i]
            else:
                pivots[i] = vector
                break
    return len(pivots)


def deep_holes(sources, bits):
    distance = [-1] * (1 << bits)
    queue = deque(set(sources))
    for value in queue:
        distance[value] = 0
    directions = [1 << k for k in range(bits)]
    while queue:
        value = queue.popleft()
        for direction in directions:
            neighbour = value ^ direction
            if distance[neighbour] == -1:
                distance[neighbour] = distance[value] + 1
                queue.append(neighbour)
    radius = max(distance)
    return {i for i, depth in enumerate(distance) if depth == radius}, radius


def check_metric_regularity():
    for m in (1, 2):
        field = Field(m)
        length = field.size ** 2
        affine_rows = [(1 << length) - 1]
        affine_rows.extend(sum(((point >> i) & 1) << point
                               for point in range(length))
                           for i in range(2 * m))
        for coefs in [()] + ([(u,) for u in range(1, field.size)] if m == 2 else []):
            rows = affine_rows + [
                sum(field.trace(field.mul(u, field.mul(point >> m, point & (field.size - 1)))) << point
                    for point in range(length))
                for u in coefs
            ]
            code = span(rows)
            holes, radius = deep_holes(code, length)
            double, second_radius = deep_holes(holes, length)
            require(radius == second_radius == (length - field.size) // 2,
                    "unexpected radius")
            require(double == code, "metric regularity failed")
        print(f"Metric regularity: every proper coefficient space over GF({field.size}).")

    for m in (2, 3, 4):
        field = Field(m)
        q = field.size
        ratios = [[field.mul(v, field.inv(y)) for v in range(q)] for y in range(1, q)]
        for columns in product(range(q), repeat=m):
            values = [xor_all(columns[i] for i in range(m) if y >> i & 1)
                      for y in range(1, q)]
            rank = linear_rank(table[value] for table, value in zip(ratios, values))
            is_scalar = all(col == field.mul(columns[0], 1 << i)
                            for i, col in enumerate(columns))
            require((rank < m) == is_scalar, "proper ratio span agrees only with scalars")
        print(f"Ratio-span lemma: all {q**m} linear maps over GF({q}).")


def switch_case(field, coefs, cross, x_basis):
    m = field.m
    q = field.size
    x_span = span(x_basis)
    pair = lambda x, y: field.trace(field.mul(cross, field.mul(x, y)))
    valid_y = [y for y in range(q)
               if all(field.trace(field.mul(c, field.mul(x, y))) == 0
                      for c in coefs for x in x_basis)]
    y0 = next(y for y in valid_y if [pair(x, y) for x in x_basis] == [1, 0])
    y1 = next(y for y in valid_y if [pair(x, y) for x in x_basis] == [0, 1])
    y_span = span((y0, y1))
    h = {(x << m) ^ y for x in x_span for y in y_span}
    base = Field(2)

    def direction(multiplier, switched):
        rows = []
        for z in (1, 2):
            output = base.mul(multiplier, z) ^ (2 if switched and z == 2 else 0)
            # In these bases the perfect pairing is the ordinary binary dot product.
            # Convert the output from trace coordinates to the dot dual coordinates.
            y = xor_all(vec for zr, vec in ((1, y0), (2, y1))
                        if base.trace(base.mul(zr, output)))
            rows.append((x_basis[z >> 1] << m) ^ y)
        return tuple(sorted((rows[0], rows[1], rows[0] ^ rows[1])))

    removed = {direction(multiplier, False) for multiplier in range(4)}
    added = {direction(multiplier, True) for multiplier in range(4)}

    def polar(coef, a, b):
        cross_difference = field.mul(a >> m, b & (q - 1)) ^ field.mul(b >> m, a & (q - 1))
        return field.trace(field.mul(coef, cross_difference))

    def isotropic(coefficients, a, b):
        return all(polar(coef, a, b) == 0 for coef in coefficients)

    for a, b, _ in removed:
        require(isotropic(coefs + (cross,), a, b), "invalid removed direction")
    for a, b, _ in added:
        require(isotropic(coefs, a, b) and polar(cross, a, b), "invalid added direction")
    counts = Counter()
    for a in range(1, q*q):
        for b in range(a+1, q*q):
            c = a ^ b
            if b >= c:
                continue
            direction_key = (a, b, c)
            if direction_key in added or (direction_key not in removed
                                          and isotropic(coefs + (cross,), a, b)):
                counts.update(direction_key)
    expected = (1 << (2*m-len(coefs)-2)) - 1
    require(all(counts[a] == expected for a in range(1, q*q)), "pair counts are not constant")
    a, b, _ = min(removed)
    d = next(p for p in range(1, q*q) if p not in h and isotropic(coefs + (cross,), a, p))
    require(isotropic(coefs + (cross,), a, b ^ d), "second witness direction")
    require(({0, a, d, a ^ d} ^ {d, a ^ d, b, a ^ b}) == {0, a, b, a ^ b},
            "weight-four dependency failed")
    print(f"Switch: every pair direction checked for m={m}, s={len(coefs)}; lambda={expected}.")


def check_switches():
    switch_case(Field(4), (1,), 4, (1, 2))
    field = Field(4)
    subfield = [a for a in range(1, 16) if field.pow(a, 4) == a]
    switch_case(field, (1, subfield[1]), 2, (1, subfield[1]))
    switch_case(Field(5), (1, 2), 8, (1, 2))


def dot(a, b):
    return (a & b).bit_count() & 1


def walsh(signs):
    result = list(signs)
    stride = 1
    while stride < len(result):
        for start in range(0, len(result), 2*stride):
            for i in range(start, start+stride):
                u, v = result[i], result[i+stride]
                result[i], result[i+stride] = u+v, u-v
        stride *= 2
    return result


def check_zero_offset():
    size = 32

    def permutation(y, transpose):
        b, c = y & 7, y >> 3
        y_offset = (c << 1 if b & 1 else 0) if transpose else dot(b >> 1, c)
        return ((b ^ y_offset) | (c << 3))

    pi = [permutation(y, False) for y in range(size)]
    phi = [permutation(y, True) for y in range(size)]
    require(len(set(pi)) == len(set(phi)) == size, "counterexample permutations")
    for x, y in product(range(size), repeat=2):
        xp, yp = ((x & ~7) | (y & 7)), ((y & ~7) | (x & 7))
        require(dot(x, pi[y]) == dot(xp, phi[yp]), "bent linear equivalence")
    for table, expected in ((pi, 1), (phi, 2)):
        linear = [table[1 << i] ^ table[0] for i in range(5)]
        residuals = [table[y] ^ table[0] ^ xor_all(linear[i] for i in range(5) if y >> i & 1)
                     for y in range(size)]
        require(linear_rank(residuals) == expected, "nonlinear component rank")
        signs = [(-1)**dot(x, table[y]) for x, y in product(range(size), repeat=2)]
        require(all(abs(value) == size for value in walsh(signs)), "not bent")
    print("Zero-offset counterexample: all inputs, both Walsh spectra, and both component ranks checked.")


def check_translation_design():
    field = Field(2)
    mult = field.mul
    points = list(product(range(4), repeat=3))

    def cubic(y):
        return mult(mult(y[0], y[1]), y[2])

    def gradient(y):
        return (mult(y[1], y[2]), mult(y[0], y[2]), mult(y[0], y[1]))

    for y, v in product(points, repeat=2):
        slope = [a ^ b for a, b in zip(gradient(y), gradient(v))]
        total = tuple(a ^ b for a, b in zip(y, v))
        require(xor_all(mult(a, b) for a, b in zip(slope, total)) == cubic(total),
                "translation design gradient identity")
    print("Graph translation design: all 4096 slope identities over GF(4).")


def check_dual_generation():
    rng = Random(31)
    for m in (2, 3, 4):
        q = 1 << m
        field = Field(m)
        for ell in range(1, m+1):
            for sample in range(2):
                pi = list(range(q))
                rng.shuffle(pi)
                offsets = [rng.randrange(q) for _ in range(q)]
                graph = [(point, (field.mul(point >> m, pi[point & (q-1)])
                                  ^ offsets[point & (q-1)]) & ((1 << ell)-1))
                         for point in range(q*q)]
                rows = []
                for i in range(len(graph)):
                    x, f = graph[i]
                    for direction in range(1, len(graph)):
                        y = i ^ direction
                        if y <= i:
                            continue
                        a, g = graph[y]
                        rows.append(((x ^ a, f ^ g), (1 << i) ^ (1 << y)))
                representatives = {}
                relations = []
                for colour, pair_vector in rows:
                    if colour in representatives:
                        relations.append(pair_vector ^ representatives[colour])
                    else:
                        representatives[colour] = pair_vector
                require(linear_rank(relations) == q*q - 2*m - ell - 1,
                        "vanishing-flat dual rank")
    print("Vanishing-flat generation: exact binary ranks in all 18 sampled parameter cases.")


def check_burnside():
    for m in range(2, 9):
        field = Field(m)
        q = field.size
        domain = set(range(2, q))
        representatives = 0
        while domain:
            r = next(iter(domain))
            orbit = set()
            for j in range(m):
                s = field.pow(r, 1 << j)
                u, v = field.inv(s), field.inv(s ^ 1)
                orbit.update((s, s ^ 1, u, u ^ 1, v, v ^ 1))
            domain.difference_update(orbit)
            representatives += 1
        numerator = 0
        for j in range(m):
            g = gcd(j, m)
            order = m // g
            triple = (1 << g)+1 if order % 3 == 0 else (2 if m % 2 == j % 2 == 0 else 0)
            numerator += (1 << g)-2 + 3*((1 << g) if order % 2 == 0 else 0) + 2*triple
        require(6*m*representatives == numerator, "Burnside formula")
    print("Two-output orbit formula: every ratio over GF(4) through GF(256).")


if __name__ == "__main__":
    check_zero_offset()
    check_translation_design()
    check_dual_generation()
    check_burnside()
    check_switches()
    check_metric_regularity()
