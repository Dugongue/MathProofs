"""Exact arithmetic checks for Plane.md. These do not verify the proof."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def check(d):
    n = comb(d + 2, 2)
    assert n - (4*d - 2) == (d-2)*(d-3)//2 >= 1
    tau = Q(1, 8*(d*n+3))
    assert 6*tau < Q(1, 2)
    assert -Q(3, 4)+(d*n+3)*tau == -Q(5, 8)
    assert -1+(d*(n-1)+4)*tau <= -Q(3, 4)
    a = (2, 1, 0, -1, -2, -1)
    for delta in [Q(1, 10*d+1), Q(1, 20*d+2), Q(1, 10*d+2)]:
        theta = delta/(1-delta)
        assert (1-2*d*theta)/(d-1) > 0
        c = [Q(1)] + [(v+(2-v)*delta)/2+Q(1, 20) for v in a[1:]]
        f = [Q(0)] + [-(2-v)*(1-delta)/2+Q(1, 20) for v in a[1:]]
        assert max(c) == 1 and max(f) == 0
        assert sum(c) == 6+sum(f) == (-1+13*delta)/2+Q(1, 4) < -Q(1, 16)
        if 10*d*theta == 1:
            continue  # endpoint is excluded
        epsilon = (1-10*d*theta)/(20*d*(1+theta))
        assert d*(3*epsilon+10*theta*(1+epsilon)) < 1
        assert d*(10*epsilon*(1+theta)+10*theta) < 1
        assert 10*d*(1+theta) < 12*d


def check_minors():
    a = (2, 1, 0, -1, -2, -2)
    assert max(sum(s) for s in combinations(a, 5)) == 0
    assert max(sum(v-2 for v in s) for s in combinations(a, 5)) == -10
    assert sum(max(v, 0) for v in a) == 3


def check_interpolation():
    for units in combinations([-7, -3, 1, 3, 5, 11], 3):
        x, y, z = units
        for s in units:
            value = Q(s*s - (x+y+z)*s + (x*y+y*z+x*z), x*y*z)
            assert value == Q(1, s)


if __name__ == "__main__":
    check_minors()
    check_interpolation()
    for degree in range(4, 501):
        check(degree)
    print("Arithmetic checks passed for degrees 4 through 500.")
