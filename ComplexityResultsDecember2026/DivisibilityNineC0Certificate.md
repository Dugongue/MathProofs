# Exact finite certificate

```python
"""Exact finite-state certificate for C0 of binary divisibility by nine."""
from itertools import combinations_with_replacement
from functools import lru_cache

MOD=9
CAP=7
UNITS=(1,2,4,5,7,8)
INDEX={v:i for i,v in enumerate(UNITS)}


def safe_patterns(residue):
    patterns=[]
    for size in range(CAP,-1,-1):
        for values in combinations_with_replacement(UNITS,size):
            if all((residue+sum(values[j] for j in range(size) if mask>>j&1))%MOD
                   for mask in range(1,1<<size)):
                patterns.append((size,tuple(values.count(v) for v in UNITS)))
    return patterns

SAFE={u:safe_patterns(u) for u in range(1,MOD)}


@lru_cache(None)
def max_free(residue,counts):
    return next(size for size,needed in SAFE[residue]
                if all(needed[j]<=counts[j] for j in range(len(UNITS))))


states={(0,(0,)*len(UNITS))}
seen={0:states}
worst=[]
for n in range(1,121):
    weight=pow(2,n-1,MOD)
    next_states=set()
    for residue,counts in states:
        for bit in (0,1):
            flip=(weight if bit==0 else -weight)%MOD
            updated=list(counts)
            j=INDEX[flip]
            updated[j]=min(CAP,updated[j]+1)
            next_states.add(((residue+bit*weight)%MOD,tuple(updated)))
    states=next_states
    seen[n]=states
    worst.append(min(max_free(u,c) for u,c in states if u!=0))
assert seen[66]==seen[120]
assert len(seen[66])==8423
THREE={1,2,3,4,8,9,10,11,19,20,21,22,26,27,28,29,35,39,40,41,42,43,44,45,49}
for n in range(66,121):
    expected=5 if n%54==48 else (3 if n%54 in THREE else 4)
    assert worst[n-1]==expected,(n,worst[n-1])
print('PASS: S66=S120 with 8423 states')
print('w(1..65):',','.join(map(str,worst[:65])))
print('period: 3 on',sorted(THREE),'; 5 on {48}; 4 otherwise')
```
