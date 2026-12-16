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

## generic_strings.py

```python
"""Certified real string observation via generic blocks and exact rank obstructions."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from string_pencil import lengths,rank,need,engine

def subsets(S):
    t = S
    while t:
        yield t
        t = (t-1)&S

class Family:
    def __init__(self,V):
        self.V = V
        self.m = len(V)
        self.full = (1<<self.m)-1
        self.free = rank(V)==self.m
        self.dim = lru_cache(None)(self.dim)
        self.density = lru_cache(None)(self.density)

    def indices(self,S):
        return [i for i in range(self.m) if S>>i&1]

    def dim(self,S):
        if self.free:
            return S.bit_count()
        return rank([self.V[i] for i in self.indices(S)])

    def density(self,S):
        if S.bit_count()==1:
            return F(0)
        r = self.dim(S)
        if r==1:
            return None
        if r==S.bit_count():
            return F(1)
        best = F(S.bit_count()-1,r-1)
        for i in self.indices(S):
            d = self.density(S^(1<<i))
            if d is None:
                return None
            best = max(best,d)
        return best

    def obstruction(self,q):
        if q>=self.m:
            return F(0),self.full
        if self.free:
            return F(1,q),(1<<(q+1))-1
        best,witness = F(0),self.full
        for T in subsets(self.full):
            j = (T.bit_count()-1)//q
            if j:
                r = self.dim(T)
                if r==1:
                    return None,T
                if F(j,r-1)>best:
                    best,witness = F(j,r-1),T
        return best,witness

    def direct(self,S,q):
        m,r = S.bit_count(),self.dim(S)
        if q==m:
            return F(0),"separate"
        if q==m-1:
            return None if r==1 else (F(1,r-1),"differences")
        d = self.density(S)
        if d is None:
            return None
        return d/q,("sum" if q==1 else "generic")

    def optimize(self,q,lower):
        @lru_cache(None)
        def visit(S,b):
            z = self.direct(S,b)
            best = None if z is None else (z[0],[(S,b,z[1])])
            if b==1 or b==S.bit_count() or (z is not None and z[0]==F(1,b)):
                return best
            if S==self.full and best is not None and best[0]==lower:
                return best
            first = S&-S
            for T in subsets(S):
                if not T&first or T==S:
                    continue
                U = S^T
                for a in range(max(1,b-U.bit_count()),min(b-1,T.bit_count())+1):
                    x = self.direct(T,a)
                    if x is None or best and x[0]>=best[0]:
                        continue
                    y = visit(U,b-a)
                    if y is None:
                        continue
                    val = max(x[0],y[0])
                    if best is None or best[0]>val:
                        best = val,[(T,a,x[1])]+y[1]
            return best
        z = visit(self.full,q)
        need(z is not None)
        return z[0],[dict(strings=self.indices(S),channels=b,method=t) for S,b,t in z[1]]

def solve(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","channels","errors","erasures","target"})
    need(p["kind"]=="generic_strings")
    need(all(type(p[k]) is int and p[k]>=0 for k in ("channels","errors","erasures")))
    need(type(p["target"]) in (int,str))
    t = F(p["target"])
    V,_ = lengths(p)
    need(len(V)>0)
    f = Family(V)
    q = min(f.m,p["channels"]-2*p["errors"]-p["erasures"])
    L,W = f.obstruction(q) if q>0 else (None,f.full)
    if L is None:
        return dict(answer=False,possible=False,witness=f.indices(W))
    U,blocks = f.optimize(q,L)
    need(L<=U)
    return dict(answer=U-1<=t,possible=True,lower=str(L-1),upper=str(U-1),
                exact=L==U,excluded=t<L-1,blocks=blocks,witness=f.indices(W))

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="generic real string channels",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("generic_strings",mod) is mod)
    engine.MODULES["generic_strings"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## offset_guard.py

```python
"""Rational finite-offset realization for generic real string mixing."""
from generic_strings import F,need,engine
from itertools import product
from math import prod
from random import Random

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def check(U,case):
    i,x,t = case
    m,q = len(x),len(U)
    columns = [[U[l][j]*x[j]**k for k in range(m) for l in range(q)] for j in range(m)]
    orth = []
    for j in [h for h in range(m) if h!=i]+[i]:
        z = columns[j]
        for u in orth:
            c = dot(z,u)/dot(u,u)
            z = [a-c*b for a,b in zip(z,u)]
        if not any(z):
            return None
        orth.append(z)
    norm = dot(z,z)
    if norm<=t*t:
        return None
    return [[str(y/norm) for y in z[k:k+q]] for k in range(0,len(z),q)]

