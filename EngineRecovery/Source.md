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

## recovery.py

```python
"""Exact adaptive recovery over a real difference polytope. Python 3.11+."""
from fractions import Fraction as F
from math import lcm
from itertools import product
import engine

def need(ok):
    if not ok:
        raise ValueError("invalid instance or certificate")

def rat(x):
    need(type(x) in (str, int))
    return F(x)

def parse(p):
    need(type(p) is dict and set(p) == {"bounds","questions","outputs","budget"})
    rows = p["bounds"]
    need(type(rows) is list and rows)
    n = len(rows)
    need(all(type(r) is list and len(r) == n for r in rows))
    arcs = [(u,v,rat(w)) for u,row in enumerate(rows) for v,w in enumerate(row)]
    need(type(p["questions"]) is list)
    tests = []
    for row in p["questions"]:
        need(type(row) is list and len(row) == 4)
        u,v,w,c = row
        need(all(type(i) is int and 0 <= i < n for i in (u,v)))
        need(type(c) is int and c > 0)
        tests.append((u,v,rat(w),c))
    need(type(p["outputs"]) is list and p["outputs"])
    goals = []
    for row in p["outputs"]:
        need(type(row) is list and len(row) == n)
        a = list(map(rat,row))
        a[0] -= sum(a)  # normalize f(0)=0
        goals.append(a)
    need(type(p["budget"]) is int and p["budget"] >= 0)
    scale = lcm(*(w.denominator for _,_,w in arcs),
                *(w.denominator for _,_,w,_ in tests))
    return n,arcs,tests,goals,F(1,(n+1)*scale)

def cell(base,tests,word,eps):
    edges = list(base)
    for bit,(u,v,w,_) in zip(word,tests):
        edges.append((u,v,w) if bit else (v,u,-w-eps))
    return edges

def bellman(n,edges):
    """Feasible potentials or indices of a negative cycle."""
    d,pred = [F(0)]*n,[None]*n
    for _ in range(n):
        last = None
        for i,(u,v,w) in enumerate(edges):
            if d[v] > d[u]+w:
                d[v],pred[v],last = d[u]+w,i,v
        if last is None:
            return [x-d[0] for x in d],None
    for _ in range(n):
        last = edges[pred[last]][0]
    cycle,start = [],last
    while True:
        cycle.append(pred[last])
        last = edges[pred[last]][0]
        if last == start:
            return None,cycle[::-1]

def transport(n,edges,a):
    """Maximize a.f by nonnegative flow with inflow minus outflow a."""
    flow = [F(0)]*len(edges)
    for j in range(1,n):
        flow[j if a[j] >= 0 else j*n] = abs(a[j])
    m = len(edges)
    while True:
        pos = [i for i,x in enumerate(flow) if x]
        residual = edges + [(edges[i][1],edges[i][0],-edges[i][2]) for i in pos]
        d,cycle = bellman(n,residual)
        if cycle is None:
            return [list(map(str,d)),[[i,str(x)] for i,x in enumerate(flow) if x]]
        step = min(flow[pos[i-m]] for i in cycle if i >= m)
        for i in cycle:
            if i < m:
                flow[i] += step
            else:
                flow[pos[i-m]] -= step

def feasible(n,edges,z):
    need(type(z) is list and len(z) == n)
    d = list(map(rat,z))
    need(d[0] == 0 and all(d[v]-d[u] <= w for u,v,w in edges))
    return d

def check_extreme(n,edges,a,cert):
    z,flow = cert
    d = feasible(n,edges,z)
    b = [F(0)]*n
    for i,t in flow:
        need(type(i) is int and 0 <= i < len(edges))
        u,v,w = edges[i]
        x = rat(t)
        need(x > 0 and d[v]-d[u] == w)
        b[v] += x
        b[u] -= x
    need(b == a)
    return sum(x*y for x,y in zip(d,a))

def certify(p):
    n,base,tests,goals,eps = parse(p)
    out = []
    for word in product((0,1),repeat=len(tests)):
        z,bad = bellman(n,cell(base,tests,word,eps))
        if bad is not None:
            out.append({"cycle":bad})
        else:
            edges = cell(base,tests,word,0)
            out.append({"point":list(map(str,z)),
                        "support":[transport(n,edges,[s*x for x in a])
                                   for a in goals for s in (-1,1)]})
    return out

def replay(p,proof):
    n,base,tests,goals,eps = parse(p)
    need(type(proof) is list and len(proof) == 2**len(tests))
    worlds = []
    for word,row in zip(product((0,1),repeat=len(tests)),proof):
        strict = cell(base,tests,word,eps)
        if set(row) == {"cycle"}:
            c = row["cycle"]
            need(type(c) is list and c and
                 all(type(i) is int and 0 <= i < len(strict) for i in c))
            need(all(strict[i][1] == strict[j][0] for i,j in zip(c,c[1:]+c[:1])))
            need(sum(strict[i][2] for i in c) < 0)
            continue
        need(set(row) == {"point","support"})
        feasible(n,strict,row["point"])
        edges = cell(base,tests,word,0)
        need(len(row["support"]) == 2*len(goals))
        box = []
        for j,a in enumerate(goals):
            lo = -check_extreme(n,edges,[-x for x in a],row["support"][2*j])
            hi = check_extreme(n,edges,a,row["support"][2*j+1])
            box.append((lo,hi))
        worlds.append((word,box))
    need(worlds)
    return tests,worlds

class Recovery(engine.Profile):
    def common(self,mask):
        points = []
        for axis in zip(*(box for i,(_,box) in enumerate(self.cells) if mask >> i & 1)):
            lo,hi = min(a for a,b in axis),max(b for a,b in axis)
            if hi-lo > 2*self.radius:
                return None
            points.append(str((lo+hi)/2))
        key = engine.canonical(points)
        if key not in self.ok:
            self.ok[key] = sum(1 << i for i,(_,box) in enumerate(self.cells)
                if all(F(z)-self.radius <= a and b <= F(z)+self.radius
                       for z,(a,b) in zip(points,box)))
        return key

def minimize(p,proof):
    tests,worlds = replay(p,proof)
    radii = sorted({(b-a)/2 for _,x in worlds for _,y in worlds
                    for (a,_),(_,b) in zip(x,y) if b >= a})
    def price(r):
        if any(b-a > 2*r for _,box in worlds for a,b in box):
            return None
        g = Recovery.from_tests([str(i) for i in range(len(tests))],
                                [c for *_,c in tests],[])
        g.worlds = (1 << len(worlds))-1
        g.radius,g.cells = r,worlds
        g.bits = [sum(1 << k for k,(w,_) in enumerate(worlds) if w[i])
                  for i in range(len(tests))]
        cost,tree = g.optimize()
        need(g.check_plan(tree,g.worlds) == cost)
        return cost,tree
    lo,hi = -1,len(radii)-1
    while hi-lo > 1:
        mid = (lo+hi)//2
        t = price(radii[mid])
        if t is None or t[0] > p["budget"]:
            lo = mid
        else:
            hi = mid
    cost,tree = price(radii[hi])
    return dict(error=str(radii[hi]),price=cost,plan=tree,reachable=len(worlds))

def recover(p):
    proof = certify(p)
    return dict(result=minimize(p,proof),proof=proof)

def verify(p,r):
    try:
        return (set(r) == {"result","proof"} and
                engine.canonical(r["result"]) == engine.canonical(minimize(p,r["proof"])))
    except (TypeError,IndexError,KeyError,ValueError,ArithmeticError,AttributeError):
        return False

if __name__ == "__main__":
    import json,sys
    print(engine.canonical(recover(json.load(sys.stdin))))
```

