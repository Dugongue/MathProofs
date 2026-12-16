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

## phase.py

```python
"""Signs on a rationally parametrized phase, including oscillatory ends."""
from functools import lru_cache
from fractions import Fraction as F
from math import floor,ceil
import bivariate as b
import real_charts as rc
from markov import (ONE,poly,plus,times,scale,at,sign,deriv,gcd,
                    squarefree,sturm,changes,need)
from expsigns import add,mul,bounds,ratio,horner,strip

def project(H):
    """tan(R/2), cot(R/2), and the value at the missed point."""
    m = max((i+j for (k,i,j),a in H),default=0)
    terms = {}
    for (k,i,j),a in H:
        f = times(b.power(poly([1,0,-1]),j),b.power(poly([1,0,1]),m-i-j))
        for d,c in enumerate(f):
            key = k,i+d
            terms[key] = terms.get(key,0)+a*(2**i)*c
    P = b.compact(tuple((v,c) for v,c in terms.items() if c))
    full = P+((),)*(2*m+1-len(P))
    return P,b.cut(reversed(full)),full[-1]

def operator(A,B,reverse):
    g = times(B,B)
    h = plus(times(deriv(A),B),scale(times(A,deriv(B)),-1))
    if reverse:
        h = scale(h,-1)
    def D(P):
        V = [scale(times(g,deriv(p)),2) for p in P]+[()]
        for i,p in enumerate(P):
            if i:
                z = scale(times(p,h),i)
                for j in (i-1,i+1):
                    V[j] = plus(V[j],z)
        return b.cut(V)
    return D

def neg(X):
    return -X[1],-X[0]

def enlarge(X,d):
    return max(-F(1),X[0]-d),min(F(1),X[1]+d)

@lru_cache(5000)
def circle(x,n):
    k = 0
    while abs(x)>1:
        x /= 2
        k += 1
    grid = 1 << (n+4*k+10)
    def round_out(I):
        return F(floor(grid*I[0]),grid),F(ceil(grid*I[1]),grid)
    s,c,v = F(0),F(0),F(1)
    for i in range(n+2*k+8):
        if i%2:
            s += v
        else:
            c += v
        v *= x/(i+1)
        if i%2:
            v = -v
    S,C = round_out(enlarge((s,s),abs(v))),round_out(enlarge((c,c),abs(v)))
    for _ in range(k):
        S,C = (round_out(enlarge(mul((F(2),F(2)),mul(S,C)),0)),
               round_out(enlarge(add(mul(C,C),neg(mul(S,S))),0)))
    return S,C

def local(R,n,reverse):
    a,h = R
    S,C = circle((a+h)/4,n)
    if reverse:
        S,C = C,S
    radius = (h-a)/4
    s,c = enlarge(S,radius),enlarge(C,radius)
    if not bounds(c)[0]:
        return None
    return mul(s,(1/c[1],1/c[0]))

def evaluate(P,I,Y):
    z = F(0),F(0)
    for p in reversed(P):
        z = add(mul(z,Y),horner(p,I))
    return z

def encoded(P):
    return tuple(((i,j),int(c)) for j,h in enumerate(P) for i,c in enumerate(h) if c)

def chart(H,A,B):
    data = list(map(project,H))
    A,B = b.rational(A,B)
    U = squarefree(times(times(A,B),poly([0,1,-1])))
    exceptional = sturm(U)
    V = [tuple(row[k] for row in data) for k in (0,1)]
    D = [operator(A,B,k) for k in (0,1)]
    factors = [b.split(V[k],D[k]) for k in (0,1)]
    codes = tuple(map(encoded,V[0]))
    need(all(c.denominator==1 for P in V[0] for h in P for c in h))
    rows = set()

    @lru_cache(5000)
    def common(f):
        return sturm(gcd(U,f))

    def count(chain,l,r):
        return changes(chain,l)-changes(chain,r)+int(not at(chain[0],l))

    @lru_cache(5000)
    def outside_poles(h):
        return sturm(squarefree(strip(h,B)[0]))

    def around_pole(l,r):
        collected = []
        for x in (l,r):
            if not at(U,x):
                continue
            missed = []
            for P,Q,h in data:
                if h and count(outside_poles(h),l,r):
                    return False
                missed.append(sign(at(h,x)))
            collected.append(tuple(missed))
            base = {}
            while True:
                try:
                    collected.extend(rc.chart(codes,base))
                    break
                except rc.Missing as error:
                    q = error.args[0]
                    h = [0]*(1+max(i for (i,),a in q))
                    for (i,),a in q:
                        h[i] = a
                    h = poly(h)
                    if count(outside_poles(h),l,r):
                        return False
                    base[q] = sign(at(h,x))
        rows.update(collected)
        return True

    @lru_cache(10000)
    def fixed(P,x,k):
        if not P or not any(at(p,x) for p in P):
            return 0
        u = at(A,x)/at(B,x)
        if u==0:
            need(k==0)
            return sign(at(P[0],x))
        n = 8
        while True:
            Y = local((u,u),n,k)
            if Y is not None:
                z = evaluate(P,(x,x),Y)
                if bounds(z)[0]:
                    return sign(z[0])
            n *= 2

    def sample(x,k):
        if x in (0,1):
            return
        s = tuple(fixed(P,x,k) for P in V[k])
        rows.add(s)
        return s

    def check(l,r,n):
        I = l,r
        num = count(exceptional,l,r)
        if num>1:
            return False
        if num and count(common(B),l,r):
            return around_pole(l,r)
        R = ratio(A,B,I)
        if R is None:
            return False
        Y = local(R,n,0)
        k = 0
        if Y is None:
            k,Y = 1,local(R,n,1)
        if Y is None:
            return False
        def safe(g):
            return bool(bounds(evaluate(g,I,Y))[0])
        if num:
            zero = count(common(A),l,r)
            if zero and k:
                return False
            endpoint = not l or r==1
            signs = []
            for f in V[k]:
                if not f:
                    signs.append(0)
                    continue
                g = f
                while (count(common(g[0]),l,r) if zero else
                       all(not at(p,F(0) if not l else F(1)) for p in g)):
                    g = D[k](g)
                if not safe(g):
                    return False
                signs.append(0 if g!=f else sign(evaluate(g,I,Y)[0]))
            sample(l,k)
            sample(r,k)
            if not endpoint:
                rows.add(tuple(signs))
            return True

        def stable(g):
            if safe(g):
                return True
            for _ in range(4):
                if not fixed(g,l,k) or fixed(g,l,k)!=fixed(g,r,k):
                    break
                g = D[k](g)
                if safe(g):
                    return True
            return False

        hit = [(g,indices) for g,indices in factors[k] if not stable(g)]
        if not hit:
            sample(l,k)
            return True
        if len(hit)>1 or not stable(D[k](hit[0][0])):
            return False
        g,indices = hit[0]
        s = sample(l,k)
        sample(r,k)
        if fixed(g,l,k)!=fixed(g,r,k):
            rows.add(tuple(0 if i in indices else v for i,v in enumerate(s)))
        return True

    stack = [(F(0),F(1),8)]
    while stack:
        l,r,n = stack.pop()
        if check(l,r,n):
            continue
        j = 2
        while True:
            t = l+(r-l)*(F(1,2) if j==2 else F(1,2)+F(1,2*j))
            if at(U,t) and all(not P or any(at(p,t) for p in P) for P in V[0]):
                break
            j += 1
        stack.extend([(t,r,n+2),(l,t,n+2)])
    return tuple(sorted(rows))
```

