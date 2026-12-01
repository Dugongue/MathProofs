"""Check the minimum etale multiplication sides by enumerating cycle lists."""
from collections import Counter
from itertools import combinations
from math import gcd, isqrt, lcm


def partitions(total, floor=1):
    if total == 0:
        yield ()
    for first in range(floor, total + 1):
        for tail in partitions(total - first, first):
            yield (first,) + tail


def divisors(n):
    small = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return sorted(set(small + [n // d for d in small]))


def restricted(cycles, exponent):
    counts = Counter()
    for length in cycles:
        splits = gcd(length, exponent)
        counts[length // splits] += splits
    return counts


def principal_modulus(left, right):
    period = lcm(*left, *right)
    probes = divisors(period)
    accepted = [d for d in probes if restricted(left, d) == restricted(right, d)]
    minimum = accepted[0]
    if accepted == [d for d in probes if d % minimum == 0]:
        return minimum
    return None


def prime_powers(n):
    powers = []
    for p in range(2, isqrt(n) + 1):
        if n % p:
            continue
        power = 1
        while n % p == 0:
            n //= p
            power *= p
        powers.append(power)
    if n != 1:
        powers.append(n)
    return powers


def partition_bound(items, first=0, second=0):
    best = first + second + sum(items)
    for mask in range(1 << len(items)):
        left = sum(item for i, item in enumerate(items) if mask >> i & 1)
        right = sum(items) - left
        best = min(best, max(first + left, second + right))
    return best


def predicted_side(modulus):
    powers = prime_powers(modulus)
    if modulus % 2:
        return partition_bound(powers)
    if modulus % 4 == 0:
        return partition_bound(powers + [2])
    odd_powers = [power for power in powers if power % 2]
    standard = partition_bound(odd_powers + [4])
    if 3 not in odd_powers:
        return standard
    exceptional = partition_bound([power for power in odd_powers if power != 3], 6, 2)
    return min(standard, exceptional)


def brute_force(max_side):
    observed = {}
    comparisons = 0
    for side in range(1, max_side + 1):
        by_sign = {0: [], 1: []}
        for cycles in partitions(side):
            by_sign[sum(length % 2 == 0 for length in cycles) % 2].append(cycles)
        for lists in by_sign.values():
            for left, right in combinations(lists, 2):
                comparisons += 1
                modulus = principal_modulus(left, right)
                if modulus is not None:
                    observed.setdefault(modulus, side)
        for cycles in by_sign[0]:
            if all(length % 2 for length in cycles) and len(set(cycles)) == len(cycles):
                primes = {next(p for p in range(2, power + 1) if power % p == 0) for length in cycles
                          for power in prime_powers(length)}
                if len(primes) == 1:
                    power = next(iter(primes))
                    prime = next(p for p in range(2, power + 1) if power % p == 0)
                    observed.setdefault(prime, side)
    expected = {
        modulus: predicted_side(modulus)
        for modulus in divisors(lcm(*range(1, max_side + 1)))
        if modulus > 1 and predicted_side(modulus) <= max_side
    }
    assert observed == expected, (observed, expected)
    return comparisons, sorted(observed.items())


if __name__ == "__main__":
    checked, minima = brute_force(14)
    print(f"Compared {checked} distinct equal-sign cycle pairs.")
    print(f"Verified {len(minima)} principal-cone minima: {minima}")