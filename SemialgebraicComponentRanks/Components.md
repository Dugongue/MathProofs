# Sensing components and computing zeroth persistence in any dimension

Consider $d$ labelled distinct points on a line. Their configuration space has $d!$ components, indexed by their order. Now allow collisions of all but the first two. The induced map on zeroth homology has rank two, since each order maps to one of the two relative orders of the first pair. Such questions can be asked with arbitrary first-order polynomial region descriptions, even when some coordinates have been quantified away.

This adapter computes a common finite partition for several semialgebraic regions in $\mathbb R^n$. It gives the component labels in every region and the rank on ordinary $H_0$ of every inclusion between them, over any field. For one selected region it also synthesizes an optimal tree of polynomial observations identifying the component of an unknown point. This extends the planar procedure in **Plane.md** using the real sign tower in **RealCharts.md**.

The control flow is exact, without a dimension cutoff. General closure queries can be extremely expensive. The examples use structural shortcuts that often avoid these queries. The proofs here are informal.

## Refining the sign tower into connected cells

First eliminate the bound variables jointly over the specified formulas. Retain the polynomials describing their resulting sign table on the free coordinates. Include the individual coordinates as extra tests. At each lifting level, before projecting to the lower level, add every nonzero successive derivative in the current last coordinate. For a polynomial involving only one coordinate also retain the successive derivatives in that coordinate. Positive integer normalization does not affect signs.

Over any fixed base point, a joint sign condition on a polynomial and all its derivatives in the next coordinate defines an interval, a point or the empty set. Indeed, descending from the highest derivative, the sign of the next derivative already fixed makes the polynomial under consideration monotone on the interval retained so far. Imposing its sign again yields an interval in this broad sense. Intersect these intervals over the family. Consequently the ordered chart has no repeated sign row within a single fiber.

A cell is an ordered path through these charts, specifying an interval or root point at each coordinate. Record the tests and signs from **all** levels. They define the cell exactly. To prove this, the signs first locate the lower-dimensional path by induction and then uniquely identify its last chart position. The projected tests ensure that the entire ordered chart is the same over every base point on that path.

Each cell is path connected. Induct on the number of coordinates. Over a lower cell the coefficient signs of each lifting polynomial are fixed, so it either vanishes identically in the last coordinate throughout, or has constant degree. Ordered roots are continuous functions on the lower cell. To see this, proceed up the derivative hierarchy. At a shared derivative root the claim follows from continuity of that derivative root together with the fixed order and coincidence information in the chart. Away from derivative roots the root lies in a strictly monotone interval. Two sufficiently close heights on opposite sides keep opposite signs in a neighborhood of the base point. Uniqueness in that monotone interval traps the root between them. This proves the claim also when some other roots are multiple. The continuity of graph sections follows. For each open strip take a continuous interior height by midpoint, a unit offset from a single finite bound or zero for an unrestricted line. Vertical movement to this height and lifting a path in the base prove path connectedness.

## Closure incidences

For two disjoint retained cells $C,D$ in a common region, test
$$
D\cap\overline C\ne\varnothing.
$$
A general test is a single real sentence
$$
\exists y\in D\quad\forall e>0\quad\exists x\in C\quad
\bigwedge_i |x_i-y_i|<e.
$$
All cell predicates are sign tests with integer coefficients. This supplies a terminating mathematical fallback using real quantifier elimination.

Join two cells when either incidence holds. Their union is path connected. For the only point requiring care, take $y\in D\cap\overline C$. Decompose
$$
\{(t,x):0<t<1,\ x\in C,\ \max_i|x_i-y_i|<t\}
$$
into cells in the order $t,x_1,\ldots,x_n$. This existence argument allows the real constants $y_i$. The sign construction and its continuity proof still hold over real coefficients. The set projects onto $(0,1)$. Above a sufficiently short first interval $(0,\delta)$ choose one cell and recursively select continuous heights as above. The resulting curve lies in $C$ and tends to $y$, giving the path to $D$.

Every graph component is therefore path connected. Its union is relatively closed in the region, since the partition is finite and every retained cell meeting the closure of any constituent has been joined. The complement is relatively closed by the same argument. Thus both connected and path components agree with the graph partition.

### Avoiding closure searches

