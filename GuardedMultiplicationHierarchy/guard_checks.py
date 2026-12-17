"""Small exact checks for the combinatorial steps. Use Python 3.11 or later."""
from itertools import product
from random import Random


def packed(rows, b):
    width = max(1, max(rows).bit_length())
    ell = b.bit_length()
    multiplier = sum(1 << (j * ell) for j in range(b))
    long = 0
    blocks = (len(rows) + b - 1) // b
    for k, row in enumerate(rows):
        group, j = divmod(k, b)
        for i in range(width):
            pos = (group * width + i) * 2 * b + j
            long |= ((row >> i) & 1) << (ell * pos)
    value = long * multiplier
    out = []
    for group in range(blocks):
        words = [0] * ell
        for i in range(width):
            pos = (group * width + i) * 2 * b + b - 1
            count = (value >> (ell * pos)) & ((1 << ell) - 1)
            start = group * b
            assert count == sum((row >> i) & 1 for row in rows[start:start+b])
            for j in range(ell):
                words[j] |= ((count >> j) & 1) << (i + j)
        out.extend(words)
    assert sum(out) == sum(rows)
    return out


def check_masks(rng):
    for s in range(1, 33):
        radix = 1 << s.bit_length()
        for raw in range(s*(radix-1)+1):
            q, rem = divmod(raw, radix)
            for c in range(s):
                assert (raw+c)//radix == q+int(rem+c >= radix) <= s-1
    for n in range(1, 7):
        for x, y in product(range(1 << n), repeat=2):
            a, b = 2*n + 1 + rng.randrange(5), 2*n + 1 + rng.randrange(5)
            assert ((1 << (a-1)) + x) * ((1 << (b-1)) + y) % (1 << (2*n)) == x*y


def check_tree(rng):
    # Each test is an integer affine form. Each leaf path specifies zero or nonzero.
    for _ in range(80):
        depth, n = 4, 5
        tests = [[rng.randint(-2, 2) for _ in range(n+1)] for _ in range(2**depth-1)]
        signs = [rng.choice((-1, 1)) for _ in range(2**depth)]
        for x in product((0, 1), repeat=n):
            vals = [sum(a*b for a, b in zip(t, (1,)+x)) for t in tests]
            node = 0
            for _ in range(depth):
                node = 2*node + 1 + int(vals[node] == 0)
            actual = node - len(tests)
            qs = []
            for path in product((0, 1), repeat=depth):
                node, q = 0, 1
                for zero in path:
                    if not zero:
                        q *= vals[node]
                    node = 2*node + 1 + zero
                qs.append(q)
            assert next(j for j, q in enumerate(qs) if q) == actual
            base = 2 + sum(q*q for q in qs)
            value = 0
            for sign, q in zip(signs, qs):
                value = base*value + sign*q*q
            assert value * signs[actual] > 0


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    rng = Random(426)
    for b in range(2, 10):
        for bits in product((0, 1), repeat=b):
            packed(bits, b)
    for b in (3, 4, 7, 8, 12, 16, 32):
        for _ in range(20):
            words = [rng.getrandbits(18) for _ in range(3*b+1)]
            for step in range(3):
                words = packed(words, b)
    check_masks(rng)
    check_tree(rng)
    print("Passed packed counts, multiple rounds, low-bit extraction and tree signs")
