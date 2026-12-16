# Identifying a connected component from polynomial signs

Two open disks tangent externally have two connected components in their union. Include the point of tangency in just one disk and the union becomes connected. In a pricing problem this single change can turn a required measurement into a zero-cost decision.

Given a Boolean combination of integer polynomial inequalities defining $S\subseteq\mathbb R^2$ and a menu of priced polynomial predicates, this adapter counts the connected components of $S$. It decides whether an unknown point's component can always be identified and, when possible, gives a minimum worst-case price and a tree. Strict inequalities, equalities, isolated points and unbounded branches are allowed. The construction works with exact arithmetic, using the sign charts in **RealCharts.md** and the Universal Engine finite optimizer.

The proof is informal. The implementation aims at small examples. Large charts, high degrees and closely spaced roots can exhaust computation limits.

## Sign charts need incidence information

A sign vector alone need not identify a connected region. The constraint $xy=1$ admits two components with the same equality sign, and the branches diverge at the vertical axis. Even when one keeps ordered cells, a closure test must distinguish a finite endpoint from an escape to infinity.

Here is an exact incidence procedure. Its only root operations are the ordered sign charts of **real_charts.py**. The delicate computation reduces one-sided limits to a finite number of horizontal rational cuts.

### Vertical preparation

For each nonzero input polynomial $p(x,y)$, extract the monic greatest common divisor $c(x)$ over $\mathbb Q$ of its coefficients in $y$. Keep the content $c$ and the primitive part $q=p/c$, clearing denominators by positive factors. Apply the same operation recursively to $\partial_y q$ until the derivative vanishes. Record how to recover each original sign by multiplication. Keep zero input polynomials as fixed zero signs.

No primitive member specializes to the zero polynomial on any vertical line. Its coefficients generate the unit ideal of $\mathbb Q[x]$. This is why the content is extracted again at each derivative step. For example, $xy^2+1$ itself never specializes to zero, while its derivative $2xy$ vanishes identically at $x=0$.

Use the real sign adapter on this family in the order $x,y$. Keep every occurrence in the ordered chart of the base line, even if a sign vector repeats. The columns alternate open intervals and event points. In each column the ordered vertical chart alternates open gaps and root points. Over any open base interval the vertical chart is fixed, since all projected tests have constant sign there.

In each vertical fiber every chart row is unique. Indeed a joint condition on the signs of a univariate polynomial and all its derivatives defines an interval, a point or the empty set. Induct from the highest derivative. On the interval selected so far, the next polynomial is monotone because its derivative has fixed sign. Imposing its sign again leaves an interval, possibly degenerate or empty. The stored content and derivative factors determine these derivative signs. Intersecting all such conditions preserves the interval property. This argument applies even when the degree drops in a special fiber.

### Geometry of an open column

Over an open base interval the ordered root points trace continuous sections. To see this, work up the derivative hierarchy. For each primitive polynomial $q$ all nonzero coefficients have fixed signs on the base interval, by the input coefficient projection. Its degree is fixed. Critical points vary continuously by induction, since its derivative is a scalar function of $x$ times a lower-degree primitive member. The scalar cannot vanish on this interval if the derivative is nonzero. The chart tells which critical points are roots of $q$. Other roots lie individually in the strictly monotone intervals between critical points, including the two outer intervals. At such a root two sufficiently close test heights on opposite sides have opposite signs. They keep these signs for nearby base points by continuity, so the unique root stays between them. The ordered chart fixes coincidences and the order across the whole family. This proves continuity.

Each section and each open strip between consecutive sections is connected. In a strip choose a continuous interior height, for example the midpoint of two finite bounds or one unit from a sole finite bound. Join points vertically to this graph and then along it. In a point column the cells are ordinary points and intervals. The legal set is a union of these finitely many connected cells.

### Exact end limits with horizontal cuts

Let $\alpha$ be a base event and let $\beta_1<\cdots<\beta_m$ be its ordered vertical root points. From either neighboring open column each section has a limit in
$$
\{-\infty,\beta_1,\ldots,\beta_m,+\infty\}.
$$
In fact each section is supported by a fixed primitive polynomial. Every finite accumulation value must be a root of its nonzero specialization at $\alpha$. Two different extended accumulation values would, by continuity, give every finite intermediate value as an accumulation value. That is impossible for a finite root set.

