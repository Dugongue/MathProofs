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

## surds.py

```python
"""Exact rational linear combinations of square roots."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

def sqrtq(x):
    p,q = isqrt(x.numerator),isqrt(x.denominator)
    return F(p,q) if p*p==x.numerator and q*q==x.denominator else None

def sign_table(d,P):
    """P[mask] multiplies the product of the indicated square roots."""
    if not d:
        return int(P[0]>0)-int(P[0]<0)
    k = len(P)//2
    A,B = P[:k],P[k:]
    a,b = sign_table(d[:-1],A),sign_table(d[:-1],B)
    if not a or not b or a==b:
        return a or b
    Z = [F(0)]*k
    for T,m in [(A,1),(B,-d[-1])]:
        for i,x in enumerate(T):
            if not x:
                continue
            for j,y in enumerate(T):
                if y:
                    z = m*x*y
                    for s,w in enumerate(d[:-1]):
                        if (i & j) >> s & 1:
                            z *= w
                    Z[i^j] += z
    return a*sign_table(d[:-1],Z)

@lru_cache(50000)
def sign(terms):
    c = dict(terms)
    D = tuple(x for x in c if x!=1)
    P = [F(0)]*(1<<len(D))
    P[0] = c.get(F(1),F(0))
    for j,d in enumerate(D):
        P[1<<j] = c[d]
    return sign_table(D,P)

class S:
    def __init__(self,terms):
        T = {}
        for d,a in sorted(terms):
            if not a or not d:
                continue
            r = sqrtq(d)
            if r is not None:
                d,a = F(1),a*r
            if d in T:
                T[d] += a
                continue
            for e in T:
                r = sqrtq(d/e)
                if r is not None:
                    T[e] += a*r
                    break
            else:
                T[d] = a
        self.t = tuple(sorted((d,a) for d,a in T.items() if a))
    def __add__(self,b):
        return S(self.t+b.t)
    def __sub__(self,b):
        return self + b.scaled(-1)
    def scaled(self,c):
        return S([(d,a*c) for d,a in self.t])
    def __lt__(self,b):
        return sign((self-b).t)<0
    def __le__(self,b):
        return sign((self-b).t)<=0
    def __eq__(self,b):
        return isinstance(b,S) and sign((self-b).t)==0
    def dump(self):
        return [[str(a),str(d)] for d,a in self.t]

def num(a):
    return S([(F(1),F(a))])

def root(d):
    if d<0:
        raise ValueError("negative radicand")
    return S([(F(d),F(1))])
```

## hilbert.py

