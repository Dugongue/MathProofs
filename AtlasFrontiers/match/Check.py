"""Exact finite checks. Python 3.10 or later, no external dependencies."""
from itertools import combinations, permutations, product
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

def matchings(vertices):
    if not vertices:
        yield frozenset()
        return
    i=vertices[0]
    for j in vertices[1:]:
        for m in matchings(tuple(x for x in vertices if x not in (i,j))):
            yield m | {(i,j)}

def key(v,w):
    return (min(v,w),max(v,w))

rng=Random(203)
checked=0
for n in (6,8,10):
    verts=tuple(range(n))
    all_match=list(matchings(verts))
    for _ in range(50):
        weights={e:rng.randrange(5) for e in combinations(verts,2) if rng.random()<0.8}
        ms=[m for m in all_match if m<=weights.keys()]
        if not ms:
            continue
        cost={m:sum(weights[e] for e in m) for m in ms}
        opt=min(cost.values())
        for m,w in cost.items():
            if w==opt or 3*(w-opt)>=len(m):
                continue
            assert any(all(cost[z]>=w for z in ms if set(f)<=z)
                       for f in combinations(m,3*(w-opt)))
            checked+=1
print(checked,"nontrivial above-optimum certificates tested.")

# Modulo different groups, force agreement on a pair and test all paired costs.
n=8
verts=tuple(range(n))
ms=list(matchings(verts))
m0=frozenset((i,i+1) for i in range(0,n,2))
switches=0
for modulus in (2,3,4,5,6,7):
    for trial in range(6):
        phi=[rng.randrange(modulus) for _ in verts]
        C=rng.randrange(modulus)
        weights={e:((C-phi[e[0]]-phi[e[1]])%modulus
                    if min(e)>1 else rng.randrange(modulus)) for e in combinations(verts,2)}
        costs={m:sum(weights[e] for e in m)%modulus for m in ms}
        for target in ms:
            patch=set(e for e in target if min(e)<=1)
            touched={v//2 for e in patch for v in e}
            patch.update(e for e in m0 if e[0]//2 not in touched)
            left=[v for v in verts if not any(v in e for e in patch)]
            if left:
                assert len(left)==2
                patch.add(tuple(left))
            assert costs[frozenset(patch)]==costs[target]
        for a,b,c in permutations(verts,3):
            if len({a//2,b//2,c//2})<3:
                continue
            old=m0-frozenset(key(v,v^1) for v in (a,b,c))
            new=frozenset(key(u,v^1) for u,v in ((a,b),(b,c),(c,a)))
            diff=sum(weights[key(u,v^1)]-weights[key(v,v^1)] for u,v in ((a,b),(b,c),(c,a)))
            assert (costs[m0]+diff)%modulus==costs[old|new]
            switches+=1
print(switches,"oriented switches and",len(ms)*36,"local prescriptions tested.")

# Split one difference cycle by clean paths of various lengths.
count=0
for m in range(12,50):
    for h in range(m//3, 2*m//3+1):
        for b in range(1,4):
            k=m+b-1
            old={key(2*i,2*i+1) for i in range(k)}
            def invert(seq):
                remove={key(2*i,2*i+1) for i in seq}
                insert={key(2*i,2*j+1) for i,j in zip(seq,seq[1:]+seq[:1])}
                return (old-remove)|insert
            end=invert(list(range(m)))
            mid=invert([0]+list(range(m,k))+list(range(h,m)))
            assert len(mid)==k and len(set().union(*mid))==2*k
            assert len(old-mid)==m-h+b and len(end-mid)==h+b-1
            count+=1
print(count,"cycle detour splits checked.")

for p in range(1,10):
    for x,y,z in product(range(-6,7),repeat=3):
        from math import gcd
        g=gcd(p,x,y,z)
        reachable={0}
        for _ in range(p-1):
            reachable|={(a+b)%p for a in reachable for b in (x,y,z)}
        assert reachable==set(range(0,p,g))
print("Residue correction checked for every triple in [-6,6]^3 and moduli 1 through 9.")
