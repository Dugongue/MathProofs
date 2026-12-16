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

## bivariate.py

```python
"""Bivariate primitive pseudo-remainders, coefficients in rational polynomials."""
from markov import F,ONE,poly,plus,times,scale,at,deriv,div,gcd,need

def cut(v):
    v = list(v)
    while v and not v[-1]:
        v.pop()
    return tuple(v)

def exact(x,y):
    q,r = div(x,y)
    need(not r)
    return q

def norm(P):
    return tuple(scale(x,1/P[-1][-1]) for x in P)

def content(P):
    c = ()
    for h in P:
        c = gcd(c,h)
    return c

def primitive(P):
    if not P:
        return ()
    c = content(P)
    return norm(tuple(exact(h,c) for h in P))

def remainder(P,Q):
    while P and len(P)>=len(Q):
        n = len(P)-len(Q)
        P = cut(plus(times(Q[-1],a),scale(times(P[-1],b),-1))
                for a,b in zip(P,((),)*n+Q))
    return primitive(P)

def bgcd(P,Q):
    c = gcd(content(P),content(Q))
    U,V = primitive(P),primitive(Q)
    while V:
        U,V = V,remainder(U,V)
    return tuple(times(c,h) for h in U)

def quotient(P,Q):
    need(Q)
    z = [()]*(len(P)-len(Q)+1)
    while P:
        k = len(P)-len(Q)
        need(k>=0)
        z[k] = exact(P[-1],Q[-1])
        P = cut(plus(a,scale(times(z[k],b),-1)) for a,b in zip(P,((),)*k+Q))
    return cut(z)

UNIT = (ONE,)

def split(family,D):
    """Pairwise coprime factors, with sets of original indices vanishing."""
    basis = []
    for i,P in enumerate(family):
        if not P:
            continue
        T = norm(quotient(P,bgcd(P,D(P))))
        if T==UNIT:
            continue
        result = []
        for g,S in basis:
            h = bgcd(g,T)
            q = norm(quotient(g,h))
            if q!=UNIT:
                result.append((q,S))
            if h!=UNIT:
                result.append((h,S|{i}))
                T = norm(quotient(T,h))
        if T!=UNIT:
            result.append((T,{i}))
        basis = result
    return basis

def power(x,n):
    z = ONE
    for _ in range(n):
        z = times(z,x)
    return z

def compact(P):
    """t=(2u-1)/(u-u^2). Preserve signs on the open unit interval."""
    if not P:
        return ()
    k = max(i for (i,j),a in P)
    h = max(j for (i,j),a in P)
    z = [()]*(h+1)
    for (i,j),a in P:
        term = times(power(poly([-1,2]),i),power(poly([0,1,-1]),k-i))
        z[j] = plus(z[j],scale(term,a))
    return cut(z)

def rational(A,B):
    need(A and B and len(gcd(A,B))==1 and max(len(A),len(B))>1)
    k = max(len(A),len(B))-1
    def change(P):
        z = ()
        for i,h in enumerate(P):
            z = plus(z,scale(times(power(poly([-1,2]),i),
                                   power(poly([0,1,-1]),k-i)),h))
        return z
    return change(A),change(B)

def operator(A,B):
    C = plus(times(deriv(A),B),scale(times(A,deriv(B)),-1))
    H = times(B,B)
    def D(P):
        return cut(plus(times(deriv(f),H),scale(times(f,C),i))
                   for i,f in enumerate(P))
    return D
```

## expsigns.py

