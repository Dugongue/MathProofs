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

## expected.py

```python
"""Minimax expected loss under a separate expected-cost constraint at every input."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from markov import times
from instruments import (Model,need,rat,poly,scale,plus,power,addm,tr,mm,
                         tableau,psd_failure,smap,at,engine)

def identity(n,h):
    return tuple(tuple(h if i==j else () for j in range(n)) for i in range(n))

def setup(p,N):
    need(p["kind"]=="expected_budget" and type(N) is int and N>=1)
    B = rat(p["budget"])
    need(B>0 and type(p["tests"]) is list and p["tests"])
    need(all(type(row) is list and len(row)==2 for row in p["tests"]))
    g = Model(dict(p,kind="instrument_game",budget=N,
                   tests=[[1,row] for _,row in p["tests"]]))
    g.costs = [rat(c)/B for c,_ in p["tests"]]
    need(min(g.costs)>0)
    for L in g.loss:
        need(psd_failure(L) is None)
        diff = [[plus(poly([int(i==j)]),scale(h,-1)) for j,h in enumerate(row)]
                for i,row in enumerate(L)]
        need(psd_failure(diff) is None)
    return g

def charge(g,T,b):
    """Called on a tree already validated by Model.effect."""
    if type(T) is int:
        return identity(g.n,())
    j,kids = T
    pieces = [(poly([g.costs[j]]),identity(g.n,power(g.total,b)))]
    for row,sub in zip(g.tests[j][1],kids):
        E = charge(g,sub,b-1)
        for w,K in row:
            pieces.append((times(g.factor[j],w),mm(mm(tr(K),E),K)))
    return addm(pieces,g.n)

def bayes(g,prior,relax):
    """Evaluate a distribution on pairs of adversaries."""
    n = g.n
    masses = {}
    for a,x,y in prior:
        masses[0,x] = masses.get((0,x),F(0))+a
        if y is not None:
            masses[1,y] = masses.get((1,y),F(0))+a
    keys = list(masses)
    rho = tuple(tuple(tuple(masses[k]*a*b/sum(z*z for z in v) for b in v) for a in v)
                for k in keys for _,(_,v) in [k])
    L = [[smap(A,lambda h: at(h,t)) for kind,(t,_) in keys] for A in g.loss]
    K = [[[[ (at(w,t)/at(g.den[j],t),smap(V,lambda h:at(h,t))) for w,V in ops]
           for _,(t,_) in keys] for ops in rows] for j,(_,rows) in enumerate(g.tests)]
    def move(S,terms):
        return tuple(tuple(sum(w*sum(V[i][a]*S[a][b]*V[j][b]
                           for a in range(n) for b in range(n)) for w,V in terms)
                           for j in range(n)) for i in range(n))
    def normalize(state,b):
        z = sum(S[i][i] for S in state for i in range(n))
        if not z:
            return F(0),0
        v,t = visit(tuple(smap(S,lambda x:x/z) for S in state),b)
        return z*v,t
    @lru_cache(None)
    def visit(state,b):
        best,tree = min((sum(x*y for A,S,(kind,_) in zip(table,state,keys) if kind==0
                         for r,s in zip(A,S) for x,y in zip(r,s)),j)
                         for j,table in enumerate(L))
        costmass = sum(S[i][i] for S,(kind,_) in zip(state,keys)
                       if kind==1 for i in range(n))
        if b==0:
            if relax:
                best = min(best,costmass*min(g.costs))
            return best,tree
        for j,rows in enumerate(K):
            fee = costmass*g.costs[j]
            if fee>=best:
                continue
            kids = []
            for row in rows:
                v,t = normalize(tuple(move(S,ops) for S,ops in zip(state,row)),b-1)
                fee += v
                kids.append(t)
                if fee>=best:
                    break
            if fee<best:
                best,tree = fee,[j,kids]
        return best,tree
    v,T = normalize(rho,g.budget)
    return v-sum(a for a,_,y in prior if y is not None),T

def bounds(g,prior):
    v,_ = bayes(g,prior,False)
    w,_ = bayes(g,prior,True)
    return max(F(0),w,v-1/((g.budget+1)*min(g.costs)))

def optimize(g):
    X = [(F(0),tuple(F(i==0) for i in range(g.n)))]
    Y = [None,X[0]]
    trees,L,C = [],[],[]
    def add(T):
        trees.append(T)
        L.append(g.effect(T,g.budget))
        C.append(charge(g,T,g.budget))
    add(0)
    while True:
        pairs = list(product(X,Y))
        A = [[g.value(l,x)+(g.value(c,y)-1 if y is not None else 0)
              for l,c in zip(L,C)] for x,y in pairs]
        p,q,v = tableau(A)
        prior = [(a,x,y) for (x,y),a in zip(pairs,q) if a]
        w,T = bayes(g,prior,False)
        if w<v:
            add(T)
            continue
        need(w==v)
        def mix(effects):
            return addm([(poly([a]),E) for a,E in zip(p,effects) if a],g.n)
        EL,EC = mix(L),mix(C)
        loss = max(g.value(EL,x) for x in X)
        charge_ratio = max([F(1)]+[g.value(EC,y) for y in Y if y is not None])
        need(v==loss+charge_ratio-1)
        delta = g.eps/4
        x = g.separate(EL,loss+delta)
        y = g.separate(EC,charge_ratio+delta)
        if x is not None:
            X.append(x)
        if y is not None:
            Y.append(y)
        if x is not None or y is not None:
            continue
        if g.separate(EL,loss) is not None:
            loss = min(F(1),loss+delta)
        if g.separate(EC,charge_ratio) is not None:
            charge_ratio += delta
        mixT = [(a/charge_ratio,t) for a,t in zip(p,trees) if a]
        if charge_ratio>1:
            mixT.append((1-1/charge_ratio,0))
        upper = 1-(1-loss)/charge_ratio
        return prior,mixT,upper

def encode(x):
    if x is None:
        return None
    return [str(x[0]),list(map(str,x[1]))]

def decode(x,n):
    need(type(x) is list and len(x)==2 and type(x[1]) is list and len(x[1])==n)
    t,v = rat(x[0]),tuple(map(rat,x[1]))
    need(0<=t<=1 and any(v))
    return t,v

def solve(p):
    N = 1
    while True:
        g = setup(p,N)
        prior,mix,b = optimize(g)
        a = bounds(g,prior)
        if b-a<=g.eps:
            return dict(depth=N,lower=str(a),upper=str(b),answer=b<=g.target,
                        trees=[[str(w),T] for w,T in mix],
                        prior=[[str(w),encode(x),encode(y)] for w,x,y in prior])
        N *= 2

def verify(p,r):
    try:
        need(type(r) is dict and set(r)=={"depth","lower","upper","answer","trees","prior"})
        g = setup(p,r["depth"])
        a,b = rat(r["lower"]),rat(r["upper"])
        need(0<=a<=b<=1 and b-a<=g.eps and r["answer"] is (b<=g.target))
        prior,L,C = [],[],[]
        need(type(r["trees"]) is list and type(r["prior"]) is list)
        for row in r["prior"]:
            need(type(row) is list and len(row)==3)
            w,x,y = row
            w = rat(w)
            need(w>0)
            prior.append((w,decode(x,g.n),None if y is None else decode(y,g.n)))
        for row in r["trees"]:
            need(type(row) is list and len(row)==2)
            w,T = row
            z = rat(w)
            need(z>0)
            L.append((poly([z]),g.effect(T,g.budget)))
            C.append((poly([z]),charge(g,T,g.budget)))
        need(sum(z[0] for z,_ in L)==sum(w for w,_,_ in prior)==1)
        need(g.separate(addm(C,g.n),F(1)) is None)
        need(g.separate(addm(L,g.n),b) is None)
        return bounds(g,prior)>=a
    except (TypeError,IndexError,KeyError,ValueError,ArithmeticError,AttributeError):
        return False

if __name__=="__main__":
    import json,sys
    p = json.load(sys.stdin)
    r = solve(p)
    need(verify(p,r))
    print(engine.canonical(r))
```

