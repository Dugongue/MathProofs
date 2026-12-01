from collections import Counter
from math import gcd, lcm
from random import Random


def divisors(n):
    return (d for d in range(1, n + 1) if n % d == 0)


def cycles(permutation, labels, modulus):
    remaining = set(range(len(permutation)))
    out = Counter()
    while remaining:
        start = min(remaining)
        current = start
        size = weight = 0
        while current in remaining:
            remaining.remove(current)
            size += 1
            weight += labels[current]
            current = permutation[current]
        assert current == start
        out[size, weight % modulus] += 1
    return out


def fixed_cover_histogram(permutation, labels, modulus, degree):
    out = Counter()
    for x in range(len(permutation)):
        for b in range(modulus):
            current, color = x, b
            for _ in range(degree):
                color = (color + labels[current]) % modulus
                current = permutation[current]
            if current == x:
                out[(color - b) % modulus] += 1
    assert all(count % modulus == 0 for count in out.values())
    return Counter({a: count // modulus for a, count in out.items()})


def from_cycles(weighted, modulus, degree):
    out = Counter()
    for (length, weight), count in weighted.items():
        if degree % length == 0:
            out[weight * (degree // length) % modulus] += length * count
    return out


def recover_cycles(histograms, modulus):
    recovered = Counter()
    for length, actual in histograms.items():
        primitive = actual.copy()
        for d in divisors(length):
            if d != length:
                for (size, color), count in recovered.items():
                    if d == size:
                        primitive[color * (length // d) % modulus] -= d * count
        for color, count in primitive.items():
            assert count >= 0 and count % length == 0
            if count:
                recovered[length, color] = count // length
    return recovered


def product_cycles(left, right, modulus):
    result = Counter()
    for (d, a), v in left.items():
        for (e, b), w in right.items():
            length = lcm(d, e)
            weight = (a * (length // d) + b * (length // e)) % modulus
            result[length, weight] += gcd(d, e) * v * w
    return result


def check_cycles():
    rng = Random(269)
    profiles = 0
    for modulus in range(2, 10):
        for _ in range(10):
            left = list(range(rng.randrange(1, 13)))
            right = list(range(rng.randrange(1, 13)))
            rng.shuffle(left)
            rng.shuffle(right)
            a = [rng.randrange(modulus) for _ in left]
            b = [rng.randrange(modulus) for _ in right]
            wl = cycles(left, a, modulus)
            wr = cycles(right, b, modulus)
            product = [u * len(right) + v for u in left for v in right]
            labels = [(ai + bi) % modulus for ai in a for bi in b]
            wp = cycles(product, labels, modulus)
            assert product_cycles(wl, wr, modulus) == wp
            for perm, colors, weights in [(left, a, wl), (right, b, wr)]:
                histograms = {}
                for degree in range(1, 17):
                    count = fixed_cover_histogram(perm, colors, modulus, degree)
                    assert count == from_cycles(weights, modulus, degree)
                    histograms[degree] = count
                    profiles += 1
                assert recover_cycles(histograms, modulus) == weights
    return profiles


def check_simplex():
    controls = 0
    for t in range(2, 29):
        n = 2**t
        for e in [*range(1, 41), 2 ** (t - 2), 2 ** (t - 1), 2**t]:
            twice_n = 2 * n
            d = gcd(n, (pow(3, e, twice_n) - 1) % twice_n)
            is_nth_power = (pow(3, e, 2*d) - 1) % (2*d) == 0
            assert is_nth_power == (e % (2 ** (t - 1)) == 0)
            norm = pow(-1, e)
            assert (norm == 1) == (e % 2 == 0)
            controls += 1
    return controls


if __name__ == "__main__":
    print(f"{check_cycles()} weighted fixed-point histograms and reconstructions.")
    print(f"{check_simplex()} finite-field power tests for the simplex family.")
