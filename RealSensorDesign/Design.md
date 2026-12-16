# Designing a sensor menu over the reals

A sensor returns $x\ge a$, where $x$ is hidden and the threshold $a$ is a design choice. The desired output is the truth of
$$
x\ge0\quad\land\quad x^2\ge2.
$$
With arbitrary real $x$ there is precisely one successful calibration, $a=\sqrt2$. A search over rational designs never finds it.

Now let $x\ne0$ and ask for its sign. A cheap sensor costing one reports $ax\ge0$ with calibration $a\in\{-1,1\}$. A reliable sensor costing four reports $x>0$. Either calibration permits a one-unit tree. A single tree required to work without knowing the calibration costs four. A library of two trees suffices at price one if an installer can choose the appropriate tree once.

The adapter computes all three quantities for arbitrary real calibration tuples, hidden real tuples and first-order polynomial specifications. It returns the price on each calibration region, counts the optimal designs and design-tree pairs, constructs an algebraic optimal calibration, and computes the minimum price of one tree working for every calibration. A separate routine finds the smallest library at any given budget.

## Which choices are shared?

Fix the calibration $a$ before the hidden tuple $x$ is chosen. Every question and answer uses that same $a$, throughout both branches of the tree. Formulas specify whether $a$ is allowed, which $x$ are legal, the bits $q_i(a,x)$, and which answers $g_j(a,x)$ are valid. A calibration is admissible if it is allowed and has at least one legal hidden tuple. This last condition prevents winning by selecting an empty domain. Each question has a positive integer price independent of $a,x$.

A tree reads only question outcomes. For the single-calibration problem the tree may be chosen as a function of the calibration. For the uniform problem one tree is chosen once for all admissible calibrations. For the library problem the installer knows the calibration and may select a tree for it without seeing the hidden tuple.

## A finite exact representation

Use the sign tower of **RealCharts.md** with coordinates ordered as calibration, hidden tuple and quantified variables. Evaluate the formula vector at the top sign rows and eliminate the quantified coordinates by their existential or universal rules. All predicates have the same prefix in the file format, evaluated independently. Separate prefixes can be padded with unused quantified variables.

Each legal hidden row above an allowed design contributes its tuple of question bits followed by validity bits. All other rows contribute the empty set. For each hidden coordinate take unions over its chart children, working backwards. Thus after removing the hidden block, each sign row $s$ of the calibration level has a finite set $B_s$ of bit tuples.

For **every** calibration realizing $s$, $B_s$ is exactly its set of reachable tuples. This follows by induction on the coordinates removed. The sign tower guarantees that every child row occurs over every realization of its parent and that the chart exhausts all extensions. Thus the union neither combines mutually incompatible parts of a single tuple nor assumes that hidden points for different outcomes are equal. Retain the rows with $B_s\ne\varnothing$.

Within $B_s$, group by the question bits and intersect the allowed answers in each group. An empty intersection makes the calibration unwinnable. Otherwise the groups form a finite problem with exactly the same valid trees and prices as the real instance. Optimize with the existing finite engine. This yields the entire price function as a quantifier-free sign table, including regions of impossibility. The uniform price uses the same computation on $\bigcup_s B_s$.

### Counting policies and calibrations

To count trees, use the following convention. Names distinguish questions, every internal node splits its reachable set into two nonempty parts, and the tree stops whenever a common answer exists. At a stopping node each common answer is a distinct choice. At an unresolved node with worlds $W$ and remaining budget $b$, count
$$
N(W,b)=\sum_i N(W_i^0,b-c_i)N(W_i^1,b-c_i)
$$
over the permitted splits. Negative budgets have count zero. This gives the number fitting **within** a budget, by decomposition at the root. Evaluating at the optimum counts the optimal trees. Multiplying only the numbers of independently optimal child trees can undercount, because the more expensive child can leave slack on the other branch.

For real calibration counts, begin with the one empty assignment. At each design coordinate, a root occurrence contributes the parent count to its child row and an open interval occurrence contributes the continuum. Add contributions across all parent rows and across repeated occurrences in the ordered chart. Each calibration tuple is counted once because the cells in each fiber are disjoint. A single interval over any realized parent already supplies continuum many points and the ambient space supplies the upper bound. This yields an exact finite or continuum cardinality for every final design row.

