# Integral persistence for Boolean regions in moving hyperplane arrangements

Let $f_1,\ldots,f_m$ be affine functions on $\mathbb R^d$ with coefficients polynomial in hidden real parameters. A region is any Boolean combination of sign tests on these functions. Strict and weak inequalities, equalities, nonclosed unions, degeneracies and unbounded regions are allowed. For a list of requested inclusions $X\subseteq Y$ and degrees, compute the following data simultaneously.

* Detect failure of each inclusion.
* For a valid inclusion, compute the source, target, kernel, image and cokernel of $H_j(X;\mathbb Z)\to H_j(Y;\mathbb Z)$ as finitely generated abelian groups.
* Compute the corresponding dimensions over all fields, specifying the generic answer and every exceptional prime characteristic.
* Given a legal-parameter formula and priced Boolean questions, find the minimum worst-case price of identifying this whole list, or give two indistinguishable parameter cases with different lists.

One example uses three lines $x=0$, $y=0$ and $x+y=t$. Their union gains a loop precisely when $t\ne0$. Asking separately for positivity and negativity at prices one and two suffices for price three. A direct equality query of price four can be skipped. Another example realizes a loop in a real projective plane with six coordinate forms. Its image in integral degree one is cyclic of order two, a distinction invisible over characteristic zero.

## Realizable signs by signed minors

Homogenize the affine functions to row vectors on $(t_0,x_1,\ldots,x_d)$ and add a first row $e_0$ prescribed positive. Any realization can be rescaled to $t_0=1$. Append padding rows $e_1,\ldots,e_d$ only for computing minors. The full matrix now spans dimension $D=d+1$.

For each subset of $D+1$ rows, the alternating signed determinants obtained by deleting one row give a dependence, by expansion of a determinant with a repeated column. Discard the zero vector and dependences using a padding row with nonzero coefficient. Every minimal dependent support of the unpadded rows occurs. Delete one of its elements, extend the remaining independent rows to a basis using the available rows, then restore the deleted element. The resulting dependence space has dimension one and the cofactor vector is nonzero.

For proposed signs $\sigma_i$, reject exactly when some retained dependence $c$ has at least one nonzero $c_i\sigma_i$ and all its nonzero products have the same sign. Necessity follows by taking the dependence on a realizing vector. Here is sufficiency.

Project the rows of prescribed nonzero sign, after multiplying them by their signs, orthogonally to the common kernel of the zero rows. A strictly positive functional on the projected list exists unless zero belongs to their convex hull. Indeed a nearest point to zero in that compact hull, if nonzero, has positive inner product with every listed point by differentiating squared distance along the joining segment. If zero belongs to the hull we obtain a row dependence with nonnegative products $c_i\sigma_i$, at least one positive. Coefficients on zero rows are unrestricted.

To reduce to a minimal support, keep the signs of all the current nonzero coefficients, including those on zero rows. If the dependence space on that support has dimension greater than one, take an independent dependence and subtract a multiple of the original so the componentwise ratios to the original have both signs. Move in both directions until a coefficient first vanishes. The original is a convex combination of the two endpoints, both with smaller support and compatible signs. At least one retains a positive product. Repeat to reach a one-dimensional dependence with minimal support. This gives exactly one of the obstructions above.

The solver generates sign vectors incrementally, applying each obstruction once its final row is assigned. Only signs of maximal minors are needed. Use the sign solver of **RealCharts.md** to obtain all simultaneous values of these signs, the legal condition and the question answers. Coefficients depend only on the free parameters, so an optional extra quantifier prefix for the legal condition and questions leaves the minor tests unchanged.

## A finite model valid for arbitrary cell unions

For each realizable sign vector let its cell consist of the points with exactly those signs. These are relatively open convex polyhedra. Write $u\le v$ if every nonzero sign of $u$ agrees with the corresponding sign of $v$. This means the cell of $u$ lies in the closure of that of $v$. Necessity follows by continuity, and the open segment from a point of $u$ toward a point of $v$ realizes $v$.

