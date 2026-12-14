"""Exact checks of the three-bonus assignment lemma. Python 3 standard library."""

from itertools import permutations, product
from random import Random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask -= bit


def masks(n, k, partial=False):
    for choice in product(range(n + int(partial)), repeat=k):
        yield tuple(sum(1 << b for b, q in enumerate(choice) if p == q)
                    for p in range(n))


def additive(base, tail):
    return [[[v + sum(a for b, a in enumerate(bonus) if mask >> b & 1)
              for mask in range(1 << len(bonus))] for v in row]
            for row, bonus in zip(base, tail)]


def scores(w, floors, decoration, order):
    u = tuple(row[p][decoration[p]] for row, p in zip(w, order))
    if any(a < f for a, f in zip(u, floors)):
        return None
    for p, mask in enumerate(decoration):
        for bit in bits(mask):
            for v, row in zip(u, w):
                if row[p][mask ^ bit] > v:
                    return None
    return u


def solutions(w, k=3, initial=None, partial=False):
    n = len(w)
    if initial is None:
        initial = range(n)
    floors = [row[p][0] for row, p in zip(w, initial)]
    for d in masks(n, k, partial):
        for order in permutations(range(n)):
            u = scores(w, floors, d, order)
            if u is not None:
                yield (sum(u), sum(x.bit_count() for x in d)), d, order, u


def repair_example():
    # Positions s, t, j, i, r. Bonus bits 1, 2, 4 represent x, z, y.
    base = [[90, 0, 101, 0, 95],
            [0, 90, 0, 101, 0],
            [0, 95, 100, 0, 101],
            [95, 0, 0, 100, 0],
            [0, 0, 0, 0, 100]]
    tail = [[10, 0, 0], [0, 10, 0], [0, 0, 10], [0, 0, 10], [0, 0, 0]]
    base = [[v + 10 for v in row] for row in base]
    w = additive(base, tail)
    initial = (4, 1, 2, 3, 0)
    floors = [row[p][0] for row, p in zip(w, initial)]
    identity = tuple(range(5))
    assert scores(w, floors, (1, 2, 0, 0, 0), identity) == (110,) * 5
    assert scores(w, floors, (4, 3, 0, 0, 0), identity) is None
    assert scores(w, floors, (4, 3, 0, 0, 0), initial) is not None
    opt = max(solutions(w, initial=initial, partial=True))
    full = max(solutions(w, initial=initial))
    print("Best partial and complete objectives", opt[0], full[0])
    assert opt[0] == (550, 2)
    assert full[0] == (540, 3)


def monotone_tests():
    rng = Random(390)
    for _ in range(500):
        n = rng.randrange(2, 5)
        w = []
        for i in range(n):
            row = []
            for p in range(n):
                a = [rng.randrange(-9, 10)]
                for mask in range(1, 8):
                    a.append(max(a[mask ^ b] for b in bits(mask)) + rng.randrange(6))
                row.append(a)
            w.append(row)
        assert next(solutions(w), None) is not None


def layered_tests():
    rng = Random(1390)
    for _ in range(100):
        n = rng.randrange(2, 5)
        values = [[] for _ in range(n)]
        bundles = [[] for _ in range(n)]
        for level in range(5, -1, -1):
            start = 3 * (5 - level)
            bonus = [[10 * level + rng.randrange(11) for _ in range(3)]
                     for _ in range(n)]
            base = [[sum(row[g] for g in b) for b in bundles] for row in values]
            _, d, order, _ = next(solutions(additive(base, bonus)))
            bundles = [bundles[p] + [start + k for k in range(3) if d[p] >> k & 1]
                       for p in order]
            for i, row in enumerate(values):
                row.extend(bonus[i])
                own = sum(row[g] for g in bundles[i])
                assert own >= base[i][i]
                assert all(own >= sum(row[g] for g in b if g != h)
                           for b in bundles for h in b)
            assert sorted(g for b in bundles for g in b) == list(range(start + 3))


def seven_bonus_obstruction():
    # Adapted from Akrami et al., arXiv:2604.18216v4, section 3.1.1.
    def value(agent, position, mask):
        other1, other2 = sorted(set("ABC") - {agent})
        s = {g for b, g in enumerate("AABBCCx") if mask >> b & 1}
        if position == 0:
            s.add("y")
        if {other1, other2, "x"} <= s:
            return 7
        if {agent, "y"} <= s:
            return 6
        if {other1, other2} <= s:
            return 5
        if {agent, "x"} <= s:
            return 4
        if "y" in s and (other1 in s or other2 in s):
            return 3
        if agent in s and (other1 in s or other2 in s):
            return 2
        return 1

    w = [[[value(a, p, m) for m in range(128)] for p in range(3)]
         for a in "ABC"]
    assert all(row[p][0] == 1 for row in w for p in range(3))
    assert all(v[m] >= v[m ^ b] for row in w for v in row
               for m in range(128) for b in bits(m))
    assert next(solutions(w, 7), None) is None
    print("Seven-bonus monotone obstruction checked over 13122 choices.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without optimization to enable assertions")
    repair_example()
    for a in product(range(2), repeat=10):
        w = additive([a[:2], a[2:4]], [a[4:7], a[7:]])
        assert next(solutions(w), None) is not None
    monotone_tests()
    layered_tests()
    print("Passed 1024 binary matrices, 500 monotone tests and 100 layered tests.")
    seven_bonus_obstruction()
