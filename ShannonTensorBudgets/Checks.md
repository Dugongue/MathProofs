# Reproducing the finite checks

Save each block as a separate Python 3.11 script. Run with assertions enabled. By default only the standard library is needed. For the additional Universal Engine checks, put the EngineArithmetic modules on the import path together with atg.py and hidden_squares.py from *Two integrations with the Universal Engine*. Pass --engine to each script. The finite examples test details of the arguments and do not certify the general theorems.

## arith.py

[Graph arithmetic](Arith.md) and diagonal codes.

~~~python
"""Checks for the complementary 63-vertex pair and its graph polynomials."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter
import sys
use_engine="--engine" in sys.argv
if use_engine:
    import engine

V=[x for x in range(1,128) if x.bit_count()%2==0]
def B(x,y): return (x&y).bit_count()%2
assert len(V)==63
S=[127^(1<<i) for i in range(7)]
T=[x^y^z for x,y,z in product([0,3],[0,12],[0,48]) if x^y^z]
for W,bit in ((S,1),(T,0)):
    assert len(set(W))==7 and set(W)<=set(V)
    assert all(B(x,y)==bit for x in W for y in W if x!=y)
for x,y in product(V,repeat=2):
    assert sum(B(x,z)*B(z,y) for z in V)==(32 if x==y else 16)
    assert B(x^127,y^127)==1-B(x,y)
# Count all ordered separated pairs in the diagonal code in G times H.
neq0=[[i,j] for i,x in enumerate(V) for j,y in enumerate(V) if x!=y and not B(x,y)]
neq1=[[i,j] for i,x in enumerate(V) for j,y in enumerate(V) if B(x,y)]
for pairs,count in [(neq0,1890),(neq1,2016),(neq0+neq1,3906)]:
    assert len(set(map(tuple,pairs)))==count
    if not use_engine: continue
    task=dict(kind='graphs',domains=[63,63],constraints=[dict(scope=[0,1],allowed=pairs)])
    proof=engine.solve(task)
    assert engine.verify(task,proof)
    assert proof['evidence']['test']['certificate']['count']==count

P={(1,0):13,(2,0):1,(0,1):25}
tau=Q(15,2)
def value(P,x):
    return sum(c*x**i*(Q(63)/x)**j for (i,j),c in P.items())
def drift(P,x):
    return sum((i-j)*c*x**i*(Q(63)/x)**j for (i,j),c in P.items())
assert value(P,tau)==Q(1455,4) and drift(P,tau)==0
p={(0,0):1}
for n in range(1,17):
    q=Counter()
    for (a,b),c in p.items():
        for (i,j),r in P.items():
            q[a+i,b+j]+=c*r
    p=q
    size=sum(c*63**min(a,b)*7**abs(a-b) for (a,b),c in p.items())
    assert size<value(P,tau)**n
    if n<=3:print(n,size)
for d in range(2,101):
    u=7*d+1
    for k in range(1,d):
        p={(1,0):63*d*d-2*k*u,(2,0):d*k,(0,1):u*u}
        x=Q(u,d)
        assert min(p.values())>0 and 7<x<9 and drift(p,x)==0
        assert value(p,x)==126*u*d-Q(k*u*u,d)
        assert value(p,x)%1==Q(d-k,d)
print("verified through denominator 100")

from itertools import combinations
from math import comb
L=list(map(set,combinations(range(5),2)))
A=[[int(not x&y) for y in L] for x in L]
for i,j in product(range(10),repeat=2):
    assert sum(A[i])==3
    assert sum(A[i][k]*A[k][j] for k in range(10))==2*(i==j)-A[i][j]+1
assert sum(0 in x for x in L)==4
for n in range(1,61):
    upper=Q(13,2)**n
    lower=sum(comb(n,i)*10**i*4**(n-2*i) for i in range(n//2+1))
    assert lower<upper and lower*2>=upper
print("Petersen bounds verified through power 60")
~~~

## budget.py

[Explicit budgets](Budget.md) and the Petersen prefix construction.

~~~python
"""Integer budgets and a check of the prefix construction."""
from fractions import Fraction as Q
from math import isqrt, comb
from itertools import product
from collections import Counter
import sys
if "--engine" in sys.argv:
    import engine

def budgets(q,r,eps):
    assert q>=1 and r>=1 and 0<eps<=1
    L=max(1,(q-1).bit_length())
    n=1
    while n*eps**2 < (8*r*L)**2:
        n*=2
    a=(8*r*n-1).bit_length()
    t=1
    rank=Q(0)
    while t<n:
        u=min(t,1+isqrt(4*r*r*t*a-1))
        rank+=Q(min(L*t,r*t.bit_length()+L*u),t)
        t*=2
    return n,64*r*L,rank

for s in [1,10,100,1000]:
    n,B,D=budgets(20,3,Q(1,40*2**s))
    assert B==960 and D<=5*(n.bit_length()-1)
    assert Q(60,1)/isqrt(n)+Q(2,n)<=Q(1,40*2**s)
    print("precision",s,"log2 length",n.bit_length()-1,"rank budget ceiling",-(-D//1))

# Count component strings by final stack size with two different methods.
def walk(s):
    stack=[]
    pairs=singles=0
    for j,bit in enumerate(s):
        if bit:
            stack.append(j)
        elif stack:
            assert s[stack.pop()]==1
            pairs+=1
        else:
            singles+=1
    assert 2*pairs+singles+len(stack)==len(s)
    assert Q(10**pairs*4**singles)*Q(5,2)**len(stack)==Q(5,2)**sum(s)*4**s.count(0)
    return len(stack)
for n in range(1,11):
    hist=Counter()
    moment=0
    for s in product((0,1),repeat=n):
        k=walk(s)
        hist[k]+=1
        moment+=k*5**sum(s)*8**s.count(0)
    assert 3*moment<=5*13**n
    if "--engine" in sys.argv:
        dom=list(range(1,n+2))+[2]*n
        rows=[dict(scope=[i,n+1+i,i+1],allowed=[
            [k,b,k+1 if b else max(0,k-1)] for k in range(i+1) for b in (0,1)])
            for i in range(n)]
        for k in range(n+1):
            p=dict(kind="graphs",domains=dom,constraints=rows+[dict(scope=[n],allowed=[[k]])])
            proof=engine.solve(p)
            assert engine.verify(p,proof)
            assert proof["evidence"]["test"]["certificate"]["count"]==hist[k]
# Verify the stated strict bit inequality by cubing.
assert (20*Q(8,3))**3 * 16**5 < 2**39
print("prefix bounds verified through ten letters")
~~~

## comb.py

[Local resampling](Comb.md) and full-support sources.

~~~python
"""Python 3.11. Use beside the Universal Engine's engine.py and graph module."""
from itertools import product
from math import log2, gcd
import sys
use_engine="--engine" in sys.argv
if use_engine:
    import engine

