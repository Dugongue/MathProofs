from functools import cache
from fractions import Fraction
from itertools import combinations
from math import gcd


def det(u, v):
    return u[0] * v[1] - u[1] * v[0]


def area(p, q, r):
    return det((q[0] - p[0], q[1] - p[1]), (r[0] - p[0], r[1] - p[1]))


def calibration_grid():
    points = {}
    observations = []

    def put(label, point):
        points[label] = point

    def observe(p, q, r, value=0):
        assert len({p, q, r}) == 3
        observations.append((p, q, r, value))

    for a in range(-2, 3):
        put(('X', a), (a, 0))
        put(('Y', a), (0, a))
    O, E, F = ('X', 0), ('X', 1), ('Y', 1)
    del points[('Y', 0)]
    xs = dict(zip(range(-2, 3), [('X', a) for a in range(-2, 3)]))
    ys = dict(zip(range(-2, 3), [('Y', -2), ('Y', -1), O, F, ('Y', 2)]))
    observe(O, E, F, 1)
    for a in (-2, -1, 2):
        observe(O, E, xs[a])
        observe(O, F, ys[a])
    for a in (-2, -1, 1):
        observe(F, xs[a], xs[a + 1], 1)
        observe(E, ys[a + 1], ys[a], 1)
    put('I', (1, 1))
    put('J', (1, 2))
    put('K', (2, 1))
    for p, q, r in [(O, 'I', F), (O, E, 'I'), (O, 'J', F),
                    (F, 'I', 'J'), (O, E, 'K'), (E, 'K', 'I')]:
        observe(p, q, r, 1)
    assert len(points) == 12 and sum(value for *_, value in observations) == 13
    return points, observations, xs, ys


def build_area_instance(wires, gates):
    points, observations, xs, ys = calibration_grid()
    O, E, F = xs[0], xs[1], ys[1]
    vertical = ((O, F), (E, 'I'), (xs[2], 'K'))
    horizontal = ((O, E), (F, 'I'), (ys[2], 'J'))

    def pin_line(line, vertex):
        observations.append((*line, vertex, 0))

    def wire(name, value):
        P, R, S, Q, T, W, D = [(name, letter) for letter in 'PRSQTWD']
        points.update({P: (value, 0), R: (value, 1), S: (2 * value, 2),
                       Q: (0, value), T: (1, value), W: (2, 2 * value),
                       D: (value, value)})
        for i, label in enumerate((P, R, S)):
            pin_line(horizontal[i], label)
        for i, label in enumerate((Q, T, W)):
            pin_line(vertical[i], label)
        for p, q, r in [(ys[-2], P, S), (O, S, R), (xs[-2], Q, W),
                        (O, W, T), (P, R, D), (Q, T, D), (O, 'I', D)]:
            observations.append((p, q, r, 0))

    def multiply(x, y_location, z, identity):
        mixed = ('mixed', identity)
        points[mixed] = (points[x, 'P'][0], points[z, 'Q'][1])
        pin_line(((x, 'P'), (x, 'R')), mixed)
        pin_line(((z, 'Q'), (z, 'T')), mixed)
        observations.append((O, mixed, y_location, 0))

    for name, value in wires.items():
        wire(name, value)
    for i, (operation, *arguments) in enumerate(gates):
        if operation == 'multiply':
            x, y, z = arguments
            multiply(x, (y, 'T'), z, i)
        elif operation == 'add':
            x, y, z = arguments
            u = ('double', i)
            wire(u, 2 * wires[x])
            multiply(x, 'J', u, i)
            observations.append(((u, 'P'), (y, 'S'), (z, 'R'), 0))
        elif operation == 'equal':
            x, y = arguments
            pin_line((F, (x, 'P')), (y, 'P'))
        else:
            x, constant = arguments
            pin_line(vertical[constant], (x, 'P'))
    assert all(len({p, q, r}) == 3 for p, q, r, _ in observations)
    return points, observations


def check_areas(points, observations, modulus=None):
    for p, q, r, value in observations:
        error = area(points[p], points[q], points[r]) - value
        if modulus is not None:
            error %= modulus
        if error:
            return False
    return True


def combine_residues(a, m, b, n):
    if n == 1:
        return a % m
    return (a + m * ((b - a) * pow(m, -1, n) % n)) % (m * n)


def mask_instance(t):
    values = {'t': t, '1': 1, '2': 2, '3': 3, 'u': 2 * t,
              'v': 3 * t, 'a': 2 * t - 1, 'b': 3 * t - 1,
              'c': (2 * t - 1) * (3 * t - 1)}
    gates = [('pin', '1', 1), ('add', '1', '1', '2'), ('add', '2', '1', '3'),
             ('multiply', '2', 't', 'u'), ('multiply', '3', 't', 'v'),
             ('add', 'a', '1', 'u'), ('add', 'b', '1', 'v'),
             ('multiply', 'a', 'b', 'c'), ('pin', 'c', 0)]
    return build_area_instance(values, gates)


