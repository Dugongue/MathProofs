# Continuous probes and continuous replies in an adaptive tree

The unknown point $x$ lies in $[0,1]$. A question chooses a real threshold $t$ and reads $x\ge t$. A reply chooses a real number $y$ and must guarantee $|x-y|\le1/8$. Two questions suffice by bisection. The first threshold is $1/2$. Depending on the reply the second is $1/4$ or $3/4$. A menu of thresholds fixed in advance needs three tests to guarantee the same error.

This adapter synthesizes such trees from polynomial specifications. Each internal node and each leaf can choose **fresh real parameters**. It also allows global design variables fixed before any observations. With a finite price cap it finds the least successful integer budget up to that cap and returns a tree with exact algebraic parameters. For every budget up to the cap it describes all successful global designs by a quantifier-free sign table.

## Model

Let $u$ be the global design, constrained by $A(u)$, and $x$ the hidden tuple, constrained by $L(u,x)$. Both tuples are real. We require at least one legal hidden tuple. A probe type $i$ has a positive integer price $c_i$, a real parameter tuple $t$, an admissibility predicate $D_i(u,t)$ and a Boolean test $Q_i(u,t,x)$. A reply type $j$ has a real parameter tuple $s$, admissibility $E_j(u,s)$ and a validity predicate $G_j(u,s,x)$. The type lists are finite. All predicates are Boolean combinations of polynomial comparisons. Prices count observations only.

The designer knows $u$ and previous bits but cannot see $x$. Choices at distinct nodes may differ even for the same probe or reply type. A leaf must work for all legal points consistent with its path. Node parameter domains are enforced on the entire syntactic tree. Whole-tree cost is the maximum sum of query prices on a branch.

### Eliminate one history at a time

At a history $H$, keep the global variables and precisely the ancestor parameter variables as free coordinates. Write $C_H$ for $L$ conjoined with all the signed tests on this path. A leaf of type $j$ is possible on the region
$$
\exists s\; \bigl[E_j(u,s)\land
   \forall x\;(C_H(u,t_{\rm past},x)\Rightarrow G_j(u,s,x))\bigr].
$$
Let $W(H,b)$ be the union of these regions and, for each affordable probe type, the region
$$
\exists t\;\bigl[D_i(u,t)
 \land W(H\cdot(i,t,0),b-c_i)
 \land W(H\cdot(i,t,1),b-c_i)\bigr].
$$
The child histories respectively add the negated and positive form of the chosen predicate. The same $t$ occurs in both children. Descendant parameters inside the two child regions are quantified separately.

The recursion terminates by the positive price assumption. For correctness, a winning tree either supplies the universal leaf certificate or has an affordable root and two winning child trees. Conversely an allowed root parameter in the intersection of the two child regions lets us attach their independently chosen witnesses. This proves both implications by induction. At the root intersect with $A$ and $\exists x\,L$.

The real sign tower evaluates each leaf by eliminating the hidden tuple universally and then the leaf parameters existentially. At a split it embeds the two child descriptions in a common sign chart, intersects them with the domain and eliminates the current probe parameters. Every child region is a union of sign conditions, and omitting a polynomial column is safe only if the resulting labels agree on all rows identified. Quantified dimensions never include parameters belonging to two disjoint descendant branches simultaneously. Along a path they include the global coordinates, ancestor parameters and the current parameters, plus the hidden tuple at a leaf or legality check. The number of histories and sign chart sizes may nevertheless be very large.

### Recovering a witness

For each existential coordinate keep a successful child position in the ordered chart above the current sign row. These positions denote root points or open gaps. Starting with the design, choose a specified real root or a rational inside the selected gap as in **RealGraph.md**. At a split, assign the local probe parameters once, then use those values in both recursive selections. The sign oracle evaluates the projected child conditions at the assigned coordinates. A depth-first traversal gives the exact tree and a list of algebraic instructions. A coordinate chosen in the first subtree is absent from the polynomial scope of the second. Thus the procedure never uses information from an unvisited branch.

A negative answer is bounded by the supplied cap. A positive answer reports the least successful budget, since the program tests budgets in order. The verifier replays every history with the stored projection families. It uses the same arithmetic as the producer. The proof is informal.

## A sharp threshold formula and a compressed solver

