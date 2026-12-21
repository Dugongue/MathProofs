# Exact finite certificate

```python
from itertools import combinations

MOD=21
MASK=(1<<MOD)-1
checked=0
for n in range(1,13):
    run=0
    while n-run>0 and (((1<<(n-run))//MOD)&1):
        run+=1
    for missing in range(run):
        for omitted in combinations(range(n),missing):
            parity=1
            omitted=set(omitted)
            for i in range(n):
                if i not in omitted:
                    shift=pow(2,i,MOD)
                    parity^=((parity<<shift)|(parity>>(MOD-shift)))&MASK
            assert parity&1==0,(n,omitted)
            checked+=1
print('PASS:',checked,'exact upper-coefficient identities')
```
