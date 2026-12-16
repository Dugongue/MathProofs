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

## thresholds.py

```python
"""Synthesize thresholds on a single linear sensor with bounded error."""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from surds import num,root
from hilbert import need,rat
import engine

def rational_upper(rad,eps):
    a,b = F(0),max(F(1),rad)
    while b-a>eps:
        c = (a+b)/2
        if c*c>=rad:
            b = c
        else:
            a = c
    return a,b

def solve(p):
    need(type(p) is dict and set(p)=={"parallel","perpendicular","noise",
                                      "bits","adaptive","tolerance"})
    A,B,e = [rat(p[k]) for k in ("parallel","perpendicular","noise")]
    b,tol = p["bits"],rat(p["tolerance"])
    need(type(b) is int and b>=0 and type(p["adaptive"]) is bool)
    need(A>=0 and B>=0 and e>=0 and tol>0)
    n = 2**b if p["adaptive"] else b+1
    R = A+B
    if n==1 or e*e*R>=A:
        lo,hi = rational_upper(R,tol)
        return dict(lower=str(lo),upper=str(hi),cuts=[],centers=[[]])
    H = max(F(1),R)
    M = max(1,ceil(8*H/tol))
    # The interior grid is i/M with |i| less than endpoint J.
    low,high = 0,M
    while high-low>1:
        j = (low+high)//2
        if (F(j,M)+e)**2*R<A:
            low = j
        else:
            high = j
    J = high
    @lru_cache(None)
    def top(j):
        if j==J:
            return root(R)
        t = F(j,M)+e
        return root(A).scaled(t)+root(B*(1-t*t))
    def cover(radius):
        cuts = [-J]
        limit = num(2*radius)
        for _ in range(n):
            i = cuts[-1]
            l,h = i,J+1
            while h-l>1:
                y = (l+h)//2
                if top(y)+top(-i)<=limit:
                    l = y
                else:
                    h = y
            if i==l:
                return None
            cuts.append(l)
            if l==J:
                return cuts
        return None
    lo,hi = F(0),H
    while hi-lo>tol/2:
        mid = (lo+hi)/2
        if cover(mid) is None:
            lo = mid
        else:
            hi = mid
    cuts = cover(hi)
    need(cuts is not None)
    centers = [(top(j)-top(-i)).scaled(F(1,2)).dump()
               for i,j in zip(cuts,cuts[1:])]
    return dict(lower=str(max(F(0),lo-2*H/M)),upper=str(hi),
                cuts=[str(F(j,M)) for j in cuts[1:-1]],centers=centers)

def policy(r):
    def tree(a,b):
        if a==b:
            return {"return":engine.canonical([r["centers"][a]])}
        i = (a+b)//2
        return {"ask":str(i),"true":tree(a,i),"false":tree(i+1,b)}
    return tree(0,len(r["cuts"]))

if __name__=="__main__":
    import json,sys
    r = solve(json.load(sys.stdin))
    print(engine.canonical(dict(r,plan=policy(r))))
```

## test_thresholds.py

```python
from fractions import Fraction as F
from surds import num,S
import hilbert
from thresholds import solve,policy

def unpack(L):
    return S([(F(d),F(c)) for c,d in L])

def check(p):
    r = solve(p)
    a,b = F(r["lower"]),F(r["upper"])
    assert 0<=a<=b and b-a<=F(p["tolerance"])
    assert len(r["cuts"])+1<= (2**p["bits"] if p["adaptive"] else p["bits"]+1)
    return a,b,r

def tests():
    p = dict(parallel=9,perpendicular=16,noise="1/5",
             adaptive=True,bits=2,tolerance="1/10000")
    for adaptive in (False,True):
        for e in (0,"1/5","59/100","3/5",1):
            x = dict(p,adaptive=adaptive,noise=e)
            a,b,r = check(x)
            z = dict(gram=[[1,0],[0,1]],square=1,outputs=[[3,4]],constraints=[],
                     budget=2,tests=[[[1,0],t,e,1] for t in r["cuts"]])
            fixed_error = unpack(hilbert.solve(z)["error"])
            assert num(a)<=fixed_error<=num(b)
            if F(e)>=F(3,5):
                assert a<=5<=b and not r["cuts"]
            H = hilbert.Ball(z)
            def replay(T,word,box):
                if "ask" in T:
                    return replay(T["true" if word[int(T["ask"])] else "false"],word,box)
                import json
                v = unpack(json.loads(T["return"])[0])
                lo,hi = box[0]
                assert v-num(b)<=lo and hi<=v+num(b)
            from itertools import product
            for w in product((0,1),repeat=len(r["cuts"])):
                box = H.box(w)
                if box:
                    replay(policy(r),w,box)
    for adaptive in (False,True):
        for k in range(5):
            a,b,_ = check(dict(p,perpendicular=0,bits=k,adaptive=adaptive))
            n = 2**k if adaptive else k+1
            assert a<=3*(F(1,5)+F(4,5*n))<=b
    for k in (2,3,4):
        a,b,_ = check(dict(p,bits=k))
        print(2**k,float(a),float(b))
    x = dict(p,parallel=1,perpendicular=1,noise="1/7")
    check(x)
    print("ok")

if __name__=="__main__":
    tests()
```