For any nonempty compact $K\subseteq\mathbb R$ let $N$ be the least number of closed intervals of length $2\varepsilon$ covering $K$. Allow every threshold question at unit cost and an arbitrary real reply with error at most $\varepsilon\ge0$. When $N$ is finite the two exact costs are
$$
\text{adaptive}=\lceil\log_2 N\rceil,\qquad
\text{fixed in advance}=N-1.
$$

Each leaf supplies one covering interval centered at its reply, so depth $d$ requires $2^d\ge N$. A list of $m$ fixed thresholds gives at most $m+1$ distinct transcripts on the line. Conversely order a minimum cover by left endpoints. Use the center of the last interval starting at or before $x$. It covers $x$ because all intervals have equal length. The first left endpoint is automatically at or below $x$. Testing the remaining endpoints in advance, or searching them by balanced bisection, attains the two bounds. If no finite cover exists neither finite strategy is possible. In particular for $K=[0,1]$ and $\varepsilon=2^{-d-1}$ the costs are $d$ and $2^d-1$.

For a finite union of closed rational intervals the listing gives a compressed exact algorithm. Start the next interval at the infimum of the uncovered part of $K$. If the preceding cover ends at $u$ within a component still requiring coverage, the next interval starts at $u$ even when $u$ itself is covered. This convention handles strict right tails. The greedy right endpoint after each step is at least that of the corresponding interval of any ordered cover without unused initial intervals. Indeed all points of $K$ beyond the greedy endpoint still have to be covered by the remaining intervals of the other cover, so its next left endpoint cannot exceed their infimum. Equal lengths preserve the endpoint order. This proves optimality. On a single component the consecutive starts form an arithmetic progression, which the implementation records as one run. At zero error only finite point sets admit a finite solution.

## Running the listings

Use **real_charts.py** from **RealCharts.md**, **real_graph.py** from **RealGraph.md**, and the Universal Engine modules. Call **adaptive_real.install()** for portfolio use. A problem declares **free**, **allowed**, **world**, **legal**, **probes**, **replies**, **budget**, and **kind** equal to **adaptive_real**. Free and world variables are disjoint lists of names. Reserve names beginning with **@** for internal use. Each template declares local names in **bind**, a **domain** in the free and local names, and a **predicate** that can additionally refer to the world. Probe templates include a positive **cost**. Operators follow the syntax of the real sign adapter.

**solve** reports a region for every budget starting at zero. A region contains its polynomial family in free-coordinate order and precisely the accepted sign vectors. A returned tree references the named algebraic instructions in **coordinates**. Root indices are one-based among distinct real roots of the specialized polynomial, using the listed earlier variables followed by the selected variable. Rational choices are given as strings. A per-node parameter list follows the template's binding order.

**thresholds(intervals,error)** separately returns a compressed optimal plan for closed rational intervals, with integers or rational strings as input. **play(plan,read)** obtains an exact answer by calling the supplied threshold reader. Run **python test_adaptive.py** for 120 finite covering comparisons, a compressed example with $10^{100}$ leaves, 40 comparisons with the finite optimizer, isolated algebraic thresholds and the two-level approximation problem.

## adaptive_real.py

