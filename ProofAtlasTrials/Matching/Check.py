"""Exact small-case audit. Python 3.10+ and the standard library suffice."""

from math import comb, factorial, prod


def instance(n, target):
    assert n >= 13 and 3 <= target <= n - 3
    t = min(target, n - target)
    # Rows are listed in order of their preferred diagonal columns.
    rows = [[7, 9], [4, 12], [3, 5], [0, 8], [1, 11]]
    left = sorted(set(range(n)).difference(*rows))
    s = max(2, t - 3)
    if len(left) - s == 1:
        s += 1
    rows.append(left[:s])
    p = s
    while p < len(left):
        step = 3 if len(left) - p == 3 else 2
        rows.append(left[p:p+step])
        p += step
    m = len(rows)
    jump = (m - 1) // 4
    cols = []
    for block in rows:
        base = sum(map(len, cols))
        cols.append(list(range(base, base + len(block))))
    adj = [[] for _ in range(n)]
    for b, group in enumerate(rows):
        for a, i in enumerate(group):
            for d in range(jump + 1):
                for c, j in enumerate(cols[(b + d) % m]):
                    red = d > 0 or (b < 4 and a == 0 and c == 1) or (
                        b == 4 and a != c) or (b == 5 and a < t - 3)
                    adj[i].append((j, int(red) ^ int(target > n - target)))
    count = 8 * prod(factorial(len(group)) for group in rows[5:])
    return adj, count, 2 * jump


def audit_hall(adj, excess):
    n = len(adj)
    masks = [sum(1 << j for j, _ in row) for row in adj]
    for subset in range(1, 1 << n):
        neighbors = 0
        for i, mask in enumerate(masks):
            if subset >> i & 1:
                neighbors |= mask
        assert neighbors.bit_count() >= min(n, subset.bit_count() + excess)


def check(n, k):
    adj, count, excess = instance(n, k)
    audit_hall(adj, excess)
    # Evaluate the full signed permutation expansion at enough integers
    # to test a degree <= n(n-1)/2 polynomial, without using block structure.
    points = range(comb(n, 2) + 1)
    values = [0] * len(points)
    found = 0
    path = []

    def search(i, used, red, sign):
        nonlocal found
        if red > k or red + n - i < k:
            return
        if i == n:
            found += 1
            for x in points:
                values[x] += sign * prod((x + z) ** j for z, j in enumerate(path))
            return
        for j, color in adj[i]:
            if used >> j & 1:
                continue
            inversions = (used >> (j + 1)).bit_count()
            path.append(j)
            search(i + 1, used | (1 << j), red + color, sign * (-1) ** inversions)
            path.pop()

    search(0, 0, 0, 1)
    assert found == count and found > 0
    assert not any(values)
    print("n=%d k=%d surplus=%d matchings=%d zero evaluations=%d"
          % (n, k, excess, found, len(points)))


if __name__ == "__main__":
    for target in range(3, 11):
        check(13, target)