Select any collection of cells. The finite complex having the selected cells as vertices and strict chains as simplices models their union up to homotopy, compatibly with inclusion. The details for unbounded and nonclosed sets are important.

First choose an open cube containing a point of every cell. Intersecting with it preserves the homotopy type of every union, naturally via the inclusion. To see this, cut all closed unit grid cubes by the hyperplanes and triangulate compatibly by choosing a point in the relative interior of each face and coning the triangulation of its boundary to that point. This gives a locally finite triangulation. Send each vertex to a chosen point of its original sign cell inside the open cube, and extend affinely on simplices. In every simplex the vertex signs are compatible face by face. A convex combination has a nonzero sign exactly where some positive-weight vertex has that nonzero sign. Hence the map preserves each sign cell. The straight homotopy to the identity stays in each cell by convexity and stays inside the cube for points starting there. This gives the required homotopy inverse simultaneously for every union.

Next cut the closed cube by the arrangement and perform the same face triangulation. The faces whose relative interiors lie inside the open cube correspond precisely to the original sign vectors. Each is the closure of the corresponding cell clipped to the open cube. Their inclusion order is unchanged, by the segment argument inside the cube. Extra faces lie in the boundary. In a simplex indexed by a face chain, the largest positive-weight face determines the relative interior containing the point. Thus a point of the selected union has at least one positive barycentric coordinate at a selected face. Erase the other coordinates and renormalize the selected ones. This map is continuous on that union by the positive denominator. Straight interpolation keeps the largest positive-weight face selected and retracts the union onto the chain complex of the selected faces, meaning the simplicial complex of their chains.

The inclusion of this finite realization into the clipped union commutes with enlarging the list of selected cells. Composing with the open-cube inclusion therefore identifies all requested maps on homology. This argument uses the usual identification of simplicial and singular homology for finite simplicial complexes. One way to see the identification is to filter by skeleta. Excision and the relative homology of a disk modulo its boundary give a free relative group in the face dimension for each oriented face and zero in other dimensions. The long exact sequences of successive skeleta give the alternating face boundary by restricting the oriented simplex to its facets. These identifications respect subcomplex inclusions.

## Computation and observation price

Enumerate chains through one degree above the largest requested degree. For each valid inclusion use the identity on the corresponding vertex indices, then the integer map calculation of **Integral.md**. A field rank can differ from its characteristic-zero value only at a prime dividing some nonunit Smith factor of the five matrices there. Factor those positive integers, compute the dimensions at the candidate primes and keep exactly the actual changes.

Each legal real sign row gives one list and one tuple of priced bits. If equal bit tuples give different lists, no decision tree can work. Otherwise the Universal Engine finite profile solver groups lists by equality, minimizes the worst path price and checks its tree. This reduction uses every realized chart row. It needs no generic-position assumption.

## Interface

Save the listings with real_charts.py from **RealCharts.md**, integral.py from **Integral.md** and the Universal Engine files. Call arrangement.install() to register the adapter. Each named form is a list starting with the constant term, followed by one coefficient for each spatial coordinate. Entries use real polynomial expression syntax. Region comparisons give a relation to zero and a form name, combined with and, or and not. Each map request names a source set, target set and nonnegative degree. The other fields specify free hidden parameters, a quantifier prefix, legality, question formulas with positive integer prices, and budget. A null map entry records a failed inclusion. The returned values list is indexed by the decimal tree answers when legal rows exist.

Run test_arrangement.py with assertions enabled. Tests cover punctured spaces, chambers, mixed inequalities, a moving triple of lines, 85 comparisons against direct real sign elimination, and the projective example. In that example nonnegative coordinates with nonempty support in the listed facets form a cone without its apex. Dividing by their sum retracts it onto the triangulation on the standard simplex. The loop is the subcomplex on the three specified edges.

