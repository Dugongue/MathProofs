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

## wave_power.py

```python
"""Sharp wave observation order by a trace in the secular quotient."""
from wave_window import boundary_index
from metric_sensors import Analyzer,parse_probes,endpoints,row,gram,add,weight
from spectra import parse,minus,product
from markov import ONE,F,scale,plus,poly,times,gcd,need
import bivariate as b
import phase,engine

def mul_t(P,a):
    return b.cut(times(h,a) for h in P)

def det(A):
    A = [list(r) for r in A]
    last = b.UNIT
    while len(A)>1:
        i = next((i for i,r in enumerate(A) if r[0]),None)
        if i is None:
            return ()
        A[0],A[i] = A[i],A[0]
        h = A[0]
        A = [[b.quotient(minus(product(h[0],a),product(r[0],g)),last)
              for a,g in zip(r[1:],h[1:])] for r in A[1:]]
        last = h[0]
    return A[0][0]

def norm_terms(M,P):
    """On det M=0, return squared norms of adj M and P adj M."""
    n = len(M)
    Z = gram(M)
    a = ()
    for i in range(n):
        T = [r[:i]+r[i+1:] for j,r in enumerate(Z) if j!=i]
        a = add(a,det(T))
    return a,det(gram(M+[P]))

def itrace(H,A,B):
    """Cramer trace in the basis 1,w,... with homogeneous pseudo-reduction."""
    from math import lcm
    den = lcm(*(x.denominator for P in (A,B,H) for q in P for x in q))
    def clear(P):
        return [[int(x*den) for x in q] for q in P]
    H,A,B = map(clear,(H,A,B))
    d = len(H)-1
    width = max(len(A),len(B))

    def trim(P):
        while P and not P[-1]:
            P.pop()
        return P
    def add(P,Q,s=-1):
        T = P+[0]*max(0,len(Q)-len(P))
        for j,b in enumerate(Q):
            T[j] += s*b
        return trim(T)
    def mult(P,Q):
        if not P or not Q:
            return []
        if len(P)>len(Q):
            P,Q = Q,P
        T = [0]*(len(P)+len(Q)-1)
        for i,a in enumerate(P):
            if a:
                for j,b in enumerate(Q):
                    if b:
                        T[i+j] += a*b
        return T
    def exact(P,Q):
        T = [0]*max(0,len(P)-len(Q)+1)
        while P:
            j = len(P)-len(Q)
            a,e = divmod(P[-1],Q[-1])
            need(j>=0 and not e)
            T[j] = a
            for i,b in enumerate(Q):
                if b:
                    P[j+i] -= a*b
            trim(P)
        return T
    def columns(P):
        V = list(P)+[[]]*(width-len(P))
        for i in reversed(range(d,width)):
            a = V.pop()
            V = [add(mult(y,H[-1]),mult(a,H[j-i+d])) if j>=i-d
                 else mult(y,H[-1]) for j,y in enumerate(V)]
        V += [[]]*(d-len(V))
        cols = [V]
        for _ in range(1,d):
            V = [add(mult(h,H[-1]),mult(V[-1],g))
                 for h,g in zip([[]]+V[:-1],H)]
            cols.append(V)
        return cols
    X,Y = columns(A),columns(B)
    def signed(cols):
        M = [row[:] for row in cols]
        s,last = 1,[1]
        while len(M)>1:
            i = next((i for i,r in enumerate(M) if r[0]),None)
            if i is None:
                return []
            if i:
                M[0],M[i] = M[i],M[0]
                s = -s
            h = M[0]
            M = [[exact(add(mult(h[0],a),mult(r[0],g)),last)
                  for a,g in zip(r[1:],h[1:])] for r in M[1:]]
            last = h[0]
        return [s*x for x in M[0][0]]
    numerator = []
    for j in range(d):
        numerator = add(numerator,signed(Y[:j]+[X[j]]+Y[j+1:]),1)
    return numerator,signed(Y)

def sharp(graph,probe):
    G = parse(graph)
    z = Analyzer(graph,[probe])
    if z.defects((0,),0):
        return None
    n,D = z.n,z.D
    N = 2*n
    J = max(int(D*q) for q in G[0])
    forms = endpoints(G)+parse_probes(G[0],[probe])
    finite,inf = zip(*(row(R,D,n,J) for R in forms))
    M,P = list(finite[:-1]),finite[-1]
    R = boundary_index(graph)["derivative_rank"]
    X = (F(0),)*R+(F(1),)
    scalar = times(X,X)
    Q = det(M)
    need(Q)
    d = phase.operator(poly([0,1]),ONE,False)(Q)
    factors = []
    if len(z.h)>1:
        u,v = norm_terms(M,P)
        Z = b.power(poly([1,0,1]),2*J*(N+1))
        A = mul_t(product(tuple(poly([x]) for x in Z),u),scale(scalar,4))
        B = product(product(d,d),v)
        U,V = itrace(z.h,A,B)
        need(U and V)
        factors.append(len(U)-len(V))
    if z.pi:
        need(len(Q)==2*J*N)
        u,v = norm_terms(list(inf[:-1]),inf[-1])
        need(len(u)==len(v)==1)
        U = times(scale(scalar,4),u[0])
        V = times(times(Q[-1],Q[-1]),v[0])
        factors.append(len(U)-len(V))
    need(factors and all(x%2==0 for x in factors))
    return max(factors)//2

def solve(p):
    need(type(p) is dict and set(p)=={"graph","probes","costs","order"})
    need(type(p["probes"]) is list and type(p["costs"]) is list)
    need(len(p["probes"])==len(p["costs"]) and type(p["order"]) is int)
    need(all(type(c) is int and c>=0 for c in p["costs"]))
    graph = p["graph"]
    window = boundary_index(graph)
    orders = [sharp(graph,P) for P in p["probes"]]
    best = min(((c,i) for i,(c,s) in enumerate(zip(p["costs"],orders))
                if s is not None and s<=p["order"]),default=None)
    return dict(orders=orders,critical=str(2*F(window["length"])),
                critical_slots=max(0,window["index"]),
                selected=None if best is None else best[1],
                price=None if best is None else best[0])

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_power.py

```python
from wave_power import *
from markov import at
from random import Random

