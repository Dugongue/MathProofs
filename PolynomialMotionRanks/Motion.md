# Optimal measurements of persistent homology under polynomial motion

Consider four points
$$
(0,0),\quad (1,0),\quad(1,1),\quad(0,1+(t^2-2)^2)
$$
at unknown real time $t$. Include an edge when squared distance is at most one and fill every clique. A square appears at $t=\pm\sqrt2$. It gives a cycle that persists to squared threshold $3/2$ and dies at $2$. At all other times the edge from the first to the last point is missing, both diagonals are absent at threshold one, and there is no such class. Even checking **all rational times** would miss the event.

Can one recover the rank of this persistence map with the two tests $t^2\ge2$ and $t^2\le2$ costing two and one? Yes, for a worst-case price of three. At equality, either test alone leaves a compatible noncritical parameter. The single polynomial test $-(t^2-2)^2\ge0$ would suffice on its own.

## Exact finite reduction

Let $n$ labelled points in Euclidean space have polynomial coordinates over $\mathbb Q$ in a single real parameter $t$. Points may coincide. The legal set is an intersection of finitely many conditions $g(t)\ge0$. A measurement returns one bit $f_i(t)\ge0$ for a fixed positive integer price. Fix a prime $p$ and finitely many triples $(d,a,b)$ with $0\le a\le b$ rational. Write $K_a$ for the clique complex of the pairs at squared distance at most $a$. The required output is the vector of ranks
$$
\dim_{\mathbb F_p}\operatorname{im}(H_d(K_a)\longrightarrow H_d(K_b)).
$$
We use ordinary homology including in dimension zero.

Form the family of legal and measurement polynomials and all
$s-\lVert x_i(t)-x_j(t)\rVert^2$
for thresholds $s$ in the windows. Write $D$ for the sum of degrees over the distinct nonconstant polynomials. There is an exact reduction to **at most $2D+1$ worlds**, with every adaptive strategy preserving both correctness and worst-case price. The bound is independent of the number of potential measurement transcripts. One does not need a generic-position assumption, a separation promise or an a priori time interval.

Indeed take the square-free part $F$ of the product of distinct monic normalizations of nonconstant polynomials. Use $F=1$ for an empty product. Each real root contributes a singleton cell and the complementary intervals supply the other cells. All relevant signs, including zeros, are fixed on each cell. Discard illegal cells. All edge sets, chain maps and observable bits therefore factor through the remaining finite cells. Each retained cell occurs at a real parameter, proving the converse direction for every transcript. If two cells with identical complete bit vectors have distinct rank vectors, they witness impossibility. Otherwise the usual finite decision tree optimization is exact.

### Computing the cells

The listing uses rational arithmetic. A monic polynomial has all roots strictly inside the interval of radius two plus the largest absolute nonleading coefficient, by geometric summation. For a square-free polynomial, start with the polynomial and derivative and repeatedly append the negative remainder, stopping before zero. At a zero of an interior term its two neighbors have opposite signs, so the sign variation ignoring zeros does not change there. Consecutive polynomials have no common root since their final nonzero remainder is a constant. At each root of the first term the sign of its derivative implies that the variation drops by one. This proves the interval count used here, with endpoints chosen away from roots. The constant case gives count zero.

Split an interval containing at least two roots until each resulting nonempty interval isolates one. If the midpoint is a root, halve toward the left endpoint repeatedly until it is not. For degree $m$ the split fraction is then at least $2^{-(m+1)}$ and at most $1/2$, ensuring termination since distinct roots have positive separation. To evaluate any input polynomial $f$ at the isolated root, count roots of $\gcd(F,f)$ in that interval. A positive count gives zero sign. Otherwise $f$ has the sign at the left endpoint since all its roots are roots of $F$. This also handles identically zero polynomials. The outer left endpoint and successive right endpoints sample the complementary intervals.

### Computing each image rank

Let $U=C_d(K_a)\subseteq C_d(K_b)$, $Z=\ker\partial_d^a$ and $B=\operatorname{im}\partial_{d+1}^b$. The desired rank is $\dim Z-\dim(Z\cap B)$. Every element of $B$ is a cycle in $K_b$. Since the chain inclusion is injective and commutes with the boundary, $U\cap B=Z\cap B$. Project $C_d(K_b)$ onto the coordinates of the $d$-simplices outside $K_a$, writing $\pi$ for this projection. The rank is
$$
\# K_a^{(d)}-\operatorname{rank}\partial_d^a
-\operatorname{rank}\partial_{d+1}^b
+\operatorname{rank}(\pi\partial_{d+1}^b),
$$
where $\# K_a^{(d)}$ counts simplices of dimension exactly $d$. Thus three ordinary sparse ranks suffice. Only cliques of size at most $d+2$ are needed.