```python
"""Bounded adaptive trees with fresh real parameters at every node."""
import engine
import real_charts as r
from real_graph import Sample, factor

need = r.need


def parse(p):
    need(type(p) is dict and set(p)=={"kind","free","allowed","world","legal",
         "probes","replies","budget"} and p["kind"]=="adaptive_real")
    a,x = p["free"],p["world"]
    need(type(x) is list and type(p["budget"]) is int and p["budget"]>=0)
    r.parse(a,[],[p["allowed"]])
    r.parse(a+x,[],[p["legal"]])
    need(all(not v.startswith("@") for v in a+x))
    for key in ("probes","replies"):
        need(type(p[key]) is dict and (key=="probes" or p[key]))
        for name,z in p[key].items():
            need(type(name) is str and name and type(z) is dict and type(z["bind"]) is list)
            fields = {"bind","domain","predicate"}
            if key=="probes":
                fields.add("cost")
                need(type(z["cost"]) is int and z["cost"]>0)
            need(set(z)==fields)
            r.parse(a+z["bind"],[],[z["domain"]])
            r.parse(a+z["bind"]+x,[],[z["predicate"]])


def recognizes(p):
    try:
        parse(p)
        return True
    except (KeyError,TypeError,IndexError,ValueError,RecursionError):
        return False


def bounds(p):
    parse(p)
    d = p["budget"]//min((q["cost"] for q in p["probes"].values()),default=p["budget"]+1)
    return dict(law="real adaptive histories",depth=d,probes=len(p["probes"]),
                replies=len(p["replies"]))


def rename(f,env):
    if type(f) is list:
        return [f[0]]+[rename(a,env) for a in f[1:]]
    return env.get(f,f) if type(f) is str else f


def times(a,b):
    return tuple(a[i] for i in b)


class Book:
    def __init__(self,receipt=None):
        self.receipt = receipt
        self.used = []

    def lift(self,n,polys):
        proof = None
        if self.receipt is not None:
            proof = self.receipt[len(self.used)]
            need(type(proof) is list and len(proof)==n)
        t = r.tower(n,polys,proof)
        self.used.append([r.encode(s[0]) for s in t[:-1]])
        return t


class Option:
    def __init__(self,level,labels,start,end):
        self.level = level
        self.start = start
        self.picks = {}
        for j in reversed(range(start+1,end+1)):
            choices = []
            for row in level[j][2]:
                choices.append(next((k for k,i in enumerate(row) if labels[i]),None))
            self.picks[j] = choices
            labels = [k is not None for k in choices]
        polys,rows,_ = level[start]
        self.success = dict(zip(rows,labels))
        _,self.polys,self.labels = factor([],polys,self.success)

    def select(self,sample,prior,local):
        polys,rows,_ = self.level[self.start]
        s = sample.signs(prior,polys)
        i = rows.index(s)
        need(self.success[s])
        for j,v in enumerate(local,self.start+1):
            fam,_,edges = self.level[j]
            k = self.picks[j][i]
            sample.choose(v,prior+local[:j-self.start-1],fam,k)
            i = edges[i][k]


def conjunction(book,scope,formula,children):
    """A domain intersected with the winning sets of zero or more children."""
    fam,tests = r.parse(scope,[],[formula])
    pool = dict.fromkeys(fam)
    indices = []
    for options in children:
        tests_here = []
        for t in options:
            pool.update(dict.fromkeys(t.polys))
            tests_here.append(t)
        indices.append(tests_here)
    ids = {x:i for i,x in enumerate(pool)}
    track = [[([ids[x] for x in t.polys],t.labels) for t in group] for group in indices]
    levels = book.lift(len(scope),tuple(pool))
    labels = [tests[0](row) and all(any(table[times(row,index)] for index,table in group)
                                    for group in track) for row in levels[-1][1]]
    return levels,labels


def node(p,book,path,history,prior,budget):
    opts = []
    for kind in ("replies","probes"):
        for name,z in sorted(p[kind].items()):
            leaf = kind=="replies"
            if not leaf and z["cost"]>budget:
                continue
            local = ["@"+path+"_"+str(i) for i in range(len(z["bind"]))]
            env = dict(zip(z["bind"],local))
            scope = prior+local
            domain = rename(z["domain"],env)
            f = rename(z["predicate"],env)
            if leaf:
                family,pred = r.parse(scope+p["world"],[],
                    [["and",domain,["or",["not",history],f]]])
                level = book.lift(len(scope)+len(p["world"]),family)
                labels = [pred[0](row) for row in level[-1][1]]
                for j in range(len(level)-1,len(scope),-1):
                    labels = [all(labels[i] for i in kids) for kids in level[j][2]]
                branches = []
            else:
                branches = [node(p,book,path+str(bit),["and",history,f if bit else ["not",f]],
                                 scope,budget-z["cost"]) for bit in (0,1)]
                level,labels = conjunction(book,scope,domain,branches)
            opt = Option(level,labels,len(prior),len(scope))
            if any(opt.labels.values()):
                opt.name,opt.local,opt.branches = name,local,branches
                opts.append(opt)
    return opts


def extract(options,sample,prior):
    opt = next(t for t in options if t.labels[sample.signs(prior,t.polys)])
    opt.select(sample,prior,opt.local)
    if not opt.branches:
        return {"return":opt.name,"parameters":opt.local}
    return {"ask":opt.name,"parameters":opt.local,
            "false":extract(opt.branches[0],sample,prior+opt.local),
            "true":extract(opt.branches[1],sample,prior+opt.local)}


def run(p,receipt=None):
    parse(p)
    book = Book(receipt)
    free = p["free"]
    # Exclude vacuous success caused by choosing a design with no legal worlds.
    family,pred = r.parse(free+p["world"],[],[p["legal"]])
    levels = book.lift(len(free)+len(p["world"]),family)
    values = [pred[0](row) for row in levels[-1][1]]
    for j in range(len(levels)-1,len(free),-1):
        values = [any(values[i] for i in kids) for kids in levels[j][2]]
    allowed = Option(levels,values,len(free),len(free))
    regions = []
    price,tree,sample = None,None,None
    for b in range(p["budget"]+1):
        opts = node(p,book,"r",p["legal"],free,b)
        t,win = conjunction(book,free,p["allowed"],[opts,[allowed]])
        rows = [list(s) for s,yes in zip(t[-1][1],win) if yes]
        regions.append(dict(polynomials=r.encode(t[-1][0]),signs=rows))
        if price is None and any(win):
            price = b
            a = Sample()
            root = Option(t,win,0,len(free))
            root.select(a,[],free)
            tree = extract(opts,a,free)
            sample = a.log
    return dict(answer=price is not None,price=price,regions=regions,
                tree=tree,coordinates=sample,projection=book.used)


def solve(p):
    return run(p) if recognizes(p) else None


def verify(p,z):
    try:
        need(type(z["projection"]) is list)
        return engine.canonical(z)==engine.canonical(run(p,z["projection"]))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,RecursionError,StopIteration):
        return False


def thresholds(intervals,error):
    """An implicit optimal policy for a union of closed rational intervals."""
    from fractions import Fraction as F
    need(type(intervals) is list and intervals and type(error) in (str,int))
    width = 2*F(error)
    need(width>=0)
    parts = []
    for z in intervals:
        need(type(z) is list and len(z)==2 and all(type(x) in (str,int) for x in z))
        a,b = map(F,z)
        need(a<=b)
        parts.append((a,b))
    parts.sort()
    runs,total,last = [],0,None
    for a,b in parts:
        if last is not None and b<=last:
            continue
        if not width and a<b:
            return None
        start = a if last is None else max(a,last)
        ratio = (b-start)/width if width else F(0)
        length = max(1,-(-ratio.numerator//ratio.denominator))
        runs.append([str(start),length])
        total += length
        last = start+length*width
    return dict(width=str(width),runs=runs,leaves=total,
                adaptive=(total-1).bit_length(),fixed=total-1)


def play(plan,read):
    """Call read(t) to learn whether the hidden coordinate is at least t."""
    from fractions import Fraction as F
    w = F(plan["width"])
    def start(i):
        for a,k in plan["runs"]:
            if i<k:
                return F(a)+w*i
            i -= k
        raise ValueError("index outside cover")
    lo,hi = 0,plan["leaves"]-1
    while lo<hi:
        mid = (lo+hi+1)//2
        if read(start(mid)):
            lo = mid
        else:
            hi = mid-1
    return start(lo)+w/2


def install():
    import sys
    engine.MODULES["adaptive_real"] = sys.modules[__name__]
```

