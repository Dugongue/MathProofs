# Counting selected conjugates on unbounded cycles

For a full-degree element $x$ in a tower $\mathbb F_{p^{nL}}/\mathbb F_{p^n}$ its orbit $O(x)$ has exactly $L$ elements. Allow $n,L$ both to vary as in VariableTower. Let a term count either the elements of $O(x)$ or the integers in $[0,L)$ satisfying a nested formula. Apply any Presburger test to a fixed signed integer combination of these counts and the current integer parameters. These tests may be nested among all the earlier quantifiers, including counts over tuples of base variables.

**Result.** This extension still has effectively Presburger spectra in the two degrees. Under the base equation restrictions of PrimeTowers it also has the same effective prime residue classification with variable characteristic. In particular one can count **tuples of conjugates modulo any fixed modulus**, with unrestricted finite nesting depth.

The argument is informal. It counts selected positions within a specified orbit. It does not sum over unboundedly many different irreducibles.

## Reduction of a unary count

Use the partition invariant of VariableTower. A counted conjugate is an alias of an occupied orbit with a new absolute phase $x$ in $[0,L)$. A counted integer uses the same interval directly. The body of each term reduces to a partition into arithmetic regions $G_i(x,z)$ with base tests $B_i$, where $z$ collects the current integer parameters and phases. Each $B_i$ is independent of $x$. Thus the term contributes
$$\sum_i 1_{B_i}\#\{0\le x<L:G_i(x,z)\}.$$
The base tests across terms may be dependent. Branch on all their truth patterns and later conjoin with the actual base conditions. On each branch only a signed combination of unary Presburger counts remains.

Here is an explicit graph construction for this combination.

1. Conjoin the interval bounds and convert each region to a union of conjunctions of comparisons and congruence literals. Apply inclusion-exclusion to the union, collecting identical intersections with signed integer weights.
2. In a conjunction choose $P$ equal to the least common multiple of the moduli of congruences involving $x$, using one when there are none. For each $0\le r<P$ restrict $x$ to $r\bmod P$ and substitute $r$ for $x$ in those congruences and their negations. The remaining comparisons describe a bounded interval on this progression, possibly empty. Indeed a comparison in one variable is a half-line, a point, the whole line or empty after splitting disequality into two cases. Bounds contributed by $[0,L)$ are retained.
3. Write $F(x)$ for the resulting progression cell. Its cardinality $h$ is zero if there is no feasible point. For positive $h$ it has the following graph
$$\exists x\quad F(x)\ \land\ \neg F(x-P)\ \land\ F(x+Ph-P)\ \land\ \neg F(x+Ph).$$
Since the feasible points are consecutive on their progression, the four tests require the first and last points to be exactly $h-1$ progression steps apart. The multiplier $P$ is a constant. Eliminate $x$ by Presburger projection.
4. Give each cell its own size variable with this graph. Substitute the signed linear combination for the requested tally in the final test. Project the size variables one by one, adjoining each graph before eliminating its variable. The graphs are total and single-valued, so the result is precisely the desired arithmetic condition.

Refine the resulting tests to recover a partition into arithmetic guards and base formulas. All other binders now use the original induction. The process terminates because each new counted body is a strict subformula. Its quantifier-free arithmetic regions are available before the next tally is processed. At the outer level hand the resulting guarded base sentence to VariableTower or PrimeTowers.

## Modular tuple counts

For an ordered tuple of conjugates or bounded indices, fix the first component $x$ and let $C(x)$ count the remaining satisfying tuples. For a fixed modulus $m$,
$$\sum_x C(x)\equiv\sum_{r=1}^{m-1} r\,\#\{x:C(x)\equiv r\bmod m\}\pmod m.$$
Induction expresses each inner residue test by nested tallies, and the outer signed test completes the recursion. This even allows later components to range over the orbit of a previously selected component. For example the number of ordered index pairs $0\le j<i<L$ is odd exactly at $L\equiv2,3\bmod4$, a fact checked by nested tallies in the listing. Unrestricted exact tuple counts would already permit products of two freely specified interval sizes, beyond the linear arithmetic used here.

## Interface

Install prime_towers.py and its dependencies from PrimeTowers. Use cycle_counts with the fields of variable_tower, or prime_cycle_counts with the fields of prime_towers. Register both with cycle_counts.register(). In prime mode retain the restrictions on base equations throughout. Reserve h for the weighted result.

A tally node is ["tally", test, term1, term2, ...]. Its test is an arithmetic formula in the current integer variables and h. A term is [weight, selector, body] with fixed integer weight.

* A nonnegative integer selector indexes an existing root. The body binds one more root variable ranging over all conjugates of that root, including itself. Its trace and norm enter the appropriate lists in binding order.
* A fresh name as selector binds the index variable of that name from zero through $L-1$.

