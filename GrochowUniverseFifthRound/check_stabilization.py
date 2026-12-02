from math import factorial
from random import Random


def multiply(a, b, p):
    result = [0] * len(a)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y and not i & j:
                    result[i | j] = (result[i | j] + x*y) % p
    return result


def monomial(v, subset, p):
    result = 1
    for i, x in enumerate(v):
        if subset & (1 << i):
            result = result * x % p
    return result


def squarefree_product(columns, m, p):
    result = [1] + [0] * ((1 << m) - 1)
    for v in columns:
        factor = [1] + [0] * ((1 << m) - 1)
        for i, x in enumerate(v):
            factor[1 << i] = x
        result = multiply(result, factor, p)
    return result


def from_moments(columns, m, p):
    result = [1] + [0] * ((1 << m) - 1)
    for j in range(1, 1 << m):
        k = j.bit_count()
        coefficient = (-1)**(k-1) * factorial(k-1) % p
        if coefficient == 0:
            continue
        factor = [1] + [0] * ((1 << m) - 1)
        factor[j] = coefficient * sum(monomial(v, j, p) for v in columns) % p
        result = multiply(result, factor, p)
    return result


def partitions(bits):
    if not bits:
        yield ()
        return
    first, *tail = bits
    for partition in partitions(tail):
        yield (first, *partition)
        for i, block in enumerate(partition):
            yield (*partition[:i], block | first, *partition[i+1:])


def shortened_partition_value(coefficients, columns, last, m, p):
    top = (1 << m) - 1
    factors = {}
    for subset in range(1, top):
        k = subset.bit_count()
        if k < p:
            terms = sum(x * monomial(v, subset, p) for x, v in zip(last, columns))
            factors[top ^ subset] = (-1)**k * factorial(k) * terms % p
    for partition in partitions([1 << i for i in range(m)]):
        blocks = len(partition)
        if blocks in (1, m):
            continue
        j = next(block for block in partition if block.bit_count() >= 2)
        product = (-1)**blocks * factorial(blocks - 1) * sum(last)
        for block in partition:
            if block != j:
                product = product * coefficients[block] % p
        factors[j] = (factors[j] + product) % p
    return sum(coefficients[j] * factor for j, factor in factors.items()) % p


def check():
    rng = Random(42564)
    moment_checks = 0
    contraction_checks = 0
    shortened_checks = 0
    for p in (2, 3, 5, 7):
        for m in (p-1, p, p+1):
            for n in (m-1, m+1, 2*m+1):
                for _ in range(3):
                    columns = [[rng.randrange(p) for _ in range(m)] for _ in range(n)]
                    coefficients = squarefree_product(columns, m, p)
                    assert coefficients == from_moments(columns, m, p)
                    moment_checks += 1
                    expected = []
                    top = (1 << m) - 1
                    for i, v in enumerate(columns):
                        direct = squarefree_product(columns[:i] + columns[i+1:], m, p)[top]
                        formula = sum((-1)**j.bit_count() * factorial(j.bit_count())
                                      * coefficients[top ^ j] * monomial(v, j, p)
                                      for j in range(top + 1)) % p
                        assert direct == formula
                        expected.append(direct)
                        contraction_checks += 1
                    if m == p+1:
                        last = [rng.randrange(p) for _ in columns]
                        assert shortened_partition_value(coefficients, columns, last, m, p) == (
                            sum(x*y for x, y in zip(last, expected)) % p
                        )
                        shortened_checks += 1
    print(f'{moment_checks} moment products, {contraction_checks} contractions, '
          f'{shortened_checks} shortened partition decompositions')


if __name__ == '__main__':
    check()
