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

## spectra.py

```python
"""Joint real mode multiplicities for rational metric-edge systems."""
from fractions import Fraction as F
from math import comb,lcm
import bivariate as b
import phase,expsigns,real_charts as rc
import engine
from markov import need,rat,ONE,poly,plus,scale,times,deriv

def parse(G):
    need(type(G) is dict and set(G)=={"lengths","boundary"})
    need(type(G["lengths"]) is list and G["lengths"])
    lengths = list(map(rat,G["lengths"]))
    need(min(lengths)>0)
    n = 2*len(lengths)
    rows = G["boundary"]
    need(type(rows) is list and len(rows)==n)
    need(all(type(r) is list and len(r)==2*n for r in rows))
    R = [list(map(rat,r)) for r in rows]
    need(rank(R)==n)
    for u in R:
        for v in R:
            need(sum(u[2*i]*v[2*i+1]-u[2*i+1]*v[2*i] for i in range(n))==0)
    return lengths,R

def rank(A):
    U = [r[:] for r in A]
    h = 0
    for j in range(len(A[0])):
        i = next((i for i in range(h,len(U)) if U[i][j]),None)
        if i is None:
            continue
        U[i],U[h] = U[h],U[i]
        for i in range(h+1,len(U)):
            if U[i][j]:
                x = U[i][j]/U[h][j]
                U[i] = [a-x*b for a,b in zip(U[i],U[h])]
        h += 1
    return h

def zero(G):
    lengths,R = G
    A = []
    for r in R:
        row = []
        for i,h in enumerate(lengths):
            u,v,w,z = r[4*i:4*i+4]
            row += [u+w,w*h-v+z]
        A.append(row)
    return len(A)-rank(A)

def minus(P,Q):
    n = max(len(P),len(Q))
    return b.cut(plus(x,scale(y,-1)) for x,y in zip(P+((),)*(n-len(P)),Q+((),)*(n-len(Q))))

def product(P,Q):
    if not P or not Q:
        return ()
    z = [()]*(len(P)+len(Q)-1)
    for i,x in enumerate(P):
        for j,y in enumerate(Q):
            if x and y:
                z[i+j] = plus(z[i+j],times(x,y))
    return b.cut(z)

def det(A):
    """Fraction-free determinant with row swaps, up to overall sign."""
    last = b.UNIT
    while len(A)>1:
        i = next(i for i,r in enumerate(A) if r[0])
        A[0],A[i] = A[i],A[0]
        h = A[0]
        A = [[b.quotient(minus(product(h[0],a),product(r[0],g)),last)
              for a,g in zip(r[1:],h[1:])] for r in A[1:]]
        last = h[0]
    need(A[0][0])
    return A[0][0]

def secular(G,D,positive):
    lengths,R = G
    M = [[] for r in R]
    for i,l in enumerate(lengths):
        j = int(l*D)
        J = range(2*j+1)
        if positive:
            Z = [F(comb(j,d//2) if d%2==0 else 0) for d in J]
            C = [F(comb(2*j,d)*(-1)**(d//2) if d%2==0 else 0) for d in J]
            S = [F(comb(2*j,d)*(-1)**(d//2) if d%2 else 0) for d in J]
        else:
            Z = [F(2*(d==j)) for d in J]
            C = [F(d in (0,2*j)) for d in J]
            S = [F((d==2*j)-(d==0)) for d in J]
        for r,row in zip(R,M):
            u,v,w,z = r[4*i:4*i+4]
            row.append(b.cut(poly([u*h+w*c,D*z*s*(-1 if positive else 1)])
                             for h,c,s in zip(Z,C,S)))
            row.append(b.cut(poly([w*s,D*(z*c-v*h)]) for h,c,s in zip(Z,C,S)))
    P = det(M)
    infinity = 4*sum(int(l*D) for l in lengths)-len(P)+1 if positive else 0
    derivative = phase.operator(poly([0,1]),ONE,False) if positive else b.operator(poly([0,1]),ONE)
    ladder = []
    while True:
        g = b.bgcd(P,derivative(P))
        h = b.norm(b.quotient(P,g))
        if h==b.UNIT:
            break
        factor = lcm(*(x.denominator for q in h for x in q))
        ladder.append(tuple(scale(q,factor) for q in h))
        P = g
    return ladder,infinity

def lift(h):
    """Return (1+C)^m h(t,S/(1+C)) in polynomial form on the circle."""
    m = len(h)//2
    terms = []
    for k,p in enumerate(h):
        u = b.power(poly([1,-1]),k//2)
        v = b.power(poly([1,1]),m-(k+1)//2)
        for j,a in enumerate(times(u,v)):
            for i,c in enumerate(p):
                if a*c:
                    terms.append(((i,k%2,j),int(a*c)))
    return rc.pack(terms)

def frequencies(H,spans,antipode,D):
    """Distinct positive wave numbers counted per 2*pi, grouped by profile."""
    op = phase.operator(poly([0,1]),ONE,False)
    counts = {}
    for h,ids in b.split(H,op):
        degree = len(h)-1
        if not degree:
            continue
        pattern = tuple(sum(i in ids for i in range(s.start,s.stop)) for s in spans)
        counts[pattern] = counts.get(pattern,0)+degree
    if any(antipode):
        z = tuple(antipode)
        counts[z] = counts.get(z,0)+1
    return [(list(p),str(F(k,D))) for p,k in sorted(counts.items())]

def modes(graphs,crosscheck=False):
    need(type(graphs) is list and graphs)
    G = list(map(parse,graphs))
    D = lcm(*(l.denominator for L,_ in G for l in L))
    out = {"zero":[[zero(g) for g in G]]}
    for positive in (True,False):
        H,spans,at_infinity = [],[],[]
        for g in G:
            ladder,m = secular(g,D,positive)
            spans.append(slice(len(H),len(H)+len(ladder)))
            H.extend(ladder)
            at_infinity.append(m)
        def profile(s):
            return tuple(s[k].count(0) for k in spans)
        if positive:
            freq = frequencies(H,spans,at_infinity,D)
            pos = {tuple(row) for row,w in freq}|{(0,)*len(G)}
            if crosscheck:
                family = list(map(lift,H))+[(((1,0,0),1),),(((0,0,0),1),((0,0,1),1))]
                C = phase.chart(family,poly([0,1]),ONE)
                other = {profile(s) for s in C if s[-2]>0 and s[-1]>0}|{tuple(at_infinity)}
                need(other==pos)
            out.update(positive=sorted(map(list,pos)),density=[list(x) for x in freq])
        else:
            family = list(map(phase.encoded,H))+[(((1,0),1),)]
            C = expsigns.chart(family,poly([0,1]),ONE)
            neg = {profile(s) for s in C if s[-1]>0}
            out["negative"] = sorted(map(list,neg))
    return out

def decide(f,sign,V):
    if type(f) is bool:
        return f
    need(type(f) is list and f)
    op,*args = f
    if op in ("and","or","not"):
        v = [decide(a,sign,V) for a in args]
        if op=="not":
            need(len(v)==1)
            return not v[0]
        return all(v) if op=="and" else any(v)
    if op=="sign":
        need(len(args)==1 and args[0] in ("positive","negative","zero"))
        return args[0]==sign
    need(len(args)==2 and all(type(a) is int and a>=0 for a in args))
    i,j = args
    need(i<len(V))
    if op=="atleast":
        return V[i]>=j
    need(op=="le" and j<len(V))
    return V[i]<=V[j]

def solve(p):
    need(set(p)=={"graphs","tests","accept","legal","budget"})
    out = modes(p["graphs"])
    need(type(p["tests"]) is list and type(p["accept"]) is dict and p["accept"])
    need(all(type(a) is str and a for a in p["accept"]))
    need(all(type(q) is list and len(q)==2 and type(q[1]) is int and q[1]>0
             for q in p["tests"]))
    g = engine.Profile.from_tests([str(i) for i in range(len(p["tests"]))],
            [c for f,c in p["tests"]],sorted(p["accept"]))
    for label in ("positive","negative","zero"):
        for V in out[label]:
            if not decide(p["legal"],label,V):
                continue
            bit = g.worlds+1
            g.worlds |= bit
            for i,(q,c) in enumerate(p["tests"]):
                if decide(q,label,V):
                    g.bits[i] |= bit
            for a,f in p["accept"].items():
                if decide(f,label,V):
                    g.ok[a] |= bit
    return dict(modes=out,pricing=g.report(p["budget"]))

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_spectra.py

```python
from fractions import Fraction as F
from math import lcm
import spectra as s