```python
"""Sign chart on the graph of an exponential of a rational function."""
from functools import lru_cache
from math import factorial
import bivariate as b
from markov import F,ONE,poly,times,plus,at,sign,squarefree,sturm,changes,gcd,need

def add(X,Y):
    return X[0]+Y[0],X[1]+Y[1]

def mul(X,Y):
    z = [u*v for u in X for v in Y]
    return min(z),max(z)

def bounds(X):
    a,h = X
    return max(a,-h,F(0)),max(abs(a),abs(h))

@lru_cache(5000)
def mirror(p):
    s = ()
    for c in reversed(p):
        s = plus(times(s,poly([1,-1])),poly([c]))
    return s

@lru_cache(5000)
def centered(p):
    s = ()
    for c in reversed(p):
        s = plus(times(s,poly([F(1,2),1])),poly([c]))
    return s

def horner(p,I):
    if I[0]>=F(1,4) and I[1]<=F(3,4):
        p,I = centered(p),(I[0]-F(1,2),I[1]-F(1,2))
    elif I[0]>=F(1,2):
        p,I = mirror(p),(1-I[1],1-I[0])
    s = (F(0),F(0))
    for a in reversed(p):
        s = add(mul(I,s),(a,a))
    return s

@lru_cache(20000)
def decay(x,n):
    """Bounds for exp(-x), x nonnegative."""
    if x>=n:
        return F(0),F(1,2**n)
    a = s = F(1)
    for i in range(1,2*n+1):
        a *= x/i
        s += a
    return 1/(s+2*a*x/(2*n+1)),1/s

def evaluate(P,I,R,n):
    """Positive rescaling by exp(-degree*max(R,0))."""
    a,h = R
    d = len(P)-1
    s = F(0),F(0)
    for j,p in enumerate(P):
        if not p:
            continue
        def exponent(x):
            return (d-j)*x if x>=0 else -j*x
        x,y = exponent(a),exponent(h)
        low = F(0) if a<=0<=h else min(x,y)
        factor = decay(max(x,y),n)[0],decay(low,n)[1]
        s = add(s,mul(horner(p,I),factor))
    return s

def ratio(A,B,I):
    a,h = horner(B,I)
    if a<=0<=h:
        return None
    return mul(horner(A,I),(1/h,1/a))

def fixed(P,x,r):
    if not P:
        return 0
    if not r:
        return sign(sum(at(p,x) for p in P))
    if not any(at(p,x) for p in P):
        return 0
    n = 8
    while True:
        a,h = evaluate(P,(x,x),(r,r),n)
        if a>0 or h<0:
            return sign(a)
        n *= 2

@lru_cache(4096)
def strip(p,B):
    # p = a B^k / c where a and B have no common zero.
    k,g = 0,ONE
    while True:
        h = gcd(p,B)
        if h==ONE:
            return p,g,k
        p = b.exact(p,h)
        g = times(g,b.exact(B,h))
        k += 1

def pole_safe(P,B,I,alo,bhi):
    if not P:
        return True
    if not alo:
        return False
    C = sum(bounds(horner(p,I))[1] for p in P if p)
    for p in (next(x for x in P if x),P[-1]):
        a,c,k = strip(p,B)
        l = bounds(horner(a,I))[0]
        u = bounds(horner(c,I))[1]
        if l*alo**(k+1)<=C*u*factorial(k+1)*bhi:
            return False
    return True

def chart(family,A,B):
    P = tuple(map(b.compact,family))
    A,B = b.rational(A,B)
    D = b.operator(A,B)
    basis = b.split(P,D)
    H = squarefree(times(times(A,B),poly([0,1,-1])))

    @lru_cache(4096)
    def sequence(h):
        return sturm(gcd(H,h))

    def count(h,l,r):
        seq = sequence(h)
        return changes(seq,l)-changes(seq,r)+int(not at(seq[0],l))

    def sample(x):
        if x==0 or x==1:
            return
        t = x/(1-x)-((1-x)/x)
        w = at(A,x)/at(B,x)
        S = tuple(fixed(f,x,w) for f in P)
        rows.setdefault(S,dict(sample=str(t)))
        return S

    @lru_cache(20000)
    def atpoint(f,x):
        return fixed(f,x,at(A,x)/at(B,x))

    def separate(l,r,n):
        I = (l,r)
        num = count(H,l,r)
        if num>1:
            return False
        if num==1 and count(B,l,r):
            alo,bhi = bounds(horner(A,I))[0],bounds(horner(B,I))[1]
            if not all(pole_safe(f,B,I,alo,bhi) for f in P):
                return False
            sample(l)
            sample(r)
            return True
        R = ratio(A,B,I)
        if R is None:
            return False
        def safe(f):
            return bounds(evaluate(f,I,R,n))[0]>0
        if num:
            iszero = count(A,l,r)
            endpoint = not l or r==1
            signs = []
            for f in P:
                if not f:
                    signs.append(0)
                    continue
                g = f
                while (count(sum_poly(g),l,r) if iszero else
                       all(not at(p,F(0) if not l else F(1)) for p in g)):
                    g = D(g)
                if not safe(g):
                    return False
                signs.append(0 if g!=f else sign(evaluate(g,I,R,n)[0]))
            sample(l)
            sample(r)
            if not endpoint:
                rows.setdefault(tuple(signs),dict(exception=[str(l),str(r)]))
            return True
        def stable(g):
            if safe(g):
                return True
            if r-l>F(1,6):
                return False
            for _ in range(6):
                if not atpoint(g,l) or atpoint(g,l)!=atpoint(g,r):
                    break
                g = D(g)
                if safe(g):
                    return True
            return False
        hit = [(g,S) for g,S in basis if not stable(g)]
        if not hit:
            sample(l)
            return True
        if len(hit)>1 or not stable(D(hit[0][0])):
            return False
        g,S = hit[0]
        s = sample(l)
        sample(r)
        if fixed(g,l,at(A,l)/at(B,l))!=fixed(g,r,at(A,r)/at(B,r)):
            rows.setdefault(tuple(0 if i in S else z for i,z in enumerate(s)),
                            dict(root=[str(l),str(r)]))
        return True

    def sum_poly(g):
        h = ()
        for f in g:
            h = plus(h,f)
        return h

    rows = {}
    stack = [(F(0),F(1),8)]
    while stack:
        l,r,n = stack.pop()
        if separate(l,r,n):
            continue
        j = 2
        while True:
            t = l+(r-l)*(F(1,2) if j==2 else F(1,2)+F(1,2*j))
            if at(H,t) and all(not f or any(at(p,t) for p in f) for f in P):
                break
            j += 1
        stack.extend([(t,r,n+2),(l,t,n+2)])
    return rows
```