## phase_adapter.py

```python
"""One rational phase below a real sign tower."""
from functools import lru_cache
from markov import poly,rat,need
import real_charts as r
import phase as ex
import bivariate
import engine

def parse(p):
    need(type(p) is dict and p["kind"]=="rational_phase")
    P = dict(p,kind="real_hidden")
    R = P.pop("phase")
    need(type(R) is list and len(R)==2 and all(type(a) is list for a in R))
    A,B = [poly(map(rat,z)) for z in R]
    bivariate.rational(A,B)
    free,pre,forms,names,costs,answers = r.layout(P)
    need(type(free) is list and len(free)>=3)
    fam,fs = r.parse(free,pre,forms)
    return A,B,fam,fs,len(free)-3,pre,names,costs,answers

def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,IndexError,ValueError,KeyError,ArithmeticError):
        return False

def bounds(p):
    A,B,fam,fs,k,pre,*_ = parse(p)
    return dict(law="rational phase sign chart",polynomials=len(fam),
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
    need(engine.MODULES.get("rational_phase",module) is module)
    engine.MODULES["rational_phase"] = module

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_phase.py

```python
from itertools import product
from math import sin,cos
from random import Random
import phase_adapter as m
import phase
import engine
import real_charts as rc
from markov import poly,ONE,sign

