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

## phase_frame.py

```python
"""String derivative channels from phase retrieval by evaluation frames."""
from itertools import combinations
from string_pencil import plus,mult,scaled,diff,lengths,rank,need,engine,F

def nodes(m,r):
    need(r>=2 and m>=4*r-4)
    return [(k,0) for k in range(2*r-1)]+[(k,1) for k in range(m-2*r+1)]

def vand(z):
    v = (1,0)
    for a,b in combinations(z,2):
        v = mult(v,diff(b,a))
    return v

def mixer(m,r):
    z = nodes(m,r)
    U = []
    for j in range(r,m):
        row = [(0,0)]*m
        I = list(range(r))+[j]
        for k,i in enumerate(I):
            row[i] = scaled(vand([z[l] for l in I if l!=i]),(-1)**k)
        U.append(row)
    return U

def solve(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","missing","errors","erasures","fees","budget"})
    need(p["kind"]=="phase_frame")
    V,degree = lengths(p)
    m,r = len(V),p["missing"]
    need(type(r) is int and r>=2 and m>=4*r-4)
    q = m-r
    need(all(type(p[k]) is int and p[k]>=0 for k in ("errors","erasures","budget")))
    need(type(p["fees"]) is list and all(type(c) is int and c>=0 for c in p["fees"]))
    rho = min(rank(S) for S in combinations(V,q+1))
    if rho==1:
        return dict(answer=False,possible=False)
    n = q+2*p["errors"]+p["erasures"]
    U = mixer(m,r)
    H = []
    for a in range(n):
        row = [(0,0)]*m
        for i,v in enumerate(U):
            row = [plus(b,scaled(x,a**i)) for b,x in zip(row,v)]
        H.append([list(x) for x in row])
    info = dict(possible=True,channels=n,matrix=H,infimum=str(F(1,rho-1)-1),
                certified_endpoint=(rho==degree))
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
    return dict(law="phase retrieval string mixer",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("phase_frame",mod) is mod)
    engine.MODULES["phase_frame"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_frame.py

```python
from phase_frame import *
from itertools import product
def complexrank(Z):
    R = [[x for x,y in row]+[-y for x,y in row] for row in Z]
    R += [[y for x,y in row]+[x for x,y in row] for row in Z]
    return rank(R)//2


def example(m,r):
    d = m-r+1
    return dict(kind="phase_frame",basis=dict(coefficients=[2]+[0]*(d-1),prime=2),
                lengths=[[a**k for k in range(d)] for a in range(m)],
                errors=1,erasures=1,fees=list(range(m+3)),budget=1000,missing=r)

def tests():
    install()
    count = 0
    for r,m in [(2,4),(3,8),(3,9),(4,12)]:
        p = example(m,r)
        if m<=8:
            y = engine.solve(p)
            assert y["answer"] and engine.verify(p,y)
        z = solve(p)
        q = m-r
        assert z["infimum"]==str(F(1,q)-1) and z["certified_endpoint"]
        print(m,q,z["channels"],z["infimum"])
        U = mixer(m,r)
        powers = [(1,0)]*m
        for _ in range(r):
            for row in U:
                s = (0,0)
                for a,b in zip(row,powers):
                    s = plus(s,mult(a,b))
                assert s==(0,0)
            powers = [mult(a,b) for a,b in zip(powers,nodes(m,r))]
        if m<=8:
            for rows in combinations(z["matrix"],q):
                assert complexrank(rows)==q
        values = list(product(range(2),repeat=m)) if m<=8 else []
        values += [list(range(m)),[0]*q+list(range(1,r+1)),[0]*(q+1)+list(range(1,r))]
        for x in values:
            B = U+[[scaled(a,t) for a,t in zip(row,x)] for row in U]
            assert (complexrank(B)==m)==(max(x.count(j) for j in set(x))<=q)
            count += 1
    print("pencils",count)
    p = example(8,3)
    assert not recognizes(dict(p,missing=4))
    assert not solve(dict(p,lengths=[p["lengths"][0]]*6+p["lengths"][6:]))["possible"]
    assert not solve(dict(p,budget=0))["answer"]

if __name__=="__main__":
    tests()
```

