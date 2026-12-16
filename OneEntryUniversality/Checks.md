# Finite checks for the tensor constructions

[Overview and proofs](README.md)

Run the following program using Python 3.10 or later with assertions enabled. It checks instances of the ternary representation, the norm congruence, the change of basis after inverting three, two small slice charts, and the normalized conic equations over residue rings. The two slice tests use only a pivot, a parameter and a tie. These examples do not test the entire Diophantine representation, the general rank bounds, hardness, the transfinite argument or bundle stability.

## Output

~~~text
Ternary lifts and switches checked
Denominator exponents [(7, 1), (11, 1), (13, 1), (17, 1), (19, 1), (23, 1), (29, 1), (31, 1), (37, 1), (41, 1), (43, 1)]
Two-pivot determinants checked for K = 2 through 128
Conic charts checked over six residue rings
Normalized and partially sliced factors checked over F_2
~~~

## Program

~~~python
from itertools import combinations,product
from math import isqrt

def norm(v):
    x,y,z,w=v
    return x*x+y*y+3*z*z+3*w*w

def lift(x):
    n=1+6*x*x
    for d in range(isqrt(n//3)+1):
        m=n-3*d*d
        for b in range(isqrt(m)+1):
            c=isqrt(m-b*b)
            if b*b+c*c+3*d*d==n:
                return b,c,d
    raise AssertionError(x)

def rational_point(p):
    # Enumerate meet-in-the-middle in the residue class c modulo 5.
    for k in range(1,5):
        n=p**k
        def coords(r):
            return range(-n+(n*r+n)%5,n+1,5)
        xy={x*x+y*y:(x,y) for x in coords(2) for y in coords(2)}
        for z in coords(1):
            for w in coords(0):
                m=n*n-3*(z*z+w*w)
                if m in xy:
                    a=(*xy[m],z,w)
                    assert norm(a)==n*n
                    assert all((q-n*c)%5==0 for q,c in zip(a,(2,2,1,0)))
                    return k
    raise AssertionError(p)

for x in range(201):
    b,c,d=lift(x)
    assert b*b+c*c+3*d*d==1+6*x*x
for p,b,c,d in [(2,1,3,0),(5,2,0,3)]:
    assert b*b+c*c+3*d*d==p*p+6
assert not any(norm(v)==1 and all((q-c)%5==0 for q,c in zip(v,(2,2,1,0)))
               for v in product(range(-1,2),repeat=4))
print("Ternary lifts and switches checked")
print("Denominator exponents",[(p,rational_point(p)) for p in (7,11,13,17,19,23,29,31,37,41,43)])

def bezout(a,b):
    if b==0:
        return a,1,0
    g,u,v=bezout(b,a%b)
    return g,v,u-(a//b)*v

for k in range(2,129):
    def column(p):
        return p**(2*k),3**(2*k),3**(2*k-1)*p
    x,y,z=column(2)
    u,v,w=column(5)
    g,b,a=bezout(x*v-u*y,u*z-x*w)
    assert x*(v*b-a*w)-u*(y*b-a*z)==g
    assert g!=0
    while g%3==0:
        g//=3
    assert abs(g)==1
print("Two-pivot determinants checked for K = 2 through 128")

# Chart of the projective equation a_0 a_2 = a_1^2.
# Work in Z/nZ including zero divisors. A paired basis at slot zero
# fixes the images (1,0) and (0,1).
def wedge(x,y,n):
    return (x[0]*y[1]-x[1]*y[0])%n

for n in (2,3,4,5,8,9):
    def triples():
        for a,b in product(range(n),repeat=2):
            yield (1,a,b)
    survivors=[]
    for a,b in product(triples(),repeat=2):
        if any(wedge((a[i],b[i]),(a[j],b[j]),n) for i,j in combinations(range(3),2)):
            continue
        if wedge((a[0],b[1]),(a[1],b[2]),n)==0:
            survivors.append((a,b))
    target=[(t,t) for t in triples() if t[2]==t[1]**2%n]
    assert survivors==target
print("Conic charts checked over six residue rings")

# Verify the pivot and tie argument on the two single-slot inputs over F_2.
# Ordinary indices are u,i. The single form is M_iu - M_ui.
# The full matrix has size 5 with slack indices 3 and 4.
def inside(a,e):
    return (a[1][0]==a[0][1]==a[0][0] and a[2][0]==e*a[0][0]
        and not any(a[s][0] or a[0][s] for s in (3,4))
        and (a[3][3]-a[4][4]-a[2][1]+a[1][2])%2==0)
vec=list(product(range(2),repeat=5))
def valid(x,y,e):
    return inside([[u*v for v in y] for u in x],e)
for e in (0,1):
    v=(1,1,e,0,0)
    assert [(x,y) for x in vec for y in vec if x[0]==y[0]==1 and valid(x,y,e)]==[(v,v)]
    assert [x for x in vec if valid(x,v,e)]==[(0,)*5,v]
    assert [y for y in vec if valid(v,y,e)]==[(0,)*5,v]
print("Normalized and partially sliced factors checked over F_2")
~~~
