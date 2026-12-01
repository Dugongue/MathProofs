from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import isqrt
from pathlib import Path
import json


def area(p, q, r):
    return (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0])


def check_grid():
    certificate = json.loads(Path(__file__).with_name("unit-frame.json").read_text())
    points = [tuple(point) for point in certificate["seed"]]
    assert points == [(0, 0), (1, 0), (0, 1), (1, 2), (2, 2)]
    seed_observations = [
        (0, 1, 2, 1), (0, 1, 3, 2), (0, 2, 3, 1), (1, 2, 3, 2),
        (0, 1, 4, 2), (0, 2, 4, 2), (0, 3, 4, 2), (1, 3, 4, 2), (2, 3, 4, 1),
    ]
    seed_survivors = []
    for eps, tau, delta, eta in product((-1, 1), repeat=4):
        candidate = points[:3] + [(eps, 2 * tau), (2 * delta, 2 * eta)]
        if all(abs(area(candidate[i], candidate[j], candidate[k])) == a
               for i, j, k, a in seed_observations):
            seed_survivors.append(candidate)
    assert seed_survivors == [points]
    observations = seed_observations[:]

    for item in certificate["rows"]:
        q = tuple(item["point"])
        forms = []
        k = len(points)
        for i, j, a in item["observations"]:
            assert 0 <= i < j < k and a in (1, 2)
            p, r = points[i], points[j]
            A, B = p[1] - r[1], r[0] - p[0]
            forms.append((A, B, -A * p[0] - B * p[1], a))
            observations.append((i, j, k, a))
        left, right = next((l, r) for l, r in combinations(forms, 2)
                           if l[0] * r[1] != l[1] * r[0])
        A, B, C, u = left
        D, E, F, v = right
        determinant = A * E - B * D
        candidates = []
        for s, t in product((-1, 1), repeat=2):
            rhs_left, rhs_right = s * u - C, t * v - F
            x = Fraction(rhs_left * E - rhs_right * B, determinant)
            y = Fraction(A * rhs_right - D * rhs_left, determinant)
            if all(abs(a * x + b * y + c) == value for a, b, c, value in forms):
                candidates.append((x, y))
        assert candidates == [q], (q, candidates)
        assert q not in points
        points.append(q)

    expected = set()
    for h in range(-1, 7):
        for s in (0, 1):
            expected.update(((h, s), (s, h)))
    for c in (-1, 0, 6):
        for t in (-1, 1):
            expected.update(((t, c), (c, t)))
    for t in (-3, -1, 1, 3):
        expected.update(((t, 0), (0, t)))
    assert expected.issubset(points)
    assert len(points) == 34 and len(observations) == 105
    twice = [(i, j, k) for i, j, k, a in observations if a == 2]
    assert len(twice) == 6 and all(max(key) < 5 for key in twice)
    return points, observations


REFERENCE, GRID_OBSERVATIONS = check_grid()


