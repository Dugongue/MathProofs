"""Run with Python 3.10 or later, assertions enabled."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import prod

if not __debug__:
    raise RuntimeError("Enable assertions")

values = {Q(i,j) for i,j in product(range(1,10), repeat=2)}
for x,y in product(values, repeat=2):
    a = min(Q(1), y/x)/2
    b, c = 1-a, 1-a*a
    u = b/c
    s, r = 1-u, (1-u)/a
    w = y/s
    d = w*r
    B = 1-x/d
    E = u*B
    assert min(a,b,c,u,s,r,w,d,B,E) > 0
    for X,Y,Z in [(a,a,a*a), (c,u,b), (a,r,s), (s,w,y), (w,r,d), (u,B,E)]:
        H = X + 1
        D = Y*H
        assert 0 < X/H == Z/D < 1 and 0 < 1/H == Y/D < 1
    assert a+b == a*a+c == s+u == x/d+B == (x+y)/w+E == 1
print(len(values)**2, "positive rational addition lifts checked.")

count = 0
for p in [2,3,5,7]:
    for s,t,A,B,ua,vb,ue in product(range(1,p), repeat=7):
        uh, vh = -s*ua % p, -t*vb % p
        ve = -uh*vh*pow(ue,-1,p) % p
        re, ce = -A*ua*pow(ue,-1,p) % p, -B*vb*pow(ve,-1,p) % p
        assert (uh+ua*s) % p == (vh+vb*t) % p == (ue*ve+uh*vh) % p == 0
        assert (A*ua+re*ue) % p == (B*vb+ce*ve) % p == 0
        assert (re*ce*s*t+A*B) % p == 0
        count += 1
print(count, "calibration choices checked across four characteristics.")

def masks(n):
    pairs = list(product(range(n),repeat=2))
    for i in range(1 << (n*n)):
        yield {e for j,e in enumerate(pairs) if i >> j & 1}

def staircase(n,P,R):
    offsets = [[0]*n+[1]*n, [1]*n+[0]*n]
    for items, rev in [(P,False),(R,True)]:
        for i,j in items:
            a,b = [2]*n,[1]*n
            a[i],b[j] = 0,3
            offsets.append(b+a if rev else a+b)
    points = [[(10*k+v,-10*k+v) for k,v in enumerate(o)] for o in zip(*offsets)]
    def delta(i,j):
        return max(min(max(a-x,b-y) for a,b in points[j]) for x,y in points[i])
    for i,j in product(range(n),repeat=2):
        assert delta(i,n+j) == (3 if (i,j) in P else 1)
        assert delta(n+i,j) == (3 if (i,j) in R else 1)

for P,R in product(masks(2), repeat=2):
    staircase(2,P,R)
print("All 256 pairs of two-by-two patterns passed the staircase test.")

def det(a):
    x,y,z = a
    return sum(x[i]*(y[(i+1)%3]*z[(i+2)%3]-z[(i+1)%3]*y[(i+2)%3]) for i in range(3))

triples = list(combinations(range(1,9),3))
for I,J in product(triples,repeat=2):
    M = [[1+i*j+(i*j)**2 for j in J] for i in I]
    assert det(M) == prod(j-i for K in [I,J] for i,j in combinations(K,2)) > 0
print(len(triples)**2, "Vandermonde filler minors checked.")

def chart_cross(u):
    y = 1/u
    z = 1+y
    assert z-1 == y
    return 1/z

def reciprocal(u):
    v = 1/u
    assert chart_cross(v) + chart_cross(u) == 1
    return v

def squared(u):
    return reciprocal(reciprocal(u)-reciprocal(u+1))-u

for x,y in product(values, repeat=2):
    z = x+y
    middle = y/2
    for a,b,c in [(x,Q(0),-x),(z,middle,-x),(y,middle,Q(0))]:
        v = b-a
        assert v and [a+k*v for k in range(3)] == [a,b,c]
    assert squared(z)-squared(x)-squared(y) == 2*x*y
for n in range(1,25):
    for a in range(n+1):
        for b in range(1,25):
            assert 3*a != (3*n+1)*b
print(len(values)**2, "two-chart arithmetic cases passed, including all midpoint slopes.")