The implementation uses the following exact shortcuts.

* If a test has nonzero sign on $D$, it must have that same sign on $C$. Otherwise continuity rules out the incidence. At the first differing coordinate the source must be an interval and the target an adjacent root. Indeed the lower point at the proposed limit belongs to the shared lower cell, and over that cell the finite bounds are continuous. If this coordinate is the last, adjacency already suffices.
* Group coordinates by co-occurrence in a test polynomial, taking the transitive closure. The two cells are Cartesian products over the resulting blocks. The incidence is equivalent to all block incidences by the finite product rule for closures. In a block with identical signs the sets coincide. In a differing block the reverse incidence is impossible, since some source sign is nonzero where the target sign is zero. For dimension two the union of the two connected factors is therefore connected exactly when the desired incidence holds. The planar solver computes this test.
* A common nonzero sign only needs to persist near the target, so continuity suffices there. Coordinate signs are fixed, hence interpolation from any target point toward a source point stays in the source orthant for positive interpolation times. Monomial signs are then automatic. Univariate constraints also persist. To see this, induct down the derivative signs along the ordered coordinate segment. The next polynomial is monotone there, and its target sign either agrees with its source sign or is zero. If one endpoint value is zero and the other is strict, a polynomial cannot vanish on an initial subinterval. Thus the entire segment except possibly the target has the source sign. This argument also works with any strictly monotone reparametrization of each coordinate.
* For the remaining constraints, if each is a sum of a constant and pure coordinate powers with a consistent exponent $d_i>0$ per coordinate, interpolate linearly after applying $t\mapsto\operatorname{sign}(t)|t|^{d_i}$ on coordinate $i$. The constraints become affine on the closed source orthant. An affine function interpolating compatible endpoint signs has the source sign everywhere except possibly at the target. Together with the preceding point, this supplies points of $C$ arbitrarily near $D$.
* If the two coordinate sign vectors coincide and each remaining constraint has at most two monomials, interpolate nonzero magnitudes geometrically, keeping zeros fixed. Each nonzero monomial magnitude then interpolates geometrically. Only two terms with opposite signs require comparison. The logarithm of their magnitude ratio is affine along the path. Compatibility gives the required signs again.

The directional tests are applied in both orders, always to full cell descriptions. Joining cells merely because their closures touch would give incorrect answers at deleted boundaries.

## Ranks and observations

The finite common partition detects inclusions by containment of the corresponding cell lists. Over a field, ordinary $H_0$ has one basis vector per path component, with inclusions sending each basis vector to that of its enclosing component. Thus the matrix entry for $S_i\subseteq S_j$ is the number of distinct $S_j$ component labels on cells of $S_i$. A diagonal entry counts components. A null entry denotes a failed inclusion. Empty domains give rank zero.

For the selected region, each cell gives one finite world. A measurement has constant truth on that cell and the answer is its component label. The resulting planner is exact because all cells are nonempty and every point lies in one. Equal complete bit vectors in different components give an impossibility witness. Otherwise the finite optimizer supplies the minimum and a tree.

## Files and checks

Save the listings next to **real_charts.py**, **plane.py** and the Universal Engine modules. Call **components.install()** for use in a portfolio. Inputs use **kind** equal to **components**, a nonempty list of **coordinates**, a shared quantifier **prefix**, a nonempty formula list **regions**, a zero-based **target** index, **questions** mapping names to formula and positive price pairs, and a nonnegative **budget**. The prefix applies to each region and question independently. Use the expression syntax of **RealCharts.md**.

The cells in **partition** record their signs in the order of **polynomials** and a component label per region, with null outside a region. Tree leaves use the decimal string of the label. The verifier recomputes the partition and optimization with the same algorithms. Run **python test_components.py** for coordinate arrangements through dimension five, labelled configuration spaces, spheres, products of hyperbolas, projection, direct closure tests and 48 comparisons with the planar algorithm.

## components.py