def line(x,y,length=1):
    return dict(lengths=[length],boundary=[x+[0,0],[0,0]+y])

D,N = [1,0],[0,1]

def robin(a,length=1):
    return line([str(a),1],[str(-a),1],length)

def checked(graphs):
    r = s.modes(graphs,crosscheck=True)
    for i,g in enumerate(graphs):
        rho = sum(row[i]*F(w) for row,w in r["density"])
        assert rho==2*sum(map(F,g["lengths"]))
    return r

def standard():
    loop = dict(lengths=[1],boundary=[[1,0,-1,0],[0,1,0,1]])
    A,B = line(D,D),line(N,N)
    result = checked([A,B,loop])
    assert result==dict(negative=[[0,0,0]],zero=[[0,1,1]],
                        positive=[[0,0,0],[1,1,0],[1,1,2]],
                        density=[[[1,1,0],'1'],[[1,1,2],'1']])
    for a in (F(1),F(1,2),F(3,4)):
        result = checked([A,robin(a),robin(-a),robin(2*a)])
        assert result["negative"]==[[0,0,0,0],[0,0,0,1],[0,1,1,0]]
        assert result["positive"]==[[0,0,0,0],[1,1,1,1]]
        assert result["zero"]==[[0,0,0,0]]
    joined = dict(lengths=["1/2","1/2"],
                  boundary=[[1,0,0,0,0,0,0,0],[0,0,0,0,0,0,1,0],
                            [0,0,1,0,-1,0,0,0],[0,0,0,1,0,1,0,0]])
    assert checked([joined,A])["positive"]==[[0,0],[1,1]]
    p = dict(graphs=[A,B,loop],legal=["atleast",1,1],budget=3,
             tests=[[["atleast",0,1],1],[["atleast",2,2],2]],
             accept={"zero":["sign","zero"],"even":["atleast",2,2],
                     "odd":["and",["sign","positive"],["not",["atleast",2,2]]]})
    r = s.solve(p)
    assert r["pricing"]["minimum_worst_cost"]==3
    print(r)

