"""Exact generic border subrank by integer flag coefficients. Python 3.10+.

Run with a list of positive mode sizes, e.g. python Exact.py 2 2 3 3
This is an exhaustive reference implementation. Large instances can be costly.
Pass --coefficients to skip the faster optional sufficient test.
"""
from itertools import product, permutations, combinations
from math import gcd, comb, factorial
from argparse import ArgumentParser


def positions(d, r):
    return (p for p in product(range(r), repeat=d) if len(set(p)) > 1)


def pattern(table):
    r = len(table[0])
    assert all(len(row) == r and len(set(row)) == r for row in table)
    assert all(sum(col) == 0 for col in zip(*table))
    neg = []
    for p in positions(len(table), r):
        value = sum(row[j] for row, j in zip(table, p))
        assert value != 0
        if value < 0:
            neg.append(p)
    return tuple(neg)


def split(rays, form):
    """Yield ray lists for both full-dimensional pieces of a cut cone.

    A ray carries a bit mask identifying active inequalities.
    """
    values = [sum(x*y for x, y in zip(ray, form)) for ray, _ in rays]
    plus = [i for i, z in enumerate(values) if z > 0]
    minus = [i for i, z in enumerate(values) if z < 0]
    if not plus or not minus:
        assert plus or minus
        yield rays
        return
    newbit = 1 << max(m.bit_length() for _, m in rays)
    edge = [(x, m | newbit) for (x, m), t in zip(rays, values) if not t]
    for i in plus:
        x, mx = rays[i]
        for j in minus:
            y, my = rays[j]
            common = mx & my
            if any((m & common) == common for k, (_, m) in enumerate(rays)
                   if k != i and k != j):
                continue
            u = tuple(values[i]*b-values[j]*a for a, b in zip(x, y))
            scale = gcd(*u)
            edge.append((tuple(t//scale for t in u), common | newbit))
    yield edge + [rays[i] for i in plus]
    yield edge + [rays[j] for j in minus]


def chambers(d, r):
    """One integral table per open cell modulo simultaneous relabelling."""
    if r == 1:
        yield ((0,),)*d
        return
    # First d-1 modes have prescribed order, parametrized by positive gaps.
    # A row order maps labels to positions in increasing order.
    h = (d-1)*(r-1)
    identity = tuple(range(r))
    start = [(tuple(int(j == k) for k in range(h)), ((1 << h)-1) ^ (1 << j))
             for j in range(h)]
    for rest in product(permutations(identity), repeat=d-2):
        orders = (identity,) + rest
        forms = set()
        for p in positions(d, r):
            normal = tuple(int(perm[p[i]] >= k) - int(perm[p[-1]] >= k)
                           for i, perm in enumerate(orders) for k in range(1, r))
            if min(normal) < 0 < max(normal):
                forms.add(min(normal, tuple(-z for z in normal)))
        cuts = sorted(forms, key=lambda a: (sum(map(abs, a)), a))
        stack = [(0, start)]
        while stack:
            index, rays = stack.pop()
            if index < len(cuts):
                for part in split(rays, cuts[index]):
                    stack.append((index+1, part))
                continue
            gaps = tuple(map(sum, zip(*(x for x, _ in rays))))
            rows = []
            for i, perm in enumerate(orders):
                base = (r-1)*i
                rows.append(tuple(sum(gaps[base:base+k]) for k in perm))
            rows.append(tuple(-sum(col) for col in zip(*rows)))
            yield tuple(rows)


def coefficient_witness(dims, r, neg, total=False):
    """Return (exponents, nonzero integer coefficient), or None. With total=True compute maximal surviving degree."""
    d = len(dims)
    limits = tuple(n-1 for n in dims for _ in range(r))
    factors = []
    for i in range(d):
        for j, k in combinations(range(r), 2):
            factors.append(((i*r+k, 1), (i*r+j, -1)))
    for p in neg:
        factors.append(tuple((i*r+j, 1) for i, j in enumerate(p)))
    if not total and len(factors) > sum(limits):
        return None
    # Work in the quotient by the coordinate powers. Multiply sparse factors.
    factors.sort(key=lambda f: min(j for j, _ in f))
    slack = sum(limits)-len(factors)
    remaining = [0]*len(limits)
    for factor in factors:
        for j, _ in factor:
            remaining[j] += 1
    current = {(0,)*(d*r): 1}
    for factor in factors:
        for j, _ in factor:
            remaining[j] -= 1
        out = current.copy() if total and all(sign == 1 for _, sign in factor) else {}
        for powers, count in current.items():
            for j, sign in factor:
                if powers[j] < limits[j]:
                    key = powers[:j] + (powers[j]+1,) + powers[j+1:]
                    out[key] = out.get(key, 0) + sign*count
        current = {k: c for k, c in out.items() if c}
        if not total and any(remaining[j] == 0 for j, _ in factor):
            # Frozen coordinates cannot improve. Their unused capacity
            # cannot exceed the slack allowed in the whole product.
            done = [j for j, x in enumerate(remaining) if x == 0]
            required = sum(limits[j] for j in done)-slack
            current = {a: c for a, c in current.items()
                       if sum(a[j] for j in done) >= required}
        if not current:
            return None
    if total:
        return max(map(sum, current)) - d*comb(r, 2)
    return next(iter(current.items()))


def tangent_witness(dims, r, neg):
    """A full mod-2 minor proves success. A failed trial says nothing."""
    from random import Random
    forbidden = set(neg)
    variables = {}
    matrix = []
    for p in neg:
        row = []
        for i, j in enumerate(p):
            for b in range(dims[i]):
                u = p[:i] + (b,) + p[i+1:]
                if u not in forbidden:
                    col = variables.setdefault((i, j, b), len(variables))
                    row.append((col, u))
        matrix.append(row)
    for trial in range(16):
        rng = Random(trial)
        entries = {}
        pivots = {}
        for row in matrix:
            v = 0
            for col, u in row:
                if len(set(u)) == 1 or entries.setdefault(u, rng.getrandbits(1)):
                    v |= 1 << col
            while v:
                k = v.bit_length()-1
                if k not in pivots:
                    pivots[k] = v
                    break
                v ^= pivots[k]
            if not v:
                break
        if len(pivots) == len(neg):
            return trial
    return None


def minimum_count(d, r):
    cap = min(d, r)
    stirling = [1] + [0]*cap
    for i in range(d):
        stirling = [0] + [j*stirling[j]+stirling[j-1] for j in range(1, cap+1)]
    return sum(stirling[j]*comb(r, j)*factorial(j-1) for j in range(2, cap+1))


def possible(dims, r, use_fast=True):
    d = len(dims)
    if r > min(dims):
        return None
    dim = sum(r*n-r*(r+1)//2 for n in dims)
    if dim < minimum_count(d, r):
        return None
    if use_fast and d == 3 and r == 4 and sorted(dims) == [4, 5, 5]:
        # Proven separately by the full coefficient test in Boundary.py.
        return None
    if use_fast:
        # Test separated patterns first. Only positive certificates count.
        for shift in range(d):
            w = tuple(tuple((1-d if (j+shift) % d == i else 1)*(d*d+1)**j
                            for j in range(r)) for i in range(d))
            trial = tangent_witness(dims, r, pattern(w))
            if trial is not None:
                return w, "tangent", trial
    seen = set()
    for w in chambers(d, r):
        neg = pattern(w)
        if len(neg) > dim:
            continue
        # Separate row permutations preserve all exponent caps.
        order = [dict(zip(sorted(range(r), key=row.__getitem__), range(r))) for row in w]
        key = frozenset(tuple(order[i][j] for i, j in enumerate(p)) for p in neg)
        if key in seen:
            continue
        seen.add(key)
        if use_fast:
            trial = tangent_witness(dims, r, neg)
            if trial is not None:
                return w, "tangent", trial
        coeff = coefficient_witness(dims, r, neg)
        if coeff is not None:
            return w, "coefficient", coeff
    return None


def exact(dims, use_fast=True):
    if len(dims) < 2 or min(dims) < 1:
        raise ValueError("At least two positive dimensions required")
    if len(dims) == 2:
        return min(dims), "matrix rank"
    for r in range(min(dims), 0, -1):
        proof = possible(dims, r, use_fast)
        if proof is not None:
            return r, proof
    raise AssertionError("rank one must succeed")


def codimension(dims, r):
    """Codimension of the closure of the locus of border subrank at least r."""
    if len(dims) < 2 or not 1 <= r <= min(dims):
        raise ValueError("Need two or more modes and 1 <= r <= minimum dimension")
    if len(dims) == 2 or r == 1:
        return 0
    best = r**len(dims)
    for w in chambers(len(dims), r):
        neg = pattern(w)
        j = coefficient_witness(dims, r, neg, total=True)
        best = min(best, len(neg)-j)
        if best == 0:
            break
    return best


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("sizes", nargs="+", type=int)
    parser.add_argument("--coefficients", action="store_true")
    parser.add_argument("--codimension", type=int, metavar="R")
    args = parser.parse_args()
    if args.codimension is not None:
        print("Codimension", codimension(tuple(args.sizes), args.codimension))
        raise SystemExit
    value, proof = exact(tuple(args.sizes), not args.coefficients)
    print("Generic border subrank", value)
    print("Witness", proof)
