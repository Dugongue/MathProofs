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

## oriented.py

```python
"""Oriented real observation pencils on four algebraic strings."""
from itertools import combinations
from math import isqrt
from functools import lru_cache
from string_ranks import Family,bounds_for,lengths,F,need,engine

def relation(V,T):
    def det(a,b,c):
        return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])
                +a[2]*(b[0]*c[1]-b[1]*c[0]))
    for J in combinations(range(len(V[0])),3):
        A = [[V[i][j] for j in J] for i in T]
        r = [(-1)**j*det(*(A[:j]+A[j+1:])) for j in range(4)]
        if any(r):
            need(all(r))
            return dict(zip(T,r))
    raise ValueError("expected a circuit of rank three")

def enclose(basis,V,h):
    if type(basis) is list:
        den = 2**h
        a = [F(isqrt(n*den*den),den) for n in basis]
        b = [t+F(1,den) for t in a]
    else:
        c = basis["coefficients"]
        l,u = F(0),F(1+sum(c))
        for _ in range(h):
            t = (l+u)/2
            if t**len(c)>sum(x*t**j for j,x in enumerate(c)):
                u = t
            else:
                l = t
        a,b = [l**j for j in range(len(c))],[u**j for j in range(len(c))]
    def val(v,x):
        return sum(t*s for t,s in zip(v,x))
    return [(val(v,a),val(v,b)) for v in V]

def design(basis,V,T,r):
    I = sorted(T,key=lambda i:r[i]<0)
    h = 1
    while True:
        E = enclose(basis,V,8*h)
        C = [sorted(r[i]*t for t in E[i]) for i in I]
        for j in range(1,2*h+1):
            for k in range(1,2*h+1):
                b = F(j,k)
                lo,hi = [a+b*d+(1+b)*c for a,d,c in zip(*C[:3])]
                if max(lo*lo,hi*hi)<4*b*C[0][0]*C[1][0]:
                    return I,b
        h *= 2

def cover(V):
    @lru_cache(None)
    def search(S):
        if not S:
            return ()
        for J in combinations(S[1:],3):
            T = (S[0],)+J
            r = relation(V,T)
            if sum(x>0 for x in r.values())==2:
                rest = search(tuple(i for i in S if i not in T))
                if rest is not None:
                    return (T,)+rest
        return None
    return search(tuple(range(len(V))))

def solve(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","target"})
    need(p["kind"]=="oriented_strings" and type(p["target"]) in (int,str))
    target = F(p["target"])
    V,degree = lengths(p)
    m = len(V)
    need(m>=4 and m%2==0)
    q = m//2
    f = Family(V)
    U = []
    circuit = f.dim(f.full)==3 and all(f.dim(sum(1<<i for i in J))==3
                                        for J in combinations(range(m),3))
    if circuit and m%4==0:
        blocks = cover(V)
        if blocks:
            for T in blocks:
                I,b = design(p["basis"],V,T,relation(V,T))
                x,y,z,w = I
                a,c = [0]*m,[0]*m
                a[x]=a[z]=a[w]=1
                c[y]=c[z]=b.numerator
                c[w]=-b.denominator
                U.extend([a,c])
            return dict(answer=target>=-F(1,2),exact=True,possible=True,
                        lower="-1/2",upper="-1/2",method="balanced",matrix=U,
                        certified_endpoint=degree==3)
        if m==4:
            return dict(answer=target>=-F(1,3),exact=True,possible=True,
                        lower="-1/3",upper="-1/3",method="unbalanced")
    z = bounds_for(f,q,False)
    return dict(z,answer=z["possible"] and F(z["upper"])<=target)

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="oriented real circuits",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("oriented_strings",mod) is mod)
    engine.MODULES["oriented_strings"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_oriented.py

```python
from oriented import *

def tests():
    install()
    p = dict(kind="oriented_strings",basis=dict(coefficients=[2,0,0],prime=2),
             lengths=[[1,j,j*j] for j in range(4)],target="-1/2")
    a = solve(p)
    assert a["answer"] and a["method"]=="balanced" and a["certified_endpoint"]
    print(a)
    w = engine.solve(p)
    assert w["answer"] and engine.verify(p,w)
    bad = [[1,0,0],[0,1,0],[0,0,1],[1,1,1]]
    z = solve(dict(p,lengths=bad))
    assert not z["answer"] and z["method"]=="unbalanced" and z["lower"]=="-1/3"
    print(z)
    for m in (6,8,12):
        z = solve(dict(p,lengths=[[1,j,j*j] for j in range(m)]))
        assert z["exact"] and z["answer"]==(m%4==0)
    assert not solve(dict(p,lengths=[bad[0]]*3+[bad[1]]))["possible"]
    assert solve(dict(p,basis=[1,2,3]))["answer"]
    assert solve(dict(p,basis=[1,2,3,5],lengths=[[int(i==j) for i in range(4)]
                                              for j in range(4)]))["exact"]
    menu = bad+[[1,1,0],[0,1,1],[1,0,1],[1,2,3],[2,1,3],[2,3,1]]
    count = 0
    for V in combinations(menu,4):
        result = solve(dict(p,lengths=list(V)))
        assert result["exact"]
        if result.get("method")=="balanced":
            a,b = result["matrix"]
            for i,j in combinations(range(4),2):
                assert a[i]*b[j]!=a[j]*b[i]
        count += 1
    print(count,"quadruples")

if __name__=="__main__":
    tests()
```

