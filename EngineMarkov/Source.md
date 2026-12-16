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

## markov.py

```python
"""Price bit tests for simultaneous all-state reachability optimality."""
from fractions import Fraction as F
from itertools import product
import engine

def need(b):
    if not b:
        raise ValueError("invalid chain, test or decomposition")

def rat(x):
    need(type(x) in (int,str))
    return F(x)

def poly(c):
    c = list(map(F,c))
    while c and not c[-1]:
        c.pop()
    return tuple(c)

ONE = poly([1])

def at(p,x):
    s = F(0)
    for a in reversed(p):
        s = s*x+a
    return s

def plus(p,q):
    r = list(p)+[F(0)]*max(0,len(q)-len(p))
    for i,a in enumerate(q):
        r[i] += a
    return poly(r)

def scale(p,k):
    return poly(a*k for a in p)

def times(p,q):
    r = [F(0)]*(len(p)+len(q))
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j] += a*b
    return poly(r)

def div(p,q):
    need(q)
    r = [F(0)]*max(0,len(p)-len(q)+1)
    while p and len(p) >= len(q):
        j = len(p)-len(q)
        r[j] = p[-1]/q[-1]
        p = plus(p,(F(0),)*j + scale(q,-r[j]))
    return poly(r),p

def deriv(p):
    return poly(i*a for i,a in enumerate(p) if i)

def monic(p):
    return scale(p,1/p[-1]) if p else ()

def gcd(p,q):
    while q:
        p,q = q,monic(div(p,q)[1])
    return monic(p)

def squarefree(p):
    return monic(div(p,gcd(p,deriv(p)))[0])

def sturm(p):
    chain = [p,deriv(p)]
    while chain[-1]:
        r = div(*chain[-2:])[1]
        chain.append(scale(r,-1/abs(r[-1])) if r else ())
    return chain[:-1]

def sign(x):
    return int(x > 0)-int(x < 0)

def changes(chain,x):
    v = [s for p in chain if (s := sign(at(p,x)))]
    return sum(a != b for a,b in zip(v,v[1:]))

def decompose(polys):
    """Open parameter interval. Include all its isolated roots separately."""
    P = ONE
    for h in set(polys):
        if len(h) < 2:
            continue
        f = squarefree(h)
        for x in (0,1):
            if not at(f,x):
                f = div(f,poly([-x,1]))[0]
        P = times(P,div(f,gcd(P,f))[0])
    chain = sturm(P)
    def count(l,r):
        return changes(chain,l)-changes(chain,r)
    todo,roots = [(F(0),F(1))],[]
    while todo:
        l,r = todo.pop()
        k = count(l,r)
        if k == 0:
            continue
        if k == 1 and l > 0 and r < 1:
            roots.append((l,r))
            continue
        j = 2
        while not at(P,m := l+(r-l)/j):
            j += 1
        todo.extend([(m,r),(l,m)])
    samples = {F(1,2)} if not roots else {x for t in roots for x in t}
    for x in sorted(samples):
        yield {"sample":str(x)},[sign(at(h,x)) for h in polys]
    sub = {h:sturm(gcd(P,h)) for h in set(polys) if h}
    for l,r in roots:
        def root_sign(h):
            if not h or changes(sub[h],l) > changes(sub[h],r):
                return 0
            return sign(at(h,l))
        yield {"root":[str(l),str(r)]},list(map(root_sign,polys))

def parse(p):
    need(type(p) is dict and set(p)=={"rows","tests","budget"})
    need(type(p["budget"]) is int and p["budget"] >= 0)
    R = p["rows"]
    need(type(R) is list and R)
    n = len(R)
    rows = []
    for state in R:
        need(type(state) is list and state)
        acts = []
        for action in state:
            need(type(action) is list and len(action) == 2)
            for row in action:
                need(type(row) is list and len(row) == n+2)
                v = list(map(rat,row))
                need(min(v) >= 0 and sum(v)==1)
            acts.append([poly([rat(a),rat(b)-rat(a)]) for a,b in zip(*action)])
        rows.append(acts)
    need(type(p["tests"]) is list)
    tests = []
    for test in p["tests"]:
        need(type(test) is list and len(test)==2)
        h,c = test
        need(type(h) is list and type(c) is int and c > 0)
        tests.append((poly(map(rat,h)),c))
    return rows,tests

def linear(A,b):
    """Return determinant and determinant times solution."""
    n = len(A)
    M = [row+[x] for row,x in zip(A,b)]
    det = F(1)
    for j in range(n):
        k = next(i for i in range(j,n) if M[i][j])
        if j != k:
            det *= -1
            M[j],M[k] = M[k],M[j]
        h = M[j][j]
        det *= h
        M[j] = [z/h for z in M[j]]
        for i in range(n):
            if i != j and M[i][j]:
                M[i] = [a-M[i][j]*b for a,b in zip(M[i],M[j])]
    need(det > 0)
    return [det]+[det*M[i][-1] for i in range(n)]

def reach(M,x):
    n = len(M)
    R = [[at(h,x) for h in row] for row in M]
    live = {n}
    while True:
        more = {i for i,row in enumerate(R) if any(row[j] for j in live)}
        if more <= live:
            break
        live |= more
    A = [[F(i==j)-(row[j] if i in live else 0) for j in range(n)]
         for i,row in enumerate(R)]
    return linear(A,[row[n] for row in R])

def interpolate(t):
    s = ()
    for x,y in t:
        b = ONE
        for w,_ in t:
            if x != w:
                b = times(b,scale(poly([-w,1]),1/(x-w)))
        s = plus(s,scale(b,y))
    return s

def gaps(rows,policy,side):
    M = [row[j] for row,j in zip(rows,policy)]
    n = len(M)
    xs = [F(k+1,n+2) for k in range(n+1)] if side is None else [F(side)]
    data = [reach(M,x) for x in xs]
    D,*v = [interpolate(list(zip(xs,col))) for col in zip(*data)]
    vals = v+[D,()]
    out = []
    for i,actions in enumerate(rows):
        for j,row in enumerate(actions):
            if j == policy[i]:
                continue
            h = v[i]
            for a,z in zip(row,vals):
                h = plus(h,scale(times(a,z),-1))
            out.append(h)
    return out

def compile_cells(p):
    rows,tests = parse(p)
    policies = list(product(*(range(len(s)) for s in rows)))
    cells = []
    for side in (0,1,None):
        H = [h for h,c in tests]
        spans = []
        for policy in policies:
            i = len(H)
            H.extend(gaps(rows,policy,side))
            spans.append((i,len(H)))
        if side is None:
            signs = decompose(H)
        else:
            signs = [({"point":side},[sign(at(h,F(side))) for h in H])]
        for desc,s in signs:
            bits = [v >= 0 for v in s[:len(tests)]]
            ok = [j for j,(a,b) in enumerate(spans) if all(v>=0 for v in s[a:b])]
            need(ok)
            cells.append(dict(where=desc,bits=bits,optimal=ok))
    return policies,tests,cells

def solve(p):
    policies,tests,cells = compile_cells(p)
    keys = [engine.canonical(t) for t in policies]
    G = engine.Profile.from_tests([str(i) for i in range(len(tests))],
                                  [c for _,c in tests],keys)
    G.worlds = (1 << len(cells))-1
    for i,x in enumerate(cells):
        for j in x["optimal"]:
            G.ok[keys[j]] |= 1 << i
        for j,b in enumerate(x["bits"]):
            if b:
                G.bits[j] |= 1 << i
    result = G.report(p["budget"])
    return dict(policies=[list(t) for t in policies],cells=cells,result=result)

def verify(p,r):
    try:
        return engine.canonical(solve(p)) == engine.canonical(r)
    except (ArithmeticError,ValueError,IndexError,KeyError,TypeError,AttributeError):
        return False

if __name__ == "__main__":
    import json,sys
    print(engine.canonical(solve(json.load(sys.stdin))))
```