The final result is the corresponding degree or prime report. Verification replays the tally reduction and uses the backend verifier. Inclusion-exclusion, residue enumeration and the case split on base tests can all be exponential. Run python test_cycle_counts.py after extraction. Tests passed 1,485 direct checks of the count graph and ten quantified checks including tuple parity, signed cancellation, trace aliases, a negative case and the prime backend.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as CycleCounts.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("CycleCounts.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## cycle_counts.py

~~~python
"""Weighted unary counts on moving Frobenius cycles."""
from itertools import combinations,product
from math import lcm
import arithmetic
import engine
import frobenius_logic as fl
import variable_tower as vt
import prime_towers as pt
from variable_tower import both,either,neg,need,project


def subst(f,t,terms,c=0):
    if type(f) is bool:
        return f
    op,*a = f
    if op in ("and","or","not"):
        return [op]+[subst(g,t,terms,c) for g in a]
    row = a[0].copy()
    u = row.pop(t,0)
    for x,b in terms.items():
        row[x] = row.get(x,0)+b*u
    return [op,{x:b for x,b in row.items() if b},a[1]-c*u,*a[2:]]


def interval(prefix,clause,x,P,r,h):
    px = prefix+[["exists",x]]
    literals = [["mod",{x:1},r,P]]
    for op,a,b,m in clause:
        row = {t:c for (_,t),c in zip(px,a) if c}
        if m:
            b -= r*row.pop(x,0)
            literals.append([op,row,b,m])
        else:
            literals.append(["=" if op=="eq" else "<=",row,b])
    cell = both(*literals)
    exists = project(px,cell,x)
    if exists is False:
        return False
    plus = {x:1,h:P}
    positive = both([">",{h:1},0],cell,neg(subst(cell,x,{x:1},-P)),
                    subst(cell,x,plus,-P),neg(subst(cell,x,plus)))
    return either(both(["=",{h:1},0],neg(exists)),
                  project(px+[["exists",h]],positive,x))


def tally(prefix,x,terms,test):
    base = prefix+[["exists",x]]
    cells = {}
    for weight,g in terms:
        f = both(g,[">=",{x:1},0],["<",{x:1,"L":-1},0])
        _,code = arithmetic._parse(dict(kind="arithmetic",prefix=base,formula=f))
        dnf = arithmetic._start(code,False)
        for k in range(1,len(dnf)+1):
            for subset in combinations(dnf,k):
                clause = arithmetic._clause(a for row in subset for a in row)
                if clause is not None:
                    cells[clause] = cells.get(clause,0)+weight*(-1)**(k-1)
    sizes,graphs = {},[]
    for clause,w in cells.items():
        if not w:
            continue
        P = lcm(*(m for op,a,b,m in clause if m and a[-1]))
        for r in range(P):
            h = "#size"+str(len(sizes))
            graph = interval(prefix,clause,x,P,r,h)
            if graph is not False:
                graphs.append((h,graph))
                sizes[h] = w
    f = subst(test,"h",sizes)
    names = prefix+[["exists",h] for h in sizes]
    for h,graph in reversed(graphs):
        f = project(names,both(graph,f),h)
        names.pop()
    return f


class Counting(vt.Reduction):
    def reduce(self,f,env):
        if type(f) is not list or not f or f[0]!="tally":
            if type(f) is list and len(f)>1 and f[0] in ("integer_exists","integer_forall"):
                need(f[1]!="h")
            return super().reduce(f,env)
        need(len(f)>=2 and not any(t=="h" for _,t in self.prefix))
        test = f[1]
        need(arithmetic.recognizes(dict(kind="arithmetic",prefix=self.prefix+[["exists","h"]],
                                         formula=test)))
        Z = [e for e in env if e[0] in ("new","alias")]
        prefix = self.prefix+[["exists","#phase"+str(i)] for i in range(len(Z))]
        x = "#phase"+str(len(Z))
        masks,terms = {},[]
        for term in f[2:]:
            need(type(term) is list and len(term)==3 and type(term[0]) is int)
            w,s,body = term
            if type(s) is int:
                need(0<=s<len(Z))
                _,i,j,_ = Z[s]
                parts = self.reduce(body,env+[("alias",i,j,x)])
            else:
                need(type(s) is str and s and s not in ("d","h") and not s.startswith("#")
                     and all(t!=s for _,t in self.prefix))
                outer = self.prefix
                self.prefix = outer+[["exists",s]]
                parts = [(subst(g,s,{x:1}),b) for g,b in self.reduce(body,env)]
                self.prefix = outer
            for g,b in parts:
                if b is False or w==0:
                    continue
                key = None
                if b is not True:
                    key = engine.canonical(b)
                    masks[key] = b
                terms.append((key,w,g))
        branches = []
        for pattern in product((False,True),repeat=len(masks)):
            flags = dict(zip(masks,pattern))
            cell = both(*(masks[k] if v else neg(masks[k]) for k,v in flags.items()))
            chosen = [(w,g) for key,w,g in terms if key is None or flags[key]]
            guard = tally(prefix,x,chosen,test)
            branches.append([(guard,cell),(neg(guard),False)])
        return vt.lift(either,*branches)


def translate(P):
    need(type(P) is dict and P.get("kind") in ("cycle_counts","prime_cycle_counts"))
    prime = P["kind"]=="prime_cycle_counts"
    if prime:
        need(set(P)=={"kind","primes","formula","prefix"} and type(P["prefix"]) is list)
        base = pt.variable(P,3)
    else:
        base = dict(P,kind="variable_tower")
    R = Counting(base)
    f = either(*(both(["integer",g],b) for g,b in R.pieces))
    Q = dict(P,formula=f,kind="prime_towers" if prime else "variable_tower")
    module = pt if prime else vt
    need(module.recognizes(Q))
    return module,Q


def recognizes(P):
    try:
        translate(P)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="weighted counts on conjugacy cycles")