```python
"""Minimax recovery on a Hilbert ball with arbitrary finite Gram data."""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
import engine
from surds import S,num,root

def need(ok):
    if not ok:
        raise ValueError("invalid or empty Hilbert instance")

def rat(v):
    need(type(v) in (int,str))
    return F(v)

def dot(a,b):
    return sum((x*y for x,y in zip(a,b)),F(0))

def mv(A,x):
    return tuple(dot(r,x) for r in A)

def add(a,b,k):
    return tuple(x+k*y for x,y in zip(a,b))

def inverse(A):
    n = len(A)
    T = [list(row)+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        if not T[j][j]:
            return None
        T[j] = [a/T[j][j] for a in T[j]]
        for i in range(n):
            if i!=j:
                T[i] = add(T[i],T[j],-T[i][j])
    return [r[n:] for r in T]

def psd(A):
    need(all(A[i][j]==A[j][i] for i in range(len(A)) for j in range(i)))
    while A:
        h = A[0][0]
        need(h>=0)
        if not h:
            need(not any(A[0]))
            A = [r[1:] for r in A[1:]]
        else:
            A = [add(r[1:],A[0][1:],-r[0]/h) for r in A[1:]]

class Ball:
    def __init__(self,p):
        need(type(p) is dict and set(p)=={"gram","square","constraints","tests","outputs","budget"})
        G = p["gram"]
        need(type(G) is list and G)
        n = self.n = len(G)
        def vec(x):
            need(type(x) is list and len(x)==n)
            return tuple(map(rat,x))
        self.G = [vec(r) for r in G]
        psd(self.G)
        self.square = rat(p["square"])
        need(self.square>=0)
        def half(row):
            need(type(row) is list and len(row)==3 and type(row[2]) is bool)
            return vec(row[0]),rat(row[1]),row[2]
        need(all(type(p[k]) is list for k in ["constraints","outputs","tests"]))
        self.constraints = list(map(half,p["constraints"]))
        self.outputs = list(map(vec,p["outputs"]))
        need(self.outputs and type(p["budget"]) is int and p["budget"]>=0)
        self.tests,self.cost = [],[]
        for test in p["tests"]:
            need(type(test) is list and len(test)==4)
            a,b,error,c = test
            need(type(c) is int and c>0)
            a,b,error = vec(a),rat(b),rat(error)
            need(error>=0)
            self.tests.append(((tuple(-x for x in a),error-b,True),(a,b+error,False)))
            self.cost.append(c)
        self.projector = lru_cache(None)(self.face)

    def face(self,equalities):
        V = [a for a,b in equalities]
        U = [mv(self.G,a) for a in V]
        K = inverse([[dot(a,u) for a in V] for u in U])
        if K is None:
            return None
        def combine(z):
            weights = mv(K,z)
            return tuple(sum((v[i]*c for v,c in zip(V,weights)),F(0)) for i in range(self.n))
        x = combine([b for a,b in equalities])
        gx = mv(self.G,x)
        left = self.square-dot(gx,x)
        if left<0:
            return None
        @lru_cache(None)
        def direction(y):
            d = add(y,combine([dot(y,u) for u in U]),-1)
            gd = mv(self.G,d)
            h = dot(gd,d)
            if not h or not left:
                return gx,gd,F(0)
            return gx,gd,left/h
        return direction

    def box(self,word):
        H = self.constraints+[row[bit] for row,bit in zip(self.tests,word)]
        targets = self.outputs+[a for a,b,strict in H if strict]
        minimum = {}
        maximum = {}
        for k in range(min(self.n,len(H))+1):
            for I in combinations(H,k):
                P = self.projector(tuple((a,b) for a,b,_ in I))
                if P is None:
                    continue
                for y in targets:
                    base,d,r = P(y)
                    for s in (-1,1):
                        def value(a):
                            return num(dot(a,base))+root(r).scaled(s*dot(a,d))
                        if all(value(a)<=num(b) for a,b,_ in H):
                            z = value(y)
                            if y not in minimum or z<minimum[y]:
                                minimum[y] = z
                            if y not in maximum or maximum[y]<z:
                                maximum[y] = z
        if not minimum or any(strict and not minimum[a]<num(b) for a,b,strict in H):
            return None
        return [(minimum[y],maximum[y]) for y in self.outputs]

class Boxes(engine.Profile):
    def common(self,mask):
        interval = [(min(a for a,b in row),max(b for a,b in row))
                    for row in zip(*(box for i,(_,box) in enumerate(self.cells) if mask>>i&1))]
        if any(self.width < b-a for a,b in interval):
            return None
        point = [(a+b).scaled(F(1,2)) for a,b in interval]
        key = engine.canonical([x.dump() for x in point])
        if key not in self.ok:
            r = self.width.scaled(F(1,2))
            self.ok[key] = sum(1<<i for i,(_,box) in enumerate(self.cells)
                if all(x-r<=a and b<=x+r for (a,b),x in zip(box,point)))
        return key

def plan(cells,cost,budget):
    floor = max(b-a for _,box in cells for a,b in box)
    choices = [b-a for _,X in cells for _,Y in cells
               for (a,_),(_,b) in zip(X,Y) if floor<=b-a]
    choices.sort()
    D = [z for i,z in enumerate(choices) if not i or not z==choices[i-1]]
    def quote(width):
        G = Boxes.from_tests([str(i) for i in range(len(cost))],cost,[])
        G.width,G.cells = width,cells
        G.worlds = (1<<len(cells))-1
        G.bits = [sum(1<<i for i,(w,_) in enumerate(cells) if w[j]) for j in range(len(cost))]
        price,T = G.optimize()
        need(G.check_plan(T,G.worlds)==price)
        return price,T
    low,high = -1,len(D)-1
    while low+1<high:
        j = (low+high)//2
        if quote(D[j])[0]<=budget:
            high = j
        else:
            low = j
    price,tree = quote(D[high])
    return dict(error=D[high].scaled(F(1,2)).dump(),price=price,plan=tree,
                reachable=len(cells))

def solve(p):
    X = Ball(p)
    cells = []
    for word in product((0,1),repeat=len(X.tests)):
        box = X.box(word)
        if box is not None:
            cells.append((word,box))
    need(cells)
    return plan(cells,X.cost,p["budget"])

def bridge(points):
    """Gram matrix of point observations followed by integration."""
    xs = list(map(rat,points))
    need(all(0<=x<=1 for x in xs))
    A = [[min(x,y)-x*y for y in xs]+[x*(1-x)/2] for x in xs]
    return [list(map(str,row)) for row in A+[[x*(1-x)/2 for x in xs]+[F(1,12)]]]

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_hilbert.py

```python
import random
from fractions import Fraction as F
from itertools import combinations
from hilbert import solve,Ball,bridge
from surds import S,num,root