Verification reruns the exact procedure. Determinant enumeration, sign charts, chains, integer matrices and prime factorization can all be expensive. The output concerns the specified maps individually. Joint classification of an entire integral persistence diagram up to isomorphism would require further information.

## arrangement.py

```python
"""Homology maps for Boolean regions in a moving real hyperplane arrangement."""
from functools import lru_cache
from itertools import combinations
import engine
import integral
import real_charts as real

need = real.need
cmp = {"=":{0},"!=":{-1,1},">":{1},"<":{-1},">=":{0,1},"<=":{-1,0}}


def choose(f,names):
    if type(f) is bool:
        return lambda s:f
    need(type(f) is list and f and type(f[0]) is str)
    if f[0] in ("and","or","not"):
        a = [choose(x,names) for x in f[1:]]
        if f[0]=="not":
            need(len(a)==1)
            return lambda s:not a[0](s)
        op = all if f[0]=="and" else any
        return lambda s:op(g(s) for g in a)
    need(f[0] in cmp and len(f)==2 and f[1] in names)
    j = names.index(f[1])
    return lambda s:s[j] in cmp[f[0]]


def parse(p):
    need(type(p) is dict and set(p)=={"kind","free","prefix","legal","questions",
             "forms","sets","maps","budget"} and p["kind"]=="arrangement")
    need(type(p["budget"]) is int and p["budget"]>=0)
    q,forms,sets = p["questions"],p["forms"],p["sets"]
    for a in (q,forms,sets):
        need(type(a) is dict and all(type(x) is str and x for x in a))
    need(forms and sets)
    for v in q.values():
        need(type(v) is list and len(v)==2 and type(v[1]) is int and v[1]>0)
    names = sorted(q)
    tests = [p["legal"]]+[q[x][0] for x in names]
    real.parse(p["free"],p["prefix"],tests)
    need(all(type(x) is list and x for x in forms.values())
         and len({len(x) for x in forms.values()})==1)
    real.parse(p["free"],[],[["=",x,0] for a in forms.values() for x in a])
    labels = sorted(forms)
    regions = {x:choose(f,labels) for x,f in sets.items()}
    need(type(p["maps"]) is list)
    for row in p["maps"]:
        need(type(row) is list and len(row)==3 and row[0] in sets and row[1] in sets
             and type(row[2]) is int and row[2]>=0)
    return tests,names,[q[x][1] for x in names],[forms[x] for x in labels],regions


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    rows = parse(p)[3]
    return dict(law="arrangement integral maps",dimension=len(rows[0])-1,
                forms=len(rows),parameters=len(p["free"]))


def minors(forms):
    d = len(forms[0])
    basis = [[int(i==j) for j in range(d)] for i in range(d)]
    rows = basis[:1]+forms+basis[1:]
    def mul(x,y):
        if x==0 or y==0:
            return 0
        if x==1:
            return y
        if y==1:
            return x
        if type(x) is int and type(y) is int:
            return x*y
        return ["*",x,y]
    @lru_cache(None)
    def det(a):
        if not a:
            return 1
        j = d-len(a)
        z = [mul(mul((-1)**i,rows[k][j]),det(a[:i]+a[i+1:]))
             for i,k in enumerate(a) if rows[k][j]!=0]
        z = [t for t in z if t!=0]
        if all(type(t) is int for t in z):
            return sum(z)
        return z[0] if len(z)==1 else ["+",*z]
    return {a:det(a) for a in combinations(range(len(rows)),d)}


def patterns(n,d,signs):
    # The initial row is fixed positive, followed by n forms and d-1 padding rows.
    constraints = [set() for _ in range(n+1)]
    for a in combinations(range(d+n),d+1):
        c = [(j,(-1)**i*signs[a[:i]+a[i+1:]]) for i,j in enumerate(a)]
        c = tuple((j,v) for j,v in c if v)
        if c and c[-1][0]<=n:
            constraints[c[-1][0]].add(c)
    def walk(bits):
        j = len(bits)-1
        for c in constraints[j]:
            signs = {v*bits[k] for k,v in c if bits[k]}
            if len(signs)==1:
                return
        if j==n:
            yield bits[1:]
            return
        for x in (-1,0,1):
            yield from walk(bits+(x,))
    return tuple(walk((1,)))


def poset(points):
    points = sorted(points,key=lambda v:(sum(bool(x) for x in v),v))
    above = [[j for j in range(i+1,len(points))
              if all(not x or x==y for x,y in zip(v,points[j]))]
             for i,v in enumerate(points)]
    return points,above


def chains(above,selected,d):
    levels = [[(i,) for i in sorted(selected)]]
    for j in range(d+1):
        levels.append([x+(k,) for x in levels[-1] for k in above[x[-1]] if k in selected])
    return levels


def primes(v):
    a = 2
    while a*a<=v:
        if v%a==0:
            yield a
            while v%a==0:
                v //= a
        a += 1
    if v>1:
        yield v


def summary(data):
    exceptions = {p for ds in data["ranks"][2] for x in ds for p in primes(x)}
    base = integral.at_characteristic(data)
    changes = []
    for p in sorted(exceptions):
        z = integral.at_characteristic(data,p)
        if z!=base:
            changes.append([p,z])
    return dict(integral=data["groups"],generic=base,exceptions=changes)


def compute(points,regions,maps):
    points,above = poset(points)
    subset = {x:{i for i,v in enumerate(points) if f(v)} for x,f in regions.items()}
    d = max((k for a,b,k in maps),default=0)
    complexes = {x:chains(above,u,d) for x,u in subset.items()}
    identity = {i:i for i in range(len(points))}
    return [summary(integral.induced(complexes[x],complexes[y],identity,k))
            if subset[x]<=subset[y] else None for x,y,k in maps]


def cases(p):
    tests,names,costs,forms,regions = parse(p)
    dets = minors(forms)
    known = {k:(v>0)-(v<0) for k,v in dets.items() if type(v) is int}
    unknown = [k for k in dets if k not in known]
    extras = [[op,dets[k],0] for k in unknown for op in (">","<")]
    chart = real.eliminate(p["free"],p["prefix"],tests+extras)
    rows,cache = [],{}
    for j,record in enumerate(chart["values"]):
        if not record[0]:
            continue
        tail = record[len(tests):]
        signs = known.copy()
        for k,x,y in zip(unknown,tail[::2],tail[1::2]):
            signs[k] = int(x)-int(y)
        points = patterns(len(forms),len(forms[0]),signs)
        if points not in cache:
            cache[points] = compute(points,regions,p["maps"])
        rows.append(dict(row=j,bits=record[1:len(tests)],cells=list(map(list,points)),
                         answer=cache[points]))
    return names,costs,chart,rows


def plan(names,costs,rows,budget):
    index,values = {},[]
    labels = []
    for row in rows:
        key = engine.canonical(row["answer"])
        if key not in index:
            index[key] = str(len(index))
            values.append(row["answer"])
        labels.append(index[key])
    game = engine.Profile.from_tests(names,costs,list(index.values()) or ["empty"])
    seen = {}
    for j,row in enumerate(rows):
        i = seen.setdefault(tuple(row["bits"]),j)
        if labels[i]!=labels[j]:
            return dict(answer=False,conflict=[i,j])
        game.worlds |= 1<<j
        game.ok[labels[j]] |= 1<<j
        for i,b in enumerate(row["bits"]):
            if b:
                game.bits[i] |= 1<<j
    price,tree = game.optimize()
    need(game.check_plan(tree,game.worlds)==price)
    return dict(answer=price<=budget,price=price,tree=tree,values=values)


def solve(p):
    if not recognizes(p):
        return None
    names,costs,chart,rows = cases(p)
    return dict(chart=chart,rows=rows,**plan(names,costs,rows,p["budget"]))


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["arrangement"] = sys.modules[__name__]
```