## exp_adapter.py

```python
"""One real exponential of a rational function below a real sign tower."""
from functools import lru_cache
from markov import poly,rat,need
import real_charts as r
import expsigns as ex
import bivariate
import engine

def parse(p):
    need(type(p) is dict and p["kind"]=="rational_exponential")
    P = dict(p,kind="real_hidden")
    R = P.pop("exponent")
    need(type(R) is list and len(R)==2 and all(type(a) is list for a in R))
    A,B = [poly(map(rat,z)) for z in R]
    bivariate.rational(A,B)
    free,pre,forms,names,costs,answers = r.layout(P)
    need(type(free) is list and len(free)>=2)
    fam,fs = r.parse(free,pre,forms)
    return A,B,fam,fs,len(free)-2,pre,names,costs,answers

def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,IndexError,ValueError,KeyError,ArithmeticError):
        return False

def bounds(p):
    A,B,fam,fs,k,pre,*_ = parse(p)
    return dict(law="rational exponential sign chart",polynomials=len(fam),
                additional_coordinates=k+len(pre),degree=max(len(A),len(B))-1)

def solve(p):
    A,B,fam,fs,k,pre,names,costs,answers = parse(p)

    @lru_cache(None)
    def lift(n,H):
        if not n:
            return [(H,tuple(ex.chart(H,A,B)),())]
        lower = dict.fromkeys(q for h in H for a in r.coeffs(h) if a for q,d in r.parts(a)[1])
        while True:
            base = lift(n-1,tuple(lower))
            requested,ids,kids = {},{},[]
            for s in base[-1][1]:
                try:
                    signs = r.chart(H,dict(zip(lower,s)))
                except r.Missing as err:
                    requested[err.args[0]] = None
                    continue
                kids.append(tuple(ids.setdefault(row,len(ids)) for row in signs))
            if not requested:
                return base+[(H,tuple(ids),tuple(kids))]
            lower.update(requested)

    T = lift(k+len(pre),fam)
    values = [[f(row) for f in fs] for row in T[-1][1]]
    for j in reversed(range(len(pre))):
        op = any if pre[j][0]=="exists" else all
        values = [[op(values[i][h] for i in kids) for h in range(len(fs))]
                  for kids in T[k+j+1][2]]
    worlds = {}
    for row in values:
        if row[0]:
            bits = tuple(row[1:1+len(names)])
            worlds.setdefault(bits,set(answers)).intersection_update(
                a for a,b in zip(answers,row[1+len(names):]) if b)
    info = dict(polynomials=r.encode(T[0][0]),signs=[list(s) for s in T[0][1]],
                words=[[list(w),sorted(ok)] for w,ok in worlds.items()])
    g = engine.Profile.from_tests(names,costs,answers)
    for i,(word,ok) in enumerate(worlds.items()):
        if not ok:
            return dict(info,answer=False,conflict=list(word))
        g.worlds |= 1 << i
        for j,bit in enumerate(word):
            if bit:
                g.bits[j] |= 1 << i
        for a in ok:
            g.ok[a] |= 1 << i
    price,tree = g.optimize()
    need(g.check_plan(tree,g.worlds)==price)
    return dict(info,answer=price<=p["budget"],price=price,plan=tree)

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    module = sys.modules[__name__]
    need(engine.MODULES.get("rational_exponential",module) is module)
    engine.MODULES["rational_exponential"] = module

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_exponential.py

```python
from decimal import Decimal,localcontext
from math import factorial
from random import Random
import expsigns as ex
import real_charts as rc
import engine
import exp_adapter as ea
from markov import ONE,poly

