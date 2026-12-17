"""Exact prices for zero testing via batches of initial Hasse jets."""

from collections import deque
from functools import lru_cache
from math import prod


def _nat(n):
    return type(n) is int and n >= 0


def recognizes(p):
    if type(p) is not dict or p.get("kind") != "jets":
        return False
    if set(p) - {"kind", "degree", "batches", "budget", "errors"}:
        return False
    q, e = p.get("batches"), p.get("errors", 0)
    if (not _nat(p.get("degree")) or type(q) is not list or not _nat(e)
            or ("budget" in p and not _nat(p["budget"])) or (e and len(q) > 11)):
        return False
    width = None
    for row in q:
        if (type(row) is not dict or set(row) != {"depths", "cost"}
                or not _nat(row["cost"]) or type(row["depths"]) is not list
                or not all(map(_nat, row["depths"]))):
            return False
        if width is None:
            width = len(row["depths"])
        if len(row["depths"]) != width:
            return False
    return True


def bounds(p):
    if not recognizes(p):
        raise ValueError("invalid jet problem")
    q = p["batches"]
    columns = list(zip(*(r["depths"] for r in q)))
    states = prod(len(set(col) | {0}) for col in columns)
    return {"law": "Hasse jet coverage", "sites": len(columns), "batches": len(q),
            "degree": p["degree"], "errors": p.get("errors", 0),
            "profile_bound": min(states, 1 << len(q)),
            "noisy_transcript_bound": 3**len(q) if p.get("errors", 0) else 0}


def _join(x, y):
    return tuple(map(max, x, y))


def _profiles(q, d):
    # Keep the cheapest realizing subset for each overlap profile.
    zero = (0,) * (len(q[0]["depths"]) if q else 0)
    table = {zero: (0, ())}
    best = None
    for i, row in enumerate(q):
        for x, (cost, path) in tuple(table.items()):
            y = _join(x, row["depths"])
            pair = (cost + row["cost"], path + (i,))
            if sum(y) > d:
                choice = pair + (y,)
                if best is None or choice < best:
                    best = choice
            elif y not in table or pair < table[y]:
                table[y] = pair
    return table, best


def _no_mask(x, q):
    return sum(1 << j for j, row in enumerate(q) if _join(x, row["depths"]) != x)


def _indices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def _robust(q, e, table):
    n = len(q)
    full = (1 << n) - 1
    masks = {_no_mask(x, q): x for x in table}
    gap = min(masks, key=lambda mask: (mask.bit_count(), mask))
    if gap.bit_count() <= 2*e:
        return None, {"nonzero_orders": list(masks[gap]),
                      "common_no_indices": _indices(gap)[:e]}

    # Distance to the set of truthful nonzero response words.
    queue = deque(masks)
    distances = [n + 1] * (1 << n)
    for word in masks:
        distances[word] = 0
    while queue:
        x = queue.popleft()
        for i in range(n):
            y = x ^ (1 << i)
            if distances[y] > distances[x] + 1:
                distances[y] = distances[x] + 1
                queue.append(y)

    @lru_cache(None)
    def distance(free, no):
        if not free:
            return distances[no]
        bit = free & -free
        return min(distance(free ^ bit, no), distance(free ^ bit, no | bit))

    @lru_cache(None)
    def opt(free, no):
        if no.bit_count() > e:
            return 0, False
        if distance(free, no) > e:
            return 0, True
        # The separation test excludes ambiguous complete transcripts.
        def step(i):
            bit = 1 << i
            return (q[i]["cost"] + max(opt(free ^ bit, no)[0],
                                       opt(free ^ bit, no | bit)[0]), i)
        return min(map(step, _indices(free)))

    def tree(free, no):
        _, i = opt(free, no)
        if type(i) is bool:
            return i
        bit = 1 << i
        return {"ask": i, "yes": tree(free ^ bit, no), "no": tree(free ^ bit, no | bit)}

    price, strategy = opt(full, 0)[0], tree(full, 0)
    opt.cache_clear()
    distance.cache_clear()
    return price, {"tree": strategy, "separation": gap.bit_count()}


def solve(p):
    """Decide existence of an observation plan within the optional inner budget."""
    if not recognizes(p):
        return None
    q, d, e = p["batches"], p["degree"], p.get("errors", 0)
    table, best = _profiles(q, d)
    if e:
        price, certificate = _robust(q, e, table)
    elif best is not None:
        price, path, profile = best
        certificate = {"scan": list(path), "depths": list(profile)}
    else:
        price = None
        profile = max(table, key=sum)
        certificate = {"nonzero_orders": list(profile), "common_no_indices": []}
    return {"answer": price is not None and ("budget" not in p or price <= p["budget"]),
            "minimum_worst_cost": price, "certificate": certificate}


def _equal(x, y):
    if type(x) is not type(y):
        return False
    if type(y) is dict:
        return x.keys() == y.keys() and all(_equal(x[k], v) for k, v in y.items())
    if type(y) is list:
        return len(x) == len(y) and all(map(_equal, x, y))
    return x == y


def verify(p, result):
    """Replay the optimum and compare typed JSON, including the plan or conflict."""
    return recognizes(p) and _equal(result, solve(p))


def examples():
    p = dict(kind="jets",degree=2,batches=[dict(cost=2,depths=[2,1])])
    return [(p,True),(dict(p,errors=1),False)]
