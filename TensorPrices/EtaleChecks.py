"""Exact finite group checks of the subgroup construction. Python 3.10+."""
from fractions import Fraction as F
from itertools import permutations, product
from math import lcm


def invert_system(table, y):
    """Invert triangular fixed-point counts, in descending subgroup order."""
    a = []
    for i, (row, v) in enumerate(zip(table, y)):
        assert row[i] and not any(row[i+1:])
        a.append(F(v-sum(b*x for b,x in zip(row,a)), row[i]))
    scale = lcm(*(v.denominator for v in a))
    return [int(scale*x) for x in a], scale


def check(order, compose):
    G = frozenset(range(order))
    assert all(compose(a,0)==compose(0,a)==a for a in G)
    mul = lambda g,h: frozenset(compose(x,y) for x in g for y in h)
    subs = []
    for bits in product(range(2),repeat=order-1):
        h = frozenset([0]+[i for i,b in enumerate(bits,1) if b])
        if mul(h,h) == h:
            subs.append(h)
    subs.sort(key=lambda h: (-len(h),sorted(h)))

    def cosets(g,h):
        return {mul([x],h) for x in g}

    def subconj(g,h,k):
        return any(mul(h,q)==q for q in cosets(g,k))

    def reps(g):
        result = []
        for h in subs:
            if h <= g and not any(len(h)==len(k) and subconj(g,h,k) for k in result):
                result.append(h)
        return result

    H = reps(G)
    table = [[sum(mul(h,q)==q for q in cosets(G,k)) for k in H] for h in H]
    tested = 0
    for mask in product(range(2),repeat=len(H)-1):
        accept = list(mask)+[1]
        if any(accept[j] and not accept[i] and table[i][j]
               for i,j in product(range(len(H)),repeat=2)):
            continue
        coeffs, scale = invert_system(table,[1-a for a in accept])
        assert sum(c*(order//len(h)) for c,h in zip(coeffs,H)) == 0
        assert [sum(a*b for a,b in zip(row,coeffs)) for row in table] == [
            scale*(1-x) for x in accept]
        # Independently decompose each restricted signed set into actual orbits.
        for ok,h in zip(accept,H):
            targets = reps(h)
            counts = [0]*len(targets)
            for m,k in zip(coeffs,H):
                rest = cosets(G,k)
                while rest:
                    q = next(iter(rest))
                    orbit = {mul([a],q) for a in h}
                    stab = frozenset(a for a in h if mul([a],q)==q)
                    idx, = [i for i,u in enumerate(targets)
                            if len(stab)==len(u) and subconj(h,stab,u)]
                    counts[idx] += m
                    rest -= orbit
            assert (not any(counts)) == bool(ok)
        tested += 1
    print("Order, conjugacy classes of subgroups, families",order,len(H),tested)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check(4,lambda x,y:x^y)
    check(6,lambda x,y:(x+y)%6)
    perms = list(permutations(range(3)))
    check(6,lambda x,y:perms.index(tuple(perms[x][i] for i in perms[y])))
    check(8,lambda x,y:x^y)