# Two uses of C5. An exact full-support witness for strict improvement.
V = list(product(range(5),repeat=2))
def flagged(x):
    return x[1]==2*x[0]%5
def compatible(a,b):
    return (a-b)%5 in (0,1,4)
def K(x,y):
    return all(map(compatible,x,y))

def count(A,B):
    if not use_engine:
        return sum(K(x,y) for x in V for y in V if flagged(x)==A and flagged(y)==B)
    ok = [[i,j] for i,j in product(range(5),repeat=2) if compatible(i,j)]
    rows = [dict(scope=[0,2],allowed=ok),dict(scope=[1,3],allowed=ok)]
    for pair,label in [([0,1],A),([2,3],B)]:
        rows.append(dict(scope=pair,allowed=[list(x) for x in V if flagged(x)==label]))
    p = dict(kind="graphs",domains=[5]*4,constraints=rows)
    proof = engine.solve(p)
    assert engine.verify(p,proof)
    return proof["evidence"]["test"]["certificate"]["count"]

counts = {(a,b):count(a,b) for a,b in product([False,True],repeat=2)}
assert list(counts.values())==[140,40,40,5]
L = 256
w = {x:L if flagged(x) else 1 for x in V}
d = {x:sum(w[y] for y in V if K(x,y)) for x in V}
Z = sum(w[x]*d[x] for x in V)
assert Z==sum(z*L**(a+b) for (a,b),z in counts.items())
assert all(w[x]*d[x]>0 for x in V)
# Marginal P(x) = w(x)d(x)/Z, coupling information J = log Z - 2 E log d.
# Compare J against two exactly by clearing a common divisor in the exponents.
g = gcd(*(w[x]*d[x] for x in V))
rhs = 4**(Z//g)
for x in V:
    rhs *= d[x]**(2*w[x]*d[x]//g)
assert Z**(Z//g) > rhs
J = log2(Z)-2*sum(w[x]*d[x]*log2(d[x]) for x in V)/Z
print("full-support square of C5",Z,J,"bits per pair")

# Opposite flags in the complete bipartite graph. There is just one
# separating coordinate across each cross pair.
for m in range(1,6):
    C=[(j,)+t for j in range(2) for t in product(range(2*j,2*j+2),repeat=m)]
    def defects(x,y):
        return sum(a!=b and a//2==b//2 for a,b in zip(x,y))
    assert all(defects(x,y)>0 for x in C for y in C if x!=y)
    assert all(defects(x,y)==1 for x in C for y in C if x[0]!=y[0])
print("five flag codes checked")
~~~

## tensor.py

[Short-power obstruction](Tensor.md) and the rank count.

~~~python
"""Python 3.11+. Optional Engine check via the arithmetic tensor module."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import comb

import sys
use_engine="--engine" in sys.argv
if use_engine:
    import atg

# Exhaust all partial assignments of groups of size at most k with 0/1 quotients.
# For k=2 a 2-row matrix has rank two iff one two-column minor is nonzero.
k,m,d=2,5,2
D=m-k
H=[[(-1)**(D-j+i)*comb(D,j-i) if i<=j<=i+D else 0
    for j in range(m)] for i in range(k)]
group=list(combinations(range(m),k))

@lru_cache(None)
def independent(x,y):
    a,b=x
    c,d=y
    if not use_engine: return a*d!=b*c
    result=atg.linear([([F(a),F(c)],F(1)),([F(b),F(d)],F(0))])
    assert (result is not None)==(a*d!=b*c)
    return result is not None

for i,j in combinations(range(m),2):
    assert independent(tuple(row[i] for row in H),tuple(row[j] for row in H))

def verify_rank(choice):
    cols=[tuple(sum(row[i] for i in S if choice[i]==S) for row in H)
          for S in set(choice) if S is not None]
    assert all(x!=(0,0) for x in cols)
    rank=1+int(any(independent(x,y) for x,y in combinations(cols,2)))
    assert len(cols)*k<=2*m*rank
    return rank

opts=[[None]+[S for S in group if i in S] for i in range(m)]
hist=[0,0,0]
for choice in product(*opts):
    if any(choice):
        hist[verify_rank(choice)]+=1
print("nonempty binary quotient patterns by rank",hist[1:])

# A small instance. The exact symbol bound is 6 since a+bi <=5.
Q,L,b=2,2,6
primes=[41,43,47,17,71,61,73,59,79,67]
P=dict(zip(group,primes))
assert all(all(p%i for i in range(2,p)) for p in primes)
if use_engine: assert all(atg.prime(p) for p in primes)
options=[{x for x in range(L*b*b+1) if any(x%P[S]==0 for S in group if i in S)}
         for i in range(m)]
# Exhaust the quotient event by the D initial values of f.
for prefix in product(*options[:D]):
    f=list(prefix)
    for row in H:
        f.append(-sum(a*x for a,x in zip(row,f)))
    if all(f[i] in options[i] for i in range(D,m)):
        assert f==[0]*m, f

code=[]
for a,b0,c,d0 in product(range(Q),repeat=4):
    code.append([(a+b0*i,c+d0*i) for i in range(m)])
covered=0
for x,y in combinations(code,2):
    ds=[sum((u-v)**2 for u,v in zip(a,b)) for a,b in zip(x,y)]
    assert all(sum(c*z for c,z in zip(row,ds))==0 for row in H)
    assert any(z not in options[i] for i,z in enumerate(ds))
    covered+=sum(z!=0 and z in options[i] for i,z in enumerate(ds))
assert covered>0
print("codewords",len(code),"pairs",comb(len(code),2),"nonzero covered distances",covered)
~~~
