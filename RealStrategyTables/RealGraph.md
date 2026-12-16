# Real-valued strategy tables, exact optimization and counting

A hidden $x\in[-1,1]$ must be approximated within $1/2$ by a real action. Without observations this is impossible. Seeing only whether $x\ge0$ yields **exactly one** winning table, with entries $-1/2$ and $1/2$. For another example take two agents seeing the same sign bit, both required to output square roots of two, with opposite outputs. There are four legal tables. Without the square-root constraints there is a continuum.

The adapter counts such tables even when actions are arbitrary real numbers and local requirements involve quantified real variables. It computes an exact minimum for sums of nonnegative integer charges attached to polynomial predicates. It reports zero, an exact positive integer or the continuum for the number of optimal assignments. A witness routine constructs one optimal assignment as a tower of real algebraic numbers.

The procedure combines the finite graph planner with the real quantifier elimination of **RealCharts.md**. All real-variable arithmetic in the implementation uses integer or rational operations. The argument is informal and the code targets small instances. No efficiency claim follows from a small graph width alone.

## Input model

There are finitely many scalar real variables. A factor has an ordered scope of variables, a mandatory Boolean predicate and a list of charges $(k,P)$ with $k\in\mathbb N$. The cost is the sum of those $k$ for which $P$ holds, and assignments violating a mandatory predicate are forbidden. The predicates may be arbitrary first-order ordered-ring formulas in the scoped variables. As in the sign adapter, the formulas within a factor share a quantifier prefix but are evaluated separately. Separate factors may have different prefixes. Real vector variables can be expanded into scalar coordinates.

This model allows **finite-range** objectives. The minimum exists whenever the feasible set is nonempty, including when the set is unbounded or nonclosed. Minimization of an unrestricted polynomial objective would require separate treatment of nonattained infima.

### From partial observations to real variables

In a decentralized game a player observes a specified list of Boolean functions of a common hidden real tuple. Create one real variable for every player and every local bit pattern. For a rule involving a team, enumerate the bit patterns only on the union of the team's views. For each such pattern $s$, take the matching local variables $v_{i,s_i}$ and impose
$$
\forall x\quad
\bigl(\operatorname{legal}(x)\land\operatorname{view}(x)=s\bigr)
\Longrightarrow \operatorname{rule}\bigl(x,(v_{i,s_i})_i\bigr).
$$
The constructor uses quantifier-free polynomial signals, legality and rules. It also permits local domains and charges on the entries themselves. The factors share the same variable whenever the player sees the same local pattern. Thus satisfying assignments and winning response tables are in bijection. All table entries count, including entries at unreachable patterns. A local domain or charge still applies there.

## Separator messages over a continuum

The engine's graph planner supplies a fill order and separators using the scopes alone. The binary domains supplied for this planning step are placeholders for ordering. No binary discretization of the real actions takes place.

Represent a message by finitely many integer polynomials in its scope and a label on each realizable sign row. The label is either impossible or a pair $(c,m)$, giving the least cost of the internal variables at the specified boundary and the number of minimizing extensions. Counts belong to
$\mathbb N_{>0}\cup\{\mathfrak c\}$,
where $\mathfrak c=|\mathbb R|$. The initial labels come from real quantifier elimination applied to the factor predicates. Each feasible initial label has multiplicity one since no variables have been eliminated.

To remove $v$ with remaining neighbors $S$, gather all messages containing $v$. Embed their polynomials into the common variable order $S,v$. Compute a real sign tower in that order. For every realizable projected sign row on $S$ the tower gives the ordered chart of $v$ above **each** realizing assignment to $S$. The chart consists alternately of nonempty open intervals and individual root points, starting and ending with intervals. Identically zero polynomials do not generate cuts.

