"""Small exact tests for matching formulas. Python 3.10+, assertions enabled."""
from itertools import product, permutations, combinations
from functools import lru_cache
from math import prod
from random import Random

if not __debug__:
    raise RuntimeError("Enable assertions")

rnd = Random(41)

def signed_perms(r):
    for p in permutations(range(r)):
        yield p, (-1)**sum(p[i] > p[j] for i in range(r) for j in range(i+1, r))

def det(cols):
    return sum(s * prod(row[p[i]] for i, row in enumerate(cols))
               for p, s in signed_perms(len(cols)))

def identity(d, r, size):
    vec = [[[rnd.randrange(-2, 3) for _ in range(r)]
            for _ in range(size)] for _ in range(d)]
    tensor = {index: sum(prod(vec[j][e][index[j]] for j in range(d))
                          for e in range(size)) for index in product(range(r), repeat=d)}
    lhs = 0
    for tail in product(tuple(signed_perms(r)), repeat=d-1):
        lhs += prod(sign for p, sign in tail)*prod(
            tensor[(a,) + tuple(p[a] for p, sign in tail)] for a in range(r))
    rhs = sum(prod(det([v[e] for e in f]) for v in vec)
              for f in combinations(range(size), r))
    assert lhs == rhs if d % 2 == 0 else (lhs-rhs) % 2 == 0

for d, r, n in product((3, 4, 5), (2, 3), range(1, 6)):
    for repeat in range(5):
        identity(d, r, n)
print("150 alternating-polynomial tests passed in orders 3 through 5.")

def matching(edges):
    # Maximum independent set of the conflict graph. No gadget rules used.
    adj = [sum(1 << j for j, y in enumerate(edges) if any(
        a == b for a, b in zip(x, y))) for x in edges]

    @lru_cache(None)
    def visit(mask):
        if not mask:
            return 0
        i = (mask & -mask).bit_length()-1
        return max(visit(mask ^ (1 << i)), 1+visit(mask & ~adj[i]))
    return visit((1 << len(edges))-1)

def check(edges):
    groups = []
    for i, (a,b,c) in enumerate(edges):
        v,h,q,u,z,p,g,w = [(i,j) for j in range(8)]
        groups.append([(a,u,p), (v,u,g), (v,b,w), (h,z,w), (q,z,c)])
    triples = sum(groups, [])
    best = matching(edges)
    assert matching(triples) == 2*len(edges)+best
    count = 0
    for idx in combinations(range(len(edges)), best):
        if any(len({edges[i][j] for i in idx}) < best for j in range(3)):
            continue
        keep = set()
        weights = {}
        for i, group in enumerate(groups):
            if i in idx:
                keep.update(group[::2])
            else:
                keep.update(group[1::2])
                weights.update({(i,0):1, (i,7):1, (i,6):-1, (i,1):-1})
        assert all(len({e[j] for e in keep}) == len(keep) for j in range(3))
        active = [{e[j] for e in keep} for j in range(3)]
        for e in triples:
            if all(e[j] in active[j] for j in range(3)):
                assert sum(weights.get(x,0) for x in e) == (0 if e in keep else 2)
        count += 1
    assert count > 0
    return count

cube = list(product(range(2), repeat=3))
cases = sum(check(h) for n in range(9) for h in combinations(cube,n))
print("256 support matching checks and", cases, "optimal degeneration checks passed.")

# Hadamard construction. A simple rank-three configuration with one dependent triple.
from fractions import Fraction as F

def det3(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])+a[1]*(b[2]*c[0]-b[0]*c[2])+a[2]*(b[0]*c[1]-b[1]*c[0])

def coords(basis, vec):
    a,b,c = basis
    return tuple(F(x,det3(a,b,c)) for x in
                 (det3(vec,b,c),det3(a,vec,c),det3(a,b,vec)))

pts = [(1,0,0),(0,1,0),(1,1,0),(0,0,1)]
c2,c3 = (2,5,7),(3,4,8)
pairs = list(combinations(range(4),2))
triples = list(combinations(range(4),3))
markers = len(pairs)+len(triples)+8
blocks = [(pts[i%4],c2,c3) for i in range(markers)]
links = [(i,(s,),j,(s,)) for i,j in combinations(range(markers),2) for s in (1,2)]
for i,j in pairs:
    h = len(blocks)
    links.extend([(h,(0,),i,(0,)),(h,(1,),j,(0,)),(h,(2,),0,(2,))])
    blocks.append((pts[i],pts[j],c3))
for i,j,k in triples:
    h = len(blocks)
    dep = not det3(pts[i],pts[j],pts[k])
    links.extend([(h,(0,),i,(0,)),(h,(1,),j,(0,)),(h,(0,1) if dep else (2,),k,(0,))])
    blocks.append((pts[i],pts[j],c3 if dep else pts[k]))
assert all(det3(*b) for b in blocks)
for i,ids,j,jds in links:
    x,y = [tuple(sum(blocks[h][r][s] for r in subset) for s in range(3))
           for h,subset in ((i,ids),(j,jds))]
    a = next(t for t,v in enumerate(x) if v)
    scale = F(y[a],x[a])
    assert scale and all(scale*z == w for z,w in zip(x,y))
    # Two rank factors. First is indexed by dual basis coordinates, second by block.
    for h,weight,subset in ((i,1,ids),(j,scale,jds)):
        assert tuple(weight*z for z in coords(blocks[h],x)) == tuple(
            int(t in subset) for t in range(3))
print(len(links), "real Hadamard links checked by paired factors on 28 blocks.")
