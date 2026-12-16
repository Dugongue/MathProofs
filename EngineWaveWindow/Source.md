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

## wave_window.py

```python
"""Observation thresholds for positive-mode wave packets."""
from fractions import Fraction as F
from metric_sensors import Analyzer,rat,need,engine,sp

def inertia(A):
    pos,neg = 0,0
    n = len(A)
    while A:
        i = next((i for i,r in enumerate(A) if r[i]),None)
        if i is not None:
            a = A[i][i]
            pos += int(a>0)
            neg += int(a<0)
            R = [j for j in range(len(A)) if j!=i]
            A = [[A[u][v]-A[u][i]*A[i][v]/a for v in R] for u in R]
        else:
            edge = next(((i,j) for i,r in enumerate(A) for j,a in enumerate(r) if a),None)
            if edge is None:
                break
            i,j = edge
            pos,neg = pos+1,neg+1
            R = [u for u in range(len(A)) if u not in (i,j)]
            A = [[A[u][v]-(A[u][i]*A[j][v]+A[u][j]*A[i][v])/A[i][j]
                  for v in R] for u in R]
    return pos,neg,n-pos-neg

def boundary_index(graph):
    L,R = sp.parse(graph)
    U,V = [],[]
    for r in R:
        u,v = r[1::2],[-x for x in r[0::2]]
        if sp.rank(U+[u])>len(U):
            U.append(u)
            V.append(v)
    n = len(L)
    H = [[sum((u[2*i]-u[2*i+1])*(z[2*i]-z[2*i+1])/L[i] for i in range(n))
          -sum(a*b for a,b in zip(u,v)) for z,v in zip(U,V)] for u in U]
    need(all(H[i][j]==H[j][i] for i in range(len(U)) for j in range(i)))
    _,neg,zero = inertia(H)
    need(zero==sp.zero((L,R)))
    return dict(length=str(sum(L)),derivative_rank=len(U),negative=neg,zero=zero,
                index=len(U)-n-2*(neg+zero))

def solve(p):
    need(type(p) is dict and set(p)=={"kind","graph","probe","time","fees","budget"})
    need(p["kind"]=="wave_window")
    T = rat(p["time"])
    need(T>0 and type(p["budget"]) is int and p["budget"]>=0)
    fees = p["fees"]
    need(type(fees) is list and all(type(c) is int and c>=0 for c in fees))
    info = boundary_index(p["graph"])
    z = Analyzer(p["graph"],[p["probe"]])
    blind = z.defects((0,),0)
    critical = 2*F(info["length"])
    result = dict(info,critical=str(critical),blind_density=str(blind),
                  maximum_multiplicity=z.mu)
    if blind or T<critical:
        return dict(result,answer=False,minimum_slots=None)
    q = max(0,info["index"]) if T==critical else 0
    if q>len(fees):
        return dict(result,answer=False,minimum_slots=q)
    slots = sorted(range(len(fees)),key=lambda j:(fees[j],j))[:q]
    price = sum(fees[j] for j in slots)
    return dict(result,answer=price<=p["budget"],minimum_slots=q,slots=slots,price=price)

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="critical wave interval",**boundary_index(p["graph"]))

def verify(p,r):
    try:
        return engine.canonical(solve(p))==engine.canonical(r)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    module = sys.modules[__name__]
    need(engine.MODULES.get("wave_window",module) is module)
    engine.MODULES["wave_window"] = module

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_wave.py

```python
from wave_window import *

def family(n):
    R = []
    for i in range(2*n):
        R.append([x for j in range(2*n)
                  for x in (int(i==j)*(i//2+1),int(i==j))])
    return dict(lengths=[1]*n,boundary=R)

def problem(n):
    return dict(kind="wave_window",graph=family(n),time=2*n,fees=[5,3,7,1],
                budget=8,probe=[[i,0,1,0] for i in range(n)])

def tests():
    for n in range(1,4):
        p = problem(n)
        r = solve(p)
        assert r["minimum_slots"]==n and r["answer"]==(n<=2)
        assert solve(dict(p,time=2*n+1,fees=[]))["answer"]
        assert solve(dict(p,time=2*n-1))["minimum_slots"] is None
        print(n,r)
    p = problem(1)
    p["graph"]["boundary"] = [[0,1,0,0],[0,0,0,1]]
    assert solve(p)["zero"]==1 and solve(p)["minimum_slots"]==0
    p["graph"]["boundary"] = [[1,1,0,0],[0,0,-1,1]]
    assert solve(p)["negative"]==1 and solve(p)["index"]==-1
    p["graph"]["boundary"] = [[1,0,0,0],[0,0,1,0]]
    assert solve(p)["minimum_slots"] is None
    p["probe"] = [[0,0,0,1]]
    assert solve(p)["minimum_slots"]==0
    p["graph"]["boundary"] = [[1,0,-1,0],[0,1,0,1]]
    assert solve(p)["maximum_multiplicity"]==2 and not solve(p)["answer"]
    assert inertia([[F(0),F(2)],[F(2),F(0)]])==(1,1,0)
    install()
    p = problem(2)
    r = engine.solve(p)
    assert r["answer"] and engine.verify(p,r)
    print("ok")

if __name__=="__main__":
    tests()
```

