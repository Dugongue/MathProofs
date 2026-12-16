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

## transition.py

```python
"""Exact infimum for a prescribed rational mixer on a four-string circuit."""
from oriented import relation,lengths,Family,F,engine,need
from itertools import combinations

def solve(p):
    need(type(p) is dict and set(p)=={"kind","basis","lengths","b","target"})
    need(p["kind"]=="pencil_transition" and type(p["basis"]) is dict)
    need(all(type(p[k]) in (str,int) for k in ("b","target")))
    b,t = F(p["b"]),F(p["target"])
    V,d = lengths(p)
    need(b>0 and len(V)==4)
    f = Family(V)
    need(f.dim(15)==3 and all(f.dim(15^(1<<i))==3 for i in range(4)))
    r = relation(V,list(range(4)))
    c = [[r[i]*x for x in row] for i,row in enumerate(V)]
    v = [x+b*y+(1+b)*z for x,y,z in zip(*c[:3])]
    coeff = p["basis"]["coefficients"]
    P = [F(0)]*(2*d-1)
    for i in range(d):
        for j in range(d):
            P[i+j] += v[i]*v[j]-4*b*c[0][i]*c[1][j]
    for i in reversed(range(d,len(P))):
        for j,a in enumerate(coeff):
            P[i-d+j] += P[i]*a
    P = P[:d]
    sign = 0
    if any(P):
        l,u = F(0),F(1+sum(coeff))
        while True:
            lo = sum(a*(l if a>0 else u)**j for j,a in enumerate(P))
            hi = sum(a*(u if a>0 else l)**j for j,a in enumerate(P))
            if lo>0 or hi<0:
                sign = 1 if lo>0 else -1
                break
            h = (l+u)/2
            if h**d>sum(a*h**j for j,a in enumerate(coeff)):
                u = h
            else:
                l = h
    s = {-1:-F(1,2),1:-F(1,3),0:-F(1,5)}[sign]
    return dict(answer=s<=t,infimum=str(s),sign=sign,remainder=list(map(str,P)))

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="prescribed real mixer",strings=len(p["lengths"]))

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("pencil_transition",mod) is mod)
    engine.MODULES["pencil_transition"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_transition.py

```python
from transition import *

def tests():
    install()
    p = dict(kind="pencil_transition",basis=dict(coefficients=[2,0,0],prime=2),
             lengths=[[1,0,0],[1,2,1],[0,0,"1/2"],[2,2,"1/2"]],b=1,target="-1/5")
    for d in (3,4,5):
        h = dict(p,basis=dict(coefficients=[2]+[0]*(d-1),prime=2),
                 lengths=[v+[0]*(d-3) for v in p["lengths"]])
        for b in ("1/2",1,2):
            z = solve(dict(h,b=b))
            assert z['sign']=={'1/2':-1,1:0,2:1}[b]
            print(d,b,z)
    assert solve(p)["sign"]==0
    w = engine.solve(p)
    assert w["answer"] and engine.verify(p,w)
    assert not recognizes(dict(p,b=0))

if __name__=="__main__":
    tests()
```

