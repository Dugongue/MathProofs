"""Exact finite tests for the reciprocal-capacity estimate. Run with Python 3.10+."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Enable assertions.")


def lower(t, D):
    return max(Q(t+D-1), Q((t+2*D)*(t+D-1), D*(D+1)))


def best(t):
    f = (1+isqrt(4*t+1))//2
    return min(lower(t, f), lower(t, f+1))


def cap(n):
    return max([0]+[int(t*(n-best(t))) for t in range(3, n)])


def cuboid(d):
    return max([0]+[t for t in range(2, d+2) if best(t) <= d])


def verify_bounds():
    for t in range(2, 130):
        assert best(t) == min(lower(t, D) for D in range(1, t+2))
        for D in range(1, 131):
            k = 2+Q(t, D)
            assert t*k*k/(t-2+k)-k == Q((t+2*D)*(t+D-1), D*(D+1))
            u = lower(t, D)-t
            assert u*(u+1) >= t
    print("Exact crossover and charge identities passed.")
    print("Replication upper bounds (positive ground size, cap):",
          [(n, cap(n)) for n in [11, 12, 20, 30, 50, 100]])
    print("Ideal cuboid test upper bounds (dimension, cap):",
          [(d, cuboid(d)) for d in [10, 11, 12, 20, 30, 50, 100]])


def verify_q6():
    edges = list(combinations(range(4), 2))
    stars = [frozenset(j for j, e in enumerate(edges) if i in e) for i in range(4)]
    covers = [set(j for j, bit in enumerate(bits) if bit)
              for bits in product([0, 1], repeat=6)]
    tested = 0
    for w in product(range(3), repeat=6):
        tau = min(sum(w[i] for i in B) for B in covers if all(B & C for C in stars))
        nu = max(sum(y) for y in product(range(max(w)+1), repeat=4)
                 if all(y[a]+y[b] <= w[i] for i, (a, b) in enumerate(edges)))
        if tau > nu:
            assert min(w) >= 1
        if w == (1,)*6:
            assert (tau, nu) == (2, 1)
            assert 6-sum(w)/tau == lower(tau, 2)
            for C in stars:
                assert all(C & T for T in stars)
                assert sum(Q(1, w[i])-Q(1, tau) for i in C) == Q(3, 2)
        tested += 1
    print("Star clutter Q6, packing and covering comparisons:", tested)


def verify_moments():
    count = 0
    for s in range(4, 10):
        from itertools import combinations_with_replacement
        for numerators in combinations_with_replacement(range(1, 7), s):
            if sum(numerators) % 7:
                continue
            t = sum(numerators)//7
            if t < 2:
                continue
            ys = [Q(j, 7) for j in numerators]
            ks = [1+1/(1-y) for y in ys]
            D = s-t
            f = lambda x: x*x/(t-2+x)-x/t
            assert sum(y*f(k) for y, k in zip(ys, ks)) >= t*f(2+Q(t, D))
            count += 1
    print("Weighted Jensen checks on rational coefficient multisets:", count)


if __name__ == "__main__":
    verify_bounds()
    verify_q6()
    verify_moments()