axis = ["t","S","C"]
def signs(forms,A,B):
    p,_ = rc.parse(axis,[],[["=",h,0] for h in forms])
    return set(phase.chart(p,poly(A),poly(B)))

def special():
    around = set(product((-1,0,1),repeat=2))-{(0,0)}
    H = ["S","C","t"]
    full = {(a,b,c) for a,b in around for c in (-1,1)}
    assert signs(H,[0,1],[1])==full|{(0,1,0)}
    assert signs(H,[1],[0,1])==full
    assert signs(H,[0,1],[1,0,1])=={(-1,1,-1),(0,1,0),(1,1,1)}
    # Identity, tangency at the excluded stereographic point, repeated factor.
    H = [["-",["+",["pow","S",2],["pow","C",2]],1],
         ["+","C",1],["pow","S",2],"C"]
    assert signs(H,[1],[0,1])=={(0,0,0,-1),(0,1,0,1),(0,1,1,1),
                               (0,1,1,-1),(0,1,1,0)}
    assert signs([["-","S","t"]],[0,1],[1])=={(-1,),(0,),(1,)}
    # Moving equality on circles near the pole.
    H = [["-","S","t"],"t",["-",["pow","t",2],1]]
    S = signs(H,[1],[0,1])
    assert (0,1,-1) in S and (0,-1,-1) in S
    assert not any(a==0 and b>=0 for a,_,b in S)
    # sin(t) > 0 throughout 3 < t < 31/10.
    H = ["S",["-","t",3],["-",["*",10,"t"],31]]
    assert {a for a,b,c in signs(H,[0,1],[1]) if b>0 and c<0}=={1}

def adapters():
    p = dict(kind="rational_phase",phase=[[1],[0,1]],free=axis,
             prefix=[["exists","x"]],legal=True,
             questions={"s":[[">=","S",0],3],"c":[[">=","C",0],1]},
             accept={"up":["=",["pow","x",2],"S"],"down":["<","S",0]},budget=3)
    r = m.solve(p)
    assert r["answer"] and r["price"]==3 and m.verify(p,r)
    assert not m.verify(p,dict(r,price=1))
    p["free"] = axis+["h"]
    p["legal"] = ["=",["pow","h",2],["pow","S",2]]
    p["accept"] = {"up":[">=","h",0],"down":["<","h",0]}
    assert not m.solve(p)["answer"]
    p["questions"]["h"] = [[">=","h",0],2]
    m.install()
    check = engine.solve(p)
    assert check["answer"] and engine.verify(p,check)

def probes():
    rnd = Random(17)
    count = 0
    for A,B in (([0,1],[1]),([1],[0,1]),([1,-1],[1,0,1])):
        for _ in range(3):
            P = [tuple(((i,j,k),u) for i in range(2)
                       for j,k in ((0,0),(1,0),(0,1)) if (u:=rnd.randrange(-2,3)))
                 for _ in range(2)]
            S = phase.chart(P,poly(A),poly(B))
            for i in range(-80,81):
                x = i/9
                val = lambda C: sum(c*x**i for i,c in enumerate(C))
                if not val(B):
                    continue
                y = val(A)/val(B)
                v = [sum(a*x**i*sin(y)**j*cos(y)**k for (i,j,k),a in p) for p in P]
                if min(map(abs,v))>1e-8:
                    assert tuple(map(sign,v)) in S
                    count += 1
    print(count)

if __name__=="__main__":
    special()
    adapters()
    probes()
    print("ok")
```

