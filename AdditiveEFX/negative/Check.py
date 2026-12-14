"""Exact finite tests for the partition menu results. Python 3.10+, no dependencies."""
from collections import Counter
from itertools import permutations, combinations_with_replacement

CORE = [(3, 11, 1, 3, 7, 6), (3, 1, 6, 11, 7, 1)]


def partitions(mask, n):
    """Exactly one representative per partition, all parts nonempty."""
    if n == 1:
        yield (mask,)
        return
    sub = mask
    while sub:
        sub = (sub - 1) & mask
        if sub.bit_count() >= n - 1 and not sub & (mask & -mask):
            for tails in partitions(sub, n - 1):
                yield (mask ^ sub,) + tails


def subset_data(v):
    value = [0] * (1 << len(v))
    trim = value.copy()
    for a in range(1, len(value)):
        i = a & -a
        w = v[i.bit_length() - 1]
        value[a] = value[a - i] + w
        trim[a] = max(value[a - i], trim[a - i] + w if a != i else 0)
    return value, trim


def direct_spares(rows, part):
    """No precomputed tables, used to check individual allocations."""
    def value(row, b):
        return sum(w for g, w in enumerate(row) if b & (1 << g))
    def ok(row, b):
        return all(value(row, b) >= value(row, c ^ (1 << i))
                   for c in part for i in range(len(row)) if c & (1 << i))
    return {p[-1] for p in permutations(part)
            if all(ok(row, b) for row, b in zip(rows, p))}


def core_test():
    census = Counter()
    for part in partitions(63, 3):
        spares = direct_spares(CORE, part)
        needed = {b for b in part if b.bit_count() >= 2}
        assert needed - spares
        census[tuple(sorted(b.bit_count() for b in part)), len(needed & spares)] += 1
    assert sum(census.values()) == 90
    for p in sorted(census):
        print(p, census[p])
    assert direct_spares(CORE, (3, 20, 40)) == {20, 40}
    assert direct_spares(CORE, (3, 12, 48)) == {3, 48}


def centers():
    """Four blocks of 20 deterministic rows. High bits set the base scale."""
    seed = 421
    def draw(n):
        nonlocal seed
        seed = (1664525 * seed + 1013904223) % (1 << 32)
        return (seed >> 8) % n
    base = [tuple(100*x for x in row) + (1, 1, 1, 1) for row in CORE]
    base.append((1,)*9 + (1000,))
    for i in range(80):
        if i < 3:
            a = base[i]
        elif i < 20:
            a = [x + draw(5) for x in base[i % 3]]
        elif i < 40:
            a = [1 + draw(1 << (1 + draw(15))) for _ in range(10)]
        elif i < 60:
            a = [(1 << j) + draw(4) for j in range(10)]
        else:
            a = [1 + draw(5) + (j + 1)**2 for j in range(10)]
        yield tuple(1024*x + (1 << j) for j, x in enumerate(a))


def encode(row, parts):
    score, trim = subset_data(row)
    assert len(set(score)) == 1024
    bits = [bytearray((len(parts)+7)//8) for _ in range(4)]
    for k, (a,b,c,d) in enumerate(parts):
        t = max(trim[a],trim[b],trim[c],trim[d])
        for j, x in enumerate((a,b,c,d)):
            if score[x] >= t:
                bits[j][k//8] |= 1 << (k % 8)
    return tuple(int.from_bytes(s, 'little') for s in bits)


def nonsingleton_masks(parts):
    required = [bytearray((len(parts)+7)//8) for _ in range(4)]
    for k, p in enumerate(parts):
        for j, b in enumerate(p):
            if b.bit_count() >= 2:
                required[j][k//8] |= 1 << (k % 8)
    return tuple(int.from_bytes(s, 'little') for s in required)


def spare_masks(x, y, z):
    def pair(i, j):
        return (x[i] & y[j]) | (x[j] & y[i])
    ab, ac, ad = pair(0, 1), pair(0, 2), pair(0, 3)
    bc, bd, cd = pair(1, 2), pair(1, 3), pair(2, 3)
    return ((bc & z[3]) | (bd & z[2]) | (cd & z[1]),
            (ac & z[3]) | (ad & z[2]) | (cd & z[0]),
            (ab & z[3]) | (ad & z[1]) | (bd & z[0]),
            (ab & z[2]) | (ac & z[1]) | (bc & z[0]))


def two_menu(rows):
    for h in (512, 256, 128, 64):
        e = 960 - h
        p = (3, 20, 40 | e, h)
        q = (3, 12, 48 | e, h)
        spares = direct_spares(rows, p) | direct_spares(rows, q)
        if all(any(((b ^ (1 << g)) & ~s) == 0 for s in spares)
               for b in p + q for g in range(10) if b & (1 << g)):
            return True
    return False


def screen():
    parts = list(partitions(1023, 4))
    assert len(parts) == 34105
    rows = list(centers())
    req = nonsingleton_masks(parts)
    assert len(set(rows)) == 80
    encoded = [encode(row, parts) for row in rows]
    full = (1 << len(parts)) - 1
    counts = Counter()
    for i, j, k in combinations_with_replacement(range(len(rows)), 3):
        masks = spare_masks(encoded[i], encoded[j], encoded[k])
        winners = full
        for x, r in zip(masks, req):
            winners &= x | ~r
        if winners:
            counts[1] += 1
        else:
            assert two_menu((rows[i], rows[j], rows[k])), (i, j, k)
            counts[2] += 1
    print(counts)
    assert counts == {1: 86845, 2: 1715}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to enable checks.")
    core_test()
    screen()