For each chart cell, combine the incident messages by adding costs and multiplying counts. Any impossible incident message rules out the cell. A point contributes the resulting multiplicity. A feasible interval contributes $\mathfrak c$ because every real value in the interval has a completion and all assignments lie in a finite-dimensional real space. Keep only cells at the lowest cost and add their counts. Keep the position of one minimizing cell for reconstruction. In particular, two separate points with the same joint sign row must both be counted. Traversing the ordered list of child occurrences, rather than the set of distinct sign rows, preserves this distinction.

The combined label is uniform on each projected row. A polynomial column can be forgotten if all reachable rows agreeing on the others already have identical labels. The implementation keeps the full precompression choices separately.

### Correctness

At any stage the eliminated variable sets underlying distinct active messages are disjoint. They start empty. Removing $v$ consumes all messages containing it, takes the union of their internal variable sets and adds $v$. Other messages are unchanged. For fixed boundary and fixed $v$, compatible internal assignments therefore form a Cartesian product. This proves the addition of costs and multiplication of counts. Different $v$ values give disjoint assignments and the chart partitions the real line, proving the minimum and tie-count recurrence. The empty boundary at the end gives the global answer, with the same product rule for disconnected factors. The recurrence proves directly that no countably infinite optimum set arises.

Each removal introduces a sign problem on at most one more coordinate than the separator size. The original local quantifier eliminations also include their bound variables. The degrees and numbers of message polynomials can grow substantially, and the algorithm can still require very large time or memory.

## Exact algebraic witnesses

Recover variables in reverse order. Once the separator has been assigned, its sign row specifies a minimizing cell. For a root point choose a polynomial whose sign there is zero and whose preceding interval sign is nonzero. Record the one-based index of the root among the **distinct real roots of that polynomial after specialization**, in increasing order. For a gap choose a rational inside it by exponential bracketing and bisection. The selected numbers are real algebraic by induction.

No numerical root approximation is needed. To evaluate the sign of a further polynomial $f$ at a nested sample, form the joint chart of $f$ and the polynomial selecting the last coordinate. Its coefficient sign queries concern only the earlier coordinates and can be answered recursively. Project away the new column and compress consecutive equal rows to identify the chosen root point. Read the sign of $f$ there. A rational selection is stored internally as a root of a linear polynomial. For the bisection step, adding the linear test $t-q$ identifies the position of a candidate rational $q$ in the original chart in exactly the same manner. Each recursive sign query goes down in coordinate count.

The witness routine evaluates the original projected factors on the recovered sample and checks the total cost. The verifier separately reconstructs the input factors and separator messages from projection certificates and compares the full result. The arithmetic and sign-chart code is shared with the producer.

## Using the adapter

Save the listings alongside **real_charts.py** from **RealCharts.md**, **engine.py**, **graphs.py** and their dependencies. **real_graph.install()** registers **real_graph** in the portfolio. The instance contains **variables**, **factors** and a nonnegative integer **budget**, in addition to **kind**. An optional **order** lists variables in elimination order. Use **local(scope, formula, charges, prefix)** to build factors. A charge is a pair of an integer and a Boolean formula. The expression language is the one in **RealCharts.md**.

**policies** compiles the decentralized format. **solve** returns the minimum, its count, a certificate and the Boolean test against the budget. **witness(problem,result).log** lists the optimal entries in construction order, even when the minimum exceeds the budget. Each nonrational instruction gives an ordered scope of already assigned coordinates followed implicitly by the new variable. Its polynomial is encoded as exponent vectors and integer coefficients. A root index is one-based. The rational branch stores an exact rational string.

Run **python test_real_graph.py**. Tests cover real intervals, nested square roots, a circle with finitely many cost minimizers, decentralized policies and 100 finite graph comparisons with the original engine. The finite tests constrain each real variable to zero or one and compare minimum and multiplicity with elimination over binary domains.

## real_graph.py

