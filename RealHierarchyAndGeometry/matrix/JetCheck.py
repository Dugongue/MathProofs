"""Verify first-jet interpolation from Isolated.md over the rationals."""
from fractions import Fraction as Q
from itertools import combinations


def rank(rows):
    basis = {}
    for row in rows:
        row = list(map(Q, row))
        for j, v in enumerate(row):
            if not v:
                continue
            if j not in basis:
                basis[j] = [x/v for x in row]
                break
            row[:] = [x-v*y for x, y in zip(row, basis[j])]
    return len(basis)


def jets(n, ys):
    x = (1, 0)*n
    dim = len(ys[0])
    forms = range((dim-1)*n*(n+1)//2 + 1)
    vec = next(w for w in ([s**j for j in range(dim)] for s in forms)
               if len({sum(a*b for a,b in zip(w,y)) for y in ys}) == len(ys))
    vec = [0]*len(x) + vec
    cols = []
    for exponent in range(2*n+2):
        for i in range(-1, len(vec)):
            col = []
            for y in ys:
                z = x+y
                value = sum(a*b for a,b in zip(z, vec))
                scale = z[i] if i >= 0 else 1
                diff = exponent*value**(exponent-1) if exponent else 0
                col.append(scale*value**exponent)
                for j in range(0, len(z), 2):
                    rot = z[j]*vec[j+1]-z[j+1]*vec[j]
                    ds = z[j]*(i == j+1)-z[j+1]*(i == j)
                    col.append(scale*diff*rot+ds*value**exponent)
            cols.append(col)
    assert rank(cols) == len(ys)*(1+n+dim//2)


nodes = [(1,0), (0,1), (-1,0), (0,-1), (Q(3,5),Q(4,5))]
total = 0
for n in range(1,4):
    for k in range(1,n+2):
        for points in combinations(nodes, k):
            jets(n, points)
            jets(n, [(1,0)+y for y in points])
            total += 2
print("Full first-jet ranks on circle tuples:", total)
