"""Check the extremal family over F3, including all generator multipliers."""
from itertools import product
import numpy as np

def rank(a):
    a = a.copy() % 3
    r = 0
    for j in range(a.shape[1]):
        hits = np.flatnonzero(a[r:, j])
        if not hits.size:
            continue
        i = hits[0] + r
        a[[r,i]] = a[[i,r]]
        a[r] = a[r] * a[r,j] % 3
        c = a[:,j].copy()
        c[r] = 0
        a = (a - c[:,None]*a[r]) % 3
        r += 1
    return r

def constraints(a, active):
    # Choose a basis and record every forced equality in fundamental circuits.
    base = []
    pairs = set()
    for i in active:
        if rank(a[base+[i]]) > len(base):
            base.append(i)
        else:
            for j in base:
                if rank(a[[u for u in base if u != j]+[i]]) == len(base):
                    pairs.add((i,j))
    return pairs

def check(s):
    n = 5+s
    e = np.eye(n,dtype=int)
    u = e[:-1].sum(axis=0)
    p = np.array([u,e[-1],u+e[-1],u-e[-1]]) % 3
    l = np.vstack([e[:4],p,e[4:-1]])
    r = np.vstack([p,e[:4],e[4:-1]])
    N = len(l)
    assert rank((l[:,:,None]*r[:,None,:]).reshape(N,-1)) == N
    assert rank(l)==rank(r)==n
    assert rank(r[:4]) < rank(l[:4])  # excludes transpose extension
    forced = set()
    for a,b in [(l,r),(r,l)]:
        masks = {tuple(np.flatnonzero((b @ x)%3)) for x in product(range(3),repeat=n)}
        for mask in masks:
            forced.update(constraints(a,mask))
        assert len(constraints(a,range(N))) >= N-1
        graph = constraints(a,range(N))
        reach = {0}
        for _ in range(N):
            for i,j in graph:
                if i in reach or j in reach:
                    reach.update([i,j])
        assert len(reach)==N  # both ambient factors are scalar
    total = sum(all(v[i]==v[j] for i,j in forced) for v in product([1,2],repeat=N))
    assert total == 2**(s+2)
    print('F3 dimension',N,'support maps',total,'classes',total//2)

for extra in range(4):
    check(extra)