def special():
    X,Y = rc.parse(["t","E"],[],[
        ["=",["pow",["-","E",2],2],0],
        ["=",["*",["-","E",2],["-","E",3]],0],
        ["=",["pow",["-","E",3],3],0]])
    S = ex.chart(X,poly([0,1]),ONE)
    assert set(S)=={(1,1,-1),(0,0,-1),(1,-1,-1),(1,0,0),(1,1,1)}
    # High-order contact at zero.
    for k in range(1,5):
        f = (((0,1),factorial(k)),)+tuple(((i,0),-factorial(k)//factorial(i))
                                          for i in range(k+1))
        S = ex.chart([f],poly([0,1]),ONE)
        assert set(S)=={(0,),(1,),((-1)**(k+1),)}
    H = [(((0,1),1),((0,0),-1)),(((1,0),1),),(((2,0),1),((0,0),-1))]
    S = ex.chart(H,poly([-2,0,1]),poly([-1,0,1]))
    assert all(s[2]!=0 for s in S)
    assert {(0,1,1),(0,-1,1),(1,0,-1)} <= set(S)
    H = [(((0,1),1),((0,0),-1)),(((1,0),1),)]
    S = ex.chart(H,ONE,poly([0,1]))
    assert set(S)=={(1,1),(-1,-1)}
    # A repeated vertical root where the exponent is nonzero.
    H = [(((2,0),1),((1,0),-4),((0,0),4)),(((0,1),1),((0,0),-5))]
    S = ex.chart(H,poly([0,1]),ONE)
    assert set(S)=={(1,-1),(1,0),(1,1),(0,1)}

def interfaces():
    p = dict(kind="rational_exponential",exponent=[[1],[0,1]],free=["t","E"],
             prefix=[["exists","y"]],legal=True,questions={"bit":[[">","t",0],2]},
             accept={"up":["=",["pow","y",2],["-","E",1]],"down":["<","E",1]},budget=2)
    r = ea.solve(p)
    assert r["price"]==2 and ea.verify(p,r)
    assert not ea.verify(p,dict(r,price=1))
    ea.install()
    z = engine.solve(p)
    assert z["answer"] and engine.verify(p,z)
    p["free"].append("v")
    p["prefix"] = [["forall","z"],["exists","y"]]
    p["legal"] = ["=",["*","v","v"],"E"]
    p["accept"] = {"one":["=",["*","y","y"],["+","v",["*","z","z"]]],
                   "two":["<","v",0]}
    assert not ea.solve(p)["answer"]
    p["questions"]["sign"] = [[">","v",0],1]
    assert ea.solve(p)["price"]==1
    p["exponent"] = [[0,1],[0,1]]
    assert not ea.recognizes(p)

def numerical():
    rng = Random(34)
    count = 0
    with localcontext() as ctx:
        ctx.prec = 55
        for A,B in (([0,1],[1]),([1],[0,1]),([-1,0,1],[2,1])):
            for _ in range(5):
                polys = [tuple(((i,j),a) for i in range(2) for j in range(2)
                               if (a:=rng.randrange(-3,4))) for _ in range(3)]
                S = ex.chart(polys,poly(A),poly(B))
                for i in range(-80,81):
                    x = Decimal(i)/13
                    def val(C):
                        return sum(a*(x**k if k else 1) for k,a in enumerate(C))
                    if not val(B):
                        continue
                    y = (val(A)/val(B)).exp()
                    z = [sum(a*(x if i else 1)*(y if j else 1) for (i,j),a in p)
                         for p in polys]
                    if min(map(abs,z))>Decimal("1e-30"):
                        assert tuple(ex.sign(v) for v in z) in S
                        count += 1
    print("rational probes",count)

if __name__=="__main__":
    special()
    interfaces()
    numerical()
    print("ok")
```

