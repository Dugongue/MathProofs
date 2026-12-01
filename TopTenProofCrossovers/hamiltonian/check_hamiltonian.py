"""Exact controls for the arithmetic detector and positive readout."""
from fractions import Fraction as Q
from itertools import product
from math import gcd, isqrt


def multiply(a, b):
    return tuple(tuple(sum(x*y for x, y in zip(row, col)) for col in zip(*b)) for row in a)


def kron(a, b):
    return tuple(tuple(x*y for x in ra for y in rb) for ra in a for rb in b)


def check_generators():
    b = ((1, 1), (1, -1))
    assert multiply(b, b) == ((2, 0), (0, 2))
    cases = 0
    for u, v in product(range(-3, 4), repeat=2):
        s = ((0, -u, -v), (u, 0, 0), (v, 0, 0))
        j = ((0, -u), (u, 0))
        for generator, radius, scale, sine_row in (
            (s, u*u + v*v, 1, None), (kron(s, b), u*u + v*v, 2, None),
            (j, u*u, 1, 1), (kron(j, b), u*u, 2, 2),
        ):
            size = len(generator)
            power = tuple(tuple(int(i == j) for j in range(size)) for i in range(size))
            for degree in range(12):
                even_power = (-radius*scale) ** (degree // 2)
                assert power[0][0] == (0 if degree % 2 else even_power)
                if sine_row is not None:
                    assert power[sine_row][0] == (u*even_power if degree % 2 else 0)
                power = multiply(power, generator)
            cases += 1
    return cases


def same_phase(r, s, k):
    if r == s:
        return True
    a, b = isqrt(r), isqrt(s)
    return a*a == r and b*b == s and k * (a-b) % 2 == 0


def check_arithmetic():
    aliases = 0
    for r, s, k in product(range(145), range(145), range(1, 8)):
        first = same_phase(r, s, k)
        assert (first and same_phase(2*r, 2*s, k)) == (r == s)
        aliases += int(first and r != s)
    gates = 0
    for x, y, z, unit in product(range(-6, 7), repeat=4):
        plus = (x+y)**2 + (z-unit)**2
        minus = (x-y)**2 + (z+unit)**2
        assert plus - minus == 4*(x*y-z*unit)
        assert (same_phase(plus, minus, 1) and same_phase(2*plus, 2*minus, 1)) == (x*y == z*unit)
        gates += 1
    schedules = ((2, 3), (0, -3, 4), (6, 10, 15), (1, 2, 4), (1,))
    for schedule in schedules:
        assert gcd(*schedule) == 1
        for a, b in product(range(-12, 13), range(1, 13)):
            x = Q(a, b)
            assert all((k*x).denominator == 1 for k in schedule) == (x.denominator == 1)
    return aliases, gates, len(schedules)


def check_measurement():
    cases = 0
    for blocks, outcomes in product(range(2, 21), range(1, 7)):
        q, r = Q(2, blocks+1), Q(blocks-1, blocks+1)
        assert r*r + blocks*q*q == 1
        rows = tuple(tuple(Q((-1)**(j+i) * (j+1), i+2)
                           for j in range(blocks)) for i in range(outcomes))
        epsilon = 1 / (3 * max(sum(map(abs, row)) for row in rows))
        amplitudes = tuple(Q((-1)**j, j+1) for j in range(blocks))
        total = Q(0)
        for coeffs in rows:
            value = sum(c*x for c, x in zip(coeffs, amplitudes))
            cross = 2*r*q*value
            plus = (1+epsilon*cross)/(2*outcomes)
            minus = (1-epsilon*cross)/(2*outcomes)
            assert min(plus, minus) > Q(1, 4*outcomes)
            assert plus-minus == 2*epsilon*r*q*value/outcomes
            total += plus + minus
        assert total == 1
        cases += 1
    return cases


if __name__ == "__main__":
    print(f"{check_generators()} exact generator-power controls")
    aliases, gates, schedules = check_arithmetic()
    print(f"{aliases} nontrivial first-scale aliases excluded by the second scale")
    print(f"{gates} multiplication gates and {schedules} normalized schedules")
    print(f"{check_measurement()} exact preparation and measurement controls")
