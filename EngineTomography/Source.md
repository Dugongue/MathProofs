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

## tomography.py

```python
"""Rank constrained tomography with an exact finite menu or constructed intensity rows."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations,product
from math import gcd,lcm,comb
import engine
import real_charts as rc

def need(test):
    if not test:
        raise ValueError("bad tomography instance")

def primitive(v):
    a = lcm(*(x.denominator for x in v))
    u = [int(x*a) for x in v]
    d = gcd(*u) or 1
    return tuple(x//d for x in u)

def kernel(rows,N):
    piv = {}
    for row in rows:
        x = primitive(row)
        for j,y in piv.items():
            if x[j]:
                x = primitive([y[j]*a-x[j]*b for a,b in zip(x,y)])
        if any(x):
            piv[next(j for j,z in enumerate(x) if z)] = x
    basis = []
    for i in range(N):
        if i in piv:
            continue
        u = [F(i==j) for j in range(N)]
        for j,y in reversed(list(piv.items())):
            u[j] = -sum(a*b for a,b in zip(y,u))/y[j]
        basis.append(primitive(u))
    return tuple(basis)

def changes(v):
    w = [s for s in v if s]
    return sum(x!=y for x,y in zip(w,w[1:]))

def times(x,y):
    a,b = x
    c,d = y
    return rc.add(rc.mul(a,c),rc.scale(rc.mul(b,d),-1)),rc.add(rc.mul(a,d),rc.mul(b,c))

def sumz(x,y):
    return (rc.add(x[0],y[0]),rc.add(x[1],y[1]))

class Model:
    def __init__(self,n,k,complex_field,trace):
        need(type(n) is int and n>=2 and type(k) is int and 1<=k<=n)
        need(type(complex_field) is bool and type(trace) is bool)
        self.n,self.k,self.C,self.T = n,k,complex_field,trace
        self.N = n+(1+complex_field)*comb(n,2)
        self.fixed = ((1,)*n+(0,)*(self.N-n),) if trace else ()

    def row(self,a):
        need(type(a) is list and len(a)==self.n)
        for x in a:
            need(type(x) is list and len(x)==2 and all(type(t) in (str,int) for t in x))
        z = [tuple(map(F,x)) for x in a]
        need(self.C or all(not y for x,y in z))
        v = [x*x+y*y for x,y in z]
        for (x,y),(u,w) in combinations(z,2):
            v.append(2*(x*u+y*w))
            if self.C:
                v.append(2*(y*u-x*w))
        return primitive(v)

    def coefficients(self,basis):
        # H = basis[0] + sum variables[i] * basis[i+1].
        # Final variable is the spectral parameter of det(t I-H).
        n,d = self.n,len(basis)
        zero = (0,)*d
        one = ((zero,1),)
        units = [tuple(int(i==j) for i in range(d)) for j in range(d)]
        t = ((units[-1],1),)
        def poly(v):
            return rc.pack(zip([zero]+units[:-1],v))
        coords = iter(map(poly,zip(*basis)))
        Z = [[None]*n for _ in range(n)]
        for i in range(n):
            Z[i][i] = rc.add(t,rc.scale(next(coords),-1)),()
        for i,j in combinations(range(n),2):
            b = rc.scale(next(coords),-1)
            c = next(coords) if self.C else ()
            Z[i][j],Z[j][i] = (b,rc.scale(c,-1)),(b,c)
        @lru_cache(None)
        def det(cols):
            if not cols:
                return one,()
            i = n-len(cols)
            a = (),()
            for k,j in enumerate(cols):
                b,c = times(Z[i][j],det(cols[:k]+cols[k+1:]))
                a = sumz(a,(rc.scale(b,(-1)**k),rc.scale(c,(-1)**k)))
            return a
        x,y = det(tuple(range(n)))
        need(not y)
        return tuple(map(rc.primitive,rc.coeffs(x)))

    def obstructs(self,basis):
        n,k,d = self.n,self.k,len(basis)
        if not d:
            return False
        if n<=2*k+1 and d>=2:
            return True
        if d>n-k+(1+self.C)*comb(n-k,2):
            return True
        for j in reversed(range(d)):
            family = self.coefficients(basis[j:])
            for row in rc.tower(d-1-j,family)[-1][1]:
                if changes(row)<=k and changes([(-1)**i*s for i,s in enumerate(row)])<=k:
                    return True
        return False

    def threshold(self):
        need(self.n<=2*self.k+1)
        return self.N-self.T-(self.k<=self.n-2)

    def vector(self,v):
        n,b = self.n,1+self.C
        z = [list(v[i:i+b])+[0]*(2-b) for i in range(0,len(v),b)]
        if self.k<=n-2:
            # Reflect the all-ones real vector across the real normal v.
            a = sum(x*x for x in v)
            t = 2*sum(v[::b])
            z = [[a-t*x,-t*y] for x,y in z]+[[a,0]]
        return z

    def design(self,faults):
        need(type(faults) is int and faults>=0)
        n,h = self.n,self.threshold()
        d = (1+self.C)*(n-(self.k<=n-2))
        out,rows = [],[]
        for i in range(h+faults):
            j = min(i,h-1)
            spaces = [kernel(self.fixed+S,self.N) for S in combinations(rows,j)]
            def outside(row,B):
                return any(sum(a*b for a,b in zip(row,v)) for v in B)
            def candidates():
                for R in range(1,4*len(spaces)+1):
                    for v in product(range(R+1),repeat=d):
                        if max(v)==R:
                            z = self.vector(v)
                            row = self.row(z)
                            if all(outside(row,B) for B in spaces):
                                yield z,row
            z,row = next(candidates())
            out.append(z)
            rows.append(row)
        return out

def optimize(model,vectors,costs,faults):
    need(type(vectors) is list and type(costs) is list and len(costs)==len(vectors))
    need(all(type(c) is int and c>0 for c in costs))
    rows = list(map(model.row,vectors))
    allslots = tuple(range(len(rows)))
    @lru_cache(None)
    def fails(S):
        B = kernel(model.fixed+tuple(rows[i] for i in S),model.N)
        return model.obstructs(B)
    def bad(S):
        return any(fails(T) for T in combinations(S,max(0,len(S)-faults)))
    if bad(allslots):
        return dict(possible=False,answer=False)
    cuts = []
    for k in reversed(range(len(rows))):
        for S in combinations(allslots,k):
            if any(set(S)<=set(T) for T in cuts):
                continue
            if bad(S):
                cuts.append(S)
    g = engine.Profile.from_tests(list(map(str,allslots)),costs,["valid","cut"])
    g.worlds = g.ok["valid"] = 1
    for i,S in enumerate(cuts):
        w = 1<<(i+1)
        g.worlds |= w
        g.ok["cut"] |= w
        for j in allslots:
            if j not in S:
                g.bits[j] |= w
    price,T = g.optimize()
    need(g.check_plan(T,g.worlds)==price)
    selected = []
    while "ask" in T:
        selected.append(int(T["ask"]))
        T = T["false"]
    need(not bad(tuple(sorted(selected))))
    return dict(possible=True,price=price,selected=selected,maximal_bad=[list(S) for S in cuts])

def solve(p):
    keys = {"kind","n","rank","complex","trace","errors","erasures","budget"}
    need(type(p) is dict and set(p) in (keys,keys|{"vectors","costs"}))
    need(p["kind"]=="intensity_tomography")
    need(all(type(p[k]) is int and p[k]>=0 for k in ("errors","erasures","budget")))
    d = 2*p["errors"]+p["erasures"]
    m = Model(p["n"],p["rank"],p["complex"],p["trace"])
    if "vectors" in p:
        z = optimize(m,p["vectors"],p["costs"],d)
        if not z["possible"]:
            return z
    else:
        z = dict(possible=True,price=m.threshold()+d,vectors=m.design(d))
    return dict(z,answer=z["price"]<=p["budget"])

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="bounded inertia",dimension=p["n"])

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("intensity_tomography",mod) is mod)
    engine.MODULES["intensity_tomography"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_tomography.py

```python
from tomography import *

