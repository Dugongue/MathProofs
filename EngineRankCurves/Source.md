# Source and checks

Use Python 3.11 or later with the standard library and the Python modules from [EngineArithmetic](../EngineArithmetic/Source.md). Keep those files together with the following modules. Save this page as Source.md in a fresh directory and run the snippet to extract the listings.

~~~python
from pathlib import Path
import re
s = Path('Source.md').read_text(encoding='utf8')
for name,code in re.findall(r'^## (\w+\.py)\n\n```python\n(.*?)^```',s,re.M|re.S):
    with open(name,'x',encoding='utf8') as f:
        f.write(code)
~~~

## rank_curve.py

```python
"""One-parameter intensity codes with a rank guarantee after complexification."""
from functools import lru_cache
from itertools import combinations,product
from math import comb,prod
from random import Random
from tomography import Model,primitive,need,engine

def mul(x,y):
    a,b = x
    c,d = y
    return (a*c-b*d,a*d+b*c)

def power(x,n):
    z = (1,0)
    for j in range(n):
        z = mul(z,x)
    return z

def complex_curve(n,k):
    p = 2*k
    u = (1,0)
    roots = []
    for j in range(1,p+1):
        u = mul(u,(3,4))
        roots.append((u[1],5**j+u[0]))
    def vector(t):
        Q = prod(a*t-b for a,b in roots)
        R = power((t,-1),p)
        return [[w*Q**j for w in power(R,n-1-j)] for j in range(n)]
    return 2*p*(n-1),vector

class Span:
    def __init__(self,h=0):
        self.h = h
        self.piv = {}

    def reduce(self,row,extra):
        x = tuple(row)+extra
        for j,y in self.piv.items():
            if x[j]:
                x = primitive([y[j]*a-x[j]*b for a,b in zip(x,y)])
        return x

    def insert(self,row):
        i = len(self.piv)
        x = self.reduce(row,tuple(int(j==i) for j in range(self.h)))
        for j in range(len(row)):
            if x[j]:
                self.piv[j] = x
                return True
        return False

    def coords(self,row):
        x = self.reduce(row,(0,)*self.h)
        need(self.h>0 and len(self.piv)==self.h and not any(x[:len(row)]))
        return primitive(x[len(row):])

def independent(rows):
    g = Span()
    return all(g.insert(r) for r in rows)

def masks(n,k):
    L = k//2
    free = L+k%2
    groups = [[(j,s-j) for j in range(n) if j<=s-j<n] for s in range(2*n-1)]
    D = sum(2*min(k,len(g))*comb(len(g),min(k,len(g))) for g in groups)
    d = prod(range(2,k+2))**2
    def candidates():
        if k==1:
            yield (1,)*n
        rng = Random(17)
        for _ in range(32):
            yield tuple(rng.randrange(1,30) for _ in range(n*free))
        yield from product(range(D+1),repeat=n*free)
    def evaluate(C,j,x,y):
        return sum(C[j][a]*x**a*y**(L-a) for a in range(L+1))
    def test(C):
        table = [[evaluate(C,j,1,y) for y in range(2,k+2)] for j in range(n)]
        for g in groups:
            rows = [[a*b for a,b in zip(table[i],table[j])] for i,j in g]
            if not all(independent(S) for S in combinations(rows,min(k,len(g)))):
                return False
        return True
    for x in candidates():
        C = [list(x[i:i+free]) for i in range(0,len(x),free)]
        if not k%2:
            for j,c in enumerate(C):
                c.insert(0,d**j*c[-1])
        if test(C):
            return C
    raise ArithmeticError("mask grid exhausted")

def real_curve(n,k):
    C = masks(n,k)
    def vector(t):
        Q = prod(y*t-1 for y in range(2,k+2))
        R = prod(t-y for y in range(2,k+2))
        return [[Q**j*R**(n-1-j)*sum(a*t**i for i,a in enumerate(C[j])),0] for j in range(n)]
    return 2*k*(n-1)+2*(k//2),vector

def full_minors(rows):
    for r in range(1,min(len(rows),len(rows[0]))+1):
        for A in combinations(rows[:-1],r-1):
            for J in combinations(range(len(rows[0])),r):
                if not independent([[row[j] for j in J] for row in A+(rows[-1],)]):
                    return False
    return True

def grid(D):
    for i in range(D+1):
        yield (-1)**i*((i+1)//2)

def normalize(z,m,h):
    def flat(a):
        return tuple(x for pair in a for x in pair)
    n = len(z[0])
    A = Span(2*n)
    for v in z:
        if A.insert(flat(v)):
            need(A.insert(flat([[-y,x] for x,y in v])))
        if len(A.piv)==2*n:
            break
    def convert(v):
        y = A.coords(flat(v))
        return [list(y[j:j+2]) for j in range(0,2*n,2)]
    basis = list(map(convert,z[1:]))
    for w in range(1,comb(len(basis),h-1)+2):
        out = [[v[0]]+[[w*x,w*y] for x,y in v[1:]] for v in basis]
        rows = list(map(m.row,out))
        if all(independent(m.fixed+S) for S in combinations(rows,h-1)):
            return out
    raise ArithmeticError("trace grid exhausted")

def design(m,faults):
    n,k = m.n,m.k
    need(2*k<=n and type(faults) is int and faults>=0)
    h = 4*k*(n-k) if m.C else k*(2*n-2*k+1)
    degree,vector = (complex_curve if m.C else real_curve)(n,k)
    A = Span(h)
    z = []
    for t in grid(degree):
        v = vector(t)
        if A.insert(m.row(v)):
            z.append(v)
        if len(z)==h:
            break
    need(len(z)==h)
    extra = []
    for i in range(faults):
        for t in grid(degree*comb(h+i,h-1)):
            v = vector(t)
            x = A.coords(m.row(v))
            if full_minors(extra+[x]):
                z.append(v)
                extra.append(x)
                break
        else:
            raise ArithmeticError("sample grid exhausted")
    return normalize(z,m,h) if m.T else z

def solve(p):
    keys = {"kind","n","rank","complex","trace","errors","erasures","budget"}
    need(type(p) is dict and set(p)==keys and p["kind"]=="rank_curve")
    need(all(type(p[k]) is int and p[k]>=0 for k in ("errors","erasures","budget")))
    m = Model(p["n"],p["rank"],p["complex"],p["trace"])
    z = design(m,2*p["errors"]+p["erasures"])
    return dict(answer=len(z)<=p["budget"],price=len(z),vectors=z)

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="complexified rank",dimension=p["n"])

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("rank_curve",mod) is mod)
    engine.MODULES["rank_curve"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_curve.py

```python
from rank_curve import *
from tomography import kernel

def tests():
    install()
    cases = [(3,1),(4,1),(5,2),(6,2),(7,3)]
    checks = 0
    for n,k in cases:
        for C in (False,True):
            for T in (False,True):
                p = dict(kind="rank_curve",n=n,rank=k,complex=C,trace=T,errors=0,
                         erasures=int(n<=5)+int(n<=3),budget=100)
                m = Model(n,k,C,T)
                z = solve(p)["vectors"]
                rows = list(map(m.row,z))
                h = (4*k*(n-k) if C else k*(2*n-2*k+1))-T
                assert len(z)==h+p["erasures"]
                for S in combinations(rows,h):
                    assert independent(m.fixed+S)
                    checks += 1
                if n==2*k+1 and n<=5:
                    assert not m.obstructs(kernel(m.fixed+tuple(rows),m.N))
                print(n,k,C,T,h)
    print("survivor spaces",checks)
    for k in range(1,7):
        masks(2*k+2,k)
    q = dict(p,n=3,rank=1,budget=8,erasures=1)
    result = engine.solve(q)
    assert result["answer"] and engine.verify(q,result)
    assert not solve(dict(q,budget=7))["answer"]
    assert not recognizes(dict(q,rank=2))

if __name__=="__main__":
    tests()
```