```python
"""Elimination of weighted semialgebraic factors, including exact cardinalities."""
from itertools import product
import engine
import graphs
import real_charts as r

need = r.need
INF = "continuum"


def combine(a,b):
    if a is None or b is None:
        return None
    k = INF if INF in (a[1],b[1]) else a[1]*b[1]
    return (a[0]+b[0],k)


def merge(a,b):
    if a is None:
        return b
    if b is None or a[0]<b[0]:
        return a
    if b[0]<a[0]:
        return b
    k = INF if INF in (a[1],b[1]) else a[1]+b[1]
    return (a[0],k)


def plan(p):
    need(type(p) is dict and set(p) in ({"kind","variables","factors","budget"},
        {"kind","variables","factors","budget","order"}) and p["kind"]=="real_graph")
    names = p["variables"]
    need(type(names) is list and all(type(s) is str and s for s in names)
         and len(names)==len(set(names)))
    need(type(p["budget"]) is int and p["budget"]>=0 and type(p["factors"]) is list)
    shadow = dict(kind="graphs",domains=[2]*len(names),constraints=[])
    for f in p["factors"]:
        need(type(f) is dict and set(f)=={"scope","prefix","require","charges"})
        scope = f["scope"]
        need(type(scope) is list and all(s in names for s in scope))
        need(type(f["charges"]) is list)
        for z in f["charges"]:
            need(type(z) is list and len(z)==2 and type(z[0]) is int and z[0]>=0)
        r.parse(scope,f["prefix"],[f["require"]]+[x[1] for x in f["charges"]])
        shadow["constraints"].append(dict(scope=[names.index(s) for s in scope],allowed=[]))
    if "order" in p:
        need(type(p["order"]) is list)
        shadow["order"] = [names.index(x) for x in p["order"]]
    _,_,_,_,_,order,borders,_ = graphs._plan(shadow)
    return [(names[v],[names[i] for i in sep]) for v,sep in zip(order,borders)]


def recognizes(p):
    try:
        plan(p)
        return True
    except (ValueError,TypeError,IndexError,KeyError,RecursionError):
        return False


def bounds(p):
    bags = plan(p)
    return dict(law="real separator elimination",variables=len(bags),
                width=max((len(s) for v,s in bags),default=0),factors=len(p["factors"]))


def factor(scope,polys,labels):
    # Forget columns on which no reachable outcome depends.
    for i in reversed(range(len(polys))):
        subset = {}
        for a,b in labels.items():
            key = a[:i]+a[i+1:]
            if key in subset and subset[key]!=b:
                break
            subset[key] = b
        else:
            polys = polys[:i]+polys[i+1:]
            labels = subset
    return scope,polys,labels


def initial(f,proof):
    scope = f["scope"]
    t = r.eliminate(scope,f["prefix"],[f["require"]]+[a[1] for a in f["charges"]],proof)
    polys = r.decode(t["polynomials"],len(scope))
    labels = {}
    for row,b in zip(t["signs"],t["values"]):
        cost = sum(k[0] for k,v in zip(f["charges"],b[1:]) if v)
        labels[tuple(row)] = (cost,1) if b[0] else None
    return factor(scope,polys,labels),t["projection"]


def lift(x,scope,bag):
    positions = [bag.index(s) for s in scope]
    def embed(e):
        t = [0]*len(bag)
        for i,j in enumerate(positions):
            t[j] = e[i]
        return tuple(t)
    return r.pack((embed(e),c) for e,c in x)


def step(v,sep,bucket,proof):
    bag = sep+[v]
    pool,index = {},[]
    for scope,polys,labels in bucket:
        ids = [pool.setdefault(lift(x,scope,bag),len(pool)) for x in polys]
        index.append((ids,labels))
    levels = r.tower(len(bag),tuple(pool),proof)
    polys,rows,_ = levels[-2]
    _,children,edges = levels[-1]
    weights = []
    for row in children:
        w = (0,1)
        for ids,labels in index:
            w = combine(w,labels[tuple(row[i] for i in ids)])
        weights.append(w)
    message = {}
    choices = []
    for row,kids in zip(rows,edges):
        best,pick = None,None
        for i,j in enumerate(kids):
            w = weights[j]
            if w is None:
                continue
            if i%2==0:
                w = (w[0],INF)
            if best is None or w[0]<best[0]:
                pick = i
            best = merge(best,w)
        message[row] = best
        choices.append([list(row),pick,list(best) if best else None])
    record = dict(variable=v,separator=sep,polynomials=r.encode(tuple(pool)),
                  cases=choices,projection=[r.encode(t[0]) for t in levels[:-1]])
    return factor(sep,polys,message),record


def run(p,receipt=None):
    bags = plan(p)
    if receipt is not None:
        need(type(receipt) is dict and len(receipt["inputs"])==len(p["factors"])
             and len(receipt["steps"])==len(bags))
    inputs,active,steps = [],[],[]
    for i,f in enumerate(p["factors"]):
        proof = None if receipt is None else receipt["inputs"][i]
        t,z = initial(f,proof)
        active.append(t)
        inputs.append(z)
    for i,(v,sep) in enumerate(bags):
        bucket = [f for f in active if v in f[0]]
        active = [f for f in active if v not in f[0]]
        proof = None if receipt is None else receipt["steps"][i]["projection"]
        msg,record = step(v,sep,bucket,proof)
        steps.append(record)
        active.append(msg)
    w = (0,1)
    for scope,_,labels in active:
        need(not scope)
        w = combine(w,labels[()])
    return dict(answer=w is not None and w[0]<=p["budget"],
                optimum=w[0] if w else None,count=w[1] if w else 0,
                certificate=dict(inputs=inputs,steps=steps))


def solve(p):
    return run(p) if recognizes(p) else None


def verify(p,z):
    try:
        return engine.canonical(z)==engine.canonical(run(p,z["certificate"]))
    except (ValueError,KeyError,TypeError,IndexError,ArithmeticError,RecursionError):
        return False


def local(scope,formula,charges=None,prefix=None):
    return dict(scope=scope,prefix=prefix if prefix is not None else [],
                require=formula,charges=charges if charges is not None else [])


def policies(world,legal,signals,players,rules,budget):
    """Players are (action name, observed indices, local domain, local charges).
    Rules are (ordered list of player names, required formula)."""
    need(type(world) is list and type(signals) is list and type(players) is list)
    r.parse(world,[],[legal]+signals)
    lookup,variables,factors = {},[],[]
    prefix = [["forall",x] for x in world]
    def replace(z,env):
        if type(z) is list:
            return [z[0]]+[replace(a,env) for a in z[1:]]
        return env.get(z,z) if type(z) is str else z
    for i,(name,sees,domain,charges) in enumerate(players):
        need(type(name) is str and name and name not in world and name not in lookup)
        need(type(sees) is list and len(set(sees))==len(sees) and
             all(type(j) is int and 0<=j<len(signals) for j in sees))
        r.parse([name],[],[domain]+[z[1] for z in charges])
        entries = {}
        for bits in product((False,True),repeat=len(sees)):
            x = "p"+str(i)+"_"+''.join(str(int(b)) for b in bits)
            need(x not in world)
            entries[bits] = x
            variables.append(x)
            env = {name:x}
            factors.append(local([x],replace(domain,env),
                                 [[k,replace(f,env)] for k,f in charges]))
        lookup[name] = (sees,entries)
    for team,formula in rules:
        need(type(team) is list and len(set(team))==len(team)
             and all(a in lookup for a in team))
        r.parse(world+team,[],[formula])
        view = sorted({j for a in team for j in lookup[a][0]})
        for pattern in product((False,True),repeat=len(view)):
            d = dict(zip(view,pattern))
            cond = ["and",legal]+[signals[j] if d[j] else ["not",signals[j]] for j in view]
            env = {a:lookup[a][1][tuple(d[j] for j in lookup[a][0])] for a in team}
            condition = ["or",["not",cond],replace(formula,env)]
            factors.append(local([env[a] for a in team],condition,prefix=prefix))
    p = dict(kind="real_graph",variables=variables,factors=factors,budget=budget)
    need(recognizes(p))
    return p


from fractions import Fraction
from functools import lru_cache


class Sample:
    """Nested isolated choices, with an exact sign oracle."""
    def __init__(self):
        self.names = []
        self.steps = []
        self.log = []
        self.sign = lru_cache(None)(self._sign)

    def chart(self,n,fam):
        if n==1:
            return r.bottom(fam)
        base = {}
        while True:
            try:
                return r.chart(fam,base)
            except r.Missing as ex:
                q = ex.args[0]
                base[q] = self.sign(n-1,q)

    def _sign(self,n,p):
        if not p:
            return 0
        if not n:
            return 1 if p[0][1]>0 else -1
        if all(e[-1]==0 for e,c in p):
            return self.sign(n-1,tuple((e[:-1],c) for e,c in p))
        family,wanted = self.steps[n-1]
        old,index = None,-1
        for row in self.chart(n,family+(p,)):
            if row[:-1]!=old:
                index += 1
                old = row[:-1]
            if index==wanted:
                return row[-1]
        raise ValueError("missing section")

    def signs(self,scope,polys):
        return tuple(self.sign(len(self.names),lift(p,scope,self.names)) for p in polys)

    def choose(self,v,sep,fam,index):
        """Choose the indexed section or an explicit rational inside the gap."""
        names = self.names+[v]
        n = len(names)
        polys = tuple(lift(p,sep+[v],names) for p in fam)
        chart = self.chart(n,polys)
        need(type(index) is int and 0<=index<len(chart))
        if index%2:
            k = next(j for j,s in enumerate(chart[index]) if s==0 and chart[index-1][j])
            rank = sum(1 for row in chart[:index+1] if row[k]==0)
            self.steps.append(((polys[k],),2*rank-1))
            self.log.append(dict(variable=v,scope=sep,polynomials=r.encode([fam[k]]),
                                 root=rank))
        else:
            def line(t):
                return r.pack([((0,)*n,-t.numerator),((0,)*(n-1)+(1,),t.denominator)])
            def position(t):
                old,j = None,-1
                for row in self.chart(n,polys+(line(t),)):
                    if row[:-1]!=old:
                        j += 1
                        old = row[:-1]
                    if row[-1]==0:
                        return j
                raise ValueError("missing rational height")
            a,b = Fraction(-1),Fraction(1)
            while position(a)>index:
                a *= 2
            while position(b)<index:
                b *= 2
            while True:
                t = (a+b)/2
                j = position(t)
                if j==index:
                    break
                if j<index:
                    a = t
                else:
                    b = t
            self.steps.append(((line(t),),1))
            self.log.append(dict(variable=v,rational=str(t)))
        self.names.append(v)


def witness(p,z):
    """Materialize an optimal assignment, also when the budget is too small."""
    need(verify(p,z) and z["count"]!=0)
    sample = Sample()
    cert = z["certificate"]
    for t in reversed(cert["steps"]):
        sep = t["separator"]
        m = len(sep)
        signs = sample.signs(sep,r.decode(t["projection"][-1],m))
        i = next(i for row,i,b in t["cases"] if tuple(row)==signs)
        sample.choose(t["variable"],sep,r.decode(t["polynomials"],m+1),i)
    total = 0
    for f,proof in zip(p["factors"],cert["inputs"]):
        (scope,polys,labels),_ = initial(f,proof)
        cost,count = labels[sample.signs(scope,polys)]
        total += cost
    need(total==z["optimum"])
    return sample


def install():
    import sys
    engine.MODULES["real_graph"] = sys.modules[__name__]
```