class Realization:
    def __init__(self):
        self.points = dict(enumerate(REFERENCE))
        self.reference = {p: i for i, p in self.points.items()}
        self.observations = {}
        self.serial = 0
        for i, j, k, a in GRID_OBSERVATIONS:
            self.measure(i, j, k, a)

    def fixed(self, point):
        return self.reference[point]

    def measure(self, i, j, k, magnitude):
        key = tuple(sorted((i, j, k), key=repr))
        assert len(set(key)) == 3
        old = self.observations.get(key)
        assert old is None or old == magnitude
        self.observations[key] = magnitude

    def from_fixed_edge(self, p, q, label, magnitude):
        self.measure(self.fixed(p), self.fixed(q), label, magnitude)

    def pinned_coordinate(self, label, axis, h):
        for j in (h - 1, h + 1):
            p, q = ((j, 0), (j, 1)) if axis == 0 else ((0, j), (1, j))
            self.from_fixed_edge(p, q, label, 1)

    def scalar(self, name, x):
        heights = (0, 1, 2, 3, 2, 1)
        slopes = (1, 2, 4, 3, 2, 1)
        apex_heights = (-1, 0, 6, 0, 0)
        for swap, low, high, stage in ((False, "P", "R", "S"), (True, "Q", "T", "W")):
            def coordinates(a, b):
                return (b, a) if swap else (a, b)

            def point_label(i, j):
                letters = {0: low, 4: stage, 5: high}
                return (name, letters.get(i, ("internal", low, i)), j)

            for j in range(-2, 3):
                for i, (level, slope) in enumerate(zip(heights, slopes)):
                    label = point_label(i, j)
                    self.points[label] = coordinates(slope * (x + j), level)
                    self.pinned_coordinate(label, int(not swap), level)
                for i, c in enumerate(apex_heights):
                    for t in (-1, 1):
                        self.measure(self.fixed(coordinates(t, c)),
                                     point_label(i, j), point_label(i + 1, j), 1)
            for j in (-2, -1, 1, 2):
                sign = 1 if j > 0 else -1
                k = j - sign
                for t in (2 * sign - 1, 2 * sign + 1):
                    self.measure(self.fixed(coordinates(t, 0)), point_label(5, j),
                                 point_label(4, k), 1)
        D = (name, "D")
        self.points[D] = (x, x)
        for j in (-1, 1):
            self.measure((name, "P", j), (name, "R", j), D, 1)
            self.measure((name, "Q", j), (name, "T", j), D, 1)
        self.from_fixed_edge((0, -1), (1, 0), D, 1)
        self.from_fixed_edge((0, 1), (1, 2), D, 1)

    def multiply(self, x, y, z):
        y_label = self.fixed((1, 2)) if y is None else (y, "T", 0)
        x_value, z_value = self.points[x, "P", 0][0], self.points[z, "P", 0][0]
        index = self.serial
        self.serial += 1
        for sign in (-1, 1):
            U = ("mixed", index, sign)
            self.points[U] = (x_value, z_value + sign)
            for j in (-1, 1):
                self.measure((x, "P", j), (x, "R", j), U, 1)
            for j in (0, 2 * sign):
                self.measure((z, "Q", j), (z, "T", j), U, 1)
            self.measure(self.fixed((0, 0)), U, y_label, 1)

    def add(self, x, y, z):
        u = ("doubled", self.serial)
        self.scalar(u, 2 * self.points[x, "P", 0][0])
        self.multiply(x, None, u)
        for j in (-1, 1):
            self.measure((u, "P", j), (y, "S", 0), (z, "R", 0), 1)

    def equal(self, x, y):
        for j in (-1, 1):
            self.measure(self.fixed((0, 1)), (x, "P", j), (y, "P", 0), 1)

    def pin(self, name, value):
        self.pinned_coordinate((name, "P", 0), 0, value)

    def check(self):
        return all(abs(area(self.points[i], self.points[j], self.points[k])) == a
                   for (i, j, k), a in self.observations.items())

    def signed_values(self):
        return {key: area(*(self.points[label] for label in key))
                for key in self.observations}


def arithmetic_control(x, y, bad=False):
    r = Realization()
    for name, value in (("x", x), ("y", y), ("copy", x),
                        ("plus", x + y), ("times", x * y + int(bad))):
        r.scalar(name, value)
    r.equal("x", "copy")
    r.add("x", "y", "plus")
    r.multiply("copy", "y", "times")
    return r


