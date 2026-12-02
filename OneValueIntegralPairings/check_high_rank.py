"""Exact controls for the chain balancing and singular-block recurrence arguments."""
from fractions import Fraction
from random import Random


def rank(columns):
    pivots = {}
    for column in columns:
        v = list(map(Fraction, column))
        for i in sorted(pivots):
            if v[i]:
                a = v[i]
                v = [b - a * c for b, c in zip(v, pivots[i])]
        if any(v):
            i = next(i for i, a in enumerate(v) if a)
            pivots[i] = [a / v[i] for a in v]
    return len(pivots)


def balance(degrees, count, rng):
    n = sum(degrees)
    zero = [0] * n
    basis = [[int(i == j) for i in range(n)] for j in range(n)]
    images = []
    chains = []
    offset = 0
    for d in degrees:
        chains.append(basis[offset:offset + d])
        images.extend(basis[offset + 1:offset + d])
        images.append(zero[:offset] + [rng.randint(-3, 3) for _ in range(d)]
                      + zero[offset + d:])
        offset += d
    chains.extend([] for _ in range(count - len(chains)))

    def step(v):
        return [sum(a * column[i] for a, column in zip(v, images)) for i in range(n)]

    while True:
        chains.sort(key=len)
        short, long = chains[0], chains[-1]
        b, a = len(short), len(long)
        if a - b <= 1:
            break
        for coefficient in [1, 2]:
            f = short[0] if short else zero
            mixed = [x + coefficient * y for x, y in zip(f, long[a-b-1])]
            replacement = [mixed]
            for _ in range(b):
                replacement.append(step(replacement[-1]))
            other = [*long[:-1], *(v for block in chains[1:-1] for v in block)]
            if rank(other + replacement) == n:
                break
        else:
            raise AssertionError("both mixing scalars failed")
        chains[0], chains[-1] = replacement, long[:-1]
    assert min(map(len, chains)) >= 3
    assert rank([v for block in chains for v in block[:3]]) == 3 * count


def recurrence(coefficients, k, rng):
    m = len(coefficients)
    y = [rng.randrange(-3, 4) for _ in range(m)]
    for i in range(k + 1 - m):
        y.append(-sum(a * b for a, b in zip(coefficients, y[i:i+m])))
    p = coefficients + [1]
    tests = []
    for shift in range(k - m):
        for start in [shift, shift + 1]:
            row = [0] * start + p + [0] * (k-start-m)
            assert sum(a * b for a, b in zip(row, y)) == 0
            tests.append(row)
    assert rank(tests) == k + 1 - m


if __name__ == "__main__":
    rng = Random(61201)
    balances = recurrences = profiles = 0
    for d in range(1, 15):
        for e in range(d + 1):
            degrees = [d] + ([e] if e else [])
            for count in [2, 3]:
                if sum(degrees) >= 3 * count:
                    for _ in range(2):
                        balance(degrees, count, rng)
                        balances += 1
    for coeffs in [[2], [-3], [1, 0], [-2, 0], [1, -2], [5, 3]]:
        for k in range(len(coeffs) + 1, 15):
            recurrence(coeffs, k, rng)
            recurrences += 1
    for d in range(13):
        for e in range(d + 1):
            for a in range(13):
                for b in range(a+1):
                    if d+e+a+b < 9:
                        continue
                    s = (a+2)//3 + (b+2)//3
                    t = 3-s
                    if s < 3 and t > 1:
                        assert d+e >= 3*t
                    elif s < 3 and d < 3:
                        assert e >= 1 and a >= 3
                    profiles += 1
    print(f"Passed {balances} chain bases, {recurrences} recurrences, {profiles} rank profiles.")
