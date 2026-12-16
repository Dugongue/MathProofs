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

## metric_sensors.py

```python
"""Positive-energy probes on rational metric edges."""
from fractions import Fraction as F
from math import comb,lcm
from itertools import combinations
from functools import lru_cache
import spectra as sp
import phase,bivariate as b,engine
from markov import need,rat,poly,ONE,scale,plus

def powers(j):
    C = poly([comb(2*j,k)*(-1)**(k//2) if k%2==0 else 0 for k in range(2*j+1)])
    S = poly([comb(2*j,k)*(-1)**(k//2) if k%2 else 0 for k in range(2*j+1)])
    return C,S

def add(P,Q):
    return sp.minus(P,tuple(scale(h,-1) for h in Q))

def weight(P,a):
    return b.cut(scale(h,a) for h in P)

def gram(A):
    def inner(u,v):
        y = ()
        for x,z in zip(u,v):
            y = add(y,sp.product(x,z))
        return y
    cols = list(zip(*A))
    return [[inner(u,v) for u in cols] for v in cols]

def parse_probes(L,probes):
    need(type(probes) is list)
    out = []
    for row in probes:
        need(type(row) is list)
        terms = []
        for entry in row:
            need(type(entry) is list and len(entry)==4)
            i,x,v,d = entry
            x = rat(x)
            need(type(i) is int and 0<=i<len(L) and 0<=x<=L[i])
            terms.append((i,x,rat(v),rat(d)))
        out.append(terms)
    return out

def endpoints(G):
    L,R = G
    return [[(i,x,v,d) for i,l in enumerate(L)
             for x,v,d in [(F(0),r[4*i],-r[4*i+1]),(l,r[4*i+2],r[4*i+3])]]
             for r in R]

def row(forms,D,n,J=None):
    """Return cleared half-angle row and direct antipodal row."""
    M = [()]*(2*n)
    U = [()]*(2*n)
    if J is None:
        J = max([0]+[int(D*x) for _,x,v,d in forms])
    for i,x,v,d in forms:
        j = int(D*x)
        C,S = powers(j)
        extra = b.power(poly([1,0,1]),J-j)
        for k,(P,Q) in enumerate(((C,scale(S,-1)),(S,C))):
            h = b.times(P,extra)
            z = b.times(Q,extra)
            T = b.cut(poly([v*(h[m] if m<len(h) else 0),
                            D*d*(z[m] if m<len(z) else 0)])
                      for m in range(max(len(h),len(z))))
            idx = 2*i+k
            M[idx] = add(M[idx],T)
            U[idx] = plus(U[idx],scale(poly([v,0] if k==0 else [0,D*d]),(-1)**j))
    return M,[(g,) if g else () for g in U]

def full_at_infinity(A):
    n = len(A[0])
    return any(sp.rank([[b.at(h[0],F(t)) if h else F(0) for h in r] for r in A])==n
               for t in range(1,n+2))

class Analyzer:
    def __init__(self,graph,probes):
        G = sp.parse(graph)
        n = len(G[0])
        R = parse_probes(G[0],probes)
        D = lcm(*(x.denominator for L in endpoints(G)+R for _,x,v,d in L))
        self.D,self.n = D,n
        self.base = [row(L,D,n) for L in endpoints(G)]
        J = max([0]+[int(D*x) for L in R for _,x,v,d in L])
        self.rows = [row(L,D,n,J) for L in R]
        chain,atpi = sp.secular(G,D,True)
        self.h = chain[0] if chain else b.UNIT
        self.pi = bool(atpi)
        groups = sp.frequencies(chain,[slice(0,len(chain))],[atpi],D)
        self.mu = max(p[0] for p,w in groups)
        self.classes = sum(int(F(w)*D) for p,w in groups)
        self.bad = lru_cache(None)(lambda S:self.blind([self.rows[i] for i in S]))

    def blind(self,extra):
        X,Y = zip(*(self.base+extra))
        h = b.bgcd(self.h,sp.det(gram(X)))
        return h,self.pi and not full_at_infinity(Y)

    def defects(self,S,d):
        H,missing = b.UNIT,False
        for sub in combinations(S,max(0,len(S)-d)):
            g,m = self.bad(sub)
            H = sp.product(H,b.quotient(g,b.bgcd(g,H)))
            missing |= m
        return F(len(H)-1+int(missing),self.D)

    def synthesize(self,d):
        need(type(d) is int and d>=0)
        r = len(self.rows)
        if self.defects(tuple(range(r)),0):
            return None
        n = self.mu+d
        limit = (r-1)*self.classes*sum(comb(n-1,j) for j in range(self.mu))
        def combine(a):
            def entry(v):
                out = ()
                for i,h in enumerate(v):
                    out = add(out,weight(h,a**i))
                return out
            return tuple([entry(col) for col in zip(*rows)] for rows in zip(*self.rows))
        @lru_cache(None)
        def ok(points):
            h,z = self.blind([combine(a) for a in points])
            return len(h)==1 and not z
        if self.mu==1:
            a = next(a for a in range(limit+1) if ok((a,)))
            return [[a**j for j in range(r)]]*n
        for pts in combinations(range(limit+1),n):
            if all(ok(S) for S in combinations(pts,self.mu)):
                return [[a**j for j in range(r)] for a in pts]
        raise ArithmeticError("failed finite grid")

def solve(p):
    need(type(p) is dict and set(p)=={"graph","probes","costs","errors","erasures","budget"})
    need(all(type(p[k]) is int and p[k]>=0 for k in ("errors","erasures","budget")))
    d = 2*p["errors"]+p["erasures"]
    Z = Analyzer(p["graph"],p["probes"])
    c = p["costs"]
    n = len(Z.rows)
    need(type(c) is list and len(c)==n and all(type(x) is int and x>0 for x in c))
    allslots = tuple(range(n))
    failure = Z.defects(allslots,d)
    info = dict(maximum_multiplicity=Z.mu,full_failure_density=str(failure))
    if failure:
        return dict(info,possible=False)
    # Maximal bad sets suffice to characterize every good subset.
    bad = []
    for k in reversed(range(n)):
        for S in combinations(allslots,k):
            if any(set(S)<=set(C) for C in bad):
                continue
            if Z.defects(S,d):
                bad.append(S)
    G = engine.Profile.from_tests(list(map(str,allslots)),c,["clear","obstruction"])
    G.ok["clear"] = G.worlds = 1
    for j,S in enumerate(bad):
        mask = 1<<(j+1)
        G.worlds |= mask
        G.ok["obstruction"] |= mask
        for i in allslots:
            if i not in S:
                G.bits[i] |= mask
    v,T = G.optimize()
    need(G.check_plan(T,G.worlds)==v)
    selected = []
    while "ask" in T:
        selected.append(int(T["ask"]))
        T = T["false"]
    need(not Z.defects(tuple(sorted(selected)),d))
    return dict(info,possible=True,selected=selected,price=v,affordable=v<=p["budget"],
                maximal_bad=[list(S) for S in bad])

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_sensors.py

```python
from metric_sensors import *
from itertools import combinations
from math import lcm

