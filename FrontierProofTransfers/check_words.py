"""Exact controls for recovering sparse pairwise interleavings from queries."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb, lcm
from random import Random


def linear_system(matrix, right):
    rows = [[Fraction(v) for v in row + [value]] for row, value in zip(matrix, right)]
    dimension = len(rows)
    for j in range(dimension):
        pivot = next((i for i in range(j, dimension) if rows[i][j]), None)
        if pivot is None:
            return None
        rows[j], rows[pivot] = rows[pivot], rows[j]
        scale = rows[j][j]
        rows[j] = [value / scale for value in rows[j]]
        for i in range(dimension):
            if i != j and rows[i][j]:
                scale = rows[i][j]
                rows[i] = [x - scale * y for x, y in zip(rows[i], rows[j])]
    return [row[-1] for row in rows]


def evaluate(coefficients, point):
    value = 0
    for coefficient in reversed(coefficients):
        value = value * point + coefficient
    return value


def remainder(dividend, divisor):
    result = dividend[:]
    while result and len(result) >= len(divisor):
        scale = result[-1] / divisor[-1]
        offset = len(result) - len(divisor)
        for j, coefficient in enumerate(divisor):
            result[offset + j] -= scale * coefficient
        while result and result[-1] == 0:
            result.pop()
    return result


def integer_roots(coefficients, upper):
    derivative = [i * coefficient for i, coefficient in enumerate(coefficients)][1:]
    chain = [coefficients, derivative]
    while next_polynomial := remainder(chain[-2], chain[-1]):
        chain.append([-value for value in next_polynomial])

    def variations(point):
        values = [evaluate(poly, point) for poly in chain]
        signs = [value > 0 for value in values if value]
        return sum(first != second for first, second in zip(signs, signs[1:]))

    def isolate(left, right):
        count = variations(Fraction(2 * left - 1, 2)) - variations(Fraction(2 * right + 1, 2))
        if count == 0:
            return []
        if left == right:
            assert count == 1 and evaluate(coefficients, left) == 0
            return [left]
        middle = (left + right) // 2
        return isolate(left, middle) + isolate(middle + 1, right)

    roots = isolate(0, upper)
    assert len(roots) == len(coefficients) - 1
    return roots


def probe(word, a, b, order):
    seen_a = 0
    count = 0
    for symbol in word:
        if symbol == a:
            seen_a += 1
        elif symbol == b:
            count += comb(seen_a, order)
    return count


def finite_difference_moments(readings, lag):
    # Convert the Taylor coefficients of (1-(1+X)^lag) G(1+X) to powers.
    taylor = [0] + [
        -sum(comb(lag, j) * readings[i - j] for j in range(1, i + 1))
        for i in range(1, len(readings) + 1)
    ]
    moments = [taylor[0]]
    for order in range(1, len(taylor)):
        values = [i**order for i in range(order + 1)]
        total = 0
        for coefficient in taylor[: order + 1]:
            total += coefficient * values[0]
            values = [right - left for left, right in zip(values, values[1:])]
        moments.append(total)
    return moments


def recover(readings, lag, upper):
    moments = finite_difference_moments(readings, lag)
    bound = len(moments) // 2
    for size in range(bound, 0, -1):
        lhs = [[moments[i + j] for j in range(size)] for i in range(size)]
        rhs = [-moments[i + size] for i in range(size)]
        polynomial = linear_system(lhs, rhs)
        if polynomial is not None:
            nodes = integer_roots([*polynomial, Fraction(1)], upper)
            weights = linear_system([[node**j for node in nodes] for j in range(size)], moments[:size])
            return dict(zip(nodes, weights))
    return {}


def pair_model(blocks, a, b):
    lag = lcm(*(block.count(a) for block in blocks if block.count(a)))
    bound = max(1, sum(2 * block.count(b) * (lag // block.count(a))
                       if block.count(a) else 2 * bool(block.count(b)) for block in blocks))
    return lag, bound


def numerator(word, a, b, lag):
    result = Counter()
    index = 0
    for symbol in word:
        if symbol == a:
            index += 1
        elif symbol == b:
            result[index] += 1
            result[index + lag] -= 1
    return {node: weight for node, weight in result.items() if weight}


def prefix_count(terms, lag, upper):
    return sum(weight * (1 + (upper - node) // lag) for node, weight in terms.items() if node <= upper)


def replay_words():
    blocks = ("01", "020", "111", "0021")
    checked = 0
    for powers in product(range(3), repeat=len(blocks)):
        word = "".join(block * power for block, power in zip(blocks, powers))
        for a, b in combinations("012", 2):
            lag, bound = pair_model(blocks, a, b)
            readings = [probe(word, a, b, j) for j in range(2 * bound - 1)]
            terms = recover(readings, lag, len(word) + lag)
            assert terms == numerator(word, a, b, lag)
            assert prefix_count(terms, lag, word.count(a)) == word.count(b)
            checked += 1
    return checked


def replay_long_words():
    # For (01)^r, every b is in a distinct a-gap and the probe is a hockey-stick sum.
    rng = Random(20261201)
    checked = 0
    for bits in (60, 120, 200):
        r = rng.getrandbits(bits) + 2**bits
        readings = [r, comb(r + 1, 2), comb(r + 1, 3)]
        terms = recover(readings, 1, r + 2)
        assert terms == {1: 1, r + 1: -1}
        assert prefix_count(terms, 1, r - 5) == r - 5
        checked += 1
    return checked


if __name__ == "__main__":
    count = replay_words()
    long_count = replay_long_words()
    print(f"PASS: {count} exact pairwise recovery cases and {long_count} compressed large-length cases")