## test_recovery.py

```python
import copy,itertools,random
from fractions import Fraction as F
from recovery import recover,verify,replay

def line(n):
    return [[abs(i-j) for i in range(n)] for j in range(n)]

def basic():
    p = dict(bounds=line(2),outputs=[[0,1]],
             questions=[[0,1,w,1] for w in ["-1/2",0,"1/2",1,-1]],budget=2)
    for n,err in enumerate(["1","1/2","1/4","1/4"]):
        p["budget"] = n
        r = recover(p)
        assert verify(p,r)
        a = r["result"]
        assert a["error"] == err and a["price"] == min(n,2)
        assert a["reachable"] == 5
    for k in ("cycle","point","support","plan","price"):
        b = copy.deepcopy(r)
        if k in ("price","plan"):
            b["result"][k] = True
        else:
            next(x for x in b["proof"] if k in x)[k] = []
        assert not verify(p,b)
    p = dict(bounds=line(3),outputs=[[0,"1/2","1/2"],[0,2,-1]],
             questions=[[0,1,0,1],[1,2,0,1],[0,2,0,2]],budget=2)
    r = recover(p)
    assert verify(p,r)
    print(r["result"])

def cross():
    rnd = random.Random(789)
    for n in range(2,5):
        for _ in range(24):
            D = [[0 if i == j else rnd.randrange(1,4) for j in range(n)]
                 for i in range(n)]
            a = [rnd.randrange(-3,4) for _ in range(n)]
            q = [[rnd.randrange(n),rnd.randrange(n),rnd.randrange(-2,3),1]
                 for _ in range(3)]
            p = dict(bounds=D,outputs=[a],questions=q,budget=2)
            r = recover(p)
            assert verify(p,r)
            _,cells = replay(p,r["proof"])
            grid = [(0,)+z for z in itertools.product(range(-3,4),repeat=n-1)
                    if all(((0,)+z)[v]-((0,)+z)[u] <= D[u][v]
                           for u in range(n) for v in range(n))]
            for word,box in cells:
                vals = [sum(y*t for y,t in zip(x,a)) for x in grid
                        if all((x[v]-x[u]-w)*(1 if b else -1) <= 0
                               for (u,v,w,c),b in zip(q,word))]
                assert box == [(min(vals),max(vals))]
            def brute(S,left):
                result = (max(z[1][0][1] for z in S)-min(z[1][0][0] for z in S))/2
                if left:
                    for i in range(3):
                        L = [z for z in S if z[0][i]]
                        R = [z for z in S if not z[0][i]]
                        if L and R:
                            result = min(result,max(brute(L,left-1),brute(R,left-1)))
                return result
            assert F(r["result"]["error"]) == brute(cells,2)

if __name__ == "__main__":
    basic()
    cross()
    print("ok")
```

