"""Exact checks for the odd-prime coefficients and five-vertex rank locus."""
import itertools
import json
import math
import random


def check_matching_coefficients(prime):
    pairs = (prime + 1) // 2
    matchings = 1
    for size in range(1, pairs + 1):
        matchings *= 2 * size - 1
    shift = -pow(2, -1, prime)
    constant = -pow(math.factorial(pairs - 1), -1, prime)
    for j in range(pairs + 1):
        degree_four = prime + 1 - j
        degree_five = prime + 2 - j
        even = (-1) ** (degree_four - 1) * math.factorial(degree_four - 1)
        odd = (-1) ** (degree_five - 1) * math.factorial(degree_five - 1)
        assert (even - constant * matchings * shift ** (pairs - j)) % prime == 0
        assert (2 * odd + (prime + 2 - 2 * j) * even) % prime == 0
        if j < pairs:
            matchings //= 2 * (pairs - j) - 1


def brute_three_hafnians():
    edges = list(itertools.combinations(range(5), 2))
    edge_number = {edge: i for i, edge in enumerate(edges)}
    tests = []
    for a, b, c, d in itertools.combinations(range(5), 4):
        tests.append((
            (edge_number[a, b], edge_number[c, d]),
            (edge_number[a, c], edge_number[b, d]),
            (edge_number[a, d], edge_number[b, c]),
        ))
    return sum(
        all(sum(values[i] * values[j] for i, j in test) % 3 == 0 for test in tests)
        for values in itertools.product(range(3), repeat=len(edges))
    )


def add9(a, b):
    return ((a % 3 + b % 3) % 3) + 3 * ((a // 3 + b // 3) % 3)


def mul9(a, b):
    x, y = a % 3, a // 3
    z, w = b % 3, b // 3
    return ((x * z - y * w) % 3) + 3 * ((x * w + y * z) % 3)


def chart_count_nine():
    sum9 = lambda terms: add9(add9(terms[0], terms[1]), terms[2])
    counts = []
    for support in range(4):
        u = [int(i < support) for i in range(3)]
        count = 0
        for v in itertools.product(range(9), repeat=3):
            first = sum9([mul9(mul9(u[i], u[j]), v[3 - i - j])
                          for i, j in itertools.combinations(range(3), 2)])
            second = sum9([mul9(mul9(v[i], v[j]), u[3 - i - j])
                           for i, j in itertools.combinations(range(3), 2)])
            count += int(first == second == 0)
        counts.append(count)
    return counts


def hafnian(vertices, edge):
    if not vertices:
        return 1
    first, *tail = vertices
    return sum(edge[first, second] * hafnian(tail[:i] + tail[i+1:], edge)
               for i, second in enumerate(tail))


def check_pivot_identities():
    rng = random.Random(421)
    cases = 0
    for prime, h in ((3, 2), (5, 3), (7, 4)):
        vertices = list(range(2 * h + 1))
        border = vertices[2:]
        for _ in range(12):
            weights = {e: rng.randrange(prime)
                       for e in itertools.combinations(vertices, 2)}
            weights[0, 1] = 1
            for first, second in ((0, 1), (1, 0)):
                # The two coordinate choices leave the same normalized pivot.
                value = 0
                for i in border:
                    remaining = [j for j in border if j != i]
                    value += weights[first, i] * hafnian([0, 1, *remaining], weights)
                value -= hafnian([first, *border], weights)
                expected = 0
                for i, j in itertools.combinations(border, 2):
                    for k in border:
                        if k in (i, j):
                            continue
                        remaining = [v for v in border if v not in (i, j, k)]
                        expected += (2 * weights[first, i] * weights[first, j]
                                     * weights[second, k] * hafnian(remaining, weights))
                assert (value - expected) % prime == 0
                cases += 1
    return cases


def main():
    primes = (3, 5, 7, 11, 13, 17, 19, 23)
    for prime in primes:
        check_matching_coefficients(prime)
    count_three = brute_three_hafnians()
    assert count_three == 6 * 3**5 - 15 * 3**3 + 15 * 3**2 - 5 * 3
    chart_nine = chart_count_nine()
    assert chart_nine == [9**3, 9 * 17, 9**2, 9]
    print(json.dumps({
        "checked_primes": primes,
        "hafnian_point_count_F3": count_three,
        "pivot_chart_counts_F9": chart_nine,
        "general_pivot_controls": check_pivot_identities(),
    }))


if __name__ == "__main__":
    main()