The planner can take exponential time in the number of measurements, and the clique enumeration can be exponential in dimension. The cell bound describes the number of worlds only. It makes no promise about intermediate rational bit lengths.

## Running the adapter

Save the listings next to the Universal Engine files. Each coordinate or test is an array of rational coefficients in ascending degree order. Integers and rational strings are accepted. The empty polynomial is zero. Supply squared thresholds in **windows** and a dictionary from measurement names to pairs **[polynomial, price]**. Each retained row records a rational sample or two rationals bracketing the unique event root. The implementation gives each legal cell a bit in the world mask. It handles conflicts directly because these world indices are cell numbers rather than binary transcripts.

Call **motion.install()** to expose the Boolean budget test in the engine. **motion.solve** also gives the full plan and cell data. **motion.verify** recomputes the sign cells and ranks, replays the plan and rules out smaller prices using a budget recurrence. For an empty legal set it uses a dummy return label and price zero. The arguments above are informal. Runtime checks are finite evidence.

Run **python test_motion.py**. The tests include the isolated algebraic cycle, the boundaries of cross-polytopes through dimension three, and 5,832 comparisons against a separate filtered boundary reduction. The comparisons cover every nested graph pair on four labelled vertices in degrees zero through three over both $\mathbb F_2$ and $\mathbb F_3$.

## motion.py