def graph(a,b):
    return dict(lengths=[1],boundary=[a+[0,0],[0,0]+b])
D,N = [1,0],[0,1]
x = [[0,0,1,0]]
y = [[0,0,0,1]]
m = [[0,"1/2",1,1]]

def models():
    for g,expected in [(graph(D,D),[None,-1,0]),(graph(N,N),[0,None,0]),
                       (graph(D,N),[None,-1,-1]),(graph([1,1],[1,1]),[0,0,0])]:
        r = solve(dict(graph=g,probes=[x,y,m],costs=[1,2,3],order=0))
        assert r["orders"]==expected
    p = dict(graph=graph([1,1],[2,1]),probes=[x,x+[[0,1,-1,0]]],costs=[5,1],order=1)
    r = solve(p)
    print(r)
    assert r["orders"]==[0,2] and r["price"]==5
    assert solve(dict(p,order=2))["price"]==1
    n = 2
    graph2 = dict(lengths=[1]*n,boundary=[
        [x for j in range(2*n) for x in (int(i==j)*(i//2+1),int(i==j))]
        for i in range(2*n)])
    assert sharp(graph2,[[i,0,1,0] for i in range(n)])==1

def algebra():
    rng = Random(56)
    for d in range(1,5):
        H = b.UNIT
        # Roots w=j*t+1.
        for j in range(1,d+1):
            H = product(H,(poly([-1,-j]),ONE))
        for _ in range(4):
            A = tuple(poly([rng.randrange(-3,4),rng.randrange(-3,4)]) for i in range(7))
            B = (poly([1,0,1]),(),poly([1]))
            u,v = itrace(H,A,B)
            for t in range(1,6):
                val = lambda P,w: sum(at(h,t)*w**i for i,h in enumerate(P))
                want = sum(val(A,j*t+1)/val(B,j*t+1) for j in range(1,d+1))
                assert at(u,t)==want*at(v,t) and at(v,t)

if __name__=="__main__":
    models()
    algebra()
    print("ok")
```