line = dict(lengths=[1],boundary=[[1,0,0,0],[0,0,1,0]])
loop = dict(lengths=[1],boundary=[[1,0,-1,0],[0,1,0,1]])
def test(G,P,c,e=0,a=0):
    return solve(dict(graph=G,probes=P,costs=c,budget=10,errors=e,erasures=a))

def physical(P,Q):
    return [[[i,x,str(w*F(v)),str(w*F(d))]
             for row,w in zip(P,V) for i,x,v,d in row] for V in Q]

def checks():
    x,y = [[0,"1/2",1,0]],[[0,"1/2",0,1]]
    u,v = [[0,0,1,0]],[[0,0,0,1]]
    r = test(line,[x,y,v],[2,3,6])
    assert r["price"]==5
    assert test(line,[x,y,v],[2,3,6],a=1)["price"]==11
    assert test(line,[x,x,x,y,y,y],[2,2,2,3,3,3],e=1)["price"]==15
    assert not test(line,[x,y,v],[2,3,6],e=1)["possible"]
    assert test(line,[x],[1])["full_failure_density"]=="1"
    assert test(loop,[u,v,x,y],[1,2,3,4])["price"]==3
    for G in (line,loop):
        P = [x,v,y,u]
        z = Analyzer(G,P)
        Q = z.synthesize(2)
        print(Q)
        assert len(Q)==z.mu+2
        expanded = physical(P,Q)
        z2 = Analyzer(G,expanded)
        assert not z2.defects(tuple(range(len(Q))),2)
    # Distinct sites and powers of two at the Dirichlet frequencies.
    P = [[[0,str(F(1,k)),1,0]] for k in (2,3,4)]
    z = Analyzer(line,P)
    assert z.synthesize(0) is None
    for d in range(3):
        for S in combinations(range(len(P)),d+1):
            den = lcm(*(2+i for i in S))
            assert z.defects(S,0)==F(2,den)
    # Robin boundary data still give one-dimensional eigenspaces.
    robin = dict(lengths=[1],boundary=[[1,1,0,0],[0,0,-2,1]])
    assert test(robin,[u],[3])["price"]==3

if __name__=="__main__":
    checks()
    print("ok")
```

