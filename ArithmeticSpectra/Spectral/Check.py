"""Small exact tests for the spectral examples. Run with Python 3.10+."""
from itertools import product
from math import isqrt


def primitive_powers(p, n):
    """Represent sum a_i X^i by its base p digits, a_0 first."""
    assert p >= 3 and p % 2 and all(p % d for d in range(2, isqrt(p) + 1))
    q = p**n
    for coeffs in product(range(p), repeat=n):
        # The norm of a primitive element must generate the prime field units.
        norm = (-1)**(n+1) * coeffs[0] % p
        if not norm or any(pow(norm, j, p) == 1 for j in range(1, p-1)):
            continue
        # In the quotient by X^n - sum c_i X^i, test X as generator.
        seen = set()
        powers = []
        z = 1
        while z and z not in seen:
            powers.append(z)
            seen.add(z)
            h, lo = divmod(z * p, q)
            z = lo if not h else sum(((lo // p**i + h * c) % p) * p**i
                                     for i, c in enumerate(coeffs))
        if z == 1 and len(seen) == q - 1:
            # Every nonzero element is a unit, so the quotient is a field.
            return powers
    raise AssertionError("No generator found")


def counts(p, n, ell):
    q = p**n
    a = primitive_powers(p, n)
    # Tabulate multiplicities by enumerating squares, with zero included.
    squares = [0] * q
    squares[0] = 1
    for j in range(q - 1):
        squares[a[2 * j % (q - 1)]] += 1
    out = []
    for sign in (-1, 1):
        count = squares[sign % p]  # x=0
        for j in range(q - 1):
            y2 = a[ell * j % (q - 1)]
            count += squares[y2 - y2 % p + (y2 + sign) % p]
        out.append(count)
    return out


def lift_counts(p, ell):
    # Independent disjoint enumeration over Z/p^2 using a square histogram.
    m = p * p
    squares = [0] * m
    for y in range(m):
        squares[(y*y) % m] += 1
    return [sum(squares[(pow(x, ell, m) + s) % m] for x in range(m))
            for s in (-1, 1)]


def test(p, g, limit):
    ell = 2*g + 1
    assert all(ell % d for d in range(2, isqrt(ell)+1))
    assert g % 2 == 1 and p >= 5 and p % 4 == 3
    assert next(j for j in range(1, ell) if pow(p, j, ell) == 1) == g
    assert limit >= g
    values = []
    for n in range(1, limit+1):
        left, right = counts(p, n, ell)
        if n == 1:
            assert lift_counts(p, ell) == [p * left, p * right]
        u, v = p**n - left, p**n - right
        assert v == (-1)**n * u
        assert (left != right) == (n % (2*g) == g)
        if n % g:
            assert u == 0
        if n == g:
            assert u % ell == 1 and u % g == 0
        values.append(u)
    c = -values[g-1] // g
    seq = [2, -c]
    for k in range(2, limit // g + 1):
        seq.append(-c * seq[-1] - p**g * seq[-2])
    for k in range(1, len(seq)):
        assert values[g*k - 1] == g * seq[k]
    print("p =", p, "g =", g, "signed traces =", values, "middle coefficient =", c)


if __name__ == "__main__":
    test(7, 1, 5)
    test(11, 3, 4)
    test(23, 3, 3)
    for p in (5, 13, 17):
        assert counts(p, 1, 7)[0] == counts(p, 1, 7)[1]
    print("Spectral checks passed.")