Choose one rational height $t_j$ in each open gap of this event column, in increasing order for $0\le j\le m$. To determine the position of a candidate height $t$, add the univariate polynomials $q(x,t)$ and the content tests to the base family and compute the refined one-dimensional chart. Recover the event by projecting to the original columns and compressing consecutive identical rows. An original base event occurs only once at that position because a nonconstant base polynomial vanishes there. Read the remaining signs at the event and immediately on either side. Vertical uniqueness identifies the row containing $t$ in each stack. Exponential bracketing and dyadic bisection suffice to find a height in every open gap, since each gap is nonempty and the row index is nondecreasing in height.

A chosen height is outside the root set at $\alpha$. It remains off every section sufficiently near $\alpha$ because the primitive polynomials do not vanish there at that height. Count the sections strictly below $t_j$ on the chosen side, obtaining $b_j$. For the $i$th section numbered from one, exactly
$$
k_i=\#\{j:b_j<i\}
$$
cut heights lie below its limit. The limit is $-\infty$ for $k_i=0$, $\beta_{k_i}$ for $1\le k_i\le m$, and $+\infty$ for $k_i=m+1$.

A section contributes its finite endpoint to its closure on the event line. For an open strip between sections, the closure on that line is the closed interval between their limits intersected with $\mathbb R$. This includes a single finite point for coalescing boundaries and the empty set for two equal infinite limits. The assertion follows by taking vertical points inside the strip tending to each permitted height. Use constant infinite bounds for the outer strips.

## From incidences to the minimum price

In each column join consecutive retained cells. At each boundary join an open-column cell to every retained event cell meeting **that open-column cell's closure**. A common limit missing from both cells does not by itself create an edge. The one-sided computations above give precisely these incidences. There are no further closure contacts with points of other cells.

Each graph component has connected union. Whenever a connected cell meets the closure of another connected cell, their union is connected. Conversely the union associated with a graph component is relatively closed in $S$, since the closure of a finite union is the union of its closures and every encountered legal cell has been joined. The complement is likewise relatively closed, proving that the graph components give exactly the connected components.

Assign one world per retained cell and one required answer per component. All predicate bits are constant on each cell. Identical complete bit vectors in different components witness impossibility. Otherwise all questions suffice, and finite optimization gives the exact minimum by preserving every transcript. For an empty legal set the convention is a dummy answer of cost zero.

## Running the code

Save **plane.py** and **test_plane.py** beside **real_charts.py** from **RealCharts.md** and the Universal Engine files. A problem has **kind** equal to **plane**, a formula **legal** in the variables **x** and **y**, a dictionary **questions** mapping names to formula and positive price pairs, and a nonnegative **budget**. The formula syntax is that of the real sign adapter. **plane.install()** registers the Boolean budget test. **plane.solve** also returns the component count, partition and price tree or an indistinguishable pair. The components have instance-local string labels. **plane.locate** maps rational coordinates to their label or returns **None** outside the legal set. **plane.verify** recomputes the geometry and optimum and checks the returned plan. It shares the geometry implementation with the solver.

Column and row indices start at zero, with even indices for open cells. Each list in **limits** gives a source column, an event column and a sequence of limiting row indices. The outer bounds use $-1$ and the length of the event stack. Between them are the ordered section limits.

Run **python test_plane.py**. The tests cover 23 examples, all 512 unions of cells cut by the two axes, and 96 pairs of disks with varying boundary conventions. The disk cases use the separate distance criterion for tangency. The axis cases compare with direct product-face incidences.

## plane.py

