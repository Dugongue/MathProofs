"""Finite checks for The depth of guarded multiplication in weak arithmetic."""
from itertools import product
from random import Random


def packed(words, t):
    a = t.bit_length()
    b = t // a
    width = b.bit_length()
    assert b * width <= t
    multiplier = sum(1 << (j * width) for j in range(b))
    assert multiplier.bit_length() <= t
    columns = max(1, max(words).bit_length())
    group_count = (len(words) + b - 1) // b
    long_word = 0
    for pos, x in enumerate(words):
        batch, j = divmod(pos, b)
        for i in range(columns):
            index = (batch * columns + i) * 2 * b + j
            long_word |= ((x >> i) & 1) << (width * index)
    result = long_word * multiplier
    out = []
    for batch in range(group_count):
        new_rows = [0] * width
        for i in range(columns):
            index = (batch * columns + i) * 2 * b + b - 1
            count = (result >> (width * index)) & ((1 << width) - 1)
            block = words[batch*b:(batch+1)*b]
            assert count == sum((x >> i) & 1 for x in block)
            for j in range(width):
                new_rows[j] |= ((count >> j) & 1) << (i + j)
        out.extend(new_rows)
    assert sum(out) == sum(words)
    return out


def prefixes(m):
    ell = (m+1).bit_length()
    y = sum(1 << (i*ell) for i in range(m))
    for bits in product((0, 1), repeat=m):
        x = (1 << (m*ell)) + sum(v << (i*ell) for i, v in enumerate(bits))
        word = x*y
        assert x.bit_length() == m*ell + 1
        for i in range(m):
            assert (word >> (i*ell)) % (1 << ell) == sum(bits[:i+1])


def local_carries():
    for s in range(1, 49):
        base = 1 << s.bit_length()
        for raw in range(s*(base-1)+1):
            q, r = divmod(raw, base)
            for c in range(s):
                assert (raw+c)//base == q + int(r+c >= base) <= s-1
    for chain in product((-1, 0, 1), repeat=9):
        e = False
        for i, state in enumerate(chain):
            e = state == 1 or (state == 0 and e)
            assert e == any(chain[j] == 1 and not any(chain[j+1:i+1])
                            for j in range(i+1))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for m in range(1, 15):
        prefixes(m)
    rng = Random(426)
    for t in (2, 7, 16, 31, 32, 64, 128, 256, 512):
        for _ in range(12):
            rows = [rng.getrandbits(14) for _ in range(3*t+1)]
            for step in range(3):
                rows = packed(rows, t)
    local_carries()
    print("Passed 32766 packed prefixes, 324 batch layers, and local carry checks")
