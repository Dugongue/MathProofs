"""Independent finite arithmetic replay of the Aztec invariant factors."""

from fractions import Fraction
from math import gcd, prod
from random import Random


def operator(n, coefficients):
    a, b, c, d = coefficients
    size = n * (n + 1)
    output = [[0] * size for _ in range(size)]
    for r in range(n + 1):
        for s in range(n):
            row = output[r * n + s]
            for p, q, weight in ((r, s, a), (r, s + 1, b),
                                 (r - 1, s, c), (r - 1, s + 1, d)):
                if 0 <= p < n:
                    row[p * (n + 1) + q] += weight
    return output


def rational_pivots(matrix):
    a = [list(map(Fraction, row)) for row in matrix]
    size = len(a)
    count, determinant = 0, 1
    for j in range(size):
        pivot = next((i for i in range(count, size) if a[i][j]), None)
        if pivot is None:
            continue
        if pivot != count:
            a[pivot], a[count] = a[count], a[pivot]
            determinant = -determinant
        value = a[count][j]
        determinant *= value
        for i in range(count + 1, size):
            if a[i][j]:
                c = a[i][j] / value
                a[i][j + 1:] = [x - c*y for x, y in
                                zip(a[i][j + 1:], a[count][j + 1:])]
                a[i][j] = 0
        count += 1
    return count, abs(determinant) if count == size else 0


def primes_of(value):
    divisor = 2
    while divisor * divisor <= value:
        if value % divisor == 0:
            yield divisor
            while value % divisor == 0:
                value //= divisor
        divisor += 1
    if value > 1:
        yield value


def valuation(value, p, cap):
    v = 0
    while v < cap and value % p == 0:
        value //= p
        v += 1
    return v


def modular_smith_valuations(matrix, p, cap):
    modulus = p**cap
    a = [[x % modulus for x in row] for row in matrix]
    size = len(a)
    values = []
    for k in range(size):
        pivot = min((valuation(a[i][j], p, cap), i, j)
                    for i in range(k, size) for j in range(k, size))
        v, i, j = pivot
        if v == cap:
            return values + [cap] * (size - k)
        values.append(v)
        a[i], a[k] = a[k], a[i]
        for row in a:
            row[k], row[j] = row[j], row[k]
        pp = p**v
        unit_inverse = pow(a[k][k] // pp, -1, modulus // pp)
        for i in range(k + 1, size):
            if a[i][k]:
                scale = (a[i][k] // pp) * unit_inverse % (modulus // pp)
                for j in range(k + 1, size):
                    a[i][j] = (a[i][j] - scale * a[k][j]) % modulus
                a[i][k] = 0
        # The first column is now zero below its pivot, so clearing the
        # corresponding row by column operations cannot alter the remainder.
    return values


def check(matrix, predicted, primes):
    count, absolute_determinant = rational_pivots(matrix)
    assert count == sum(x != 0 for x in predicted)
    assert absolute_determinant == prod(predicted)
    for p in primes:
        cap = max(valuation(x, p, 100) for x in predicted if x) + 1
        assert modular_smith_valuations(matrix, p, cap) == [
            valuation(x, p, cap) for x in predicted
        ]


def main():
    rng = Random(103)
    cases = [tuple(rng.randint(-9, 9) for _ in range(4)) for _ in range(18)]
    cases += [(0, 0, 0, 0), (-1, 1, 1, 1), (2, 4, 1, 2),
              (6, 0, 0, 9), (0, 7, 0, 0)]
    for n in range(1, 7):
        for coefficients in cases:
            a, b, c, d = coefficients
            content = gcd(a, b, c, d)
            matrix = operator(n, coefficients)
            if not content:
                check(matrix, [0] * len(matrix), ())
                continue
            determinant = abs(a*d - b*c)
            q = determinant // content**2
            predicted = [content] * (n*n)
            predicted += [content * q**k for k in range(1, n + 1)]
            check(matrix, predicted, primes_of(determinant or content))
    perturbations = (-13, -5, -3, -1, 1, 3, 5, 13)
    for n in (2, 4, 6, 8):
        base = operator(n, (-1, 1, 1, 1))
        for t in perturbations:
            matrix = [[x + t for x in row] for row in base]
            last = 2**n * abs(2 + t * ((n + 1)**2 - 2**n))
            predicted = [1] * (n*n + 1)
            predicted += [2**k for k in range(2, n)]
            predicted.append(last)
            check(matrix, predicted, primes_of(last))
    print(f"{6 * len(cases)} weighted and {4 * len(perturbations)} "
          "rank-one cases passed rational elimination and prime-power checks")


if __name__ == "__main__":
    main()