```python
"""Planar semialgebraic components with priced observations."""
from fractions import Fraction as Q
from functools import lru_cache
from math import lcm
import real_charts as r
import engine

need = r.need


def divide(x,y):
    q = [Q(0)]*(len(x)-len(y)+1)
    while len(x)>=len(y):
        d = len(x)-len(y)
        q[d] = x[-1]/y[-1]
        x = r.trim(x[:d]+tuple(a-q[d]*b for a,b in zip(x[d:],y)))
    return tuple(q),x


def common(x,y):
    while y:
        x,y = y,divide(x,y)[1]
    return tuple(a/x[-1] for a in x)


def primitive_y(p):
    """Return content and vertical primitive part, up to positive scalars."""
    cols = [tuple(Q(v[0][1]) if v else Q(0) for v in r.coeffs(a))
            for a in r.coeffs(p)]
    g = ()
    for a in cols:
        g = common(g,a)
    den = lcm(*(v.denominator for v in g))
    c = r.pack(((i,0),int(v*den)) for i,v in enumerate(g))
    out = []
    for j,a in enumerate(cols):
        q,rem = divide(a,g)
        need(not rem)
        out.extend(((i,j),v) for i,v in enumerate(q) if v)
    d = lcm(*(v.denominator for e,v in out))
    return c,r.primitive(r.pack((e,int(d*v)) for e,v in out))


def prepare(polys):
    fam = {}
    def keep(p):
        return fam.setdefault(p,len(fam))
    @lru_cache(None)
    def process(p):
        if not p:
            return ()
        c,q = primitive_y(p)
        ids = (keep(c),keep(q))
        dy = r.pack(((i,j-1),v*j) for (i,j),v in q if j)
        if dy:
            process(dy)
        return ids
    pairs = [process(p) for p in polys]
    return tuple(fam),pairs


def section_polys(fam,t):
    out = []
    for p in fam:
        d = max(j for (i,j),v in p)
        a,b = t.numerator,t.denominator
        out.append(r.primitive(r.pack(((i,),v*a**j*b**(d-j)) for (i,j),v in p)))
    return tuple(out)


def links(fam,base,stacks):
    """For each vertical event and each side, limits of ordered sections."""
    @lru_cache(None)
    def sampled(t):
        # Refine the base by intersecting with a horizontal rational line.
        ext = base+section_polys(fam,t)
        chart = r.bottom(ext)
        events = {}
        prev = None
        j = -1
        for i,row in enumerate(chart):
            if row[:len(base)]!=prev:
                j += 1
                prev = row[:len(base)]
                if j%2:
                    events[j] = [stacks[j+h].index(chart[i+h][len(base):]) for h in (-1,0,1)]
        need(j+1==len(stacks))
        return events
    out = {}
    for j in range(1,len(stacks),2):
        size = len(stacks[j])
        rows = []
        for target in range(0,size,2):
            lo,hi = Q(-1),Q(1)
            while sampled(lo)[j][1]>target:
                lo *= 2
            while sampled(hi)[j][1]<target:
                hi *= 2
            while True:
                t = (lo+hi)/2
                left,mid,right = sampled(t)[j]
                if mid==target:
                    need(left%2==right%2==0)
                    rows.append((left//2,right//2))
                    break
                if mid<target:
                    lo = t
                else:
                    hi = t
        for k,side in enumerate((j-1,j+1)):
            m = len(stacks[side])//2
            counts = [z[k] for z in rows]
            need(counts==sorted(counts))
            limits = [-1]+[2*sum(b<i for b in counts)-1 for i in range(1,m+1)]+[size]
            out[side,j] = limits
    return out


def parse(p):
    need(type(p) is dict and set(p)=={"kind","legal","questions","budget"}
         and p["kind"]=="plane" and type(p["budget"]) is int and p["budget"]>=0)
    q = p["questions"]
    need(type(q) is dict and all(type(x) is str and x for x in q))
    names = sorted(q)
    for z in q.values():
        need(type(z) is list and len(z)==2 and type(z[1]) is int and z[1]>0)
    polys,tests = r.parse(["x","y"],[],[p["legal"]]+[q[k][0] for k in names])
    return polys,tests,names,[q[k][1] for k in names]


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,KeyError,RecursionError):
        return False


def bounds(p):
    polys,_,names,_ = parse(p)
    return dict(law="planar component incidences",questions=len(names),polynomials=len(polys))


def build(p):
    polys,tests,names,costs = parse(p)
    fam,pairs = prepare(polys)
    _,(base,base_rows,ids),(_,rows,kids) = r.tower(2,fam)
    stacks = [[rows[i] for i in kids[j]] for j in ids[0]]
    need(all(len(set(col))==len(col) for col in stacks))
    closure = links(fam,base,stacks)
    cells = {}
    parent = {}
    for i,col in enumerate(stacks):
        for j,row in enumerate(col):
            s = [row[z[0]]*row[z[1]] if z else 0 for z in pairs]
            if tests[0](s):
                cells[i,j] = [f(s) for f in tests[1:]]
                parent[i,j] = (i,j)
    def root(a):
        while parent[a]!=a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a
    def join(a,b):
        if a in cells and b in cells:
            parent[root(a)] = root(b)
    for i,j in cells:
        join((i,j),(i,j+1))
    for (i,e),lim in closure.items():
        for j in range(len(stacks[i])):
            a,b = (j+1)//2, j//2+1
            for k in range(max(0,lim[a]), min(len(stacks[e]),lim[b]+1)):
                join((i,j),(e,k))
    labels,worlds = {},[]
    for (i,j),bits in cells.items():
        code = labels.setdefault(root((i,j)),str(len(labels)))
        worlds.append(dict(column=i,row=j,bits=bits,component=code))
    g = engine.Profile.from_tests(names,costs,list(labels.values()) or ["empty"])
    seen = {}
    conflict = None
    for i,row in enumerate(worlds):
        g.worlds |= 1<<i
        g.ok[row["component"]] |= 1<<i
        for j,b in enumerate(row["bits"]):
            if b:
                g.bits[j] |= 1<<i
        k = seen.setdefault(tuple(row["bits"]),i)
        if worlds[k]["component"]!=row["component"]:
            conflict = [k,i]
    info = dict(components=len(labels),worlds=worlds,
                base=r.encode(base),vertical=r.encode(fam),
                limits=[[i,e,v] for (i,e),v in closure.items()])
    return g,info,conflict


def locate(p,x,y):
    """Map a rational point to its component label, or None outside the set."""
    x,y = Q(x),Q(y)
    g,info,bad = build(p)
    base = r.decode(info["base"],1)
    fam = r.decode(info["vertical"],2)
    line = r.pack([((1,),x.denominator),((0,),-x.numerator)])
    col,old = -1,None
    for row in r.bottom(base+(line,)):
        if row[:-1]!=old:
            col += 1
            old = row[:-1]
        if not row[-1]:
            break
    data = dict(zip(base,old))
    def sign(t):
        return (t>0)-(t<0)
    target = tuple(sign(sum(v*x**i*y**j for (i,j),v in f)) for f in fam)
    k = r.chart(fam,data).index(target)
    return next((w["component"] for w in info["worlds"]
                 if (w["column"],w["row"])==(col,k)),None)


def solve(p):
    if not recognizes(p):
        return None
    g,info,bad = build(p)
    if bad is not None:
        return dict(answer=False,conflict=bad,partition=info)
    price,tree = g.optimize()
    return dict(answer=price<=p["budget"],price=price,tree=tree,partition=info)


def verify(p,z):
    try:
        need(type(z) is dict and type(z["answer"]) is bool)
        g,info,bad = build(p)
        need(engine.canonical(info)==engine.canonical(z["partition"]))
        if bad is not None:
            return (set(z)=={"answer","conflict","partition"} and not z["answer"]
                    and engine.canonical(z["conflict"])==engine.canonical(bad))
        need(set(z)=={"answer","tree","partition","price"} and type(z["price"]) is int)
        price = g.check_plan(z["tree"],g.worlds)
        return (z["price"]==price and z["answer"]==(price<=p["budget"])
                and price==g.optimize()[0])
    except (TypeError,ValueError,KeyError,IndexError,RecursionError,ArithmeticError):
        return False


def install():
    import sys
    engine.MODULES["plane"] = sys.modules[__name__]
```

