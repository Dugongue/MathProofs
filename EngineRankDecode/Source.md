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

## rank_decode.py

```python
"""Exact Hermitian and real symmetric rank decoder on intensity curves."""
from fractions import Fraction as F
from itertools import combinations
from math import comb
from rank_curve import design,Model,Span,independent,mul,engine,need

ZERO = (F(0),F(0))

def add(a,b):
    return (a[0]+b[0],a[1]+b[1])

def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])

def conj(a):
    return (a[0],-a[1])

def divide(a,b):
    t = b[0]**2+b[1]**2
    x,y = mul(a,conj(b))
    return (F(x,t),F(y,t))

def apply(B,v):
    result = []
    for row in B:
        b = ZERO
        for x,y in zip(row,v):
            b = add(b,mul(x,y))
        result.append(b)
    return result

def pair(u,v):
    a = ZERO
    for x,y in zip(u,v):
        a = add(a,mul(conj(x),y))
    return a

def coordinates(m):
    return [(i,i,0) for i in range(m.n)]+[(i,j,d) for i,j in combinations(range(m.n),2)
                                          for d in range(1+m.C)]

def matrix(n,I,x):
    M = [[ZERO]*n for _ in range(n)]
    for (i,j,d),a in zip(I,x):
        M[i][j] = add(M[i][j],(0,a) if d else (a,0))
        M[j][i] = conj(M[i][j])
    return M

def row(I,z):
    return [mul(conj(z[i]),z[j])[d]*(1 if i==j else (-2 if d else 2)) for i,j,d in I]

def pivots(A,order):
    B = {}
    for x in A:
        v = list(map(F,x))
        for j,y in B.items():
            if v[j]:
                v = [a-v[j]*b for a,b in zip(v,y)]
        j = next((i for i in order if v[i]),None)
        if j is None:
            if v[-1]:
                return None
        else:
            B[j] = [a/v[j] for a in v]
    return B

def linear(A,n,unique=True):
    B = pivots(A,range(n))
    if B is None:
        return None
    need(not unique or len(B)==n)
    x = [F(0)]*n
    for j in reversed(list(B)):
        x[j] = B[j][-1]-sum(a*b for a,b in zip(B[j],x))
    return x

def residual(M,used):
    R = [list(row) for row in M]
    for i,j in used:
        v = R[i]
        need(v[j])
        for a,u in enumerate(R):
            if u[j]:
                c = divide(u[j],v[j])
                R[a] = [sub(x,mul(c,y)) for x,y in zip(u,v)]
    return R

def supports(pairs,cost):
    if not pairs:
        yield ()
        return
    a,b = pairs[0]
    yield from supports(pairs[1:],cost)
    w = 1+(a!=b)
    if cost>=w:
        for s in supports(pairs[1:],cost-w):
            yield ((a,b),)+s

def locator(y,r):
    # Solve for a monic annihilator of degree r, allowing extra roots.
    eq = []
    for t in range(r):
        a,b = [],[]
        for u,v in y[t:t+r]:
            a += [u,-v]
            b += [v,u]
        eq.append(a+[-y[t+r][0]])
        eq.append(b+[-y[t+r][1]])
    v = linear(eq,2*r,False)
    if v is not None:
        return list(zip(v[::2],v[1::2]))+[(1,0)]

def complex_support(m,I,s,pos,pairs,R,x,equations,r):
    # Solve just the current equations with arbitrary free coordinates.
    eq = [[v[j] for j in pos]+[v[-1]-sum(a*b for a,b in zip(x,v))] for v in equations]
    guess = linear(eq,len(pos),False)
    if guess is None:
        return
    v = list(x)
    for j,a in zip(pos,guess):
        v[j] = a
    M = matrix(m.n,I,v)
    p = 2*m.k
    xi = [(1,0)]
    g = (F(3,5),F(4,5))
    step = (1,0)
    for _ in range(p):
        step = mul(step,g)
    for j in range(1,m.n):
        xi.append(mul(xi[-1],step))
    y = [ZERO]*p
    covered = []
    for j in range(m.n):
        i = s-j
        if not 0<=i<m.n:
            continue
        a = M[i][j]
        if (min(i,j),max(i,j)) in pairs:
            a = add(a,R[i][j])
        else:
            covered.append(j)
        for l in range(p):
            a = mul(a,xi[j])
            y[l] = add(y[l],a)
    for j in covered:
        y = [sub(b,mul(xi[j],a)) for a,b in zip(y,y[1:])]
    need(len(y)>=2*r)
    poly = locator(y,r)
    if poly is None:
        return
    def root(t):
        a = ZERO
        for c in reversed(poly):
            a = add(mul(t,a),c)
        return a==ZERO
    indices = {j for j,t in enumerate(xi) if root(t)}
    yield tuple((i,j) for i,j in pairs if i in indices and j in indices)

def decode(m,I,rows):
    n = m.n
    weight = [i+j for i,j,d in I]
    order = sorted(range(m.N),key=weight.__getitem__,reverse=True)
    B = pivots(rows,order)
    if B is None:
        return None
    x = [F(0)]*m.N
    used = []
    for s in range(2*n-1):
        equations = [v for j,v in B.items() if weight[j]==s]
        prev = {i for i,j in used}
        pos = [l for l,w in enumerate(weight) if w==s]
        pairs = [(i,j) for i,j,d in I if not d and i+j==s and i not in prev and j not in prev]
        R = residual(matrix(n,I,x),used)
        remaining = m.k-len(used)
        choices = (complex_support(m,I,s,pos,pairs,R,x,equations,remaining)
                   if m.C else supports(pairs,remaining))
        for S in choices:
            fixed = set(pairs)-set(S)
            y = list(x)
            free = []
            for l in pos:
                i,j,d = I[l]
                if (i,j) in fixed:
                    y[l] = -R[i][j][d]
                else:
                    free.append(l)
            system = [[v[j] for j in free]+[v[-1]-sum(a*b for a,b in zip(v,y))]
                      for v in equations]
            z = linear(system,len(free))
            if z is not None:
                for l,t in zip(free,z):
                    y[l] = t
                x = y
                break
        else:
            return None
        M = matrix(n,I,x)
        for i,j in pairs:
            if add(R[i][j],M[i][j])!=ZERO:
                used.append((i,j))
                if i!=j:
                    used.append((j,i))
        need(len(used)<=m.k)
    return x

def prepare(m,d):
    z = design(Model(m.n,m.k,m.C,False),d)
    if not m.T:
        return z,None
    # Reproduce the protected trace transformation, keeping its inverse.
    g = Span(2*m.n)
    basis = []
    for v in z:
        if g.insert([x for u in v for x in u]):
            need(g.insert([x for a,b in v for x in (-b,a)]))
            basis.append(v)
        if len(basis)==m.n:
            break
    def convert(v):
        y = g.coords([x for u in v for x in u])
        return [list(y[j:j+2]) for j in range(0,len(y),2)]
    raw = list(map(convert,z[1:]))
    h = len(z)-d
    for w in range(1,comb(len(raw),h-1)+2):
        actual = [[v[0]]+[[w*a,w*b] for a,b in v[1:]] for v in raw]
        rows = list(map(m.row,actual))
        if all(independent(m.fixed+S) for S in combinations(rows,h-1)):
            cols = [[(F(a,r),F(b,r)) for a,b in v] for v,r in zip(basis,[1]+[w]*(m.n-1))]
            return actual,cols
    raise ArithmeticError("trace transformation")

def recover(m,d,errors,values):
    probes,cols = prepare(m,d)
    need(type(values) is list and len(values)==len(probes))
    need(sum(t is None for t in values)<=d-2*errors)
    I = coordinates(m)
    fixed = []
    if cols:
        probes = [apply(list(zip(*cols)),v) for v in probes]
        fixed = [[sum(c) for c in zip(*(row(I,v) for v in cols))]+[F(1)]]
    A = {}
    for i,(v,t) in enumerate(zip(probes,values)):
        if t is not None:
            need(type(t) in (int,str))
            A[i] = row(I,v)+[F(t)]
    for omit in combinations(A,errors):
        x = decode(m,I,fixed+[v for i,v in A.items() if i not in omit])
        if x is None:
            continue
        wrong = [i for i,v in A.items() if sum(a*b for a,b in zip(x,v))!=v[-1]]
        if len(wrong)>errors:
            continue
        H = matrix(m.n,I,x)
        if cols:
            H = [[pair(u,apply(H,v)) for v in cols] for u in cols]
        return dict(answer=True,matrix=[[[str(a),str(b)] for a,b in v] for v in H],
                    mismatches=wrong)
    return dict(answer=False)

def solve(p):
    need(type(p) is dict and set(p)=={"kind","n","rank","complex","trace","errors","erasures","values"})
    need(p["kind"]=="rank_decode")
    need(all(type(p[x]) is int and p[x]>=0 for x in ("errors","erasures")))
    m = Model(p["n"],p["rank"],p["complex"],p["trace"])
    return recover(m,2*p["errors"]+p["erasures"],p["errors"],p["values"])

def recognizes(p):
    try:
        solve(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def bounds(p):
    return dict(law="anti-diagonal decoding",dimension=p["n"])

def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError):
        return False

def install():
    import sys
    mod = sys.modules[__name__]
    need(engine.MODULES.get("rank_decode",mod) is mod)
    engine.MODULES["rank_decode"] = mod

if __name__=="__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_decode.py

```python
from rank_decode import *
from random import Random