## test_markov.py

```python
import random
from fractions import Fraction as F
from itertools import permutations
import markov as m

def fixed(row):
    return [row,row]

def examples():
    p = dict(rows=[[[[1,0,0],[0,1,0]],fixed([0,"1/2","1/2"])]],
             tests=[[[0,-1],3]],budget=3)
    r = m.solve(p)
    assert r["result"]["minimum_worst_cost"] == 3
    assert [z["optimal"] for z in r["cells"]] == [[1],[0],[0]]
    assert m.verify(p,r)
    r["cells"][0]["optimal"] = [0]
    assert not m.verify(p,r)
    p["tests"] = []
    assert m.solve(p)["result"]["rating"] == "incomplete_contract"
    p = dict(rows=[[[[0,0,0,1],[0,1,0,0]],fixed([0,0,"1/2","1/2"])],
                   [[[0,0,0,1],[0,0,1,0]]]],
             tests=[[[-1,0,2],2],[[1,0,-2],1]],budget=0)
    r = m.solve(p)
    assert r["result"]["rating"] == "over_budget"
    assert r["result"]["minimum_worst_cost"] == 1
    assert [z["optimal"] for z in r["cells"] if "root" in z["where"]] == [[0,1]]
    print(r["result"])

def collisions():
    f = m.poly([-1,0,2])
    g = m.poly([-1,2])
    H = [f,m.times(f,f),g,m.times(f,g),m.poly([0,1,-1]),(),m.ONE]
    roots = [s for d,s in m.decompose(H) if "root" in d]
    assert roots == [[-1,1,0,0,1,0,1],[0,0,1,0,1,0,1]]
    tiny = m.poly([-1,10**15])
    assert len([s for d,s in m.decompose([tiny]) if "root" in d]) == 1

def det(A):
    from math import prod
    return sum((-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i))
               *prod(A[i][j] for i,j in enumerate(p))
               for p in permutations(range(len(A))))

def oracle(R,policy,x):
    n = len(R)
    P = [[(1-x)*F(a)+x*F(b) for a,b in zip(*acts[j])] for j,acts in zip(policy,R)]
    M = [[F(i==j)-P[i][j] for j in range(n)] for i in range(n)]
    return [det([[P[i][n] if j==k else M[i][j] for j in range(n)]
                 for i in range(n)])/det(M) for k in range(n)]

def random_checks():
    rng = random.Random(328)
    def row():
        z = [rng.randrange(4),rng.randrange(4),rng.randrange(1,5),rng.randrange(1,5)]
        return [str(F(a,sum(z))) for a in z]
    for _ in range(18):
        R = [[[row(),row()] for j in range(2)] for i in range(2)]
        p = dict(rows=R,tests=[[[1,-2],1]],budget=1)
        policies,tests,cells = m.compile_cells(p)
        for c in cells:
            if "root" in c["where"]:
                continue
            x = F(next(iter(c["where"].values())))
            V = [oracle(R,a,x) for a in policies]
            best = list(map(max,zip(*V)))
            assert [i for i,v in enumerate(V) if v==best] == c["optimal"]

if __name__ == "__main__":
    examples()
    collisions()
    random_checks()
    print("ok")
```