def unpack(L):
    return S([(F(b),F(a)) for a,b in L])

def examples():
    gram = bridge(["1/2"])
    p = dict(gram=gram,square=1,tests=[[[1,0],w,0,1] for w in ["-1/4",0,"1/4"]],
             constraints=[],outputs=[[0,1]],budget=2)
    r = solve(p)
    value = unpack(r["error"])
    assert value==num(F(1,8))+root(3).scaled(F(1,24))
    for pair in combinations(p["tests"],2):
        assert value < unpack(solve(dict(p,tests=list(pair)))["error"])
    print(r)
    p = dict(gram=[[1,1],[1,1]],square=1,tests=[[[0,1],1,0,1]],
             constraints=[],outputs=[[1,0],[1,-1]],budget=1)
    r = solve(p)
    assert r["reachable"]==1 and r["price"]==0 and unpack(r["error"])==num(1)
    p["tests"] = [[[1,0],0,"1/4",1]]
    assert unpack(solve(p)["error"])==num(F(5,8))
    p["constraints"] = [[[-1,0],-1,False]]
    assert unpack(solve(p)["error"])==num(0)
    p["constraints"][0][2] = True
    try:
        solve(p)
        assert False
    except ValueError:
        pass
    p["constraints"] = [[[1,0],0,False],[[-1,0],0,True]]
    assert Ball(p).box((1,)) is None

def line():
    rng = random.Random(30)
    for _ in range(40):
        a = rng.randint(1,4)
        b = rng.randint(-4,4)
        k = [F(rng.randint(-4,4),4) for j in range(3)]
        p = dict(gram=[[a*a,a*b],[a*b,b*b]],square=1,
                 tests=[[[1,0],str(q*a),0,1] for q in k],
                 constraints=[],outputs=[[0,1]],budget=2)
        cut = sorted(set(k+[-1,1]))
        e = abs(b)*max(y-x for x,y in zip(cut,cut[1:]))/F(2)
        assert unpack(solve(p)["error"])==num(e)
    for _ in range(40):
        v = [F(rng.randint(1,15)) for _ in range(4)]
        a,b,c,d = v
        assert (root(a)+root(b) < root(c)+root(d)) == (
            float(a)**0.5+float(b)**0.5 < float(c)**0.5+float(d)**0.5-1e-10)
    assert root(12)==root(3).scaled(2)
    assert root(2)+root(3)<root(10)

if __name__=="__main__":
    examples()
    line()
    print("ok")
```

