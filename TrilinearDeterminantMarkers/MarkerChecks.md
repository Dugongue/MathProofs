# Finite checks for trilinear determinant markers

Run the following with Python 3.9 or later and assertions enabled. It checks the nonmajority orbit estimates on 38,907 partitions for dimensions 4 through 32. The translation group preserving a multiset acts freely on the values having any fixed positive multiplicity, bounding its order by the smallest number of such values. The second check enumerates all 81 tensors on the ternary two-space squared and verifies the three fixed by the two elementary shears. The last check examines 47,152 adjacent-swap identities for the three exterior degrees used in the total dimension construction. These computations illustrate steps of the argument and give no bound on unrestricted reductions.

```python
"""Finite checks for determinant markers. Python 3.9+ with assertions."""
from itertools import combinations, product
from math import comb, factorial, prod
from collections import Counter

def partitions(n, cap):
    if n == 0:
        yield ()
    for j in range(1, min(cap,n)+1):
        for rest in partitions(n-j,j):
            yield (j,)+rest

count=0
for n in range(4,33):
    h=n//2
    for parts in partitions(n,h):
        count+=1
        orbit=factorial(n)//prod(factorial(i) for i in parts)
        max_shifts=min(Counter(parts).values())
        if parts==(h,h):
            assert orbit==comb(n,h)
        else:
            assert orbit>=max_shifts*comb(n,h)
    if n>=20: assert comb(n,h)>=2*comb(n,(n+2)//3)
print(count,"nonmajority partitions checked")

def shear(t):
    a,b,c,d=t
    return ((a+b+c+d)%3,(b+d)%3,(c+d)%3,d)
def flip(t):
    a,b,c,d=t
    return d,c,b,a
fixed=[t for t in product(range(3), repeat=4)
       if shear(t)==t and shear(flip(t))==flip(t)]
assert set(fixed)=={(0,b,-b%3,0) for b in range(3)}
print(len(fixed),"fixed tensors of two shears")

def sign(a,b):
    if set(a)&set(b): return 0
    return (-1)**sum(x>y for x in a for y in b)
count=0
for n in range(2,11):
    r=(n+2)//3
    for j in range(2,r+1):
        for u in combinations(range(n),j):
            assert sign(u[:j//2],u[j//2:])==1
    for a in combinations(range(n),r):
        for b in combinations(sorted(set(range(n))-set(a)),r):
            c=tuple(sorted(set(range(n))-set(a+b)))
            d=a+b+c
            e=sign(a,b)*sign(a+b,c)
            for i in range(n-1):
                f=tuple(i+1 if j==i else i if j==i+1 else j for j in d)
                assert (-1)**sum(x>y for j,x in enumerate(f) for y in f[j+1:])==-e
                count+=1
print(count,"volume identity checks")
```