## test_real_graph.py

```python
"""Exact discrete and continuous cross-checks."""
from copy import deepcopy
from random import Random
from itertools import product
import json
import real_graph as g
import graphs
import engine


def instance(names,factors,budget=0):
    return dict(kind="real_graph",variables=names,factors=factors,budget=budget)


def check(p,n,c):
    z = g.solve(p)
    assert z["optimum"]==n and z["count"]==c,(z,n,c)
    assert g.verify(p,json.loads(json.dumps(z)))
    if c:
        sample = g.witness(p,z)
        assert set(sample.names)==set(p["variables"])
    bad = deepcopy(z)
    bad["count"] = 0 if c else 1
    assert not g.verify(p,bad)
    return z


def discrete():
    rng = Random(73)
    for case in range(100):
        n = rng.randrange(1,6)
        names = list("abcde"[:n])
        costs = [[rng.randrange(3),rng.randrange(3)] for _ in names]
        constraints = []
        factors = [g.local([x],["or",["=",x,0],["=",x,1]],
                           [[c,["=",x,b]] for b,c in enumerate(row)])
                   for x,row in zip(names,costs)]
        for i in range(n-1):
            for j in range(i+1,n):
                if rng.randrange(2):
                    continue
                y,x = names[j],names[i]
                legal = [[a,b] for a,b in product(range(2),repeat=2) if rng.randrange(3)]
                constraints.append(dict(scope=[i,j],allowed=legal))
                f = ["or"]+[["and",["=",x,a],["=",y,b]] for a,b in legal]
                factors.append(g.local([y,x],f))
        budget = rng.randrange(7)
        q = dict(kind="graphs",domains=[2]*n,costs=costs,constraints=constraints,budget=budget)
        old = graphs.solve(q)
        assert graphs.verify(q,old)
        p = instance(names,factors,budget)
        if case%2:
            p["order"] = names[::-1]
        z = check(p,old["certificate"]["optimum"],old["certificate"]["count"])
        assert old["answer"]==z["answer"]
    return 100


def continuous():
    a,b = "a","b"
    circle = ["=",["+",["pow",a,2],["pow",b,2]],1]
    z = check(instance([a,b],[g.local([b,a],circle)]),0,g.INF)
    p = instance([a,b],[g.local([a,b],circle,[[1,["!=",a,0]]])])
    check(p,0,2)
    check(instance([a],[g.local([a],["and",[">",a,12],["<",a,13]])]),0,g.INF)
    check(instance([],[]),0,1)
    check(instance([],[g.local([],False)]),None,0)
    check(instance([a],[]),0,g.INF)
    p = instance([a,b],[g.local([a],["=",["pow",a,2],2]),
                         g.local([b,a],["=",["pow",b,2],a])])
    p["order"] = [b,a]
    z = check(p,0,2)
    witness = g.witness(p,z)
    assert witness.log[0]["root"]==2 and witness.log[1]["root"]==1
    assert witness.signs([a,b],((((0,4),1),((0,0),-2)),))==(0,)
    z["certificate"]["steps"][-1]["cases"][0][1] = 0
    assert not g.verify(p,z)
    names = ["t"+str(i) for i in range(28)]
    fs = [g.local([x],["=",["pow",x,2],2]) for x in names]
    check(instance(names,fs),0,2**len(names))


def distributed():
    # Unknown x in [-1,1]. Each response must lie within half a unit.
    x,u = "x","u"
    legal = ["<=",["pow",x,2],1]
    ok = ["<=",["*",4,["pow",["-",x,u],2]],1]
    def make(sees,bound):
        return g.policies([x],legal,[[">=",x,0]],[(u,sees,True,[[1,["!=",u,0]]])],
                          [([u],ok)],bound)
    p = make([0],2)
    check(p,2,1)
    assert not check(make([0],1),2,1)["answer"]
    check(make([],2),None,0)
    g.install()
    s = engine.solve(p)
    assert s["answer"] and engine.verify(p,s)
    # Two players with the same signal must be opposite square roots.
    v = "v"
    players = [(w,[0],["=",["pow",w,2],2],[]) for w in (u,v)]
    p = g.policies([x],True,[[">=",x,0]],players,
                   [([u,v],["=",["+",u,v],0])],0)
    check(p,0,4)


if __name__=="__main__":
    continuous()
    distributed()
    print(discrete(),"finite graph comparisons")
```
