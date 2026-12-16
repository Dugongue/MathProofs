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

## string_ranks.py

```python
"""Generic and topological bounds for real or complex string mixers."""
from fractions import Fraction as F
from math import comb
from generic_strings import Family,lengths,need,engine,subsets

def chi(g,q,R):
    k,u = divmod(g,q)
    return k*R+max(F(0),R+u-q)

def bounds_for(f,q,C):
    m = f.m
    if q<=0:
        return dict(possible=False,witness=list(range(m)))
    if q>=m:
        return dict(possible=True,lower="-1",upper="-1",exact=True,method="separate")
    e = 1+int(C)
    lo = hi = F(0)
    detail = {}
    if f.free:
        groups = [(g,g,(1<<(g+1))-1) for g in range(1,m)]
    else:
        tight = {}
        for S in subsets(f.full):
            g = S.bit_count()-1
            if g:
                d = f.dim(S)-1
                if g not in tight or d<tight[g][0]:
                    tight[g] = d,S
        groups = [(g,*tight[g]) for g in sorted(tight)]
    for g,d,S in groups:
        k,u = divmod(g,q)
        c = q-u
        if k and not d:
            return dict(possible=False,witness=f.indices(S))
        ordinary = F(k,d) if k else F(0)
        if ordinary>lo:
            lo = ordinary
            detail = dict(method="moments",witness=f.indices(S),vanish=k)
        if q<=g<2*q:
            v = g+1-q
            for j in range(e*(q-v)+1,min(d,e*q+1)):
                if comb(e*q,j)%2 and F(2,2*d-1)>lo:
                    lo = F(2,2*d-1)
                    detail = dict(method="bilinear",witness=f.indices(S),index=j,
                                  dimensions=[d,e*v,e*q])
        a = max(ordinary,F(k+1,d+e*c))
        if a>hi:
            hi = a
            high = f.indices(S)
    R = 1/(e*hi)
    need(lo<=hi and 0<R<=q)
    need(all(e*chi(g,q,R)<=d for g,d,S in groups))
    return dict(detail,possible=True,lower=str(lo-1),upper=str(hi-1),exact=lo==hi,
                controlling=high,exterior_order=str(R))

def solve(p):
    keys = {"kind","basis","lengths","channels","errors","erasures","target","complex"}
    need(type(p) is dict and set(p)==keys and p["kind"]=="string_ranks")
    need(type(p["complex"]) is bool and type(p["target"]) in (str,int))
    need(all(type(p[k]) is int and p[k]>=0 for k in ("channels","errors","erasures")))
    t = F(p["target"])
    V,_ = lengths(p)
    need(len(V)>0)
    q = p["channels"]-2*p["errors"]-p["erasures"]
    z = bounds_for(Family(V),q,p["complex"])
    return dict(z,answer=z["possible"] and F(z["upper"])<=t,
                excluded=not z["possible"] or F(z["lower"])>t)

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="exterior moment and bilinear obstruction",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("string_ranks",mod) is mod)
    engine.MODULES["string_ranks"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_string_ranks.py

```python
from string_ranks import *
from itertools import combinations_with_replacement,product

def sample(n,d,q,C):
    return dict(kind="string_ranks",basis=dict(coefficients=[2]+[0]*d,prime=2),
                lengths=[[j**i for i in range(d+1)] for j in range(n)],
                channels=q+3,errors=1,erasures=1,target="-3/5",complex=C)

def tests():
    install()
    # Direct comparison of cyclic and exhaustive color energies on nested intervals.
    checks = 0
    for q in (2,3):
        for n in range(2,8):
            def score(C):
                return sum((C[j]==C[i])*(1+(i//4==j//4)+(i//2==j//2))
                           for i in range(n) for j in range(i))
            assert score([i%q for i in range(n)])==min(map(score,product(range(q),repeat=n)))
            checks += 1
    print(checks,"exhaustive color comparisons")
    for q in (3,5):
        for C in (False,True):
            z = solve(sample(2*q,2+C,q,C))
            assert z["exact"] and z["method"]=="bilinear"
            assert z["lower"]==("-3/5" if C else "-1/3")
            print(q,C,z)
    p = sample(5,3,3,False)
    z = solve(p)
    assert z["exact"] and z["method"]=="bilinear" and z["lower"]=="-3/5"
    print(z)
    assert solve(dict(p,complex=True))["lower"]=="-2/3"
    y = engine.solve(p)
    assert y["answer"] and engine.verify(p,y)
    count = 0
    for m in range(2,8):
        for S in combinations_with_replacement(range(3),m):
            f = Family([[1,i] for i in S])
            for q in range(1,m):
                for C in (False,True):
                    z = bounds_for(f,q,C)
                    if max(S.count(i) for i in S)>q:
                        assert not z["possible"]
                    else:
                        assert z["exact"] and F(z["lower"])==(m-1)//q-1
                    count += 1
    print(count,"quadratic comparisons")
    for n in range(2,9):
        for d in range(1,n):
            f = Family(sample(n,d,1,False)["lengths"])
            for q in range(1,n):
                for C in (False,True):
                    z = bounds_for(f,q,C)
                    if (n-1)%q==0 or q==1 or d==n-1 or C and q==2:
                        assert z["exact"]
    p = sample(4,2,2,False)
    assert not solve(p)["exact"]
    assert solve(dict(p,complex=True))["exact"]

if __name__=="__main__":
    tests()
```