```python
"""Connected components and inclusion ranks for real semialgebraic regions."""
from functools import lru_cache
from itertools import combinations
import engine
import real_charts as r
import plane

need = r.need


def support(f):
    return tuple(i for i,z in enumerate(zip(*(e for e,v in f))) if any(z))


def derivative(f,i):
    terms = []
    for e,c in f:
        if e[i]:
            u = list(e)
            u[i] -= 1
            terms.append((tuple(u),c*e[i]))
    return r.primitive(r.pack(terms))


def enlarge(n,family):
    polys = dict.fromkeys(family)
    for f in family:
        axes = support(f)
        k = axes[0] if len(axes)==1 else n-1
        d = derivative(f,k)
        while d:
            polys[d] = None
            d = derivative(d,k)
    return tuple(polys)


def cells_tower(n,family):
    if n==0:
        return r.tower(0,family)
    fam = enlarge(n,family)
    lower = dict.fromkeys(q for x in fam for a in r.coeffs(x) if a
                          for q,d in r.parts(a)[1])
    while True:
        prev = cells_tower(n-1,tuple(lower))
        base,signs,_ = prev[-1]
        ids,kids,missing = {},[],{}
        for row in signs:
            try:
                table = r.bottom(fam) if n==1 else r.chart(fam,dict(zip(base,row)))
            except r.Missing as ex:
                missing[ex.args[0]] = None
                continue
            need(len(table)==len(set(table)))
            kids.append(tuple(ids.setdefault(s,len(ids)) for s in table))
        if not missing:
            return prev+[(fam,tuple(ids),tuple(kids))]
        lower.update(missing)


def expanded(tower):
    n = len(tower)-1
    records = [([],[],0)]
    polys = []
    slices = []
    for j in range(1,n+1):
        family,rows,children = tower[j]
        start = len(polys)
        polys.extend(tuple((e+(0,)*(n-j),c) for e,c in f) for f in family)
        slices.append((start,len(polys)))
        records = [(path+[k],signs+list(rows[i]),i)
                   for path,signs,index in records for k,i in enumerate(children[index])]
    return polys,records


def formula(data,names):
    terms = []
    for f,s in data:
        summands = []
        for e,v in f:
            factors = [["pow",u,k] for u,k in zip(names,e) if k]
            summands.append(["*",v]+factors)
        q = ["+"]+summands if summands else 0
        terms.append([["<","=",">"][s+1],q,0])
    return ["and"]+terms


def general_incidence(source,target,n):
    # A point of target lies in the closure of source in the maximum norm.
    x,y = (["v"+str(i) for i in range(n)],["w"+str(i) for i in range(n)])
    within = [["and",["<",["-",u,v],"e"],["<",["-",v,u],"e"]] for u,v in zip(x,y)]
    phi = ["and",formula(target,y),
           ["or",["<=","e",0],["and",formula(source,x)]+within]]
    prefix = [["exists",v] for v in y]+[["forall","e"]]+[["exists",u] for u in x]
    return r.eliminate([],prefix,[phi])["values"][0][0]


def incident_factory(polys,n):
    active = [support(f) for f in polys]
    roots = list(range(n))
    def root(i):
        while roots[i]!=i:
            i = roots[i]
        return i
    for axes in active:
        for i in axes[1:]:
            roots[root(i)] = root(axes[0])
    blocks = {}
    for i in range(n):
        blocks.setdefault(root(i),[]).append(i)
    groups = []
    for block in blocks.values():
        js = [j for j,t in enumerate(active) if t and t[0] in block]
        fs = tuple(tuple((tuple(e[i] for i in block),c) for e,c in polys[j]) for j in js)
        groups.append((js,fs,len(block)))
    @lru_cache(None)
    def hit(fs,s,t,k):
        if s==t:
            return True
        # Axis signs are recorded in every cell. Interpolate within a closed
        # orthant after a compatible per-coordinate power change.
        critical = [f for f,a,b in zip(fs,s,t) if not (a==b and a!=0)
                    and len(support(f))>1 and len(f)>1]
        powers = [set() for _ in range(k)]
        additive = True
        for f in critical:
            for e,v in f:
                if sum(i>0 for i in e)>1:
                    additive = False
                for j,d in enumerate(e):
                    if d:
                        powers[j].add(d)
        if additive and all(len(z)<=1 for z in powers):
            return True
        # With matching coordinate signs, geometric interpolation also
        # preserves compatible binomial signs, including equality.
        signs_match = all(a==b for f,a,b in zip(fs,s,t)
                          if len(f)==1 and sum(f[0][0])==1)
        if signs_match and all(len(f)<=2 for f in critical):
            return True
        source,target = list(zip(fs,s)),list(zip(fs,t))
        if k==2:
            names = ["x","y"]
            z = ["or",formula(source,names),formula(target,names)]
            p = dict(kind="plane",legal=z,questions={},budget=0)
            return plane.build(p)[1]["components"]==1
        return general_incidence(source,target,k)
    def incident(a,b):
        pa,s,_ = a
        pb,t,_ = b
        if any(v and u!=v for u,v in zip(s,t)):
            return False
        i = next(j for j in range(n) if pa[j]!=pb[j])
        if pa[i]%2 or abs(pa[i]-pb[i])!=1:
            return False
        if i==n-1:
            return True
        for ids,fs,k in groups:
            if not hit(fs,tuple(s[j] for j in ids),tuple(t[j] for j in ids),k):
                return False
        return True
    return incident


def parse(p):
    need(type(p) is dict and set(p)=={"kind","coordinates","prefix","regions","target",
         "questions","budget"} and p["kind"]=="components")
    a,fs,q = p["coordinates"],p["regions"],p["questions"]
    need(type(a) is list and a and type(fs) is list and fs)
    need(type(p["target"]) is int and 0<=p["target"]<len(fs))
    need(type(q) is dict and all(type(k) is str and k for k in q))
    need(type(p["budget"]) is int and p["budget"]>=0)
    for t in q.values():
        need(type(t) is list and len(t)==2 and type(t[1]) is int and t[1]>0)
    names = sorted(q)
    forms = fs+[q[k][0] for k in names]
    r.parse(a,p["prefix"],forms)
    return a,forms,names,[q[k][1] for k in names]


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,KeyError,ValueError,RecursionError,IndexError):
        return False


def bounds(p):
    a,forms,names,_ = parse(p)
    return dict(law="semialgebraic components",dimension=len(a),
                regions=len(p["regions"]),questions=len(names))


def decompose(p):
    coords,forms,names,costs = parse(p)
    n = len(coords)
    z = r.eliminate(coords,p["prefix"],forms)
    family = r.decode(z["polynomials"],n)
    values = {tuple(row):v for row,v in zip(z["signs"],z["values"])}
    axes = tuple(((tuple(int(i==j) for i in range(n)),1),) for j in range(n))
    tower = cells_tower(n,tuple(dict.fromkeys(family+axes)))
    polys,raw = expanded(tower)
    m = len(p["regions"])
    cells,records = [],[]
    for path,s,j in raw:
        v = values[tower[-1][1][j][:len(family)]]
        if any(v[:m]):
            cells.append(dict(path=path,signs=s,regions=v[:m],bits=v[m:]))
            records.append((path,s,j))
    incident = incident_factory(polys,n)
    edges = []
    for i,j in combinations(range(len(cells)),2):
        if not any(b and c for b,c in zip(cells[i]["regions"],cells[j]["regions"])):
            continue
        if incident(records[i],records[j]) or incident(records[j],records[i]):
            edges.append([i,j])
    partitions = []
    for k in range(m):
        parent = {i:i for i,x in enumerate(cells) if x["regions"][k]}
        def root(i):
            while parent[i]!=i:
                parent[i] = parent[parent[i]]
                i = parent[i]
            return i
        for i,j in edges:
            if i in parent and j in parent:
                parent[root(i)] = root(j)
        labels = {}
        partitions.append({i:labels.setdefault(root(i),len(labels)) for i in parent})
    ranks = [[len({b[i] for i in a}) if a.keys()<=b.keys() else None
              for b in partitions] for a in partitions]
    for i,x in enumerate(cells):
        x["labels"] = [a.get(i) for a in partitions]
    target = partitions[p["target"]]
    answers = sorted(set(map(str,target.values())))
    g = engine.Profile.from_tests(names,costs,answers or ["empty"])
    for i,label in target.items():
        g.worlds |= 1<<i
        g.ok[str(label)] |= 1<<i
        for j,b in enumerate(cells[i]["bits"]):
            if b:
                g.bits[j] |= 1<<i
    info = dict(cells=cells,polynomials=r.encode(polys),edges=edges,ranks=ranks)
    return info,g


def solve(p):
    if not recognizes(p):
        return None
    info,g = decompose(p)
    seen = {}
    for i,cell in enumerate(info["cells"]):
        label = cell["labels"][p["target"]]
        if label is None:
            continue
        k = seen.setdefault(tuple(cell["bits"]),i)
        if info["cells"][k]["labels"][p["target"]]!=label:
            return dict(answer=False,conflict=[k,i],partition=info)
    price,tree = g.optimize()
    need(g.check_plan(tree,g.worlds)==price)
    return dict(answer=price<=p["budget"],price=price,tree=tree,partition=info)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(z)==engine.canonical(solve(p))
    except (TypeError,IndexError,KeyError,ValueError,RecursionError,ArithmeticError):
        return False


def install():
    import sys
    engine.MODULES["components"] = sys.modules[__name__]
```

