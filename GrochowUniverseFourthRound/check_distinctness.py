from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, prod


def rank_mod_p(matrix, p):
    a = [row[:] for row in matrix]
    pivot = 0
    for column in range(len(a[0])):
        row = next((i for i in range(pivot, len(a)) if a[i][column]), None)
        if row is None:
            continue
        a[pivot], a[row] = a[row], a[pivot]
        inverse = pow(a[pivot][column], -1, p)
        for i in range(pivot + 1, len(a)):
            multiplier = a[i][column] * inverse
            a[i] = [(x - multiplier * y) % p for x, y in zip(a[i], a[pivot])]
        pivot += 1
    return pivot


def predicted_rank(n, p, w, support_sum, reciprocal_sum):
    if w < n:
        return w + (support_sum != 0)
    if (n - 2) % p == 0:
        return n - (1 if reciprocal_sum else 2)
    return n - ((support_sum * reciprocal_sum - (2 - n)**2) % p == 0)


def odds_by_counts(n, p):
    counts = Counter({(0, 0): 1})
    out = Counter()
    restricted = (n - 2) % p == 0
    for size in range(n + 1):
        for (s, r), count in counts.items():
            if not restricted or s == 0:
                weight = comb(n, size) * count * (p if restricted else 1)
                out[predicted_rank(n, p, size, s, r)] += weight
        new = Counter()
        for (s, r), count in counts.items():
            for u in range(1, p):
                new[(s + u) % p, (r + pow(u, -1, p)) % p] += count
        counts = new
    return out


def odd_controls():
    cases = ((3, 3), (3, 4), (3, 5), (3, 6), (5, 3), (5, 4), (7, 3))
    for p, n in cases:
        brute = Counter()
        for x in product(range(p), repeat=n):
            contraction = [
                [sum(x[i] for i in range(n) if i != j and i != k) % p if j != k else 0
                 for k in range(n)]
                for j in range(n)
            ]
            brute[rank_mod_p(contraction, p)] += 1
        expected = odds_by_counts(n, p)
        assert brute == expected, (p, n, brute, expected)
    bias = sum(Fraction(count, 3**(6 + r)) for r, count in odds_by_counts(6, 3).items())
    assert bias == Fraction(8821, 531441)
    print(f'Complete triples: {len(cases)} full odd-prime rank distributions')


def gl_order(n, q):
    return prod(q**n - q**i for i in range(n))


def sp_order(n, q):
    assert n % 2 == 0 and n >= 0
    r = n // 2
    return q**(r*r) * prod(q**(2*i) - 1 for i in range(1, r+1))


def even_nonzero(n, d, q):
    numerator = (q**n - 1) * gl_order(d-1, q) * sp_order(n-2, q)
    denominator = (q-1) * q**(n*(d-1)) * sp_order(d-2, q) * sp_order(n-d, q)
    return Fraction(numerator, denominator)


def predicted_bias(n, d, q):
    dim = n - (n-d) % 2
    if d % 2 == 0:
        return 1 - even_nonzero(dim, d, q)
    m, s = d-1, dim-1
    all_zero = Fraction(1, q**m)
    full_frame = Fraction(gl_order(m, q) * sp_order(s, q), q**(s*m) * sp_order(m, q) * sp_order(s-m, q))
    return 1 - (1 - all_zero) * even_nonzero(s, m, q) - all_zero * full_frame


def exterior_extend(coordinates, v, full_mask):
    result = 0
    bits = coordinates
    while bits:
        coordinate = bits & -bits
        bits ^= coordinate
        subset = coordinate.bit_length() - 1
        available = v & (full_mask ^ subset)
        while available:
            unit = available & -available
            available ^= unit
            result ^= 1 << (subset | unit)
    return result


def binary_controls():
    cases = 0
    for n in range(3, 7):
        states = Counter({1: 1})
        vectors = 1 << n
        for d in range(2, n+1):
            next_states = Counter()
            for element, count in states.items():
                for v in range(vectors):
                    next_states[exterior_extend(element, v, vectors-1)] += count
            states = next_states
            if d < 3:
                continue
            # All distinct tensor coefficients are 1. With a last basis vector,
            # sum the exterior coordinates whose index sets avoid that vector.
            masks = [sum(1 << subset for subset in range(vectors) if not subset & (1 << j))
                     for j in range(n)]
            zero = sum(count for element, count in states.items()
                       if all((element & mask).bit_count() % 2 == 0 for mask in masks))
            assert Fraction(zero, vectors**(d-1)) == predicted_bias(n, d, 2), (n, d)
            cases += 1
    print(f'Distinctness tensors: {cases} exact binary biases compared with exterior enumeration')


if __name__ == '__main__':
    odd_controls()
    binary_controls()