def check_area_programs():
    cases = 0
    for x in range(-5, 6):
        for y in range(-5, 6):
            values = {'x': x, 'y': y, 'xcopy': x, 'plus': x + y, 'times': x * y}
            gates = [('equal', 'x', 'xcopy'), ('add', 'x', 'y', 'plus'),
                     ('multiply', 'xcopy', 'y', 'times')]
            assert check_areas(*build_area_instance(values, gates))
            values['times'] += 1
            assert not check_areas(*build_area_instance(values, gates))
            cases += 2
    assert check_areas(*mask_instance(Fraction(1, 2)))
    assert check_areas(*mask_instance(Fraction(1, 3)))
    translations = {}
    for m in range(2, 129):
        two_part = m & -m
        odd_part = m // two_part
        t_two = pow(3, -1, two_part) if two_part > 1 else 0
        t_odd = pow(2, -1, odd_part) if odd_part > 1 else 0
        t = combine_residues(t_two, two_part, t_odd, odd_part)
        translations[m] = t
        assert check_areas(*mask_instance(t), modulus=m)
    for n, x in translations.items():
        for m, y in translations.items():
            if n % m == 0:
                assert x % m == y
    return cases, len(translations)


@cache
def triangulations(lo, hi):
    if hi - lo < 2:
        return ((),)
    return tuple(((lo, k, hi),) + left + right
                 for k in range(lo + 1, hi)
                 for left in triangulations(lo, k)
                 for right in triangulations(k, hi))