def guard(q,cases):
    need(type(q) is int and q>0 and type(cases) is list and cases)
    data = []
    total = F(0)
    m = len(cases[0][1])
    for i,x,t in cases:
        need(type(i) is int and 0<=i<m and type(x) is list and len(x)==m)
        need(all(type(v) in (int,str) for v in x+[t]))
        x,t = list(map(F,x)),F(t)
        need(x[i]==0 and len(set(x))==m and t>0)
        data.append((i,x,t))
        L = 1+prod(1+abs(v) for v in x)
        total += L**(m-1)*t**q/prod(abs(v) for v in x if v)
    need(total<1)
    def grid():
        rng = Random(81)
        for _ in range(128):
            yield [F(rng.randint(-32,32),32) for i in range(q*m)]
        d = 1
        while True:
            for v in product(range(-d,d+1),repeat=q*m):
                yield [F(a,d) for a in v]
            d += 1
    for v in grid():
        U = [v[j:j+m] for j in range(0,len(v),m)]
        polys = [check(U,c) for c in data]
        if all(polys):
            return dict(mixer=[list(map(str,row)) for row in U],tests=polys,bound=str(total))

if __name__=="__main__":
    import json,sys
    p = json.load(sys.stdin)
    print(engine.canonical(guard(p["channels"],p["cases"])))
```

## test_generic.py

```python
from generic_strings import *
from itertools import combinations_with_replacement
from math import ceil

def power(d):
    return dict(coefficients=[2]+[0]*(d-1),prime=2)

def tests():
    install()
    from offset_guard import guard
    cases = [[i,[str(F(j-i,7)) for j in range(5)],"1/100000"] for i in range(5)]
    z = guard(2,cases)
    assert F(z["bound"])<1
    for (i,x,t),P in zip(cases,z["tests"]):
        assert sum(F(a)**2 for w in P for a in w)<1/F(t)**2
        for j,v in enumerate(x):
            assert sum(F(a)*F(z["mixer"][l][j])*F(v)**k for k,w in enumerate(P)
                       for l,a in enumerate(w))==int(i==j)
    p = dict(kind="generic_strings",basis=power(12),lengths=[[int(i==j) for j in range(12)]
             for i in range(12)],channels=6,errors=1,erasures=1,target="-2/3")
    z = solve(p)
    assert z["exact"] and z["answer"] and z["lower"]=="-2/3"
    print(z)
    w = engine.solve(p)
    assert w["answer"] and engine.verify(p,w)
    for q in range(1,12):
        y = solve(dict(p,channels=q+3))
        assert y["exact"] and y["lower"]==str(F(1,q)-1)
    # Mixed rank examples, proportional lengths and exact full coverage.
    count = 0
    for m in range(2,7):
        for I in combinations_with_replacement(range(3),m):
            for q in range(1,m+1):
                y = solve(dict(p,basis=power(2),lengths=[[1,i] for i in I],channels=q+3))
                if max(I.count(i) for i in I)>q:
                    assert not y["possible"]
                else:
                    assert y["exact"] and y["lower"]==str(ceil(m/q)-2)
                count += 1
    print(count,"quadratic comparisons")
    y = solve(dict(p,basis=power(3),lengths=[[1,j,j*j] for j in range(7)],channels=6))
    assert y["exact"] and y["lower"]=="0"
    z = solve(dict(p,basis=power(4),lengths=[[1,j,j*j,j**3] for j in range(6)],channels=5))
    print(z)
    assert not z["exact"] and z["lower"]=="-1/3" and z["upper"]=="-1/6"
    assert not recognizes(dict(p,channels=1.5))

if __name__=="__main__":
    tests()
```

