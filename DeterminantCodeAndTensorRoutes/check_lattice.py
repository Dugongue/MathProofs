"""Exact finite controls for the four constructions in Lattice.md."""

from collections import Counter
from itertools import permutations, product


def matrix_vector(matrix, vector, prime):
    return tuple(sum(a * b for a, b in zip(row, vector)) % prime for row in matrix)


def invertible_two_by_two(prime):
    for a, b, c, d in product(range(prime), repeat=4):
        if (a * d - b * c) % prime:
            yield ((a, b), (c, d))


def sign_class(v, prime):
    return min(v, tuple(-x % prime for x in v))


def signed_columns(columns, prime):
    m = len(columns)
    output = Counter()
    for g in columns:
        output[(g, 0)] += 1
        output[(g, 1)] += m + 1
    output[(0, 1)] += m * (m + 1) + 1
    return output


def check_signs():
    comparisons = 0
    for p in (2, 3, 5):
        scalars = range(1, p)
        codes = tuple(product(scalars, repeat=2))
        maps = tuple(invertible_two_by_two(p))
        signatures = {}
        for source in codes:
            columns = signed_columns(source, p)
            observed = set()
            for matrix in maps:
                image = Counter()
                for column, multiplicity in columns.items():
                    image[sign_class(matrix_vector(matrix, column, p), p)] += multiplicity
                observed.add(tuple(sorted(image.items())))
            signatures[source] = observed
        for source, target in product(codes, repeat=2):
            expected = any(Counter(a * g % p for g in source) == Counter(target)
                           for a in scalars)
            assert bool(signatures[source] & signatures[target]) == expected
            comparisons += 1
    assert Counter([1, 1]) != Counter([1, 2])
    assert all(Counter(a * g % 3 for g in [1, 1]) != Counter([1, 2]) for a in (1, 2))
    assert Counter(sign_class((g,), 3) for g in [1, 1]) == Counter(
        sign_class((g,), 3) for g in [1, 2])
    return comparisons


def check_lattice():
    cases = 0
    for p in (2, 3, 5, 11):
        n = 2
        grid = list(product(range(-p, p + 1), repeat=n))
        required = {(p, 0), (-p, 0), (0, p), (0, -p)}
        for slope in range(p):
            code = {(a, a * slope % p) for a in range(p)}
            observed = set()
            for x in grid:
                if tuple(a % p for a in x) not in code:
                    continue
                for y in product((-1, 0, 1), repeat=n):
                    if any((a - b) % p for a, b in zip(x, y)):
                        continue
                    norm_sq = sum(a * a for a in x) + (p + 1)**2 * sum(b * b for b in y)
                    if 0 < norm_sq <= p * p:
                        assert norm_sq == p * p and y == (0, 0)
                        observed.add(x)
            assert observed == required
            cases += 1
    return cases


def times_four(a, b):
    # Elements of F_2[t]/(t^2+t+1) are encoded as two bits.
    v = (a if b & 1 else 0) ^ ((a << 1) if b & 2 else 0)
    return v ^ 7 if v & 4 else v


def descent_roles(code):
    entries = [("X", (times_four(u, g), 0, 0))
               for u in (1, 2) for g in code]
    for i, g in enumerate(code):
        for u in (1, 2):
            marker = tuple(u if j == i else 0 for j in range(2))
            entries.extend([(f"Y{u}", (0, *marker)),
                            (f"Z{u}", (times_four(u, g), *marker))])
        entries.append(("V", (0, *(3 if j == i else 0 for j in range(2)))))
    return Counter(entries)


def maps_four():
    for image_1, image_t in permutations((1, 2, 3), 2):
        yield (0, image_1, image_t, image_1 ^ image_t)


def marker_action(markers, perms):
    result = [0, 0]
    for j in range(2):
        for bit, perm in enumerate(perms):
            result[perm[j]] ^= markers[j] & (1 << bit)
    return result


def check_descent():
    choices = tuple(product((1, 2, 3), repeat=2))
    perms = tuple(permutations(range(2)))
    tests = 0
    for source, target in product(choices, repeat=2):
        expected = any(Counter(times_four(c, g) for g in source) == Counter(target)
                       for c in (1, 2, 3))
        found = False
        for a in maps_four():
            for p0, p1 in product(perms, repeat=2):
                image = Counter()
                for (role, (front, *markers)), count in descent_roles(source).items():
                    image[role, (a[front], *marker_action(markers, (p0, p1)))] += count
                if image == descent_roles(target):
                    assert p0 == p1
                    assert all(a[g] == times_four(a[1], g) for g in range(4))
                    found = True
        assert found == expected
        tests += 1
    return tests


def check_switching():
    tests = 0
    for p in (3, 5, 7):
        units = range(1, p)
        labels = tuple(product(units, repeat=4))
        by_gain = {}
        for a, b, c, d in labels:
            gain = a * d * pow(b * c, -1, p) % p
            by_gain.setdefault(gain, set()).add((a, b, c, d))
        for a, b, c, d in labels:
            image = set()
            for r2, c1, c2 in product(units, repeat=3):
                image.add((a*c1 % p, b*c2 % p, r2*c*c1 % p, r2*d*c2 % p))
            gain = a * d * pow(b * c, -1, p) % p
            assert image == by_gain[gain]
            tests += 1
    return tests


if __name__ == "__main__":
    print(f"Signed-multiplicity gadget: {check_signs()} code pairs.")
    print(f"Projected shortest frame: {check_lattice()} finite lattice checks.")
    print(f"Restriction of scalars: {check_descent()} F4 code pairs.")
    print(f"Switching and oriented cycle gains: {check_switching()} comparisons.")