def fibonacci(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def triangle_center_realization(triangles, size):
    neighbors = [[j for j, other in enumerate(triangles)
                  if j != i and len(set(triangle) & set(other)) == 2]
                 for i, triangle in enumerate(triangles)]

    def path_from(start):
        parents = {start: None}
        queue = [start]
        for i in queue:
            for j in neighbors[i]:
                if j not in parents:
                    parents[j] = i
                    queue.append(j)
        path = []
        i = queue[-1]
        while i is not None:
            path.append(i)
            i = parents[i]
        return path

    diameter = path_from(path_from(0)[0])
    length = len(diameter) - 1
    central = [diameter[length // 2]]
    if length % 2:
        central.append(diameter[length // 2 + 1])
        a, b = sorted(set(triangles[central[0]]) & set(triangles[central[1]]))
        vector = {a: (1, 0), b: (0, 1)}
        for center in central:
            other = next(k for k in triangles[center] if k not in (a, b))
            vector[other] = (1, 1) if a < other < b else (-1, 1)
    else:
        a, b, c = triangles[central[0]]
        vector = {a: (1, 0), b: (1, 1), c: (0, 1)}

    def key(k):
        return (k - a) % size

    visited = set(central)
    for parent in central:
        for child in neighbors[parent]:
            if child in visited:
                continue
            i, j = sorted(set(triangles[parent]) & set(triangles[child]), key=key)
            k = next(v for v in triangles[child] if v not in (i, j))
            ui, uj = vector[i], vector[j]
            sign = 1 if key(i) < key(k) < key(j) else -1
            x, y = (uj[0] + sign * ui[0], uj[1] + sign * ui[1])
            vector[k] = (-x, -y) if y < 0 or (y == 0 and x < 0) else (x, y)
            visited.add(child)
            central.append(child)
    for triangle in triangles:
        for i, j in combinations(triangle, 2):
            assert abs(det(vector[i], vector[j])) == 1
    ordered = sorted(vector, key=key)
    assert len(ordered) == size
    assert all(det(vector[i], vector[j]) > 0 for i, j in combinations(ordered, 2))
    return max(abs(coordinate) for v in vector.values() for coordinate in v)


def check_height():
    cases = 0
    for size in range(3, 10):
        bound = fibonacci((size + 1) // 2)
        for triangles in triangulations(0, size - 1):
            assert triangle_center_realization(triangles, size) <= bound
            cases += 1
    for size in range(2, 19):
        vectors = [(1, 0)] + [(fibonacci(i - 1), fibonacci(i)) for i in range(1, size)]
        assert abs(det(vectors[0], vectors[-1])) == fibonacci(size - 1)
        bound = fibonacci((size + 1) // 2)
        smaller = range(1 - bound, bound)
        functionals = [(a, b) for a in smaller for b in smaller
                       if (a > 0 or (a == 0 and b > 0))
                       and all(abs(a * x + b * y) < bound for x, y in vectors)]
        assert not any(abs(det(u, v)) == 1 for u, v in combinations(functionals, 2))
        u, v = vectors[(size - 2) // 2:(size - 2) // 2 + 2]
        assert max(max(abs(det(u, w)), abs(det(v, w))) for w in vectors) == bound
    return cases


def check_binary_zigzags():
    for size in range(2, 26):
        rows = [(1, 0)] + [(fibonacci(i - 1), fibonacci(i)) for i in range(1, size)]
        columns = [(b, -a) for a, b in rows]
        signed = [(i, i, 0) for i in range(size)]
        edges = [(0, 1)] + [(i, i + 1) for i in range(1, size - 1)]
        edges += [(i - 1, i + 1) for i in range(1, size - 1)]
        for i, j in edges:
            expected = det(rows[i], rows[j])
            assert abs(expected) == 1
            signed.extend([(i, j, expected), (j, i, -expected)])
        observations = []
        opposite = {}
        for i, j, d in signed:
            if d != -1:
                observations.append((i, j, d))
                continue
            if i not in opposite:
                u = rows[i]
                t = rows[i - 1 if i else 1]
                epsilon = det(u, t)
                assert abs(epsilon) == 1
                r, c = len(rows), len(columns)
                rows += [t, (u[0] + t[0], u[1] + t[1]), (-u[0], -u[1])]
                c1 = (epsilon * t[1], -epsilon * t[0])
                c2 = (-epsilon * u[1], epsilon * u[0])
                columns += [c1, c2, (c2[0] - c1[0], c2[1] - c1[1])]
                observations += [(i, c, 1), (i, c + 1, 0),
                                 (r, c, 0), (r, c + 1, 1),
                                 (r + 1, c, 1), (r + 1, c + 1, 1),
                                 (r, c + 2, 1), (r + 1, c + 2, 0),
                                 (r + 2, c + 1, 0), (r + 2, c + 2, 1)]
                opposite[i] = r + 2
            observations.append((opposite[i], j, 1))
        for i, j, label in observations:
            a, b = rows[i]
            c, d = columns[j]
            assert label in (0, 1) and a * c + b * d == label
        assert columns[size - 1][0] == fibonacci(size - 1)


def prime_powers(m):
    p = 2
    while p * p <= m:
        if m % p == 0:
            e = 0
            while m % p == 0:
                e += 1
                m //= p
            yield p, e
        p += 1
    if m > 1:
        yield m, 1


def check_offset_counts():
    cases = 0
    for size in range(1, 5):
        for offsets in combinations(range(-4, 5), size):
            for m in range(2, 41):
                formula = 1
                for p, e in prime_powers(m):
                    formula *= p ** (e - 1) * (p - len({d % p for d in offsets}))
                exact = sum(all(gcd(x + d, m) == 1 for d in offsets) for x in range(m))
                assert exact == formula
                cases += 1
            weights = {d: 1 + (d % 3) for d in offsets}
            fit = max(sum(weights.get(d, 0) for d in (c - 1, c + 1))
                      for c in {d + sign for d in offsets for sign in (-1, 1)})
            exact_fit = max(sum(weights[d] for d in offsets if abs(x + d) == 1)
                            for x in range(-6, 7))
            assert fit == exact_fit
    return cases


def check_binary_example():
    offsets = [0, 4]
    assert not any(all(abs(x + d) == 1 for d in offsets) for x in (-1, 1))
    for m in range(2, 129):
        x = next(x for x in range(m) if all(gcd(x + d, m) == 1 for d in offsets))
        rows = [(1, 0), (0, 1)] + [(x + i, 1) for i in range(5)]
        cols = [(1, 0), (0, 1)] + [(1, -(x + i)) for i in range(4)]
        cols += [(pow(x + d, -1, m), 0) for d in offsets]
        matrix = [[(a * c + b * d) % m for c, d in cols] for a, b in rows]
        assert [r[:2] for r in matrix[:2]] == [[1, 0], [0, 1]]
        assert all(matrix[i + 2][1] == 1 for i in range(5))
        assert all(matrix[0][i + 2] == 1 for i in range(4))
        assert all(matrix[i + 2][i + 2] == 0 and matrix[i + 3][i + 2] == 1
                   for i in range(4))
        assert matrix[1][6:] == [0, 0]
        assert matrix[2][6] == matrix[6][7] == 1


def check_prime_spectra():
    primes = (2, 3, 5, 7, 11)
    for size in range(len(primes) + 1):
        for obstruction in combinations(primes, size):
            offsets = []
            for j in range(11):
                x, modulus = 0, 1
                for p in primes:
                    x = combine_residues(x, modulus, j % p if p in obstruction else 0, p)
                    modulus *= p
                offsets.append(x + modulus * j)
            assert len(set(offsets)) == 11
            assert tuple(p for p in primes if len({d % p for d in offsets}) == p) == obstruction


if __name__ == '__main__':
    arithmetic, modular = check_area_programs()
    triangulations_count = check_height()
    residue_cases = check_offset_counts()
    check_binary_example()
    check_binary_zigzags()
    check_prime_spectra()
    print(f'{arithmetic} signed-area gate controls and {modular} compatible modular witnesses')
    print(f'{triangulations_count} polygon triangulations, 17 sharp zigzags and 24 binary encodings')
    print(f'{residue_cases} offset-count comparisons, 127 binary chart realizations and 32 prime spectra')
