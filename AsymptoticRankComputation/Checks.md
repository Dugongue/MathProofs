# Finite examples and reproducible checks

[Overview and proofs](README.md)

Run the program below using Python 3.10 or later with assertions enabled. It counts generators of truncated flattening images over a finite coefficient ring, checks the off-diagonal argument for two blocks over the field with two elements, and compares short words before and after template updates. These finite examples do not verify the undecidability results or the general theorems.

## Output

~~~text
Image module checks passed
Example h=4 [2, 4, 8, 15, 26, 42]
Two-block checks passed for 225 simple matrices
Checkpoint and language checks passed for 11 schedules
~~~

## Program

~~~python
from fractions import Fraction
from itertools import product
from math import comb, ceil

# A vector over F_2[t]/(t^h) is represented as a bit vector.
# For each word count the independent shifts in its diagonal ideal,
# then quotient by the shifted image as a vector space over F_2.
def dimension(columns):
    pivots = {}
    for c in columns:
        while c:
            p = c.bit_length()-1
            if p not in pivots:
                pivots[p] = c
                break
            c ^= pivots[p]
    return len(pivots)

def flat_generators(n,h):
    cols, shifted = [], []
    for idx in range(2**n):
        j = idx.bit_count()
        for d in range(h):
            if j+d < h:
                cols.append(1 << (h*idx+j+d))
            if j+d+1 < h:
                shifted.append(1 << (h*idx+j+d+1))
    return dimension(cols)-dimension(shifted)

for h,n in product(range(2,9),range(1,10)):
    observed = flat_generators(n,h)
    assert observed == sum(comb(n,j) for j in range(min(h,n+1)))
    assert (observed == 2**n) == (n<h)
print('Image module checks passed')
print('Example h=4', [flat_generators(n,4) for n in range(1,7)])

# All nonzero 4 by 4 outer products over F_2, grouped by the two
# off-diagonal blocks in a 2+2 splitting. If both are nonzero they
# fix the entire product over this field.
groups = {}
for x,y in product(range(1,16),repeat=2):
    blocks = []
    for i,j in product((0,2),repeat=2):
        blocks.append(tuple(((x>>(i+a)) & 1)*((y>>(j+b)) & 1)
                            for a,b in product(range(2),repeat=2)))
    p,u,v,q = blocks
    if any(u) and any(v):
        groups.setdefault((u,v),set()).add((p,q))
    else:
        assert not (any(p) and any(q))
assert groups and all(len(s)==1 for s in groups.values())
print('Two-block checks passed for 225 simple matrices')

def masks(t,n):
    return {sum((1<<i)*t[(i+p)%len(t)] for i in range(n))
            for p in range(len(t))}
def words(t,n):
    return {x for mask in masks(t,n) for x in range(2**n) if x & mask == x}
for level in range(11):
    t = [1]
    for j in (1,2,3):
        q = Fraction(level,10*j)
        B = 2**(j+1)
        r = Fraction(sum(t),len(t))
        a = max(2,ceil(B*q/r))
        u = a*t+[0]*((B-a)*len(t))
        assert len(u)==2**(j*(j+3)//2)
        assert q <= Fraction(sum(u),len(u)) <= q+Fraction(2,B)
        for n in range(1,min(9,len(t))+1):
            assert words(t,n)==words(u,n)
        t = u
print('Checkpoint and language checks passed for 11 schedules')
~~~
