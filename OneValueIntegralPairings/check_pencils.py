"""Exact regression controls for the dual-number valuation step. Standard library only."""

from fractions import Fraction as Q
from itertools import combinations
from math import gcd, lcm
from random import Random


def coprime_base(values):
    factors = {n for value in values for n in
               (abs(value.numerator), value.denominator) if n > 1}
    while True:
        for a, b in combinations(sorted(factors), 2):
            g = gcd(a, b)
            if g > 1:
                factors.difference_update([a, b])
                factors.update(v for v in (g, a // g, b // g) if v > 1)
                break
        else:
            return sorted(factors)


def exponent(value, base):
    def count(x):
        x = abs(x)
        assert x
        k = 0
        while x % base == 0:
            x //= base
            k += 1
        return k
    return count(value.numerator) - count(value.denominator)


def group_gcd(a, b):
    common = lcm(a.denominator, b.denominator)
    return Q(gcd(int(a * common), int(b * common)), common)


def direct(scale, signs, required, f, center, blocks, limit):
    # Root has scale 1, positive parameter, and an integral neighbor forces
    # it to divide their fixed nonzero leading product, here bounded by limit.
    for theta in range(1, limit + 1):
        z = [a * Q(theta)**s for a, s in zip(scale, signs)]
        if any((x / d).denominator != 1 for x, d in zip(z, required)):
            continue
        ok = True
        for block in blocks:
            for i, j in combinations(block, 2):
                mod = group_gcd(f[i] / z[i], f[j] / z[j])
                if ((center[i] - center[j]) / mod).denominator != 1:
                    ok = False
        if ok:
            return True
    return False


def compressed(scale, signs, required, f, center, blocks):
    pairs = [(i, j, center[i] - center[j])
             for block in blocks for i, j in combinations(block, 2)
             if center[i] != center[j]]
    values = [*scale, *required, *f] + [delta for _, _, delta in pairs]
    for base in coprime_base(values):
        def val(a):
            return exponent(a, base)
        single = [(s, val(d) - val(a))
                  for s, d, a in zip(signs, required, scale)]
        disjunction = [
            ((signs[i], val(f[i]) - val(delta) - val(scale[i])),
             (signs[j], val(f[j]) - val(delta) - val(scale[j])))
            for i, j, delta in pairs]
        endpoints = {0} | {s * h for s, h in single}
        endpoints.update(s * h for pair in disjunction for s, h in pair)
        if not any(all(s * k >= h for s, h in single) and
                   all(any(s * k >= h for s, h in pair) for pair in disjunction)
                   for k in endpoints):
            return False
    return True


def run():
    rng = Random(406291)
    yes = no = 0
    for trial in range(4000):
        n = rng.randrange(2, 8)
        signs = [1, -1] + [rng.choice([-1, 1]) for _ in range(n - 2)]
        # Keep a root-to-neighbor edge with integral label a*b=label.
        label = rng.randrange(1, 121)
        scale = [Q(1), Q(label)]
        scale.extend(Q(rng.randrange(1, 18), rng.randrange(1, 9)) *
                     rng.choice([-1, 1]) for _ in range(n - 2))
        required = [Q(rng.randrange(1, 5)) for _ in range(n)]
        f = [Q(rng.randrange(1, 7)) for _ in range(n)]
        center = [Q(rng.randrange(-6, 7), rng.randrange(1, 10)) for _ in range(n)]
        blocks = [list(range(0, n, 2)), list(range(1, n, 2))] if trial % 3 == 0 else [list(range(n))]
        if trial % 4 == 0:
            # Generate a genuine rational gauge witness, including nonzero
            # coset centers and nonprimitive input lattices.
            theta = rng.randrange(1, 11)
            scale[1] = Q(label * theta)
            required[0] = Q(1)
            required[1] = Q(1)
            for i in range(2, n):
                scale[i] = Q(required[i] * rng.randrange(1, 8)) / Q(theta)**signs[i]
            for block in blocks:
                H = Q(rng.randrange(-5, 6), rng.randrange(1, 9))
                for i in block:
                    z = scale[i] * Q(theta)**signs[i]
                    center[i] = H + Q(rng.randrange(-3, 4)) * f[i] / z
        limit = int(scale[1])
        answer = compressed(scale, signs, required, f, center, blocks)
        assert answer == direct(scale, signs, required, f, center, blocks, limit), trial
        yes += answer
        no += not answer
    print(f"{yes + no} dual-number gauge systems agreed, {yes} feasible, {no} infeasible")


if __name__ == "__main__":
    run()
