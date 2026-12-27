"""Exact finite checks for the lamp and free-word formulas, Python 3.10+."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict

unit = (0, 0, 0)


def mul(x, y):
    i, j, k = x
    a, b, c = y
    return ((i + (-1)**j * a) % 4, j ^ b, k ^ c)


def conv(x, y):
    ans = defaultdict(int)
    for g, a in x.items():
        for h, b in y.items():
            ans[mul(g, h)] += a*b
    return {g: a for g, a in ans.items() if a}


def star(x):
    return {((-i*(-1)**j) % 4, j, k): a for (i, j, k), a in x.items()}


def lamps():
    p = {(2*i, j, k): Q((-1)**i, 8) for i, j, k in product(range(2), repeat=3)}
    e = conv({(1, 0, 0): 1}, p)
    assert conv(p, p) == star(p) == p and p[unit] == Q(1, 8)
    assert not conv(e, e) and conv(star(e), e) == p
    assert not conv(p, conv(e, star(e)))


def words(d, counts):
    for n, count in enumerate(counts, 1):
        total = 0
        for w in product(range(2*d), repeat=n):
            x = [0]*d
            dep = []
            for letter in w:
                dep.append(tuple(x))
                x[letter//2] += (-1)**(letter % 2)
            arrival = [tuple(a-b for a, b in zip(y, x)) for y in reversed(dep)]
            z = [0]*d
            for letter, y in zip(reversed(w), arrival):
                z[letter//2] -= (-1)**(letter % 2)
                assert tuple(z) == y
            total += len(set(dep)) == n
        assert total == 2*d*count
        print("d =", d, "n =", n, "terms", total, "squared trace norm", Q(total, 8**n))


def matching():
    # The first join is the union over the eight neighbors. For two
    # arrivals the origin itself can be used as a second occupied site.
    step = [(x, y) for x, y in product(range(-1, 2), repeat=2) if x or y]
    supports = [{(x, y), (x+u, y+v)} for (x, y), (u, v) in product(step, repeat=2)]
    assert len(supports) == 64 and all(len(a) == 2 and a.intersection(step) for a in supports)
    assert sum((0, 0) in a for a in supports) == 8
    assert len(set(map(frozenset, supports))) == 52


if __name__ == "__main__":
    lamps()
    words(2, [1, 4, 12, 36, 100, 284, 780])
    words(3, [1, 6, 30, 150, 726, 3534])
    matching()
    print("Finite tests passed.")
