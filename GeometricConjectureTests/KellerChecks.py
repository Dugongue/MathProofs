"""Finite part of the geometric degree 9 to 11 calculation. Python 3.9+."""
from itertools import combinations_with_replacement, product
from math import gcd
from typing import NamedTuple
from functools import cache


class Node(NamedTuple):
    size: int
    index: int
    common: int
    delta: int
    K: int
    v: int


def shapes(d):
    for A in range(2, d):
        for B in range(A+1, d+1):
            if gcd(A, B) != 1:
                continue
            pool = {}
            for v, s, t in product(range(1, B+1), range(1, d+1), range(1, d+1)):
                if gcd(v, t*(A+B)) != 1 or t*s*A*B > d*v:
                    continue
                if v > 1 and not ((A % v == 0 and s*B % v == 1) or
                                  (B % v == 0 and s*A % v == 1)):
                    continue
                orders = [t*B]*(s*A//v)
                if s*A % v:
                    assert t*B % v == 0 and s*A % v == 1
                    orders.append(t*B//v)
                assert sum(orders)*v == t*s*A*B and sum(orders) >= B
                pool[t, s, v] = orders
            for h in range(1, 1+d//B):
                for leaves in combinations_with_replacement(sorted(pool), h):
                    poles = sorted(x for leaf in leaves for x in pool[leaf])
                    if sum(poles) == d and (h > 1 or leaves[0][1] > 1):
                        yield A, B, leaves, poles


def partitions(items):
    """All partitions of labelled leaves, forgetting order of blocks."""
    if not items:
        yield ()
        return
    first = items[:1]
    for blocks in partitions(items[1:]):
        yield (first,) + blocks
        for i, group in enumerate(blocks):
            yield blocks[:i] + (first+group,) + blocks[i+1:]


def parameters(children, i, gamma):
    # K*j_child = i*gamma + epsilon*delta_child
    for zero in range(-1, len(children)):
        if zero == -1:
            c = children[0]
            K = (i*gamma+c.delta)//c.size
            for v in range(1, gamma+1):
                yield K, v, zero
        else:
            c = children[zero]
            if len(children) > 1:
                other = children[(zero+1) % len(children)]
                candidates = [(i*gamma+other.delta)//other.size]
            else:
                candidates = range(1, gamma)
            for K in candidates:
                v, rem = divmod(K*c.size-i*gamma, c.delta)
                if not rem and v >= 2:
                    yield K, v, zero


def parents(children, A, cap):
    lower = sum(c.delta for c in children)
    if lower >= cap:
        return
    for i in range(A, min(c.size for c in children)+1, A):
        if any(c.size % i or i % c.index or c.common % (c.size//i)
               for c in children):
            continue
        for gamma in range(1, cap//i+1):
            unit = i*gamma
            for K, v, zero in parameters(children, i, gamma):
                if K < 1 or gcd(K, v) != 1:
                    continue
                eps = [v if n == zero else 1 for n in range(len(children))]
                if any(K*c.size != unit + u*c.delta for c, u in zip(children, eps)):
                    continue
                L = sum(v//u for u in eps)
                mass = sum((v//u)*(c.size//i) for c, u in zip(children, eps))
                for e in range(lower//unit+1, cap//unit+1):
                    b = 1+v*e
                    a, rem = divmod(gamma*b, K)
                    if rem:
                        continue
                    tau = a-mass
                    if tau < 0 or L+tau < 2 or tau > (b-L)*((gamma-1)//K):
                        continue
                    if v > 1:
                        if len(children)-(zero >= 0) > e:
                            continue
                        if zero >= 0 and tau % v:
                            continue
                        if zero < 0 and (tau % v)*K >= gamma:
                            continue
                    yield Node(i*a, i, gcd(a, b), unit*e, K, v)


def rectangles(A, B, leaves, R):
    cap = 2*R

    @cache
    def nodes(group):
        if len(group) == 1:
            (t, s, v), = group
            delta, rem = divmod(t*A*(s*(A+B)-1), v)
            assert rem == 0 and delta > s*A
            found = {Node(s*A, 1, s, delta, t*(A+B), v)}
        else:
            found = set()
            for blocks in partitions(group):
                if len(blocks) == 1:
                    continue
                for kids in product(*(nodes(block) for block in blocks)):
                    found.update(parents(kids, A, cap))
        pending = list(found)
        while pending:
            child = pending.pop()
            for p in parents([child], A, cap):
                if p not in found:
                    found.add(p)
                    pending.append(p)
        return found

    result = set()
    for root in nodes(leaves):
        k = root.size
        l = k-root.delta
        if root.common >= 2 and root.K <= root.v and l > 0 and l % A == 0 and k-2*l <= R:
            result.add((k, l))
    return sorted(result)


def even_parts(n, start=2):
    if n == 0:
        yield ()
    for r in range(start, n+1, 2):
        for rest in even_parts(n-r, r):
            yield (r,) + rest


def splits(L, D, budget, second=False):
    for b in range(2, L//2+1):
        for a in range(1, (D*b-1)//L+1):
            if gcd(a, b) > 1 or (second and 2*a <= b):
                continue
            m = D*b-L*a
            for total in range(2, L//b+1, 2):
                z = L-b*total
                for parts in even_parts(total):
                    if not second and not any((a*r) % m == 0 for r in parts+(z,) if r):
                        continue
                    cost = sum(max((a*r+m+1)//2, a*r+m-r) for r in parts)
                    if z:
                        assert (a*z+m) % b == 0
                        bound = (a*z+m)//b
                        cost += max((bound+1)//2, bound-z)
                    if cost <= budget:
                        yield a, b, z, parts, cost


if __name__ == '__main__':
    for d in (9, 10, 11):
        cases = list(shapes(d))
        assert len(cases) == {9: 5, 10: 9, 11: 3}[d]
        for A, B, leaves, poles in cases:
            h = d//B
            genus = (h-1)*(d-1)-B*h*(h-1)//2
            R = 2*genus-2+d+len(poles)
            pairs = rectangles(A, B, leaves, R)
            print(d, (A, B), leaves, poles, R, pairs)
            for k, l in pairs:
                assert (B*(k+l) < 100*A or
                        (k >= 2*l and l > R) or
                        (d, A, B, k, l, R) == (10, 2, 3, 70, 42, 30))
    first = list(splits(42, 28, 30))
    second = list(splits(14, 14, 16, True))
    print(first, second)
    assert first == [(1, 2, 14, (14,), 21)] and not second