Sum the cardinalities over the minimum-price rows. Multiplying each first by its tree count instead counts optimal design-tree pairs. To select a design, trace one path to an optimal row, choosing a specified real root or a rational inside a gap at each coordinate. The recursive algebraic sign oracle of **RealGraph.md** implements these choices and checks the final sign vector.

### Minimum library size

For a subset of design rows, a single tree of price at most $b$ works on the subset exactly when its union of reachable tuples admits such a tree. A covering library induces a partition by assigning each row to one working tree. If a library covers individual calibrations, it also covers whole rows since the reachable tuple set is fixed on each row. Conversely a partition into feasible blocks gives a library. Use the empty partition at the empty set and otherwise minimize one plus the solution on the remainder over feasible blocks containing the first unassigned row. This gives the exact minimum and a tree for each block. The routine can take exponential time in the number of sign rows even after the real elimination.

## Files and checks

Save the listings next to **real_charts.py**, **real_graph.py** and the Universal Engine modules. Call **real_design.install()** for portfolio use. A **design** instance declares disjoint **design** and **world** variable lists, an **allowed** predicate independent of the world coordinates, a **legal** predicate, a shared **prefix**, **questions** mapping names to predicate and price pairs, **accept** mapping answer names to predicates, and a nonnegative integer **budget**. Use the polynomial expression syntax of **RealCharts.md**.

The main Boolean test asks whether there is an admissible calibration with a winning tree within budget. **solve** returns the price table and the uniform result as well. Questions and answers are ordered by sorted names within each block of **outcomes**. **menu(problem,result,budget)** returns a minimum library, with zero-based indices into **table**, or **None** when some admissible calibration cannot be served. For no admissible calibrations the library is empty and the main test is false. Verification reconstructs the table using the projection certificate and shares the sign and optimization code with the solver. The argument is informal. Large real projections and large finite profiles may exceed runtime limits.

Run **python test_design.py**. Examples include the isolated irrational threshold, the two orientations, two movable thresholds separating three intervals, quantified predicates, empty domains and designs of continuum cardinality. Another 240 cases compare the price and tree count with explicit histograms of all permitted tree costs.

## real_design.py

