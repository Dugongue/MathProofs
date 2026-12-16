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

## string_pencil.py

```python
"""Integer complex mixing for two missing derivative channels."""
from math import isqrt
from fractions import Fraction as F
from string_ports import rank,Strings,need
import engine

def plus(x,y):
    return (x[0]+y[0],x[1]+y[1])

def scaled(x,s):
    return (x[0]*s,x[1]*s)

def diff(x,y):
    return plus(x,scaled(y,-1))

def mult(x,y):
    a,b = x
    c,d = y
    return (a*c-b*d,a*d+b*c)

def mixing(m):
    z = [(i,i*i) for i in range(1,m+1)]
    rows = []
    for j in range(2,m):
        a = [(0,0)]*m
        a[0],a[1],a[j] = diff(z[j],z[1]),diff(z[0],z[j]),diff(z[1],z[0])
        rows.append(a)
    return rows

def lengths(p):
    if type(p["basis"]) is list:
        return Strings(p["basis"],p["lengths"]).V,None
    h = p["basis"]
    need(type(h) is dict and set(h)=={"coefficients","prime"})
    c,q = h["coefficients"],h["prime"]
    need(type(q) is int and q>1 and all(q%k for k in range(2,isqrt(q)+1)))
    need(type(c) is list and len(c)>=2 and all(type(k) is int and k>=0 and k%q==0 for k in c))
    need(c[0]>0 and c[0]%(q*q))
    V = []
    need(type(p["lengths"]) is list)
    for row in p["lengths"]:
        need(type(row) is list and len(row)==len(c) and all(type(x) in (int,str) for x in row))
        v = list(map(F,row))
        need(min(v)>=0 and any(v))
        V.append(v)
    return V,len(c)

def solve(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","errors","erasures","fees","budget"})
    need(p["kind"]=="two_relations")
    V,degree = lengths(p)
    m = len(V)
    need(m>=4)
    need(all(type(p[k]) is int and p[k]>=0 for k in ("errors","erasures","budget")))
    need(type(p["fees"]) is list and all(type(c) is int and c>=0 for c in p["fees"]))
    r = min(rank(V[:i]+V[i+1:]) for i in range(m))
    if r==1:
        return dict(answer=False,possible=False)
    n = m-2+2*p["errors"]+p["erasures"]
    rows = mixing(m)
    H = []
    for a in range(n):
        row = [(0,0)]*m
        for i,v in enumerate(rows):
            row = [plus(b,scaled(x,a**i)) for b,x in zip(row,v)]
        H.append([list(x) for x in row])
    info = dict(possible=True,channels=n,matrix=H,infimum=str(F(1,r-1)-1),
                certified_endpoint=(r==degree))
    if len(p["fees"])<n:
        return dict(info,answer=False)
    slots = sorted(range(len(p["fees"])),key=lambda i:(p["fees"][i],i))[:n]
    price = sum(p["fees"][i] for i in slots)
    return dict(info,answer=price<=p["budget"],slots=slots,price=price)

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="two missing complex channels",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("two_relations",mod) is mod)
    engine.MODULES["two_relations"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_pencil.py

```python
from string_pencil import *
from itertools import combinations,product

def complexrank(Z):
    R = [[x for x,y in row]+[-y for x,y in row] for row in Z]
    R += [[y for x,y in row]+[x for x,y in row] for row in Z]
    return rank(R)//2

def tests():
    p = dict(kind="two_relations",basis=dict(coefficients=[2,0,0],prime=2),
             lengths=[[1,0,0],[0,1,0],[0,0,1],[1,1,1]],errors=1,erasures=0,
             fees=[2,1,2,3,7],budget=8)
    r = solve(p)
    assert r["answer"] and r["certified_endpoint"] and r["infimum"]=="-1/2"
    print(r)
    for rows in combinations(r["matrix"],2):
        assert complexrank(rows)==2
    install()
    y = engine.solve(p)
    assert y["answer"] and engine.verify(p,y)
    assert not recognizes(dict(p,basis={"coefficients":[4,0,0],"prime":2}))
    assert not solve(dict(p,lengths=[[1,0,0]]*3+[[0,1,0]]))["possible"]
    q = dict(p,lengths=[[int(i==j) for j in range(4)] for i in range(4)]+[[1]*4],
             basis=dict(coefficients=[2,0,0,0],prime=2))
    assert solve(q)["infimum"]=="-2/3" and solve(q)["certified_endpoint"]
    count = 0
    for m in range(4,7):
        U = mixing(m)
        z = [(i,i*i) for i in range(1,m+1)]
        for row in U:
            a,b = (0,0),(0,0)
            for x,y in zip(row,z):
                a,b = plus(a,x),plus(b,mult(x,y))
            assert a==b==(0,0)
        for v in product(range(3),repeat=m):
            V = U+[[scaled(t,k) for t,k in zip(row,v)] for row in U]
            assert (complexrank(V)==m)==(max(v.count(j) for j in range(3))<=m-2)
            count += 1
    print("pencils",count)

if __name__=="__main__":
    tests()
```

