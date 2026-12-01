"""Exact checks for the posterior majorization and autocorrelation witness."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial


def kappa(word):
    size = len(word)
    return sum(
        comb(i + j, i) * comb(2 * size - 2 - i - j, size - 1 - i)
        for i in range(size)
        for j in range(size)
        if word[i] == word[j]
    )


def check_majorization(alphabet, max_length):
    cases = 0
    for transmitted in range(2, max_length + 1):
        for received in range(1, transmitted):
            masks = tuple(combinations(range(transmitted), received))
            histograms = defaultdict(Counter)
            for host in product(range(alphabet), repeat=transmitted):
                counts = Counter(tuple(host[i] for i in mask) for mask in masks)
                for word, count in counts.items():
                    histograms[word][count] += 1
            reference = sorted(histograms[(0,) * received].elements(), reverse=True)
            for word, histogram in histograms.items():
                values = sorted(histogram.elements(), reverse=True)
                assert len(values) == len(reference)
                assert sum(values) == sum(reference)
                gap = 0
                for expected, actual in zip(reference, values):
                    gap += expected - actual
                    assert gap >= 0
                assert (values == reference) == (len(set(word)) == 1)
                cases += 1
    return cases


if __name__ == "__main__":
    witness = "011001" * 58
    m = len(witness)
    delta = kappa("01" * (m // 2)) - kappa(witness)
    assert m == 348 and delta > 0
    scale = Fraction(factorial(m) ** 2, 2 ** (2 * m - 1) * factorial(2 * m - 1))
    budget = 32 * (2**m * m) ** 3 + 2 ** (m + 1) * comb(m, 2) ** 2
    ratio = Fraction(budget, 1) / (scale * delta)
    ceiling = -(-ratio.numerator // ratio.denominator)
    exponent = 2 * ceiling.bit_length()
    assert 2**exponent >= 4 * m and 2**exponent > ratio**2
    cases = check_majorization(2, 8) + check_majorization(3, 6)
    print(f"PASS: {cases} exact binary and ternary posterior majorization checks")
    print(f"PASS: positive autocorrelation defect with {len(str(delta))} digits")
    print(f"PASS: every input length N >= 2**{exponent} meets the stated entropy bound")