```python
"""Classify and synthesize shared real calibrations of a question menu."""
from functools import lru_cache
import engine
import real_charts as r
from real_graph import Sample, INF

need = r.need


def layout(p):
    need(type(p) is dict and set(p)=={"kind","design","allowed","world","prefix",
         "legal","questions","accept","budget"} and p["kind"]=="design")
    r.parse(p["design"],p["prefix"],[p["allowed"]])
    need(type(p["world"]) is list and type(p["budget"]) is int and p["budget"]>=0)
    q,a = p["questions"],p["accept"]
    need(type(q) is dict and type(a) is dict and a and
         all(type(k) is str and k for k in list(a)+list(q)))
    names,answers = sorted(q),sorted(a)
    for t in q.values():
        need(type(t) is list and len(t)==2 and type(t[1]) is int and t[1]>0)
    fs = [p["allowed"],p["legal"]]+[q[k][0] for k in names]+[a[k] for k in answers]
    fam,pred = r.parse(p["design"]+p["world"],p["prefix"],fs)
    return fam,pred,names,[q[k][1] for k in names],answers


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError,KeyError,IndexError,ValueError,RecursionError):
        return False


def bounds(p):
    family,_,names,_,_ = layout(p)
    return dict(law="parametric hidden observations",designs=len(p["design"]),
                hidden=len(p["world"]),questions=len(names),polynomials=len(family))


def plus(a,b):
    return INF if INF in (a,b) else a+b


def measure(outcomes,names,costs,answers):
    groups = {}
    for row in sorted(outcomes):
        mask = row[:len(names)]
        allow = {a for a,v in zip(answers,row[len(names):]) if v}
        groups.setdefault(mask,set(answers)).intersection_update(allow)
    g = engine.Profile.from_tests(names,costs,answers)
    for i,(bits,ok) in enumerate(groups.items()):
        if not ok:
            return dict(price=None,conflict=list(bits),trees=0)
        g.worlds |= 1<<i
        for j,b in enumerate(bits):
            if b:
                g.bits[j] |= 1<<i
        for a in ok:
            g.ok[a] |= 1<<i
    @lru_cache(None)
    def ways(s,b):
        if b<0:
            return 0
        stop = sum(not s & ~allowed for allowed in g.ok.values())
        if stop:
            return stop
        z = 0
        for i,c in enumerate(costs):
            y = s & g.bits[i]
            if y and y!=s:
                z += ways(y,b-c)*ways(s^y,b-c)
        return z
    price,tree = g.optimize()
    need(g.check_plan(tree,g.worlds)==price)
    return dict(price=price,tree=tree,trees=ways(g.worlds,price))


def run(p,projection=None):
    family,pred,names,costs,answers = layout(p)
    d = len(p["design"])
    m = d+len(p["world"])
    n = m+len(p["prefix"])
    if projection is not None:
        need(type(projection) is list and len(projection)==n)
    levels = r.tower(n,family,projection)
    values = [tuple(f(row) for f in pred) for row in levels[-1][1]]
    for j in range(n,m,-1):
        quant = any if p["prefix"][j-m-1][0]=="exists" else all
        values = [tuple(quant(values[i][k] for i in kids) for k in range(len(pred)))
                  for kids in levels[j][2]]
    fibers = [{v[2:]} if v[0] and v[1] else set() for v in values]
    for j in range(m,d,-1):
        fibers = [set().union(*(fibers[i] for i in kids)) for kids in levels[j][2]]
    counts,paths = [1],[[]]
    for j in range(1,d+1):
        z = [0]*len(levels[j][1])
        track = [None]*len(z)
        for i,kids in enumerate(levels[j][2]):
            for k,id_ in enumerate(kids):
                z[id_] = plus(z[id_],counts[i] if k%2 else INF)
                if track[id_] is None:
                    track[id_] = paths[i]+[k]
        counts,paths = z,track
    best,chosen,designs,pairs = None,None,0,0
    table = []
    union = set()
    for i,points in enumerate(fibers):
        if not points:
            continue
        union.update(points)
        result = measure(points,names,costs,answers)
        row = dict(signs=list(levels[d][1][i]),calibrations=counts[i],
                   outcomes=[list(v) for v in sorted(points)],**result)
        table.append(row)
        price = row["price"]
        if price is None:
            continue
        if best is None or price<best:
            best,chosen,designs,pairs = price,i,0,0
        if price==best:
            designs = plus(designs,counts[i])
            pairs = plus(pairs,INF if counts[i]==INF else counts[i]*row["trees"])
    sample = None
    if chosen is not None:
        a = Sample()
        for j,k in enumerate(paths[chosen]):
            a.choose(p["design"][j],p["design"][:j],levels[j+1][0],k)
        need(a.signs(p["design"],levels[d][0])==levels[d][1][chosen])
        sample = dict(coordinates=a.log,signs=list(levels[d][1][chosen]))
    return dict(answer=best is not None and best<=p["budget"],optimum=best,
                designs=designs,pairs=pairs,sample=sample,table=table,
                polynomials=r.encode(levels[d][0]),
                projection=[r.encode(x[0]) for x in levels[:-1]],
                uniform=measure(union,names,costs,answers) if union else None)


def solve(p):
    return run(p) if recognizes(p) else None


def verify(p,z):
    try:
        need(type(z) is dict and type(z["projection"]) is list)
        return engine.canonical(z)==engine.canonical(run(p,z["projection"]))
    except (ArithmeticError,IndexError,ValueError,KeyError,TypeError,RecursionError):
        return False


def menu(p,z,budget):
    """Smallest library of trees covering every admissible calibration."""
    need(type(budget) is int and budget>=0 and verify(p,z))
    _,_,names,costs,answers = layout(p)
    rows = z["table"]
    if any(x["price"] is None or x["price"]>budget for x in rows):
        return None
    def ids(mask):
        return [i for i in range(len(rows)) if (mask>>i)&1]
    @lru_cache(None)
    def cover(mask):
        if not mask:
            return []
        first = mask & -mask
        rest = mask ^ first
        subset = rest
        best = None
        while True:
            part = subset | first
            members = ids(part)
            points = {tuple(x) for i in members for x in rows[i]["outcomes"]}
            out = measure(points,names,costs,answers)
            if out["price"] is not None and out["price"]<=budget:
                tail = cover(mask^part)
                if best is None or 1+len(tail)<len(best):
                    best = [dict(rows=members,tree=out["tree"],price=out["price"])]+tail
                    if len(best)==1:
                        return best
            if not subset:
                return best
            subset = (subset-1)&rest
    return cover((1<<len(rows))-1)


def install():
    import sys
    engine.MODULES["design"] = sys.modules[__name__]
```