## test_arrangement.py

```python
from itertools import product
from random import Random
import engine
import arrangement as a
import real_charts as r


def task(forms,sets,maps):
    return dict(kind="arrangement",free=[],prefix=[],legal=True,questions={},budget=0,
                forms=forms,sets=sets,maps=maps)


def coordinate(n):
    return {str(i):[0]+[int(i==j) for j in range(n)] for i in range(n)}


def geometric():
    names = ["x","y","z"]
    for n in range(1,4):
        forms = coordinate(n)
        tests = [["!=" ,x] for x in forms]
        sets = dict(punctured=["or",*tests],chambers=["and",*tests],whole=True)
        maps = [["punctured","punctured",n-1],["chambers","whole",0],
                ["whole","punctured",0],["punctured","whole",n-1]]
        z = a.solve(task(forms,sets,maps))["values"][0]
        assert z[0]["integral"]["image"]==[1+int(n==1),[]]
        assert z[1]["integral"]["kernel"]==[2**n-1,[]]
        assert z[2] is None and z[3]["generic"]["image"]==int(n==1)
    # A missing point in the plane can be filled by restoring the point.
    p = task(coordinate(2),dict(s=["or",["=","0"],[">","1"]]),[["s","s",0],["s","s",1]])
    z = a.solve(p)["values"][0]
    assert [x["generic"]["image"] for x in z]==[1,0]
    p = task(dict(a=[0,1,0],b=[0,0,1],c=["t",-1,-1]),
             dict(lines=["or",["=","a"],["=","b"],["=","c"]]),[["lines","lines",1]])
    p.update(free=["t"],questions={"positive":[[">","t",0],1],"negative":[["<","t",0],2],
                                   "zero":[["=","t",0],4]},budget=3)
    a.install()
    z = engine.solve(p)
    y = z["evidence"]["test"]
    assert z["answer"] and engine.verify(p,z) and y["price"]==3
    assert sorted(w[0]["generic"]["image"] for w in y["values"])==[0,1]
    assert not a.solve(dict(p,questions={}))["answer"]
    assert a.solve(dict(p,legal=False))["price"]==0


def projective():
    facets = [set(x) for x in ("012","013","024","035","045","125","134","145","234","235")]
    def support(faces):
        return ["and",["or",*[[">",str(i)] for i in range(6)]],
                *[[">=",str(i)] for i in range(6)],
                ["or",*[["and",*[["=",str(i)] for i in range(6) if str(i) not in f]]
                        for f in faces]]]
    p = task(coordinate(6),dict(p=support(facets),s=support(["01","14","04"])),
             [["s","p",1],["p","p",2]])
    q,h = a.solve(p)["values"][0]
    assert q["integral"]["source"]==[1,[]] and q["integral"]["image"]==[0,[2]]
    assert q["generic"]["image"]==0 and q["exceptions"][0][1]["image"]==1
    assert h["integral"]["image"]==[0,[]] and h["exceptions"][0][1]["image"]==1


def charts():
    rng = Random(410)
    for i in range(85):
        d = rng.randrange(1,3)
        names = ["x","y"][:d]
        h = [[rng.randint(-2,2) for i in range(d+1)] for j in range(rng.randrange(1,6))]
        det = a.minors(h)
        pts = a.patterns(len(h),d+1,{k:(v>0)-(v<0) for k,v in det.items()})
        forms = [["+",row[0],*[["*",v,x] for v,x in zip(row[1:],names)]] for row in h]
        table = r.eliminate(names,[],[[op,f,0] for f in forms for op in (">","<")])
        verify = {tuple(int(x)-int(y) for x,y in zip(v[::2],v[1::2])) for v in table["values"]}
        assert set(pts)==verify,(h,pts,verify)
    return 85


if __name__=="__main__":
    geometric()
    print("Punctures, chambers and moving lines passed")
    projective()
    print("Six-coordinate projective example passed")
    print(charts(),"independent chart comparisons")
```
