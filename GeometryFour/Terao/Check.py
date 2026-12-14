"""Exact interpolation test for complete triangular arrangements. Python 3.10+."""
from itertools import combinations_with_replacement
from math import gcd, isqrt
from collections import Counter
from random import Random

# A pair (i,s) denotes the slope s times 2**i, s in {-1,1}.
def partner(y,z):
    return (-y[0]-z[0], y[1]*z[1])

def rank(rows):
    pivots = {}
    for v in rows:
        for i in range(len(v)):
            if not v[i]:
                continue
            if i not in pivots:
                pivots[i] = v
                break
            w = pivots[i]
            v = [w[i]*x-v[i]*y for x,y in zip(v,w)]
            d = gcd(*v)
            if d:
                v = [x//d for x in v]
    return len(pivots)

def point(y,z):
    # B and C lines meet at (yz : 1 : y).
    k = max(-y[0]-z[0], -y[0], 0)
    return (y[1]*z[1]*(1 << (k+y[0]+z[0])), 1 << k, y[1]*(1 << (k+y[0])))

def test(groups):
    X,Y,Z = sorted(groups,key=len,reverse=True)
    a,b,c = map(len,(X,Y,Z))
    missing = [(y,z) for y in Y for z in Z if partner(y,z) not in X]
    delta = len(missing)
    u = b+c-a
    discr = u*u-4*delta
    if discr<0 or isqrt(discr)**2 != discr:
        return 'root obstruction'
    g = isqrt(discr)
    m = (a+b+c-g)//2
    n = m+g
    T = b*c-delta
    assert (m-a)*(n-a)==delta
    def line(P,Q,R):
        if len(Q)*len(R)==T:
            return True
        return any(sum(partner(p,q) in R for q in Q) in
                   (m-len(P),n-len(P)) for p in P)
    rule = any(line(*triple) for triple in ((X,Y,Z),(Y,Z,X),(Z,X,Y)))
    # The exact sequence computes both section dimensions. A section of E(m)
    # and none of E(m-1) force splitting because c2(E(m)) = 0.
    def hzero(j):
        e = j-a
        dim = (e+1)*(e+2)//2 if e>=0 else 0
        r = rank([[U**i * V**k * W**(e-i-k) for i in range(e+1)
                   for k in range(e+1-i)] for U,V,W in
                   (point(y,z) for y,z in missing)])
        f = j-b-c
        return dim-r+((f+1)*(f+2)//2 if f>=0 else 0)
    direct = hzero(m-1)==0 and hzero(m)>0
    assert direct == rule, (groups,m,n,direct,rule)
    return ('free' if direct else 'nonfree',g)

if __name__ == '__main__':
    counts = Counter()
    pool = [(i,s) for i in range(-1,2) for s in (-1,1)]
    subsets = [frozenset(x for j,x in enumerate(pool) if mask>>j & 1)
               for mask in range(1,1<<len(pool))]
    for triple in combinations_with_replacement(subsets,3):
        counts[test(triple)] += 1
    assert sum(counts.values())==43680
    print('Signed six-slope exhaustive family:',dict(counts))
    counts.clear()
    rng = Random(40503)
    for d in range(1,6):
        for signs in ((1,),(-1,1)):
            grid = [(i,s) for i in range(-d,d+1) for s in signs]
            assert test([set(grid)]*3)[0]=='free'
            for _ in range(40):
                groups = [set(rng.sample(grid, rng.randint(max(1,len(grid)-5),len(grid))))
                          for j in range(3)]
                counts[test(groups)] += 1
    print('Larger deterministic samples:',dict(counts))
