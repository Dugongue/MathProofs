"""Small independent enumeration for Constant periodic data and undecidable integral sections."""
from collections import Counter
from itertools import product
from math import gcd


def local_test(p, f):
    n = p**f
    units = [i for i in range(n) if gcd(i, n) == 1]
    rs = [r for r in units if p == 2 or (1 - r) % p]
    cases = set()
    for c in sorted({6 * v % n for v in range(n)}):
        actual = set()
        for x, y in product(units, repeat=2):
            if (x + 2 * y + c) % p:
                for a, b in product(range(n), repeat=2):
                    if (a * (x - c) + b * (2 * y + c) - 1) % n == 0:
                        actual.add((x, y, a, b))
        chart = set()
        for y, r, h in product(units, rs, range(n)):
            d = (2 * y + c) % n
            if d % p:
                cases.add("second")
                x = -d * r % n
                a, b = h, ((1 - h * (x - c)) * pow(d, -1, n)) % n
            else:
                cases.add("first" if p == 2 else "third")
                x = r if p == 2 else c * r % n
                a, b = ((1 - h * d) * pow(x - c, -1, n)) % n, h
            chart.add((x, y, a, b))
        expected = (n // p)**3 * p * (p - 1) * (p - (1 if p == 2 else 2))
        assert len(actual) == len(chart) == expected
        assert chart == actual
    return cases


def multiply_factor(series, a, k):
    """Multiply by (1-a*u)^(-k), truncating to the original length."""
    out = series.copy()
    for _ in range(abs(k)):
        if k > 0:
            for i in range(1, len(out)):
                out[i] += a * out[i - 1]
        else:
            for i in range(len(out) - 1, 0, -1):
                out[i] -= a * out[i - 1]
    return out


def zeta_test(p, m, order=12):
    eps = 1 if p == 2 else 2
    fixed = [0] + [q**(m + 1) * (q - 1) * (q - eps)
                   for q in (p**i for i in range(1, order + 1))]
    packets = Counter()
    for n in range(1, order + 1):
        left = fixed[n] - sum(d * packets[d] for d in range(1, n) if n % d == 0)
        assert left >= 0 and left % n == 0
        packets[n] = left // n
    # Local zeta coefficients from the orbit counts via the logarithmic derivative.
    coeff = [1]
    for n in range(1, order + 1):
        value = sum(coeff[n - i] * sum(d * packets[d] for d in range(1, i + 1)
                                        if i % d == 0) for i in range(1, n + 1))
        assert value % n == 0
        coeff.append(value // n)
    generic = [1] + [0] * order
    for j, k in [(m + 3, 1), (m + 2, -3), (m + 1, 2)]:
        generic = multiply_factor(generic, p**j, k)
    if p == 2:
        generic = multiply_factor(generic, p**(m + 1), -1)
        generic = multiply_factor(generic, p**(m + 2), 1)
    assert generic == coeff


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    moduli = [(2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3),
              (5, 1), (5, 2), (7, 1), (11, 1)]
    seen = set()
    for prime, exponent in moduli:
        seen.update(local_test(prime, exponent))
    assert seen == {"first", "second", "third"}
    for prime, dimension in product([2, 3, 5, 7, 11, 13], [0, 1, 3, 10]):
        zeta_test(prime, dimension)
    print("All three charts verified on 11 residue rings.")
    print("24 local zeta expansions agree through degree 12.")