## test_expected.py

```python
from fractions import Fraction as F
import expected as e

A,B,I = [[1,0],[0,0]],[[0,0],[0,1]],[[1,0],[0,1]]

def case(g,h,b):
    tests = [[1,[[[g,A]],[[g,B]],[[h,I]]]]]
    return dict(kind="expected_budget",loss=[A,B],tests=tests,budget=b,
                epsilon="1/50",target="1/20")

def erasures():
    for g,h in ((1,0),(1,1),(2,1),(3,1)):
        for b in ("1/2",1,"3/2",2):
            p = case(g,h,b)
            opt = max(0,(1-F(g,g+h)*F(b))/2)
            r = e.solve(p)
            assert e.verify(p,r)
            assert F(r["lower"])<=opt<=F(r["upper"])
    p = case(1,1,2)
    p["epsilon"] = "1/100"
    r = e.solve(p)
    assert r["depth"]==8 and r["upper"]=="1/512" and r["lower"]=="0"
    assert not e.verify(dict(p,budget="1/2"),r)
    assert not e.verify(p,dict(r,depth=1))
    assert not e.verify(p,dict(r,lower=r["upper"]))
    print(r["depth"],r["lower"],r["upper"])

def others():
    p = case(1,0,"1/2")
    p["tests"] = [[1,[[[1,A]],[[1,B]]]]]
    r = e.solve(p)
    assert e.verify(p,r) and r["lower"]==r["upper"]=="1/4"
    assert not e.verify(p,dict(r,prior=[]))
    assert not e.verify(p,dict(r,trees=[["1",0]]))
    # A second sensor with a cheaper noisy reading.
    p["tests"].append(["1/4",[[[9,A],[1,B]],[[1,A],[9,B]]]])
    r = e.solve(p)
    assert e.verify(p,r) and F(r["upper"])<=F(1,10)
    print(r["depth"],r["lower"],r["upper"])
    p = case([1,1],1,2)
    r = e.solve(p)
    assert e.verify(p,r) and F(r["lower"])==0

if __name__=="__main__":
    erasures()
    others()
    print("ok")
```

