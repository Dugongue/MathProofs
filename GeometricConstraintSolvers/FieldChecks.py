"""Exhaustive small examples of the finite-field estimates. Standard library only."""
from itertools import product
from collections import Counter


def lines(p):
    return [(1,i) for i in range(p)]+[(0,1)]


def rank_one(m,p):
    a,b,c,d,e,f = m
    return not ((a*d-b*c)%p or (c*f-d*e)%p or (a*f-b*e)%p)


def matrix_pairs(p):
    mats = [x for x in product(range(p),repeat=6) if rank_one(x,p)]
    pts = lines(p)
    fixed = adaptive = 0
    for A,B in product(mats,repeat=2):
        pre = any(all((s*M[j]+t*M[j+1])%p==0 for M in (A,B) for j in (0,2,4))
                  for s,t in pts)
        can = all(rank_one([(a+i*b)%p for a,b in zip(A,B)],p) for i in range(1,p))
        assert not pre or can
        fixed += pre
        adaptive += can
    # Rank-one pairs spanning a singular pencil have a common right
    # kernel or a common image line. Count each family, then overlap.
    assert fixed == 1+(p+1)*(p**6-1)
    left = 1+(p*p+p+1)*(p**4-1)
    both = 1+(p*p+p+1)*(p+1)*(p*p-1)
    assert adaptive == fixed+left-both
    print("Field",p,"pairs out of",p**12,"fixed",fixed,"adaptive",adaptive)


def collisions(p):
    # Segre inputs P^1 x P^1. One scalar test on each factor,
    # one scalar test on their tensor product. Unique deficiency one.
    L = lines(p)
    possible = Counter()
    for a,b in product(range(p),repeat=2):
        possible[tuple(x for x in L if (a*x[0]+b*x[1])%p==0)] += 1
    hist = Counter()
    for A,ca in possible.items():
        for B,cb in possible.items():
            rows = [(a*c,a*d,b*c,b*d) for (a,b),(c,d) in product(A,B)]
            for v in product(range(p),repeat=4):
                hits = sum(sum(x*y for x,y in zip(row,v))%p==0 for row in rows)
                hist[hits] += ca*cb
    N = (p+1)**2
    assert sum(hist.values()) == p**8
    assert sum(z*f for z,f in hist.items()) == N*p**5
    assert sum(z*z*f for z,f in hist.items()) == N*(p**5+2*p*p**3+p*p*p**2)
    print("Field",p,"successful",p**8-hist[0],"of",p**8,"unique",hist[1])


if __name__=="__main__":
    for q in (2,3):
        matrix_pairs(q)
        collisions(q)
    collisions(5)