def mixed():
    # Hand formula: Dirichlet at the left, general Robin at the right.
    A = line(D,[1,1])
    B = line(D,[-2,1])
    C = line(D,[-1,1])
    r = checked([A,B,C])
    assert r["zero"]==[[0,0,1]]
    assert r["negative"]==[[0,0,0],[0,1,0]]
    assert r["positive"]==[[0,0,0],[0,0,1],[0,1,0],[1,0,0]]
    print(r)
    invalid = dict(lengths=[1],boundary=[[1,0,0,0],[0,1,0,0]])
    try:
        checked([invalid])
        assert False
    except ValueError:
        pass

def coupled():
    A = [[3,1,0,1],[1,4,1,0],[0,1,3,1],[1,0,1,4]]
    G = dict(lengths=[1,1],boundary=[
        [x for j,v in enumerate(row) for x in (v,int(i==j))]
        for i,row in enumerate(A)])
    assert checked([G])["density"]==[[[1],"4"]]

def periodic():
    G = [line(D,D,k) for k in (1,2,3)]+[line(D,N,k) for k in (1,2,3)]
    r = checked(G)
    q = 2*lcm(1,2,3)
    X = set()
    for j in range(2*q):
        X.add(tuple(int((2*k*j-q*a)%(2*q)==0) for a in (0,1) for k in (1,2,3)))
    assert sorted(map(list,X))==r["positive"]

if __name__=="__main__":
    standard()
    mixed()
    periodic()
    coupled()
    print("ok")
```