## test_design.py

```python
"""Checks for shared real designs and optimal tree counts."""
from collections import Counter
from random import Random
from itertools import product
from copy import deepcopy
import json
import real_design as d
import engine


def check(p,best,designs,pairs):
    z = d.solve(p)
    assert (z["optimum"],z["designs"],z["pairs"])==(best,designs,pairs),z
    assert d.verify(p,json.loads(json.dumps(z)))
    bad = deepcopy(z)
    bad["pairs"] = 0 if pairs else 1
    assert not d.verify(p,bad)
    return z


def cases():
    x,a,b = "x","a","b"
    root = ["and",[">=",x,0],[">=",["pow",x,2],2]]
    p = dict(kind="design",design=[a],allowed=True,world=[x],legal=True,
             prefix=[],questions={"probe":[[">=",x,a],1]},
             accept={"yes":root,"no":["not",root]},budget=1)
    z = check(p,1,1,1)
    assert z["sample"]["coordinates"][0]["root"]==2
    d.install()
    answer = engine.solve(p)
    assert answer["answer"] and engine.verify(p,answer)
    p = dict(p,allowed=["=",["pow",a,2],1],legal=["!=",x,0],
             questions={"flip":[[">=",["*",a,x],0],1]},
             accept={"yes":[">",x,0],"no":["<",x,0]})
    z = check(p,1,2,2)
    assert z["uniform"]["price"] is None
    p["questions"]["reliable"] = [[">=",x,0],4]
    z = check(p,1,2,2)
    assert z["uniform"]["price"]==4
    assert d.menu(p,z,0) is None
    assert len(d.menu(p,z,1))==2 and len(d.menu(p,z,4))==1
    q = dict(p,allowed=True,legal=["=",["pow",x,2],1],
             questions={"threshold":[[">=",x,a],1]})
    check(q,1,d.INF,d.INF)
    check(dict(q,allowed=False),None,0,0)
    check(dict(q,legal=False),None,0,0)
    # Three intervals and two independently movable threshold sensors.
    q = dict(p,design=[a,b],allowed=True,legal=True,budget=2,
             questions={"A":[[">=",x,a],1],"B":[[">=",x,b],1]},
             accept={"L":["<",x,-1],"M":["and",[">=",x,-1],["<",x,1]],"R":[">=",x,1]})
    check(q,2,2,4)
    # Bound variable v can witness the sign of a calibration.
    q = dict(p,allowed=["=",["pow","v",2],a],prefix=[["exists","v"]])
    check(q,1,d.INF,d.INF)
    # Repeated point rows must each count. The sign of a^2-2 has two zeros.
    q = dict(p,allowed=["=",["pow",a,2],2],legal=True,questions={},accept={"any":True})
    check(q,0,2,2)


def finite():
    def hist(rows,costs):
        common = set.intersection(*(set(i for i,v in enumerate(row[3:]) if v)
                                    for row in rows))
        if common:
            return Counter({0:len(common)})
        counts = Counter()
        for i,c in enumerate(costs):
            lo = [v for v in rows if not v[i]]
            hi = [v for v in rows if v[i]]
            if lo and hi:
                u,w = hist(lo,costs),hist(hi,costs)
                for a,x in u.items():
                    for b,y in w.items():
                        counts[c+max(a,b)] += x*y
        return counts
    rng = Random(190)
    for _ in range(240):
        rows = {bits+tuple(bool(rng.randrange(2)) for _ in range(3))
                for bits in product((False,True),repeat=3)}
        costs = [rng.randrange(1,6) for i in range(3)]
        data = d.measure(rows,list("abc"),costs,list("ABC"))
        h = hist(rows,costs)
        optimum = min(h,default=None)
        assert data["price"]==optimum and data["trees"]==h[optimum]
    return 240


if __name__=="__main__":
    cases()
    print(finite(),"tree histograms")
```