```python
"""Exact persistence ranks from partial observations of a real parameter."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import isqrt
import json
import engine


def need(b):
    if not b:
        raise ValueError("invalid moving-point instance")


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def num(x):
    need(type(x) in (int,str))
    return F(x)


def poly(v):
    need(type(v) is list)
    return trim(map(num,v))


def add(x,y):
    z = [F(0)]*max(len(x),len(y))
    for p in (x,y):
        for i,c in enumerate(p):
            z[i] += c
    return trim(z)


def neg(x):
    return tuple(-a for a in x)


def mul(x,y):
    z = [F(0)]*(len(x)+len(y))
    for i,a in enumerate(x):
        for j,b in enumerate(y):
            z[i+j] += a*b
    return trim(z)


def div(x,y):
    need(y)
    q = [F(0)]*(len(x)-len(y)+1)
    while len(x)>=len(y):
        d = len(x)-len(y)
        q[d] = x[-1]/y[-1]
        x = add(x, (F(0),)*d + tuple(-q[d]*v for v in y))
    return trim(q),x


def monic(x):
    return tuple(a/x[-1] for a in x)


def gcd(x,y):
    while y:
        x,y = y,div(x,y)[1]
    return monic(x)


def derivative(x):
    return tuple(i*x[i] for i in range(1,len(x)))


def sign(x,t):
    r = F(0)
    for a in reversed(x):
        r = r*t+a
    return (r>0)-(r<0)


def chain(x):
    y = derivative(x)
    seq = [x]
    while y:
        seq.append(y)
        x,y = y,neg(div(x,y)[1])
    return seq


def count(seq,a,b):
    def changes(t):
        values = [sign(x,t) for x in seq]
        nz = [v for v in values if v]
        return sum(i!=j for i,j in zip(nz,nz[1:]))
    return changes(a)-changes(b)


def cells(polys):
    f = (F(1),)
    for x in dict.fromkeys(monic(v) for v in polys if len(v)>1):
        f = mul(f,x)
    f = div(f,gcd(f,derivative(f)))[0]
    bound = F(2)+max(map(abs,f[:-1]),default=F(0))
    seq = chain(f)
    def split(a,b,n):
        if n <= 1:
            if n:
                yield a,b
            return
        t = (a+b)/2
        while sign(f,t)==0:
            t = (a+t)/2
        left = count(seq,a,t)
        yield from split(a,t,left)
        yield from split(t,b,n-left)
    roots = list(split(-bound,bound,count(seq,-bound,bound)))
    common = {x:chain(gcd(f,x)) for x in polys}
    def signs(t):
        return {x:sign(x,t) for x in polys}
    yield [str(-bound)], signs(-bound)
    for a,b in roots:
        row = signs(a)
        for x,s in common.items():
            if count(s,a,b):
                row[x] = 0
        yield [str(a),str(b)], row
        yield [str(b)], signs(b)


def rank(columns,p):
    basis = {}
    for col in columns:
        v = dict(col)
        while v:
            i = min(v)
            if i not in basis:
                r = pow(v[i],-1,p)
                basis[i] = {j:r*b%p for j,b in v.items()}
                break
            r = v[i]
            for j,b in basis[i].items():
                c = (v.get(j,0)-r*b)%p
                if c:
                    v[j] = c
                else:
                    v.pop(j,None)
    return len(basis)


def faces(x,p):
    if len(x)==1:
        return {}
    return {x[:j]+x[j+1:]:pow(-1,j,p) for j in range(len(x))}


def persistence(n,small,large,d,p):
    def cliques(r,edges):
        return [x for x in combinations(range(n),r)
                if all(e in edges for e in combinations(x,2))]
    U = set(cliques(d+1,small))
    B = [faces(x,p) for x in cliques(d+2,large)]
    outside = [{k:c for k,c in col.items() if k not in U} for col in B]
    return len(U)-rank((faces(x,p) for x in U),p)-rank(B,p)+rank(outside,p)


def layout(p):
    need(type(p) is dict and set(p)=={"kind","points","windows","prime","domain",
                                      "questions","budget"} and p["kind"]=="motion")
    q = p["prime"]
    need(type(q) is int and q>=2 and all(q%i for i in range(2,isqrt(q)+1)))
    need(type(p["budget"]) is int and p["budget"]>=0)
    need(type(p["points"]) is list and p["points"])
    pts = []
    for v in p["points"]:
        need(type(v) is list and v and (not pts or len(v)==len(pts[0])))
        pts.append([poly(z) for z in v])
    n = len(pts)
    edges = {}
    for i,j in combinations(range(n),2):
        s = ()
        for a,b in zip(pts[i],pts[j]):
            w = add(a,neg(b))
            s = add(s,mul(w,w))
        edges[i,j] = s
    windows = []
    need(type(p["windows"]) is list and p["windows"])
    for r in p["windows"]:
        need(type(r) is list and len(r)==3)
        d,a,b = r[0],num(r[1]),num(r[2])
        need(type(d) is int and 0<=d<n and 0<=a<=b)
        windows.append((d,a,b))
    tests = p["questions"]
    need(type(tests) is dict and all(type(i) is str and i for i in tests))
    questions = []
    for name in sorted(tests):
        r = tests[name]
        need(type(r) is list and len(r)==2 and type(r[1]) is int and r[1]>0)
        questions.append((name,poly(r[0]),r[1]))
    need(type(p["domain"]) is list)
    legal = [poly(x) for x in p["domain"]]
    scales = sorted({s for d,a,b in windows for s in (a,b)})
    comparisons = {s:{e:add((s,),neg(v)) for e,v in edges.items()} for s in scales}
    polys = list(dict.fromkeys(legal+[x for name,x,c in questions]+
                                  [x for row in comparisons.values() for x in row.values()]))
    return n,q,windows,questions,legal,comparisons,polys


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError, ValueError, KeyError, ArithmeticError):
        return False


def bounds(p):
    n,q,windows,qs,legal,comp,polys = layout(p)
    D = sum(max(0,len(x)-1) for x in polys)
    return dict(law="real sign cells and rank persistence",
                vertices=n, windows=len(windows), cells_at_most=2*D+1)


def game(p):
    n,q,windows,qs,legal,comp,polys = layout(p)
    rows = []
    @lru_cache(None)
    def ranks(keys):
        by_scale = dict(zip(comp,keys))
        return [persistence(n,by_scale[a],by_scale[b],d,q) for d,a,b in windows]
    for sample,s in cells(polys):
        if any(s[x]<0 for x in legal):
            continue
        bits = [s[x]>=0 for name,x,c in qs]
        keys = tuple(frozenset(e for e,x in row.items() if s[x]>=0) for row in comp.values())
        rows.append(dict(sample=sample,bits=bits,ranks=ranks(keys)))
    names = [name for name,x,c in qs]
    costs = [c for name,x,c in qs]
    labels = [json.dumps(r["ranks"]) for r in rows]
    g = engine.Profile.from_tests(names,costs,labels or ["[]"])
    for i,row in enumerate(rows):
        g.worlds |= 1<<i
        g.ok[labels[i]] |= 1<<i
        for j,b in enumerate(row["bits"]):
            if b:
                g.bits[j] |= 1<<i
    return g,rows


def conflict(rows):
    table = {}
    for i,row in enumerate(rows):
        j = table.setdefault(tuple(row["bits"]),i)
        if row["ranks"]!=rows[j]["ranks"]:
            return [j,i]
    return None


def solve(p):
    if not recognizes(p):
        return None
    g,rows = game(p)
    bad = conflict(rows)
    if bad is not None:
        return dict(answer=False,rows=rows,conflict=bad)
    price,tree = g.optimize()
    return dict(answer=price<=p["budget"],rows=rows,price=price,tree=tree)


def verify(p,z):
    try:
        g,rows = game(p)
        need(type(z) is dict and type(z["answer"]) is bool)
        need(engine.canonical(rows)==engine.canonical(z["rows"]))
        if "conflict" in z:
            need(set(z)=={"rows","conflict","answer"} and not z["answer"])
            return z["conflict"] is not None and engine.canonical(z["conflict"])==engine.canonical(conflict(rows))
        need(set(z)=={"rows","price","tree","answer"} and type(z["price"]) is int)
        price = g.check_plan(z["tree"],g.worlds)
        need(price==z["price"] and z["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def wins(s,b):
            if b<0:
                return False
            if g.common(s) is not None:
                return True
            for i,c in enumerate(g.costs):
                y = s & g.bits[i]
                if y and y!=s and wins(y,b-c) and wins(s^y,b-c):
                    return True
            return False
        return not wins(g.worlds,price-1)
    except (KeyError, IndexError, TypeError, ValueError, ArithmeticError, RecursionError):
        return False


def install():
    import sys
    engine.MODULES["motion"] = sys.modules[__name__]
```

