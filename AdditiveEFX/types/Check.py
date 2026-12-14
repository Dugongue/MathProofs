"""Exact integer tests for the exceptional-good extension. Run with python Check.py."""

from itertools import combinations_with_replacement, permutations
from random import Random

stats = dict(instances=0, returned=0, rotations=0, max_returned=0)


def extend(v, core, h, g):
    n = len(v)
    people = range(n)

    def utility(i, bundle):
        return sum(v[i][item] for item in bundle)

    def audit(bundles):
        for i in people:
            own = utility(i, bundles[i])
            for bundle in bundles:
                if bundle:
                    assert own >= utility(i, bundle) - min(v[i][a] for a in bundle)

    x = [b.copy() for b in core]
    audit(x)
    initial = [utility(i, x[i]) for i in people]
    stats["instances"] += 1
    # Seek an unenvied target whose champion is reachable by weak envy.
    for j in people:
        if any(utility(i, x[j]) > initial[i] for i in people):
            continue
        k = x[j].count(h)
        residual = [a for a in x[j] if a != h] + [g]
        while all(utility(i, residual) <= initial[i] for i in people):
            assert k > 0
            residual.append(h)
            k -= 1
        path = {j: [j]}
        queue = [j]
        for i in queue:
            if utility(i, residual) > initial[i]:
                break
            for t in people:
                if t not in path and utility(i, x[t]) >= initial[i]:
                    queue.append(t)
                    path[t] = path[i] + [t]
        else:
            continue
        for a, b in zip(path[i], path[i][1:]):
            x[a] = x[b]
        x[i] = residual
        break
    else:
        raise AssertionError((v, core))
    stats["returned"] += k
    stats["max_returned"] = max(stats["max_returned"], k)
    audit(x)

    while k:
        # A source free of g is always safe, even before cycle elimination.
        candidates = [j for j in people if g not in x[j] and all(utility(i, x[j]) <= utility(i, x[i]) for i in people)]
        if candidates:
            x[candidates[0]].append(h)
            k -= 1
            audit(x)
            continue
        # Walk backwards, searching for a cycle before using the g source.
        for start in people:
            path = []
            j = start
            while j not in path:
                path.append(j)
                pred = next((i for i in people if utility(i, x[j]) > utility(i, x[i])), None)
                if pred is None:
                    break
                j = pred
            else:
                cycle = path[path.index(j):]
                old = x[:]
                for t, i in enumerate(cycle):
                    x[i] = old[cycle[t - 1]]
                stats["rotations"] += 1
                break
        else:
            j = next(i for i in people if g in x[i])
            x[j].append(h)
            k -= 1
        audit(x)
    assert sorted(sum(x, [])) == sorted(sum(core, []) + [g])
    assert all(utility(i, x[i]) >= initial[i] for i in people)
    return x


def three(rows, a, b):
    # Add a tiny common perturbation, clearing denominators in advance.
    n = len(rows)
    v = [tuple((a + b + 2) * z + 1 for z in row) for row in rows]
    # Sort exactly by the value of A in units of B.
    from fractions import Fraction
    order = sorted(range(n), key=lambda i: Fraction(v[i][0], v[i][1]), reverse=True)
    q, r = divmod(a, n)
    core = [[0] * q for _ in rows]
    for i in order[:r]:
        core[i].append(0)
    p = Fraction(v[order[0]][0], v[order[0]][1])
    if r:
        p = Fraction(v[order[r-1]][0], v[order[r-1]][1])
    for _ in range(b):
        i = min(range(n), key=lambda j: p * core[j].count(0) + core[j].count(1))
        core[i].append(1)
    x = extend(v, core, 1, 2)
    for row, own in zip(rows, x):
        for other in x:
            for g in other:
                assert sum(row[j] for j in own) >= sum(row[j] for j in other) - row[g]


def general(random):
    # Independent assignment and longest path checks for singleton core bundles.
    n = random.randint(2, 5)
    v = []
    for i in range(n):
        c = random.randint(1, 16)
        v.append([random.randint(c, c+15) for _ in range(n)] + [1, c])
    indices = range(n)
    p = max(permutations(indices), key=lambda a: sum(v[i][a[i]] for i in indices))
    d = [0] * n
    for _ in range(n - 1):
        d = [max(v[i][p[j]] - v[i][p[i]] + d[j] for j in indices) for i in indices]
    extend(v, [[p[i]] + [n] * d[i] for i in indices], n, n+1)


if __name__ == "__main__":
    values = [(2, b, c) for b in range(3) for c in range(3)]
    for rows in combinations_with_replacement(values, 4):
        for a in range(4):
            for b in range(7):
                three(rows, a, b)
    rng = Random(390)
    for _ in range(1200):
        n = rng.randint(2, 11)
        rows = [(20, rng.randint(0, 20), rng.randint(0, 20)) for _ in range(n)]
        three(rows, rng.randrange(4*n), rng.randrange(6*n))
    for _ in range(800):
        general(rng)
    print(stats)