## test_plane.py

```python
"""Plane examples and an exhaustive incidence comparison."""
from itertools import product
import json
import engine
import plane


def task(legal,questions=None,budget=0):
    return dict(kind="plane",legal=legal,questions=questions or {},budget=budget)


def run(p,n):
    z = plane.solve(p)
    assert z["partition"]["components"]==n,(p,n,z)
    assert plane.verify(p,json.loads(json.dumps(z)))
    return z


def cases():
    x,y = "x","y"
    xy = ["*",x,y]
    x2,y2 = ["pow",x,2],["pow",y,2]
    circle = ["+",x2,y2]
    X,Y = [">=",x,0],[">=",y,0]
    samples = [(True,1),(False,0),(["=",0,0],1),(["=",xy,0],1),
               (["!=",xy,0],4),(["=",xy,1],2),(["<",xy,0],2),
               (["=",circle,1],1),(["!=",circle,1],2),
               ([">",circle,0],1),(["=",circle,0],1),
               (["=",["*",x,["-",xy,1]],0],3),
               (["=",["*",x2,["-",y2,x]],0],1),
               (["=",y2,["pow",x,3]],1),
               (["and",["=",y2,["pow",x,3]],[">",x,0]],2),
               (["=",y2,["-",2,x2]],1),
               (["=",y2,["-",x2,2]],2),
               (["=",["*",x,y2],1],2),
               (["or",["=",circle,1],["=",circle,2]],2),
               (["=",["*",["-",x2,2],["-",y2,3]],0],1),
               (["and",["=",["pow",x,2],2],["=",y2,3]],4)]
    for f,n in samples:
        z = run(task(f),n)
        assert z["answer"]==(n<=1)
    p = task(["!=",xy,0],{"X":[X,3],"Y":[Y,1]},4)
    z = run(p,4)
    assert z["price"]==4 and z["answer"]
    assert plane.locate(p,0,1) is None
    assert plane.locate(p,-1,-2)==plane.locate(p,-3,-1)
    assert plane.locate(p,-1,-2)!=plane.locate(p,-3,1)
    plane.install()
    s = engine.solve(p)
    assert s["answer"] and engine.verify(p,s)
    z["partition"]["components"] = 3
    assert not plane.verify(p,z)
    # A root born exactly at a vertical event and a separate escaping branch.
    p = task(["=",["*",["-",xy,1],["+",x2,y2]],0],
             {"X":[X,1],"origin":[["=",x,0],1]},2)
    z = run(p,3)
    assert z["answer"] and z["price"]==2
    return len(samples)+2


def exhaustive():
    # A 3-by-3 cell partition at the axes. All 512 Boolean unions.
    pairs = list(product(range(-1,2),repeat=2))
    def incident(a,b):
        return all(i==0 or i==j for i,j in zip(a,b))
    for mask in range(512):
        cells = [v for i,v in enumerate(pairs) if mask>>i&1]
        fill = set(cells)
        count = 0
        while fill:
            count += 1
            todo = [fill.pop()]
            while todo:
                a = todo.pop()
                for b in list(fill):
                    if incident(a,b) or incident(b,a):
                        todo.append(b)
                        fill.remove(b)
        def test(v,t):
            return [["<","=",">"][t+1],v,0]
        f = ["or"]+[["and",test("x",i),test("y",j)] for i,j in cells]
        z = plane.solve(task(f))
        assert z["partition"]["components"]==count,(mask,count,z)
    return 512


def disks():
    # Closure contact joins two externally tangent disks if at least one
    # includes the contact. An open-open contact leaves two components.
    def disk(a,b,r,closed):
        dx = ["pow",["-","x",a],2]
        dy = ["pow",["-","y",b],2]
        return ["<=" if closed else "<",["+",dx,dy],r*r]
    checks = 0
    for a,b in [(0,0),(1,0),(2,0),(0,2),(3,0),(1,1),(2,2),(3,4)]:
        for r,s in [(1,1),(1,2),(2,3)]:
            for c,d in product((True,False),repeat=2):
                valid = ["or",disk(0,0,r,c),disk(a,b,s,d)]
                gap = a*a+b*b-(r+s)**2
                count = 1 if gap<0 or (gap==0 and (c or d)) else 2
                assert plane.solve(task(valid))["partition"]["components"]==count
                checks += 1
    return checks


if __name__=="__main__":
    print(cases(),"examples")
    print(exhaustive(),"axis unions")
    print(disks(),"disk pairs")
```
