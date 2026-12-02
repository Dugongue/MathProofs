"""Finite controls for the regression fiber and adaptive variance proofs."""

from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import permutations, product
from math import comb, factorial, prod


def chain_weights(path_lengths):
    start = 0
    weights = []
    for length in path_lengths:
        weights.extend(4**exponent for exponent in range(start, start + length))
        start += length + 1
    return weights


def direct_fiber(lengths, weights):
    """Enumerate labeled interval placements by their least unassigned weight."""
    solutions = set()
    for order in permutations(range(len(lengths))):
        remainder = set(weights)
        starts = [0] * len(lengths)
        for j in order:
            first = min(remainder)
            block = {first * 4**i for i in range(lengths[j])}
            if not block <= remainder:
                break
            starts[j] = first
            remainder -= block
        else:
            assert not remainder
            solutions.add(tuple(starts))
    return solutions


def count_fiber(lengths, path_lengths):
    class_sizes = Counter(lengths)
    classes = tuple(sorted(class_sizes))

    @cache
    def count(j, remaining):
        if j == len(path_lengths):
            return int(not any(remaining))
        total = 0
        for used in product(*(range(k + 1) for k in remaining)):
            if sum(a * b for a, b in zip(used, classes)) == path_lengths[j]:
                choices = prod(comb(r, c) for r, c in zip(remaining, used))
                total += choices * factorial(sum(used)) * count(
                    j + 1, tuple(r - c for r, c in zip(remaining, used))
                )
        return total

    return count(0, tuple(class_sizes[x] for x in classes))


def verify_newton(weights):
    sums = [sum(w**k for w in weights) for k in range(1, len(weights) + 1)]
    elementary = [Fraction(1)]
    for k in range(1, len(weights) + 1):
        elementary.append(sum(
            (-1)**(i - 1) * elementary[k - i] * sums[i - 1] for i in range(1, k + 1)
        ) / k)
    direct = [1]
    for w in weights:
        direct = [x + y for x, y in zip(direct + [0], [0] + [w*a for a in direct])]
    assert elementary == direct


def verify_mask(digits):
    gaps = [b - a for values in digits for a, b in zip(values, values[1:])]
    delta = min(gaps)
    bound = max(max(values) for values in digits)
    q = (int(2 * bound / delta) + 2)**2
    eps = delta / 5
    for coordinates in product(*digits):
        encoded = sum(q**j * a for j, a in enumerate(coordinates))
        for error in (-eps, Fraction(0), eps):
            remaining = encoded + error
            for j in reversed(range(len(digits))):
                lower = bound * Fraction(q**j - 1, q - 1)
                matches = [
                    a for a in digits[j]
                    if q**j*a - eps <= remaining <= q**j*a + lower + eps
                ]
                assert matches == [coordinates[j]]
                remaining -= q**j * matches[0]
            assert remaining == error


def main():
    for m in range(1, 7):
        lengths = tuple(range(1, m + 1))
        weights = chain_weights([sum(lengths)])
        verify_newton(weights)
        fiber = direct_fiber(lengths, weights)
        assert len(fiber) == factorial(m)
        signatures = {
            tuple(sorted(start * sum(4**i for i in range(size))
                         for start, size in zip(vector, lengths)))
            for vector in fiber
        }
        assert len(signatures) == factorial(m)
    for lengths, paths, expected in (
        ((1, 1, 2, 2), (3, 3), 16),
        ((4, 4, 4, 4, 7, 7), (15, 15), 432),
        ((4, 4, 4, 6, 6, 6), (15, 15), 0),
    ):
        weights = chain_weights(paths)
        verify_newton(weights)
        assert count_fiber(lengths, paths) == len(direct_fiber(lengths, weights)) == expected
    verify_mask(tuple(tuple(map(Fraction, xs)) for xs in
                      ((0, '1/3', '7/3'), (0, '2/3', 5), (0, '11/5', 9), (0, '1/9', 2))))
    print('Passed factorial fibers through six blocks, exact Newton recovery,')
    print('labeled tiling counts with yes and no controls, and 243 noisy variance decodes.')


if __name__ == '__main__':
    main()
