# Exact finite certificate

```python
"""Exact finite-state certificate for C0 of binary divisibility by seven."""
from itertools import combinations_with_replacement

MOD=7
CAP=5


def safe_patterns(residue):
    patterns=[]
    for size in range(CAP,-1,-1):
        for values in combinations_with_replacement(range(1,MOD),size):
            if all((residue+sum(values[j] for j in range(size) if mask>>j&1))%MOD
                   for mask in range(1,1<<size)):
                counts=tuple(values.count(j) for j in range(1,MOD))
                patterns.append((size,counts))
    return patterns

SAFE={u:safe_patterns(u) for u in range(1,MOD)}


def max_free(residue,counts):
    return next(size for size,needed in SAFE[residue]
                if all(needed[j]<=counts[j] for j in range(MOD-1)))


def expected_free(n):
    if n==1:return 0
    if n in (2,3,4):return 1
    if n in (5,7):return 2
    if n>=15 and n%21==15:return 4
    return 3

states={(0,(0,)*(MOD-1))}
seen={0:states}
for n in range(1,70):
    weight=pow(2,n-1,MOD)
    next_states=set()
    for residue,counts in states:
        for bit in (0,1):
            flip=(weight if bit==0 else -weight)%MOD
            updated=list(counts)
            updated[flip-1]=min(CAP,updated[flip-1]+1)
            next_states.add(((residue+bit*weight)%MOD,tuple(updated)))
    states=next_states
    seen[n]=states
    worst=min(max_free(u,c) for u,c in states if u!=0)
    assert worst==expected_free(n),(n,worst)
assert seen[48]==seen[69]
assert len(seen[48])==3317
print('PASS: 69 finite lengths; S48=S69 with 3317 states')
```
