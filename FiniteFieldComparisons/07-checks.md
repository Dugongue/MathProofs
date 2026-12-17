# First comparison controls

[Verification guide](06-verification.md)

Suggested filename: `checks.py`

```python
"""Small exhaustive controls. Run with python checks.py (without -O)."""
from itertools import product
from math import gcd
if not __debug__:
    raise RuntimeError("Enable Python assertions.")
count=0
for m in (2,4,6,8,10,12):
 for a,b in product(range(6),repeat=2):
  e,h=m//gcd(a,m),m//gcd(b,m)
  for i,j,k,l in product(range(2),repeat=4):
   signs={(i*x+j*y&1,k*x+l*y&1) for x,y in product(range(2),repeat=2)}
   actual={( (a*x+m//2*u)%m,(b*y+m//2*v)%m) for u,v in signs for x,y in product(range(m),repeat=2)}
   assert len(actual)==e*h*len({(e*u%2,h*v%2) for u,v in signs})
   count+=1
print(count)
signs = (-1, 1)
for q in (3,5,7,11):
    for width in range(1,4):
        for row in product(range(1,q),repeat=width):
            assert sum(sum(x*y for x,y in zip(row,s))%q==0
                       for s in product(signs,repeat=width)) in (0,2)
    for triple in product(signs,repeat=3):
        assert sum((sum(triple)+s)%q==0 for s in signs)==(len(set(triple))>1)
for a,b,c,f in product(signs,repeat=4):
    assert any(len({a,b,u})>1 and len({-u,c,f})>1 for u in signs)==(len({a,b,c,f})>1)
print("Clause and width tests passed")
for q in (3,5):
    for mask in product(range(2),repeat=4):
        matrices=sum(any(x) and (x[0]*x[3]-x[1]*x[2])%q==0
                     and all(not t*v for t,v in zip(mask,x))
                     for x in product(range(q),repeat=4))
        z=sum((q-1)**sum(s) for s in product(range(2),repeat=4)
              if all(not mask[2*i+j]*s[i]*s[j+2] for i,j in product(range(2),repeat=2)))
        assert z==(q-1)*matrices+2*q*q-1
print("All 32 rank-one masks passed")
words=list(product(signs,repeat=4))
coset=[s for s in words if s[0]*s[1]*s[2]*s[3]==-1]
for i in range(4):
    assert len({s[:i]+s[i+1:] for s in coset})==8
for p in (3,4,5,6):
    assert sum(abs(sum(s)-2*s[0])**p for s in coset)==2*4**p
    assert sum(abs(sum(s))**p for s in coset)==8*2**p
# All subspaces of F2^4 by adjoining one generator at a time.
spaces={frozenset([0])}
for v in range(16):
    spaces |= {C.union(x^v for x in C) for C in spaces}
assert len(spaces)==67
for C in spaces:
    dual=[w for w in range(1,16) if all(bin(x&w).count('1')%2==0 for x in C)]
    for p in (2,4,6):
        means={sum(abs(4-2*bin(z^x).count('1'))**p for x in C) for z in range(16)}
        assert (len(means)==1)==all(bin(w).count('1') not in range(2,p+1,2) for w in dual)
print("All 67 four-sign codes passed at powers 2, 4, 6")
# Two bilinear maps on a shared input line with common output F3^2.
def act(M,v):
    a,b,c,d=M
    x,y=v
    return ((a*x+b*y)%3,(c*x+d*y)%3)
vectors=list(product(range(3),repeat=2))
group=[M for M in product(range(3),repeat=4) if (M[0]*M[3]-M[1]*M[2])%3]
for T in (((1,0),(0,1)),((1,1),(2,2)),((0,0),(0,0))):
    for U in product(vectors,repeat=2):
        direct=sum(all(act(M,tuple(x*y*t for t in v))==tuple((x*y*a*a*u)%3 for u in w)
                       for v,w in zip(T,U) for x,y in vectors)
                   for M in group for a in (1,2))
        sliced=sum(all(act(M,v)[j]==a*a*w[j]%3 for v,w in zip(T,U) for j in range(2))
                   for M in group for a in (1,2))
        assert direct==sliced
print("All 243 shared-output comparisons passed")
```
