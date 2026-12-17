# Exhaustive binary check

Run with Python 3.10 or later. The 65,536 tensors give 2,076 orbits under the largest factor alone and 606 under all three factors. This checks a finite example only.

```python
"""Exhaust the 2 by 2 by 4 binary symmetric action, using only Python."""
from itertools import product
from collections import Counter
from fractions import Fraction

def dot(x,y):
    return (x & y).bit_count() % 2

def extend(cols=()):
    if len(cols)==4:
        yield cols
        return
    for v in range(1,16):
        if dot(v,v) and not any(dot(v,w) for w in cols):
            yield from extend(cols+(v,))

def apply(g,x):
    y=0
    for i,w in enumerate(g):
        if (x>>i)&1:
            y ^= w
    return y

group=[tuple(apply(g,x) for x in range(16)) for g in extend()]
assert len(group)==48
# The two binary isometry groups in dimension two only swap coordinates.
def shift(t,i):
    return tuple(t[j^i] for j in range(4))

def image(g,t):
    return tuple(g[x] for x in t)

def predicted(t):
    w=[v for v in range(16) if dot(v,15)==0 and not any(dot(v,x) for x in t)]
    rad=[v for v in w if not any(dot(v,x) for x in w)]
    d=len(w).bit_length()-1
    r=len(rad).bit_length()-1
    m=d-r
    assert m in (0,2)
    return (6 if m else 1)*2**(m*r+r*(r+1)//2)

omega={}
stabs=Counter()
for t in product(range(16),repeat=4):
    if t in omega:
        continue
    orbit={image(g,t) for g in group}
    s=predicted(t)
    assert len(orbit)*s==48
    for x in orbit:
        omega[x]=t
    stabs[s]+=len(orbit)
reps=set(omega.values())
fixed=[sum(omega[shift(t,i)]==t for t in reps) for i in range(4)]
full={min(omega[shift(t,i)] for i in range(4)) for t in reps}
assert len(omega)==65536
assert 4*len(full)==sum(fixed)
assert sum(k*v for k,v in stabs.items())==48*len(reps)
print("Pointwise stabilizer sizes by tensor count",sorted(stabs.items()))
print("Fixed orbit counts",fixed)
print("Full orbits",len(full),"identity contribution",Fraction(len(reps),4))
```
