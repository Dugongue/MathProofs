# Finite checks

The following Python 3.10+ program uses only the standard library. Run it with assertions enabled. It checks the majority circuit and its cost through 14 inputs, tests the binomial moment identity by layers through 13 inputs, and checks recovery from one linear dependence through 11 positions. It also tests the address transposition bound on four addresses and the checksum formula on eight addresses. These small examples supplement the written proofs.

```python
"""Finite checks. Run with Python 3.10+ and assertions enabled."""
from itertools import product
from math import comb


def maj(bits):
    n = len(bits)
    if n == 1:
        return bits[0], 0
    if n % 2:
        last = bits[-1]
        answer, cost = maj([x ^ last for x in bits[:-1]])
        return answer ^ last, cost
    u = n // 2
    pool = list(bits) + [1 - u % 2]
    carries = []
    while len(pool) > 1:
        x, y, z = pool.pop(), pool.pop(), pool.pop()
        carries.append(((x ^ y) & (x ^ z)) ^ x)
        pool.append(x ^ y ^ z)
    answer, cost = maj(carries)
    return answer, cost + len(carries)


def degree(vals):
    c = list(vals)
    for i in range(len(c).bit_length() - 1):
        bit = 1 << i
        for j in range(len(c)):
            if j & bit:
                c[j] ^= c[j ^ bit]
    return max((j.bit_count() for j, b in enumerate(c) if b), default=0)


for n in range(1, 15):
    table = []
    for bits in product((0, 1), repeat=n):
        y, g = maj(bits)
        assert y == int(2 * sum(bits) > n)
        assert g == n - n.bit_count()
        table.append(y)
    if n % 2:
        assert degree(table) == 1 << (n // 2).bit_length()


# Evaluate the integer binomial moment on each point indicator. A
# zero contribution from each free point checks all middle completions.
for n in range(1, 14):
    for a in range(n):
        for b in range(n-a):
            def q(j):
                z = j - a - 1
                return comb(z, b) if z >= 0 else (-1)**b * comb(b-1-z, b)
            def contribution(i):
                return sum((-1)**(j-i) * comb(n-i, j-i) * q(j)
                           for j in range(i, n+1))
            assert all(contribution(i) == 0 for i in range(a+1, n-b))
            assert sum(comb(n,i)*contribution(i) for i in range(n-b, n+1)) == q(0)


# One relation u, with all admissible weights through length 11.
for n in range(3, 12):
    for w in range(3, n+1):
        u = (1 << w) - 1
        for t in range(1, (w-1)//2 + 1):
            for z in range(1 << n):
                if z.bit_count() > t:
                    continue
                tentative = z ^ (u if z & 1 else 0)
                correction, cost = maj([(tentative >> j) & 1 for j in range(2*t+1)])
                assert (tentative ^ (u if correction else 0)) == z
                assert cost == 2*t - t.bit_count()


# Test the transposition identity on every occupancy set containing
# three designated weight-one words, with four addresses.
for tail in range(32):
    occupied = {1, 2, 4} | {i for j,i in enumerate([0,3,5,6,7]) if tail>>j & 1}
    for v in range(16):
        if v.bit_count() != 2:
            continue
        routed = []
        for b in range(8):
            j = b.bit_length() if b in (1,2,4) else 0
            for i in range(4):
                a = (i ^ j) if i in (0,j) else i
                routed.append((v >> a & 1) if b in occupied else 0)
        assert degree(routed) >= 3 + 2 - 1 - 1


# Verify the common projection and checksum formula with all unit
# tables and their complements on eight addresses.
ones = 255
for mask in range(128):
    def tag(x):
        low = x & 1
        return low ^ ((mask & ((x >> 1) ^ (127*low))).bit_count() & 1)
    def projection(x):
        return (x >> 1) ^ (127 * (x & 1))
    tables = [x ^ c for x in [0] + [1 << j for j in range(8)] for c in (0, ones)]
    assert len({(tag(x),projection(x)) for x in tables}) == len(tables)
    for j in range(1, 8):
        w = mask >> (j-1) & 1
        x = (1 << j) ^ (ones*w)
        assert (tag(x),projection(x),x & 1) == (0,1 << (j-1),w)
print('All finite checks passed.')
```