## test_adaptive.py

```python
"""Price comparison, synthesis and replay."""
from random import Random
from copy import deepcopy
from fractions import Fraction
import json
import engine
import adaptive_real as a


def interval():
    x,t = "x","t"
    legal = ["and",["<=",0,x],["<=",x,1]]
    good = ["and",["<=",["*",8,["-",x,t]],1],["<=",["*",8,["-",t,x]],1]]
    p = dict(kind="adaptive_real",free=[],allowed=True,world=[x],legal=legal,
             probes={"q":dict(bind=[t],domain=True,predicate=[">=",x,t],cost=1)},
             replies={"r":dict(bind=[t],domain=True,predicate=good)},budget=2)
    z = a.solve(p)
    assert z["price"]==2 and a.verify(p,json.loads(json.dumps(z)))
    env = {}
    for c in z["coordinates"]:
        # Each selected root in this instance is affine in its predecessors.
        if "rational" in c:
            env[c["variable"]] = Fraction(c["rational"])
            continue
        k,b = 0,0
        for e,v in c["polynomials"][0]:
            for i,j in enumerate(e[:-1]):
                v *= env[c["scope"][i]]**j
            if e[-1]:
                assert e[-1]==1
                k += v
            else:
                b += v
        env[c["variable"]] = Fraction(-b,k)
    assert {env["@r0_0"],env["@r_0"],env["@r1_0"]}=={
        Fraction(1,4),Fraction(1,2),Fraction(3,4)}
    for j in range(101):
        w = Fraction(j,100)
        node = z["tree"]
        while "ask" in node:
            v = env[node["parameters"][0]]
            node = node["true" if w>=v else "false"]
        assert abs(w-env[node["parameters"][0]])<=Fraction(1,8)
    z["coordinates"][0]["root"] = 4
    assert not a.verify(p,z)


def examples():
    q = dict(kind="adaptive_real",free=[],allowed=True,world=["x"],legal=True,
             probes={"test":dict(bind=["a"],domain=True,predicate=[">=","x","a"],cost=2)},
             replies={},budget=2)
    f = ["and",[">=","x",0],[">=",["pow","x",2],2]]
    q["replies"] = {s:dict(bind=[],domain=True,predicate=z)
                    for s,z in (("yes",f),("no",["not",f]))}
    z = a.solve(q)
    assert z["price"]==2 and z["coordinates"][0]["root"]==2 and a.verify(q,z)
    a.install()
    out = engine.solve(q)
    assert out["answer"] and engine.verify(q,out)
    q["free"] = ["c"]
    q["probes"]["test"]["domain"] = ["<=","a","c"]
    z = a.solve(q)
    assert z["price"]==2 and a.verify(q,z)
    q["allowed"] = ["<","c",1]
    z = a.solve(q)
    assert not z["answer"] and a.verify(q,z)
    q["allowed"] = True
    q["legal"] = False
    assert not a.solve(q)["answer"]


def finite():
    rng = Random(491)
    for j in range(40):
        truth = [rng.randrange(2) for _ in range(4)]
        g = engine.Profile.from_tests(["a","b"],[1,1],["0","1"])
        g.worlds = 15
        g.bits = [10,12]
        for i,v in enumerate(truth):
            g.ok[str(v)] |= 1<<i
        expected = g.optimize()[0]
        def cases(ids):
            return ["or"]+[["=","x",i] for i in ids]
        p = dict(kind="adaptive_real",free=[],allowed=True,world=["x"],legal=cases(range(4)),
                 probes={k:dict(bind=[],domain=True,predicate=cases(ids),cost=1)
                         for k,ids in (("a",[1,3]),("b",[2,3]))},
                 replies={str(v):dict(bind=[],domain=True,
                           predicate=cases(i for i,x in enumerate(truth) if x==v)) for v in (0,1)},
                 budget=2)
        z = a.solve(p)
        assert z["price"]==expected and a.verify(p,z)


def compressed():
    z = a.thresholds([[0,10**100]],"1/2")
    assert z["leaves"]==10**100 and len(z["runs"])==1
    assert a.thresholds([[0,1]],0) is None
    rng = Random(93)
    for _ in range(120):
        coords = sorted(rng.sample(range(20),rng.randrange(1,11)))
        err = Fraction(rng.randrange(7),2)
        z = a.thresholds([[x,x] for x in coords],str(err))
        # Shortest segmentation by exhaustive final-block choices.
        dp = [0]
        for j,b in enumerate(coords):
            dp.append(1+min(dp[i] for i in range(j+1) if b-coords[i]<=2*err))
        assert dp[-1]==z["leaves"]
        for x in coords:
            calls = []
            def read(t):
                calls.append(t)
                return x>=t
            assert abs(a.play(z,read)-x)<=err
            assert len(calls)<=z["adaptive"]
    z = a.thresholds([[0,1],["1/2",2],[5,6]],"1/8")
    assert z["leaves"]==12 and z["adaptive"]==4 and z["fixed"]==11


if __name__=="__main__":
    compressed()
    examples()
    print("algebraic threshold and calibration regions passed")
    finite()
    print("40 finite comparisons passed")
    interval()
    print("adaptive interval reconstruction passed")
```