## test_components.py

```python
from itertools import combinations
from random import Random
from math import factorial
import json
import components as c
import plane
import engine


def task(names,regions,questions=None,b=0,prefix=None):
    return dict(kind="components",coordinates=list(names),regions=regions,
                prefix=prefix or [],questions=questions or {},target=0,budget=b)


def check(p,expected):
    z = c.solve(p)
    assert z["partition"]["ranks"]==expected,(p,z["partition"]["ranks"])
    assert c.verify(p,json.loads(json.dumps(z)))
    return z


def space():
    for d in range(1,6):
        names = list("xyzuv"[:d])
        planes = [["!=",x,0] for x in names]
        regions = [["and"]+planes,planes[0],True]
        qs = {x:[[">",x,0],1] for x in names}
        ranks = [[2**d,2,1],[2 if d==1 else None,2,1],[None,None,1]]
        p = task(names,regions,qs,d)
        z = check(p,ranks)
        assert z["answer"] and z["price"]==d
    # Configuration spaces of labelled distinct points on a line.
    for d in (2,3,4):
        names = list("xyzu"[:d])
        region = ["and"]+[["!=",x,y] for x,y in combinations(names,2)]
        check(task(names,[region]),[[factorial(d)]])
    for d in (2,3):
        names = list("xyz"[:d])
        f = ["+"]+[["pow",x,2] for x in names]
        check(task(names,[["=",f,1],["!=",f,1],True]),
              [[1,None,1],[None,2,1],[None,None,1]])
    # Products of two hyperbolas, then remove one equality.
    a = ["=",["*","x","y"],1]
    b = ["=",["*","z","w"],1]
    check(task("xyzw",[["and",a,b],a,True]),[[4,2,1],[None,2,1],[None,None,1]])
    # Projection of a circle onto a coordinate axis, with two free coordinates.
    f = ["=",["+",["pow","x",2],["pow","u",2]],1]
    check(task("xyz",[f,["<","x",2],True],prefix=[["exists","u"]]),
          [[1,1,1],[None,1,1],[None,None,1]])
    c.install()
    out = engine.solve(task("xyz",[True]))
    assert out["answer"] and engine.verify(task("xyz",[True]),out)


def incidence():
    # Exercise closure quantification directly on open intervals and points.
    x = (((1,),1),)
    y = (((0,),-1),((1,),1))
    assert c.general_incidence([(x,1),(y,-1)],[(x,0)],1)
    assert not c.general_incidence([(y,1)],[(x,0)],1)
    # Test logarithmic interpolation on a nonzero orthant.
    f = ["=",["*","x","y","z"],1]
    check(task("xyz",[f,True]),[[4,1],[None,1]])


def comparison():
    rng = Random(32)
    for i in range(48):
        test = []
        for j in range(3):
            x,y = rng.choice(list("xy")),rng.choice(list("xy"))
            op = rng.choice(["<","!=",">=","="])
            test.append([op,["+",["*",rng.randrange(-2,3),x],y],rng.randrange(-1,2)])
        region = ["or",test[0],["and",test[1],test[2]]]
        other = dict(kind="plane",legal=region,questions={},budget=0)
        expected = plane.solve(other)["partition"]["components"]
        assert c.solve(task("xy",[region]))["partition"]["ranks"]==[[expected]]
    return 48


if __name__=="__main__":
    space()
    print("space examples passed")
    incidence()
    print("incidence examples passed")
    print(comparison(),"planar comparisons")
```
