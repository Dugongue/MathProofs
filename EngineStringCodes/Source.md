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

## string_codes.py

```python
"""Sharp fixed-channel counts for algebraic strings, with changing faults."""
from fractions import Fraction as F
import engine
from string_ports import Strings,need,rank

def design(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","K","errors",
                                      "erasures","fees","budget"})
    need(p["kind"]=="string_code")
    for k in ("budget","errors","erasures"):
        need(type(p[k]) is int and p[k]>=0)
    need(type(p["fees"]) is list and all(type(c) is int and c>=0 for c in p["fees"]))
    G = Strings(p["basis"],p["lengths"])
    m = len(G.ids)
    K = p["K"]
    if K=="one_relation":
        need(m>=2)
        d = rank(G.V)-1
        if not d:
            return None,None
        U = [[int(j==i)-int(j==0) for j in G.ids] for i in range(1,m)]
        return U,str(F(1,d)-1)
    need(type(K) is int and K>=1)
    q = G.minimum(K)
    C,_ = G.route(K,[set(range(q))]*m,range(q))
    need(C is not None)
    U = [[int(j in C[i]) for j in G.ids] for i in range(q)]
    return U,None

def solve(p):
    U,exponent = design(p)
    if U is None:
        return dict(answer=False,possible=False)
    q = len(U)
    n = q+2*p["errors"]+p["erasures"]
    H = [[sum(a**i*x for i,x in enumerate(col)) for col in zip(*U)] for a in range(n)]
    info = dict(possible=True,channels=n,base=U,matrix=H)
    if exponent is not None:
        info["optimal_infimum"] = exponent
    if len(p["fees"])<n:
        return dict(info,answer=False)
    slots = sorted(range(len(p["fees"])),key=lambda i:(p["fees"][i],i))[:n]
    price = sum(p["fees"][i] for i in slots)
    return dict(info,answer=price<=p["budget"],slots=slots,price=price)

def recognizes(p):
    try:
        design(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="algebraic derivative measurements",strings=len(p["lengths"]),
                errors=p["errors"],erasures=p["erasures"])

def verify(p,z):
    try:
        return engine.canonical(z)==engine.canonical(solve(p))
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("string_code",mod) is mod)
    engine.MODULES["string_code"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_string_codes.py

```python
from string_codes import *
from itertools import combinations
from random import Random
from math import ceil

def tests():
    p = dict(kind="string_code",basis=[1,2,3],lengths=[[1,0,0],[0,1,0],[0,0,1]],
             K="one_relation",errors=1,erasures=1,fees=[4,1,2,3,1,1],budget=8)
    r = solve(p)
    assert r["optimal_infimum"]=="-1/2" and r["price"]==8 and r["answer"]
    assert r["channels"]==5
    print(r)
    install()
    z = engine.solve(p)
    assert z["answer"] and engine.verify(p,z)
    assert not verify(p,dict(r,price=9))
    assert not solve(dict(p,lengths=[[1,0,0],[2,0,0]]))["possible"]
    assert solve(dict(p,lengths=[[1,0,0],[2,0,0],[0,1,0]]))["optimal_infimum"]=="0"
    rng = Random(360)
    for _ in range(35):
        m = rng.randrange(2,7)
        V = [[1,rng.randrange(3),rng.randrange(3)] for _ in range(m)]
        K = rng.randrange(1,4)
        data = dict(p,lengths=V,K=K)
        U = solve(data)
        q = max(ceil(F(k,1+K*(rank([V[i] for i in S])-1)))
                for k in range(1,m+1) for S in combinations(range(m),k))
        assert U["channels"]==q+3
        for rows in combinations(U["matrix"],q):
            assert rank(rows)==q
        G = Strings(data["basis"],V)
        for row in U["base"]:
            assert G.exponent([i for i,a in enumerate(row) if a])<=K-1
    print("ok")

if __name__=="__main__":
    tests()
```

