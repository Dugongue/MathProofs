# Binary and odd field controls

[Verification guide](06-verification.md)

Suggested filename: `synthesis_checks.py`

```python
"""Finite controls for synthesis.pdf. Python 3, no dependencies."""
from itertools import product, combinations
from math import prod
if not __debug__:
    raise RuntimeError("Enable assertions.")

# Compute the two independent right-hand side solution counts for each
# endpoint pair, then sum over actual row vectors of small anchor blocks.
graphs = 0
for q,r in [(2,2),(2,3),(2,4),(3,2),(3,3),(5,2)]:
    vec=list(product(range(q),repeat=r))
    def dot(x,y):
        return sum(a*b for a,b in zip(x,y))%q
    ways={}
    for u,v in product(vec,repeat=2):
        values=[(dot(u,y),dot(v,y)) for y in vec]
        ways[u,v]=values.count((1,0))*values.count((0,1))
    L=(q**r-1)//(q-1)
    for n,edges,colors in [(2,[(0,1)],L*(L-1)),(3,[(0,1),(1,2)],L*(L-1)**2),
                           (3,[(0,1),(1,2),(2,0)],L*(L-1)*(L-2))]:
        actual=sum(prod(ways[x[i],x[j]] for i,j in edges) for x in product(vec,repeat=n))
        assert actual==colors*(q-1)**n*q**(2*(r-2)*len(edges))
        graphs+=1
print("Anchor multiplicities",graphs)

# All ternary observation patterns (blank, zero, one) on a 2 by 2 mask.
masks=0
for q in (2,3,5):
    mats=[x for x in product(range(q),repeat=4) if any(x) and (x[0]*x[3]-x[1]*x[2])%q==0]
    for mask in product((-1,0,1),repeat=4):
        expected=sum(all(c<0 or c==v for c,v in zip(mask,x)) for x in mats)
        edges=[(j//2,2+j%2) for j,c in enumerate(mask) if c==0]
        forced={i for j,c in enumerate(mask) if c==1 for i in (j//2,2+j%2)}
        def z(vertices):
            return sum((q-1)**len(S) for k in range(len(vertices)+1)
                       for S in combinations(vertices,k) if all(u not in S or v not in S for u,v in edges))
        if not forced:
            actual=(z(range(4))-2*q*q+1)//(q-1)
        else:
            opt=set(range(4))-forced
            for u,v in edges:
                if u in forced: opt.discard(v)
                if v in forced: opt.discard(u)
            base=sum(all(c<0 or x[j]==c for j,c in enumerate(mask))
                     and all(bool(x[j])==({j//2,2+j%2}<=forced) for j in range(4)) for x in mats)
            actual=base*z(opt)
        assert actual==expected
        masks+=1
print("Support counts",masks)

# GF(4) with X^2=X+1. Test actual quadratic preservation and color rows.
def mul(a,b):
    z=(a if b&1 else 0) ^ (a<<1 if b&2 else 0)
    return z^7 if z&4 else z
def Q(x,z):
    return mul(x,x)^mul(x,z)
F=range(4)
assert [t for t in F if all(Q(x^mul(t,z),z)==Q(x,z) for x,z in product(F,repeat=2))]==[0,1]
for a,b in product(range(1,4),repeat=2):
    assert sum((a^b^c)==0 for c in range(1,4))==(a!=b)
# Generate all two-generator examples in C3 x C3 x C2 x C2.
group=list(product(range(3),range(3),range(2),range(2)))
for a,b in product(group,repeat=2):
    H={tuple((x*i+y*j)%m for x,y,m in zip(a,b,(3,3,2,2))) for i,j in product(range(6),repeat=2)}
    assert len(H)==len({h[:2] for h in H})*len({h[2:] for h in H})
print("GF(4) shears and colors, 1296 subgroup cases passed")

# Repeated-slot pure forms on a common 2-space over F3.
V=list(product(range(3),repeat=2))
def pull(u,g):
    return tuple((u[0]*g[j]+u[1]*g[2+j])%3 for j in (0,1))
G=[g for g in product(range(3),repeat=4) if (g[0]*g[3]-g[1]*g[2])%3]
def outer(t):
    return tuple(prod(u[i] for u,i in zip(t,idx))%3 for idx in product(range(2),repeat=3))
checks=0
for src in [((1,0),(0,1),(1,1)),((1,0),)*3]:
    for dst in product(V[1:],repeat=3):
        for g in G:
            t=tuple(pull(u,g) for u in dst)
            direct=outer(t)==outer(src)
            scalars=[next((a for a in (1,2) if tuple(a*x%3 for x in u)==v),0) for u,v in zip(src,t)]
            assert direct==(prod(scalars)%3==1)
            checks+=1
print("Repeated-slot pure form comparisons",checks)
```
