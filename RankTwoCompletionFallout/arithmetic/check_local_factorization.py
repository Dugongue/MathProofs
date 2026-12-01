"""Replay the fixed-mask oracle reduction with a finite trial-divisor oracle."""

from fractions import Fraction
from functools import lru_cache
from math import gcd, isqrt, prod


def chart(n, a, b):
    d = n * pow(b, -1, a) % a
    return a, b, d, (n - b * d) // a


def witnesses(parameters):
    a, b, d, h = parameters
    n = a * h + b * d
    return ((Fraction(1 - b, a), Fraction(n - d, a), Fraction(n)),
            (Fraction(0), Fraction(h, b), Fraction(n, b)))


def equations_hold(parameters, factors, modulus=None):
    a, b, d, h = parameters
    x, y, u = factors
    residuals = (u - a * y - d, x * u + b * y - h)
    return all(v == 0 if modulus is None else v % modulus == 0 for v in residuals)


@lru_cache(maxsize=None)
def signed_divisors(n):
    return {sign * divisor for i in range(1, isqrt(n) + 1) if n % i == 0
            for divisor in (i, n // i) for sign in (-1, 1)}


def small_primes(bits):
    limit = 32 * (bits + 1) ** 2
    possible = bytearray(b'\x01') * (limit + 1)
    possible[:2] = b'\x00\x00'
    for p in range(2, isqrt(limit) + 1):
        if possible[p]:
            possible[p * p:limit + 1:p] = b'\x00' * (1 + (limit - p * p) // p)
    primes = [p for p, prime in enumerate(possible) if prime]
    assert len(primes) >= 12 * bits + 8
    return primes[:12 * bits + 8]


def proper_factor(n, decide):
    primes = small_primes(n.bit_length())
    chosen = None
    for a in primes:
        if n % a == 0:
            continue
        trivial = {value % a for value in (-1, 1, -n, n)}
        for b in range(1, a):
            if b not in trivial and decide(chart(n, a, b)):
                chosen = a, b
                break
        if chosen is not None:
            break
    if chosen is None:
        return None

    a, b = chosen
    for p in primes:
        if a > 2 * n:
            break
        if (a * n) % p == 0:
            continue
        for residue in range(b, a * p, a):
            if residue % p and decide(chart(n, a * p, residue)):
                a, b = a * p, residue
                break
        else:
            raise AssertionError('lost the divisor class')
    assert a > 2 * n
    representative = b if b <= n else b - a
    divisor = abs(representative)
    assert 1 < divisor < n and n % divisor == 0
    return divisor


def full_factorization(n, decide):
    if n == 1:
        return []
    divisor = proper_factor(n, decide)
    if divisor is None:
        return [n]
    return full_factorization(divisor, decide) + full_factorization(n // divisor, decide)


def prime_powers(modulus):
    current = modulus
    for prime in range(2, modulus + 1):
        if current % prime:
            continue
        power = 1
        while current % prime == 0:
            current //= prime
            power *= prime
        yield power


def modular_witness(parameters, modulus):
    rational = witnesses(parameters)
    result = [0, 0, 0]
    for power in prime_powers(modulus):
        choice = next(w for w in rational if all(gcd(v.denominator, power) == 1 for v in w))
        remaining = modulus // power
        weight = remaining * pow(remaining, -1, power)
        for index, entry in enumerate(choice):
            residue = entry.numerator * pow(entry.denominator, -1, power) % power
            result[index] += residue * weight
    return [value % modulus for value in result]


def main():
    queries = 0

    def decide(parameters):
        nonlocal queries
        queries += 1
        a, b, d, h = parameters
        n = a * h + b * d
        assert gcd(a, b) == 1 and n == a * h + b * d
        if queries <= 1500:
            first, second = witnesses(parameters)
            assert equations_hold(parameters, first) and equations_hold(parameters, second)
            assert all(a % v.denominator == 0 for v in first)
            assert all(b % v.denominator == 0 for v in second)
        factors = {s for s in signed_divisors(n) if (s - b) % a == 0}
        for s in factors:
            assert (n // s - d) % a == 0
            assert equations_hold(parameters, ((s - b) // a, (n // s - d) // a, n // s))
        return bool(factors)

    for exponent in (1, 3, 5, 7):
        n = 19 ** exponent
        parameters = (5, 2, 2, (n - 4) // 5)
        assert not decide(parameters)
        for modulus in range(2, 151):
            assert equations_hold(parameters, modular_witness(parameters, modulus), modulus)

    samples = [*range(1, 161), 101 * 103, 1009 * 1013, 13 ** 4, 17 * 23 * 47]
    for n in samples:
        result = full_factorization(n, decide)
        assert prod(result) == n
        assert all(len(signed_divisors(p)) == 4 for p in result)
    print(f'Factored {len(samples)} integers with {queries} promised fixed-mask oracle queries.')
    print('Checked the local/global gap for four exponents and every modulus from 2 to 150.')


if __name__ == '__main__':
    main()
