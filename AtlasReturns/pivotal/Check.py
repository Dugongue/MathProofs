"""Finite checks for the local obstruction. No categorical inputs are tested."""
from itertools import combinations, product
from functools import reduce
from operator import and_


def supports(primes):
    """All distinct nonempty supports, ignoring repetitions."""
    labels = tuple(range(1, 2**primes))
    for size in range(1, len(labels) + 1):
        for family in combinations(labels, size):
            if reduce(and_, family) == 0 and all(a & b for a, b in combinations(family, 2)):
                yield family


def allowed(p_exponent, entry_valuation):
    return p_exponent + 2 * entry_valuation >= int(p_exponent > 0)


def audit():
    assert not list(supports(1))
    assert not list(supports(2))
    assert list(supports(3)) == [(3, 5, 6), (3, 5, 6, 7)]
    # In a block with one unit and three nonunits, repetitions are impossible.
    only = [s for s in supports(3) if len(s) <= 3]
    assert only == [(3, 5, 6)]
    assert [s for s in only[0] if s & 6 == 6] == [6]
    # p is bit 0, q and r are bits 1 and 2.
    for e in range(2, 5):
        for degree_power in range(1, e // 2 + 1):
            f = e - 2 * degree_power
            assert 0 <= f <= 2
            assert not allowed(f, -1)
    assert allowed(5 - 2, -1)
    # Orthogonality fixes a*x+b*z=c. With x*x+z*z=2, the
    # complementary square (a*x-b*z)^2 must be 4-c*c.
    cases = 0
    for a, b, u, v in product((-1, 1), repeat=4):
        c = -u-v
        for d in range(-2, 3):
            if d*d == 4-c*c:
                assert abs(a*(c+d)) == abs(b*(c-d)) == 2
                cases += 1
    assert cases == 24
    # Check the elementary identity used to express the rotation.
    def mul(x, y):
        a, b, c, d = x
        e, f, g, h = y
        return a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h
    u = (1, 1, 0, 1)
    w = (0, -1, 1, 0)
    inv = (0, 1, -1, 0)
    assert reduce(mul, [u, w, u, inv, u]) == inv
    print("Support obstruction, active label, denominator cutoff, 24 sign cases and Weyl identity passed.")


if __name__ == "__main__":
    audit()