def tests():
    install()
    rng = Random(63)
    count = 0
    for n,k in [(2,1),(3,1),(4,2),(5,2),(6,3)]:
        for C in (False,True):
            for T in (False,True):
                m = Model(n,k,C,T)
                a = int(n<=3)
                b = int(n<=4)
                z,cols = prepare(m,2*a+b)
                assert z==design(m,2*a+b)
                for j in range(3):
                    X = [[(rng.randint(-2,2),C*rng.randint(-2,2)) for _ in range(k)] for _ in range(n)]
                    if j==0:
                        X = [[(int(i==n-1 and l==0),0) for l in range(k)] for i in range(n)]
                    H = [[pair(x,y) for y in X] for x in X]
                    if T:
                        tr = sum(H[i][i][0] for i in range(n))
                        H = [[divide(x,(tr,0)) for x in r] for r in H]
                    Y = [str(pair(v,apply(H,v))[0]) for v in z]
                    if a:
                        Y[0] = str(F(Y[0])+5)
                    if b:
                        Y[-1] = None
                    p = dict(kind="rank_decode",n=n,rank=k,complex=C,trace=T,errors=a,erasures=b,values=Y)
                    u = solve(p)
                    assert u["answer"] and u["matrix"]==[[list(map(str,x)) for x in r] for r in H],p
                    assert u["mismatches"]==([0] if a else [])
                    if n==2 and j==1 and C and T:
                        print(p,u)
                        w = engine.solve(p)
                        assert w["answer"] and engine.verify(p,w)
                    count += 1
                print(n,k,C,T)
    print(count,"retrievals")
    # Zero diagonal and only off-diagonal pivots, including paired pivots.
    for C in (False,True):
        m = Model(6,3,C,False)
        z = design(m,0)
        A = [[ZERO]*6 for _ in range(6)]
        A[1][3] = (0,2) if C else (2,0)
        A[3][1] = conj(A[1][3])
        A[2][2] = (-3,0)
        A[3][3] = (5,0)
        Y = [str(pair(v,apply(A,v))[0]) for v in z]
        assert recover(m,0,0,Y)["matrix"]==[[list(map(str,x)) for x in r] for r in A]
    assert not recover(Model(2,1,False,True),0,0,["0","0"])["answer"]

if __name__=="__main__":
    tests()
```

