"""Finite regression tests. These do not supply a graph capacity oracle."""
from fractions import Fraction as Q
from itertools import combinations, product


def select(points, noise):
    bounds, rho = [(0, Q(3))], Q(1)
    def slack(p, b):
        return max(p[j] - t for j, t in b)
    def minimum(b):
        return min(slack(p, b) for p in points)
    for r in range(1, 4):
        n = 2 ** (r + 1)
        for i in range(2):
            assert minimum(bounds) <= -rho
            values = [min(0, minimum(bounds + [(i, Q(2*k, n))]))
                      + (-1)**(k+noise) * rho/(16*n) for k in range(n+1)]
            k = max(range(1, n+1), key=lambda k: values[k-1] - values[k])
            u = -(values[k] + values[k-1])/2
            assert u > 0
            bounds = [(j, t-u) for j, t in bounds + [(i, Q(2*k, n))]]
            rho /= 4*n
            assert minimum(bounds) < -rho
            for p in points:
                if slack(p, bounds) <= 0:
                    assert Q(2*(k-1), n)-u < p[i] <= Q(2*k, n)-u
    p, = [p for p in points if slack(p, bounds) <= 0]
    assert not any(q != p and all(x <= y for x, y in zip(q, p))
                   for q in points)


def test():
    grid = list(product([Q(0), Q(1, 2), Q(1)], repeat=2))
    count = 0
    for size in range(1, 5):
        for points in combinations(grid, size):
            for noise in (0, 1):
                select(points, noise)
                count += 1
            for a in grid:
                def f(x):
                    return max(max(2+t+1-b, 3-t+b) for t, b in zip(x, a))
                dist = min(max(abs(t-b) for t, b in zip(x, a)) for x in points)
                assert min(map(f, points)) == 3+dist
    print(count, "finite selection runs with alternating errors passed.")
    print("Paired-coordinate distance formula passed on the same sets.")


if __name__ == "__main__":
    test()