def smoothed_control(t, input_value=17):
    r = Realization()

    def declare(name, value):
        r.scalar(name, value)
        return name

    def add(name, x, y):
        declare(name, value(x) + value(y))
        r.add(x, y, name)
        return name

    def mul(name, x, y):
        declare(name, value(x) * value(y))
        r.multiply(x, y, name)
        return name

    def value(name):
        return r.points[name, "P", 0][0]

    one, zero = declare("one", 1), declare("zero", 0)
    r.pin(one, 1)
    r.pin(zero, 0)
    t_name = declare("t", t)
    source = declare("input", input_value)
    x = declare("x", 0)
    e = declare("minus one", -1)
    r.add(one, e, zero)
    two = add("two", one, one)
    three = add("three", two, one)
    u = mul("2t", two, t_name)
    v = mul("3t", three, t_name)
    a = add("2t-1", u, e)
    b = add("3t-1", v, e)
    m = mul("mask", a, b)
    f = add("source polynomial", mul("square x", x, x), one)
    g = mul("masked equation", m, f)
    # Take u=z=0, c=1. Then the hypersurface reduces to testing G^2=0.
    G = mul("sum of squares", g, g)
    H = mul("hypersurface right side", G, G)
    r.equal(H, zero)
    r.measure(r.fixed((0, 0)), r.fixed((0, 1)), (source, "P", 0), input_value)
    return r


def modular_root(modulus):
    two_part = modulus & -modulus
    odd_part = modulus // two_part
    a = pow(3, -1, two_part) if two_part > 1 else 0
    b = pow(2, -1, odd_part) if odd_part > 1 else 0
    if odd_part == 1:
        return a
    return (a + two_part * ((b - a) * pow(two_part, -1, odd_part) % odd_part)) % modulus


def check_positive_unit_lift():
    box = list(product(range(-2, 3), repeat=2))
    for p, q, r in combinations(box, 3):
        if abs(area(p, q, r)) == 1:
            residue = {(x % 2, y % 2) for x, y in (p, q, r)}
            assert len(residue) == 3
    for p, q, r in combinations(list(product((0, 1), repeat=2)), 3):
        assert abs(area(p, q, r)) == 1


def main():
    check_positive_unit_lift()
    for x in range(-6, 7):
        for y in range(-6, 7):
            valid = arithmetic_control(x, y)
            assert valid.check()
            assert sum(a == 2 for a in valid.observations.values()) == 6
            assert all(a == 1 for key, a in valid.observations.items()
                       if any(not isinstance(label, int) for label in key))
            assert not arithmetic_control(x, y, True).check()
            active_counts = Counter(label for key in valid.observations for label in key
                                    if not isinstance(label, int))
            assert max(active_counts.values()) <= 16
    assert arithmetic_control(Fraction(7, 3), Fraction(-5, 2)).check()
    assert arithmetic_control(Fraction(-9, 8), Fraction(11, 7)).check()
    for z in range(1, 5001):
        square = z ** 3 + z
        assert isqrt(square) ** 2 != square

    half, third = smoothed_control(Fraction(1, 2)), smoothed_control(Fraction(1, 3))
    assert half.check() and third.check()
    assert not smoothed_control(0).check()
    intended = half.signed_values()
    assert intended == third.signed_values()
    assert sorted(set(half.observations.values())) == [1, 2, 17]
    assert sum(a == 2 for a in half.observations.values()) == 6
    assert sum(a == 17 for a in half.observations.values()) == 1
    roots = {m: modular_root(m) for m in range(2, 129)}
    witnesses = {}
    for m, t in roots.items():
        r = smoothed_control(t)
        assert r.observations == half.observations
        observed = r.signed_values()
        assert all((observed[key] - value) % m == 0 for key, value in intended.items())
        witnesses[m] = r.points
    for n, t in roots.items():
        for m, u in roots.items():
            if n % m == 0:
                assert t % m == u
                for label, point in witnesses[n].items():
                    assert all((a - b) % m == 0 for a, b in zip(point, witnesses[m][label]))
    print("34 reference points and 105 grid observations, with exactly six nonunit measurements")
    print("338 integer arithmetic controls, 2 rational controls and 5,000 smoothing checks")
    print("127 compatible modular witnesses with a common signature and one varying area")


if __name__ == "__main__":
    main()
