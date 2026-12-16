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

## moments.py

```python
"""Priced tests for polynomial families of real matrix moment problems."""
from fractions import Fraction as F
import engine
from markov import need,rat,poly,at,sign,ONE,times,plus,scale,decompose

def polynomial(z):
    if type(z) is list:
        return poly(map(rat,z))
    return poly([rat(z)])

def matrix(R,q):
    need(type(R) is list and len(R)==q)
    need(all(type(row) is list and len(row)==q for row in R))
    A = [[polynomial(x) for x in row] for row in R]
    need(all(A[i][j]==A[j][i] for i in range(q) for j in range(i)))
    return A

def psum(seq):
    z = ()
    for f in seq:
        z = plus(z,f)
    return z

def coefficients(A):
    """Nonconstant coefficients of det(I+zA) by the adjugate recurrence."""
    n = len(A)
    B = [[ONE if i==j else () for j in range(n)] for i in range(n)]
    out = []
    for k in range(1,n+1):
        C = [[psum(times(v,w) for v,w in zip(row,col) if v and w)
              for col in zip(*B)] for row in A]
        e = scale(psum(C[i][i] for i in range(n)),F(1,k))
        out.append(e)
        B = [[plus(e if i==j else (),scale(C[i][j],-1))
              for j in range(n)] for i in range(n)]
    return out

def forms(M):
    d,q = len(M)-1,len(M[0])
    def entry(i,j,h):
        return M[i//q+j//q+h][i%q][j%q]
    def gram(weight):
        ix = range(q*((d-len(weight)+1)//2+1))
        A = [[psum(scale(entry(i,j,h),c) for h,c in enumerate(weight) if c)
              for j in ix] for i in ix]
        return coefficients(A)
    return [gram(w) for w in ([1],[0,1],[1,-1],[0,1,-1])]

def encode(p):
    need(type(p) is dict and set(p)=={"moments","reserves","tests","accept","budget"})
    M = p["moments"]
    need(type(M) is list and M and type(M[0]) is list and M[0])
    q = len(M[0])
    M = [matrix(R,q) for R in M]
    bundle = []
    def record(h):
        j = len(bundle)
        bundle.extend(h)
        return slice(j,len(bundle))
    blocks = [record(h) for h in forms(M)]
    reserves = []
    need(type(p["reserves"]) is list)
    for group in p["reserves"]:
        need(type(group) is list)
        Z = M
        conditions = []
        for row in group:
            need(type(row) is list and len(row)==2)
            x,W = polynomial(row[0]),matrix(row[1],q)
            conditions += [x,plus(ONE,scale(x,-1))]+coefficients(W)
            v,Y = ONE,[]
            for T in Z:
                Y.append([[plus(T[i][j],scale(times(v,W[i][j]),-1))
                           for j in range(q)] for i in range(q)])
                v = times(v,x)
            Z = Y
        reserves.append(record(conditions+sum(forms(Z),[])))
    need(type(p["tests"]) is list)
    costs,questions = [],[]
    for row in p["tests"]:
        need(type(row) is list and len(row)==2)
        f,c = row
        need(type(c) is int and c>0)
        costs.append(c)
        questions.append(len(bundle))
        bundle.append(polynomial(f))
    return bundle,blocks,reserves,costs,questions

def decide(expr,stats):
    need(type(expr) is list and expr)
    op,*args = expr
    if op in ("and","or","not"):
        vals = [decide(a,stats) for a in args]
        if op=="not":
            need(len(vals)==1)
            return not vals[0]
        return all(vals) if op=="and" else any(vals)
    if op in ("exists","unique"):
        need(not args)
        return stats[op]
    need(len(args)==1 and type(args[0]) is int and args[0]>=0)
    k = args[0]
    if op=="reserve":
        need(k<len(stats["reserve"]))
        return stats["reserve"][k]
    need(op in ("atoms","freedom"))
    return stats["exists"] and stats[op] <= k

def solve(p):
    H,blocks,R,costs,Q = encode(p)
    names = p["accept"]
    need(type(names) is dict and names and all(type(a) is str and a for a in names))
    G = engine.Profile.from_tests([str(i) for i in range(len(Q))],costs,sorted(names))
    pieces = [({"point":x},[sign(at(h,F(x))) for h in H]) for x in (0,1)]
    pieces.extend(decompose(H))
    cells = []
    for i,(desc,s) in enumerate(pieces):
        ok = all(v>=0 for b in blocks for v in s[b])
        info = dict(exists=ok,unique=False,reserve=[all(v>=0 for v in s[b]) for b in R])
        if ok:
            r,b,c,l = [sum(v>0 for v in s[k]) for k in blocks]
            e = abs(r-b-c+l)
            info.update(atoms=r,freedom=e,unique=(e==0))
        bits = [s[j]>=0 for j in Q]
        for j,bit in enumerate(bits):
            if bit:
                G.bits[j] |= 1 << i
        G.worlds |= 1 << i
        for name,f in names.items():
            if decide(f,info):
                G.ok[name] |= 1 << i
        cells.append(dict(where=desc,bits=bits,**info))
    return dict(cells=cells,result=G.report(p["budget"]))

def residual(A,k):
    """Schur complement of the first k coordinates, allowing singularity."""
    B = [row[:] for row in A]
    rank = 0
    for i in range(k):
        if not B[i][i]:
            need(not any(B[i]))
            continue
        need(B[i][i] > 0)
        rank += 1
        B = [[v-B[i][j]*B[i][h]/B[i][i] for j,v in enumerate(row)]
             for h,row in enumerate(B)]
    return rank,[row[k:] for row in B[k:]]

def interval(raw,t):
    """Rational endpoints for the next moment at a specified parameter."""
    q = len(raw[0])
    t = rat(t)
    need(0 <= t <= 1)
    M = [[[at(h,t) for h in row] for row in matrix(R,q)] for R in raw]
    d = len(M)-1
    M.append([[F(0)]*q for _ in range(q)])
    def edge(weight):
        n = q*((d+2-len(weight))//2+1)
        A = [[sum(c*M[i//q+j//q+h][i%q][j%q] for h,c in enumerate(weight))
              for j in range(n)] for i in range(n)]
        S = residual(A,n-q)[1]
        return [[-weight[-1]*x for x in r] for r in S]
    lo,hi = ([1],[0,1,-1]) if d%2 else ([0,1],[1,-1])
    L,U = edge(lo),edge(hi)
    e = residual([[a-b for a,b in zip(u,l)] for u,l in zip(U,L)],q)[0]
    fmt = lambda A: [list(map(str,r)) for r in A]
    return dict(lower=fmt(L),upper=fmt(U),freedom=e)

if __name__ == "__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_moments.py

```python
import random
from fractions import Fraction as F
from moments import solve,interval

