"""Exact tests for diagonal compression. Python 3.10 or later, no dependencies."""
from itertools import product, combinations
from math import prod
from random import Random

rng = Random(390147)
checks = 0

# Identity (3) over F_p[t]/(t^q), including repeated values and nilpotents.
def mul(a, b, p):
    return tuple(sum(a[j]*b[k-j] for j in range(k+1)) % p for k in range(len(a)))

for p, q, r in product((2, 3, 5), (2, 4), range(1, 6)):
    one = (1,) + (0,)*(q-1)
    for _ in range(8):
        rows = [[tuple(rng.randrange(p) for _ in range(q)) for _ in range(r)] for _ in range(r)]
        for i in range(r):
            target = one
            for row in rows:
                target = mul(target, row[i], p)
            actual = [0]*q
            for mask in range((1<<r)-1):
                term = one
                sign = (-1)**(r-mask.bit_count()+1)
                for j, row in enumerate(rows):
                    term = mul(term, row[i if mask>>j & 1 else j], p)
                for l, c in enumerate(term):
                    actual[l] += sign*c
            assert tuple(x % p for x in actual) == target
            checks += 1
print("Truncated polynomial reductions", checks)

def inverse_vandermonde(p, r):
    # Coefficients of Lagrange polynomials at distinct nodes 0,...,r-1
    cols = []
    for i in range(r):
        poly = (1,) + (0,)*(r-1)
        for a in range(r):
            if a != i:
                poly = mul(poly, (-a, 1)+(0,)*(r-2), p)
                poly = tuple(v*pow(i-a,-1,p)%p for v in poly)
        cols.append(poly)
    return tuple(zip(*cols))

def bit_indices(mask, d):
    return [j for j in range(d) if mask>>j & 1]

def sample(p, r, d):
    # Core columns are z=(0,t,...,(r-1)t), with basis 1,z,...,z^(r-1).
    # Outside columns are f_j(z)+t*g_j(z). Reduction on M/tM keeps f_j.
    q = r+1
    fs = [(0,1)+(0,)*(r-2) for _ in range(r-1)]
    gs = [(0,)*r for _ in range(r-1)]
    for _ in range(d-r+1):
        fs.append(tuple(rng.randrange(p) for _ in range(r)))
        gs.append(tuple(rng.randrange(p) for _ in range(r)))
    V = inverse_vandermonde(p, r)
    for i, row in enumerate(V):
        for l in range(r):
            assert sum(row[a]*a**l for a in range(r))%p == int(i==l)
    rows = []
    for f, g in zip(fs,gs):
        rows.append([tuple(((f[l]*a**l if l<r else 0)
                            +(g[l-1]*a**(l-1) if l else 0))%p for l in range(q))
                     for a in range(r)])
    y = {}
    for mask in range(1<<d):
        xs = [(1,)+(0,)*r for _ in range(r)]
        for j in bit_indices(mask,d):
            xs = [mul(x,z,p) for x,z in zip(xs,rows[j])]
        entries = []
        for i, row in enumerate(V):
            series = [sum(w*x[l] for w,x in zip(row,xs))%p for l in range(i+1)]
            assert not any(series[:i])
            entries.append(series[i])
        y[mask] = tuple(entries)
    basis = [(1<<i)-1 for i in range(r)]
    assert all(y[mask] == tuple(int(i==j) for j in range(r)) for i,mask in enumerate(basis))
    mats = {j:[y[w|(1<<j)] for w in basis] for j in range(r-1,d)}
    for mask, entries in y.items():
        col = y[mask & basis[-1]]
        for j in bit_indices(mask ^ (mask & basis[-1]), d):
            col = tuple(sum(col[h]*mats[j][h][i] for h in range(r))%p for i in range(r))
            assert len(col) == r
        assert entries == col
        # This coefficient is exactly the predicted specialization after
        # dropping all g_j contributions and reducing modulo z^r.
        direct = (1,)+(0,)*(r-1)
        for j in bit_indices(mask,d):
            direct = mul(direct,fs[j],p)
        assert direct == entries
    return len(y)*r

total = sum(sample(p,r,8) for p in (2,3,5,7) for r in range(2,min(p,5)+1))
print("Shared motion entries on nonsaturated lattices", total)

sharp = 0
for p in (2,3,5,7,11):
    for r in range(2,p+1):
        last = inverse_vandermonde(p,r)[-1]
        for weight in range(r):
            assert sum(c*a**weight for a,c in enumerate(last))%p == int(weight==r-1)
            sharp += 1
print("Sharp support interpolation coefficients", sharp)
