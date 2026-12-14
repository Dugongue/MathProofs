"""Exact tests of the chain and the shooting calculation."""
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

d = e = F(1, 32)


def chain(word):
    n = len(word)
    # Propagate backward from an interior terminal value.
    x = [F(0)]*n + [d/2]
    r = F(0)
    a = F(0)
    for i in reversed(range(n)):
        t = word[i]
        y = x[i+1]
        x[i] = (y - 4*t*d + 8*t*e*y + e*a)/(4-8*t)
        a = x[i]+e*y
        h = max(0, a-d/2)
        assert (a > d/2) == bool(t) and a != d/2
        assert 0 < x[i] < 2*d and h < 2*d
        r = (4-8*t)/(1+8*e*t+(e+e*e*r if i+1 < n else 0))
        assert abs(r) <= 5
    slope = 1/(1+e+e*e*r)
    s = x[0]+e*a
    assert 0 < s < 2*d
    # Shoot from the first scalar to recover the final boundary.
    def shoot(u):
        a = (s-u)/e
        for i, t in enumerate(word):
            y = (a-u)/e
            assert y > 0 and bool(t) == (a > d/2)
            a = (4*u-8*max(0, a-d/2)-y)/e
            u = y
        return a
    assert shoot(x[0]) == 0
    step = F(1, 1 << (25*n+24))
    s += step
    assert shoot(x[0]+slope*step) == 0
    return slope


def determinant(m):
    if not m:
        return 1
    a = [list(map(F, row)) for row in m]
    val = F(1)
    for i in range(len(a)):
        t = a[i][i]
        assert t > 0
        val *= t
        for j in range(i+1, len(a)):
            c = a[j][i]/t
            a[j] = [u-c*v for u, v in zip(a[j], a[i])]
    return val


def minors(n):
    k = 1+3*n
    m = [[int(i == j) for j in range(k)] for i in range(k)]
    for p in range(0, k-1, 3):
        a, h, y = p+1, p+2, p+3
        m[p][a], m[a][p], m[a][y] = e, -1, -e
        m[h][a], m[y][p], m[y][h] = -1, -4, 8
    for mask in range(1 << k):
        ids = [i for i in range(k) if mask >> i & 1]
        assert determinant([[m[i][j] for j in ids] for i in ids]) > 0
    return 1 << k


if __name__ == "__main__":
    print(sum(minors(n) for n in range(1, 4)), "positive principal determinants including empty masks.")
    for n in range(1, 10):
        slopes = {chain(bits) for bits in product((0, 1), repeat=n)}
        assert len(slopes) == 2**n
    print("1022 branch words at lengths 1 to 9 realized by exact shooting. Distinct slopes at each length.")
