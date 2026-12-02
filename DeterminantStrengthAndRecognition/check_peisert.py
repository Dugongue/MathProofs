"""Certify the local rational nullity by modular Fourier blocks."""

from itertools import product
from math import isqrt


def prime_factors(value):
    result = []
    candidate = 2
    while candidate * candidate <= value:
        if value % candidate == 0:
            result.append(candidate)
            while value % candidate == 0:
                value //= candidate
        candidate += 1
    if value > 1:
        result.append(value)
    return result


def field(p, degree):
    q = p**degree
    weights = [p**i for i in range(degree)]
    digits = [tuple((a // weight) % p for weight in weights) for a in range(q)]

    def encode(coefficients):
        return sum(weight * (entry % p) for weight, entry in zip(weights, coefficients))

    def subtract(a, b):
        return encode([x-y for x, y in zip(digits[a], digits[b])])

    factors = prime_factors(q-1)
    for relation in product(range(p), repeat=degree):
        if relation[0] == 0:
            continue

        def multiply(a, b):
            terms = [0] * (2*degree-1)
            for i, x in enumerate(digits[a]):
                if x:
                    for j, y in enumerate(digits[b]):
                        terms[i+j] += x*y
            for i in range(2*degree-2, degree-1, -1):
                lead = terms[i] % p
                if lead:
                    for j, coefficient in enumerate(relation):
                        terms[i-degree+j] -= lead*coefficient
            return encode(terms)

        def power(a, exponent):
            result = 1
            while exponent:
                if exponent % 2:
                    result = multiply(result, a)
                a = multiply(a, a)
                exponent //= 2
            return result

        # A unit of order q-1 makes all nonzero elements of the quotient
        # units. It certifies irreducibility and primitivity simultaneously.
        if power(p, q-1) == 1 and all(power(p, (q-1)//f) != 1 for f in factors):
            return q, p, multiply, subtract, power
    raise ValueError("no primitive polynomial found")


def split_prime(m):
    factor = 1
    while True:
        ell = m*factor + 1
        if ell >= 3 and all(ell % i for i in range(2, isqrt(ell)+1)):
            factors = prime_factors(ell-1)
            generator = next(g for g in range(2, ell)
                             if all(pow(g, (ell-1)//f, ell) != 1 for f in factors))
            return ell, pow(generator, factor, ell)
        factor += 1


def check_peisert(p, degree):
    q, g, multiply, subtract, power = field(p, degree)
    s = p**(degree//2)
    assert s % 4 == 3 and s >= 7
    m = (q-1)//4
    h = power(g, 4)
    powers = [1]
    for _ in range(m-1):
        powers.append(multiply(powers[-1], h))
    classes = [powers, [multiply(g, x) for x in powers]]
    neighbors = set(classes[0]) | set(classes[1])
    roots = [1, g]
    rows = [[[
        k for k, y in enumerate(classes[b]) if subtract(roots[a], y) in neighbors
    ] for b in range(2)] for a in range(2)]
    ell, root = split_prime(m)
    roots_of_unity = [pow(root, k, ell) for k in range(m)]
    rank = 0
    eigenvalue = (s-1)//2
    for j in range(m):
        block = [[
            (sum(roots_of_unity[(j*k) % m] for k in rows[a][b])
             - (eigenvalue if a == b else 0)) % ell
            for b in range(2)
        ] for a in range(2)]
        a, b = block[0]
        c, d = block[1]
        if (a*d-b*c) % ell:
            rank += 2
        elif any((a, b, c, d)):
            rank += 1
    nullity = 2*m-rank
    assert nullity == eigenvalue
    return q, ell, rank, nullity


if __name__ == "__main__":
    for characteristic, extension_degree in [(7, 2), (11, 2), (19, 2), (23, 2),
                                               (3, 6), (31, 2), (43, 2)]:
        q, ell, rank, nullity = check_peisert(characteristic, extension_degree)
        print(f"Peisert {q}: rank {rank} modulo {ell}, certified rational nullity {nullity}.")
