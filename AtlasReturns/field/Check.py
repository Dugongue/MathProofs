"""Deterministic prime-field tests of the interpolation and norm arguments."""
from itertools import product
from random import Random

p = 1009
rng = Random(73)

def rank(rows):
    a = [r[:] for r in rows]
    d = 0
    for j in range(len(a[0]) if a else 0):
        pivot = next((i for i in range(d,len(a)) if a[i][j] % p),None)
        if pivot is None:
            continue
        a[d], a[pivot] = a[pivot], a[d]
        inv = pow(a[d][j],-1,p)
        for i in range(d+1,len(a)):
            c = inv*a[i][j] % p
            a[i] = [(u-c*v)%p for u,v in zip(a[i],a[d])]
        d += 1
    return d

def matrix(nodes, vals):
    n = len(nodes)//2
    return [[(a-b)*pow(nodes[i]-nodes[j],-1,p)%p
             for j in range(n,2*n) for a,b in zip(vals[i],vals[j])]
            for i in range(n)]

trials = 0
for n in range(1,13):
    nodes = list(range(n))+list(range(-1,-n-1,-1))
    for h in range(n):
        for e in range(n-h):
            for _ in range(4):
                bad = set(rng.sample(range(2*n),e))
                vals = [(pow(x,h,p), (2*x**max(h-1,0)+(i in bad))%p)
                        for i,x in enumerate(nodes)]
                m = matrix(nodes,vals)
                assert rank(m) == h+e
                assert rank(m[1:]) == h+e-int(0 in bad)
                trials += 1
    m = matrix(nodes,[(pow(x,-1,p) if x else 23, int(x==0)) for x in nodes])
    assert rank(m) == min(2,n) and rank(m[1:]) == min(1,n-1)
print('Controlled errors and marked row:', trials, 'tables and 12 pole tests')

count = 0
for n in range(1,6):
    roots = list(range(1,2*n+1))
    for signs in product((-1,1),repeat=2*n):
        assert rank(matrix([x*x for x in roots],
                           [(x*s,) for x,s in zip(roots,signs)])) == n
        count += 1
print('Full rank for square root choices:',count)

# Specialize the nested 3-slot, 2-slot example at t=3 in F_7.
# Both z^2-3 and z^3-3 have no root there.
assert all(pow(z,d,7)!=3 for d in (2,3) for z in range(7))
count = 0
for x,y,z in product(range(7),repeat=3):
    for a,b in product(range(7),repeat=2):
        if (x or y or z) and (a or b):
            assert (a*x+3*b*y)%7 or (b*x+a*y)%7 or z
            count += 1
print('Nonzero nested products:',count)
