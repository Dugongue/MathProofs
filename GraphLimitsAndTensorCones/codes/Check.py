"""Finite checks of extremal extension and cone arguments, in complement convention."""
from itertools import product, combinations
from fractions import Fraction
from random import Random

rng = Random(9123)


def graph(n, pairs):
    return {i: {b for a,b in pairs if a==i} | {a for a,b in pairs if b==i}
            for i in range(n)}


def maps(G, H, f):
    return all(f[i] in H and f[j] in H[f[i]] for i in G for j in G[i])


# Check every coloring into K4 of OR products on 2 by 3 vertices.
count = 0
for mask in range(16):
    X = graph(2, [(0, 1)] if mask&1 else [])
    Y = graph(3, [e for i,e in enumerate(combinations(range(3),2)) if mask&(2<<i)])
    H = graph(4, list(combinations(range(4),2)))
    pairs = list(product(X,Y))
    for colors in product(H, repeat=6):
        phi = dict(zip(pairs,colors))
        if any(phi[i,j] == phi[k,l] and (k in X[i] or l in Y[j])
               for (i,j),(k,l) in combinations(pairs,2)):
            continue
        rows = {i:frozenset(phi[i,j] for j in Y) for i in X}
        cols = {j:frozenset(phi[i,j] for i in X) for j in Y}
        def pal(sets):
            return {s:{t for t in sets if all(v in H[u] for u in s for v in t)}
                    for s in sets}
        K,D = pal(set(rows.values())),pal(set(cols.values()))
        assert maps(X,K,rows) and maps(Y,D,cols)
        pick = {(s,t):min(s&t) for s in K for t in D}
        assert all(pick[s,t] in H[pick[a,b]] for (s,t),(a,b) in combinations(pick,2)
                   if a in K[s] or b in D[t])
        count += 1
print("Valid finite palette factorizations", count)

count = 0
for n in range(2,6):
    edges = list(combinations(range(n),2))
    for _ in range(16):
        G = graph(n,[edges[0]]+[pair for pair in edges[1:] if rng.randrange(2)])
        for r in range(3,10):
            cone = {(i,x):set() for i in range(r) for x in G}
            apex = (r,-1)
            cone[apex] = set()
            for (i,x),(j,y) in combinations(cone,2):
                if (j==r and i==r-1) or (j<r and (i==j==0 or i+1==j) and y in G[x]):
                    cone[i,x].add((j,y))
                    cone[j,y].add((i,x))
            for cut in range(1,r):
                remain = {u:{v for v in cone[u] if v[0]!=cut} for u in cone if u[0]!=cut}
                f = {(i,x): x if i<cut else i%2 for i,x in remain}
                assert maps(remain,G,f)
                count += 1
            for k in range(1,5):
                assert all(Fraction(1, r-1)**k *
                           __import__('math').prod(r-1-int(0<x<r) for x in seq)
                           >= Fraction(r-2,r-1)**k
                           for seq in product((0,1,r),repeat=k))
print("Layer deletion maps and survival bounds", count)

# Finite force by equal tuples. A coloring of K_t times K_s into a graph
# of order h has a row collision when s > h**t. Enumerate a small case.
count = 0
for t in (2,3):
    for edges in range(1,8):
        H = graph(3,[e for j,e in enumerate(combinations(range(3),2)) if edges & (1<<j)])
        for row in product(H,repeat=t):
            if all(row[i] in H[row[j]] for i in range(t) for j in range(t) if i!=j):
                assert len(set(row))==t
                count += 1
print("Clique witnesses from colliding rows", count)