## test_motion.py

```python
"""Cross-check the persistence ranks by ordinary filtered column reduction."""
from itertools import product,combinations
from copy import deepcopy
import json
import motion
import engine


def brute(n,K,L,p):
    order = []
    born = []
    for r in range(1,n+1):
        for x in combinations(range(n),r):
            if all(e in L for e in combinations(x,2)):
                early = all(e in K for e in combinations(x,2))
                order.append((not early,r,x))
    order.sort()
    ids = {x:i for i,(_,_,x) in enumerate(order)}
    pivot = {}
    for j, (late,r,x) in enumerate(order):
        v = [0]*len(order)
        if r>1:
            for i in range(r):
                v[ids[x[:i]+x[i+1:]]] = (-1)**i%p
        while any(v):
            h = max(i for i,b in enumerate(v) if b)
            if h not in pivot:
                pivot[h] = v
                break
            other = pivot[h]
            v = [(a*other[h]-v[h]*b)%p for a,b in zip(v,other)]
        if not any(v) and not late:
            born.append(j)
    z = [0]*n
    for j in born:
        if j not in pivot:
            z[order[j][1]-1] += 1
    return z


def all_graphs():
    edges = list(combinations(range(4),2))
    counter = 0
    for a in product(range(3),repeat=len(edges)):
        K = {e for e,b in zip(edges,a) if b==2}
        L = {e for e,b in zip(edges,a) if b}
        for p in (2,3):
            ranks = [motion.persistence(4,K,L,d,p) for d in range(4)]
            assert ranks==brute(4,K,L,p)
            counter += len(ranks)
    return counter


def algebraic():
    # An isolated cycle at each root of t^2 = 2.
    p = dict(kind="motion",points=[[[],[]],[[1],[]],[[1],[1]],[[],[5,0,-4,0,1]]],
             windows=[[1,1,"3/2"],[1,1,2]],prime=3,domain=[],
             questions={"high":[[-2,0,1],2],"low":[[2,0,-1],1]},budget=3)
    r = motion.solve(p)
    assert r["answer"] and r["price"]==3
    assert motion.verify(p,json.loads(json.dumps(r)))
    assert sum(row["ranks"]==[1,0] for row in r["rows"])==2
    assert all(len(row["sample"])==2 for row in r["rows"] if row["ranks"][0])
    print(r["tree"])
    z = deepcopy(r)
    z["rows"][0]["ranks"][0] += 1
    assert not motion.verify(p,z)
    motion.install()
    s = engine.solve(p)
    assert s["answer"] and engine.verify(p,s)
    q = dict(p,questions={"high":[[-2,0,1],2]})
    z = motion.solve(q)
    assert "conflict" in z and motion.verify(q,z)
    q = dict(p,questions={"equal":[[-4,0,4,0,-1],1]})
    z = motion.solve(q)
    assert z["price"]==1 and motion.verify(q,z)
    q = dict(p,domain=[[-1]])
    z = motion.solve(q)
    assert z["price"]==0 and motion.verify(q,z)


def spheres():
    for d in range(4):
        points = [[([s] if j==i else []) for j in range(d+1)]
                  for i in range(d+1) for s in (-1,1)]
        p = dict(kind="motion",points=points,windows=[[d,2,3],[d,2,4]],
                 prime=5,domain=[],questions={},budget=0)
        z = motion.solve(p)
        assert z["rows"][0]["ranks"]==[1+(d==0),int(d==0)]
        assert z["price"]==0 and motion.verify(p,z)


def roots():
    P = motion.poly
    polys = [P(x) for x in [[],[2],[-2,0,1],[2,-2,1],[0,0,1],[-1,1]]]
    polys.extend([motion.mul(polys[2],polys[4]),motion.mul(polys[2],polys[2])])
    data = list(motion.cells(polys))
    assert len(data)==9
    vectors = [[row[x] for x in polys] for sample,row in data]
    assert [v[2] for v in vectors]==[1,0,-1,-1,-1,-1,-1,0,1]
    for a,b,c,d,e,f,g,h in vectors:
        assert (a,b,d,g,h)==(0,1,1,c*e,c*c)


if __name__=="__main__":
    roots()
    algebraic()
    spheres()
    print(all_graphs(),"rank comparisons passed")
```