def check():
    install()
    m = Model(4,1,False,False)
    x = (1,1,-1,-1,0,0,0,0,0,0)
    y = (0,0,0,0,0,1,0,0,1,0)
    z = (0,0,0,0,0,0,1,-1,0,0)
    assert not m.obstructs([x,y,z])
    a = (1,2,-1,-2,0,0,0,0,0,0)
    b = (0,0,0,0,1,0,0,0,0,-1)
    assert m.obstructs([a,b])
    assert not m.obstructs([a]) and not m.obstructs([b])
    print("projective charts passed")

    for n,k in [(2,1),(3,1),(3,2),(4,2),(5,2)]:
        for C in (False,True):
            for T in (False,True):
                m = Model(n,k,C,T)
                d = int(n<=3)
                h = m.threshold()
                z = m.design(d)
                rows = list(map(m.row,z))
                assert len(z)==h+d
                for S in combinations(rows,h):
                    B = kernel(m.fixed+S,m.N)
                    assert not m.obstructs(B)
                    assert m.obstructs(kernel(m.fixed+S[:-1],m.N))
                print(n,k,C,T,h)
    p = dict(kind="intensity_tomography",n=3,rank=1,complex=False,trace=True,
             errors=1,erasures=0,budget=6)
    z = solve(p)
    assert z["answer"] and z["price"]==6
    print(z)
    y = engine.solve(p)
    assert engine.verify(p,y)
    p = dict(p,vectors=z["vectors"]+z["vectors"][:1],costs=[2]+[1]*6)
    z = solve(p)
    assert z["answer"] and z["price"]==6 and 0 not in z["selected"]
    print(z["selected"])
    assert not solve(dict(p,errors=2))["possible"]

if __name__=="__main__":
    check()
```

