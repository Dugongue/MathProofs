"""Exact controls for two steps in the fixed-slice elimination proof."""

from collections import defaultdict
from itertools import product


def add(*terms):
    result = defaultdict(int)
    for term in terms:
        for monomial, coefficient in term.items():
            result[monomial] += coefficient
    return {m: c for m, c in result.items() if c}


def neg(poly):
    return {m: -c for m, c in poly.items()}


def mul(*factors):
    result = {(): 1}
    for factor in factors:
        terms = defaultdict(int)
        for left, right in product(result, factor):
            terms[tuple(sorted(left + right))] += result[left] * factor[right]
        result = {m: c for m, c in terms.items() if c}
    return result


def variable(name):
    return {(name,): 1}


def power(poly, exponent):
    return mul(*[poly] * exponent)


def check_rank_cut():
    z, a, b = map(variable, ('z', 'a', 'b'))
    w = mul(a, b)
    one = power(z, 0)
    # Rows of M are z, z^2 and b = (1, 0).
    rows = (add(mul(z, w), neg(one)), mul(z, z, w))
    cut = add(rows[1], neg(mul(z, rows[0])))
    assert cut == z
    assert add(mul(cut, w), neg(rows[0])) == one


def check_radical_span():
    s, t, a, b, c, d = map(variable, ('s', 't', 'a', 'b', 'c', 'd'))
    ws = (mul(a, b), mul(c, d))
    hs = (s, t)
    one = power(s, 0)
    row = add(one, *(neg(mul(h, w)) for h, w in zip(hs, ws)))
    # Every degree-3 basis monomial is divisible by s^2 or by t^2.
    level = {i: mul(power(s, i), power(t, 3 - i)) for i in range(4)}
    assert level == {
        0: mul(t, power(t, 2)),
        1: mul(s, power(t, 2)),
        2: mul(t, power(s, 2)),
        3: mul(s, power(s, 2)),
    }
    for degree in (2, 1, 0):
        earlier = {}
        for i in range(degree + 1):
            p = mul(power(s, i), power(t, degree - i))
            actual = add(mul(p, row), mul(level[i + 1], ws[0]), mul(level[i], ws[1]))
            assert actual == p
            earlier[i] = actual
        level = earlier
    assert level[0] == one


if __name__ == '__main__':
    check_rank_cut()
    check_radical_span()
    print('PASS: exact rank cut and radical-span descent with original degree-two monomials.')