def solve(P):
    module,Q = translate(P)
    return module.solve(Q)


def verify(P,R):
    try:
        module,Q = translate(P)
        return module.verify(Q,R)
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def register():
    import sys
    for kind in ("cycle_counts","prime_cycle_counts"):
        engine.MODULES[kind] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_cycle_counts.py

~~~python
import cycle_counts as cc
import prime_towers as pt
import engine


def check(f,result=True,p=2):
    prefix = [["forall","n"],["forall","L"]]
    if p:
        P = dict(kind="cycle_counts",prime=p,prefix=prefix,formula=f)
    else:
        P = dict(kind="prime_cycle_counts",primes="all",prefix=prefix,formula=f)
    R = cc.solve(P)
    print(R["answer"],flush=True)
    assert R["answer"] is result and cc.verify(P,R)
    R["answer"] = not result
    assert not cc.verify(P,R)
    return P


def direct():
    prefix = [["exists","L"],["exists","n"],["exists","t"]]
    conditions = [
        ["<",{"x":1,"n":-1},0],
        ["mod",{"x":1,"n":-1},0,3],
        ["or",["<",{"x":1},4],[">=",{"x":1,"L":-1},-2]],
        ["and",["nmod",{"x":1},1,2],["<=",{"x":2,"n":-1},1]],
        ["=",{"x":2,"n":-1},0]]
    vals = [lambda x,L,n:x<n,lambda x,L,n:x%3==n%3,lambda x,L,n:x<4 or x>=L-2,
            lambda x,L,n:x%2==0 and 2*x-n<=1,lambda x,L,n:2*x==n]
    tests = 0
    for g,v in zip(conditions,vals):
        h = cc.tally(prefix,"x",[(1,g)],["=",{"h":1,"t":-1},0])
        for L in range(3,14):
            for n in range(1,10):
                c = sum(v(x,L,n) for x in range(L))
                for t in (c,c-1,c+1):
                    f = h
                    for key,value in (("L",L),("n",n),("t",t)):
                        f = cc.subst(f,key,{},value)
                    assert pt.univariate(f,0)==(t==c),(h,g,L,n,t)
                    tests += 1
    return tests


if __name__=="__main__":
    cc.register()
    print("Direct checks",direct(),flush=True)
    full = ["=",{"h":1,"L":-1},0]
    half = ["=",{"h":2,"L":-1},0]
    even = ["integer",["mod",{"L":1},0,2]]
    parity = ["arc",1,0,["mod",{"d":1},0,2]]
    P = check(["forall","root",["tally",full,[1,0,True]]])
    assert engine.verify(P,engine.solve(P))
    check(["forall","root",["iff",even,["tally",half,[1,0,parity]]]])
    check(["forall","root",["iff",even,["tally",half,[1,0,parity]]]],p=None)
    check(["forall","root",["tally",["=",{"h":1},0],[1,0,parity],
                           [-1,"i",["integer",["mod",{"i":1},0,2]]]]])
    lt = ["arc",1,0,["<",{"d":1,"n":-1},0]]
    check(["forall","root",["iff",["tally",full,[1,0,lt]],["integer",["<=",{"L":1,"n":-1},0]]]])
    check(["forall","root",["tally",full,[1,0,lt]]],False)
    equal = ["lin",[[1],[-1]],0]
    check(["forall","root",["tally",full,[1,0,equal]]])
    body = ["tally",["=",{"h":1,"i":-1},0],[1,"j",["integer",["<",{"j":1,"i":-1},0]]]]
    check(["tally",full,[1,"i",body]])
    odd_inside = ["tally",["mod",{"h":1},1,2],[1,"j",
                   ["integer",["<",{"j":1,"i":-1},0]]]]
    odd_pairs = ["tally",["mod",{"h":1},1,2],[1,"i",odd_inside]]
    check(["iff",odd_pairs,["integer",["or",["mod",{"L":1},2,4],["mod",{"L":1},3,4]]]])
    match = ["and",["lin",[[1],[-1]],0],["mon",[1,-1],1]]
    single = ["tally",full,[1,0,["and",match,["not",["shift",1,0,0]]]]]
    check(["exists","root",single],False)
    print("Ten quantified cycle checks passed.")
~~~