def model(M):
    return dict(moments=M,reserves=[],tests=[],budget=0,
                accept={"yes":["exists"],"no":["not",["exists"]]})

def examples():
    p = model([[[1,0],[0,1]],[[[0,1],0],[0,0]]])
    p.update(accept={"one":["unique"],"many":["not",["unique"]]},
             tests=[[[0,-1,1],3]],budget=3)
    assert solve(p)["result"]["minimum_worst_cost"] == 3
    assert interval(p["moments"],"1/2")==dict(
        lower=[["1/4","0"],["0","0"]],upper=[["1/2","0"],["0","0"]],freedom=1)
    p = model([[[1]],[["1/2"]],[[[0,0,1]]]])
    p.update(tests=[[[-1,2],1],[[1,0,-2],1]])
    r = solve(p)
    assert r["result"]["minimum_worst_cost"] == 2
    assert len([c for c in r["cells"] if "root" in c["where"] and c["unique"]])==2
    p = model([[[1]],[["1/2"]]])
    p["reserves"] = [[[0,[["1/2"]]],[1,[["1/2"]]]],
                     [[0,[["1/3"]]],[0,[["1/3"]]]]]
    assert solve(p)["cells"][0]["reserve"] == [True,False]
    p = model([[[1,2],[2,1]]])
    assert not solve(p)["cells"][0]["exists"]

def random_checks():
    rng = random.Random(124)
    for d in range(7):
        for _ in range(6):
            q = 2
            atoms = [(F(rng.randrange(5),4),[rng.randint(-2,2) for i in range(q)])
                     for _ in range(rng.randrange(1,7))]
            M = [[[str(sum(x**k*v[i]*v[j] for x,v in atoms)) for j in range(q)]
                  for i in range(q)] for k in range(d+1)]
            p = model(M)
            s = solve(p)["cells"][0]
            W = interval(M,0)
            assert s["exists"] and s["atoms"] <= len(atoms)
            assert s["freedom"] == W["freedom"]
            for name in ("lower","upper"):
                u = solve(model(M+[W[name]]))["cells"][0]
                assert u["exists"] and u["unique"]
                gain = s["freedom"] if d%2 and name=="upper" else 0
                assert u["atoms"] == s["atoms"] + gain

if __name__=="__main__":
    examples()
    random_checks()
    print("ok")
```

