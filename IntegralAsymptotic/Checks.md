# Finite examples and reproducible checks

[Overview and proofs](README.md)

Run this program with Python 3.10 or later and assertions enabled. It tests assignments and single-entry perturbations in a sample circuit, the tensor polynomial in small dimensions, the gcd of powered determinants and rational calibration. These finite checks do not verify the general theorems.

## Output

~~~text
Circuit inputs checked 21
Polynomial coordinate checks 37500
Determinants and powers [2, 5, -2] 100
Threshold calibrations 270
~~~

## Program

~~~python
from itertools import product, combinations
from fractions import Fraction as F
from math import gcd

# One example with every gate type, two copies of one input, and a zero test.
# The program evaluates x*x + 1 - 5.
def check_circuit(x):
    val = [x, x, x*x, 1, x*x+1, -5, x*x-4]
    gates = [([(0,None)],x), ([(0,None),(None,1)],0),
             ([(0,1),(2,None)],0), ([(3,None)],1),
             ([(2,None),(3,None),(None,4)],0),
             ([(4,None),(5,None),(None,6)],0), ([(6,None)],0)]
    # Wire 5 is a free input, set to -5 in these assignments.
    w, n = len(val), len(gates)
    m = w+n
    a = 2*w + sum(len(g) for g,d in gates) + m
    A = [[0]*a for _ in range(m)]
    BT = [[0]*a for _ in range(m)]
    specified = {}
    blanks = []
    def blank(row, j, value):
        row[j] = value
        blanks.append((row,j))
    for i in range(m):
        A[i][a-m+i] = 1
    for v,z in enumerate(val):
        blank(A[v],2*v,z)
        A[v][2*v+1] = BT[v][2*v] = 1
        blank(BT[v],2*v+1,-z)
        specified[v,v] = 0
    k = 2*w
    for i,(pairs,d) in enumerate(gates,w):
        specified[i,i] = d
        for r,s in pairs:
            if r is None:
                A[i][k] = 1
            else:
                blank(A[i],k,val[r])
                BT[r][k] = A[i][2*r+1] = 1
                specified[i,r] = 0
            if s is None:
                BT[i][k] = 1
            else:
                blank(BT[i],k,-val[s])
                A[s][k] = BT[i][2*s] = 1
                specified[s,i] = 0
            k += 1
    def errors():
        return {(i,j) for (i,j),d in specified.items()
                if sum(r*s for r,s in zip(A[i],BT[j])) != d}
    assert errors() == (set() if x*x==4 else {(m-1,m-1)})
    if x*x==4:
        for row,j in blanks:
            row[j] += 1
            assert errors()
            row[j] -= 1
    return len(blanks)
print("Circuit inputs checked", len([check_circuit(i) for i in range(-10,11)]))

# Coefficient of the tensor polynomial for arbitrary row expansions
# in a two-element basis, with an extra independent coordinate g.
count = 0
for a,b,c,d in product(range(-2,3),repeat=4):
    for i,j,k in product(range(2),range(2),range(3)):
        for z in (-2,-1,0,1,2):
            left = sum((1 if i==0 else z*u)*(1 if j==0 else z*v)*(k==s)
                       for s,(u,v) in enumerate(((a,c),(b,d))))
            left += (i==j==0)*(z*(k==2)-(k<2))
            linear = ((i==j==0 and k==2) + (i==1 and j==0)*(a,b,0)[k]
                      + (i==0 and j==1)*(c,d,0)[k])
            quad = (i==j==1)*(a*c,b*d,0)[k]
            assert left == z*linear + z*z*quad
            count += 1
print("Polynomial coordinate checks",count)

# No pair of columns is a lattice basis. Powered determinants still patch.
cols = [(1,0),(0,2),(1,5)]
det = [a*d-b*c for (a,b),(c,d) in combinations(cols,2)]
assert all(abs(g)>1 for g in det)
for n in range(1,101):
    assert gcd(*(g**n for g in det))==1
print("Determinants and powers",det,100)

checks = 0
for f,i,j in product(range(1,6),range(1,10),range(1,7)):
    q = f+F(i,4)
    t = q+F(j,5)
    k = 1
    while (q/f)**k<=2 or (t/q)**k<2:
        k += 1
    offset = q**k-2*f**k
    def ratio(y):
        return (y**k+offset)/(f**k+offset)
    assert offset>0 and ratio(q)==2 and ratio(t)>=3
    checks += 1
print("Threshold calibrations",checks)
~~~
