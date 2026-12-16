# A quantitative bound on fixed observations in algebraically closed fields

**Result.** A finite adaptive strategy of worst-case price $b$ implies a fixed scan of at most $H$ questions costing at most $Hb$. The bound depends on the degrees of the tests and the complexity of output validity. It is independent of the field size, parameter choices, branch count and tree depth. The solver computes the minimum fixed price over finitely many parametrized families, allowing free questions and certain infinite output sets. For each optimum it returns a family list and a quantifier-free condition on all its parameters. The proofs are informal.

## 1. Bounding the number of witnesses to failure

Let the legal worlds be a constructible subset of $K^n$, with $K$ algebraically closed. A finite list of output types is supplied. In type $i$ one may choose any $a$ in a fixed constructible set $A_i$. Validity at $x$ requires some polynomial equalities $P(x,a)=0$. Each equality can be activated by its own constructible condition on $x$. The conditions may differ arbitrarily between worlds. A named finite answer is the case of no output variables and one rule requiring $1=0$ when that answer is invalid.

Let $h_i$ be the number of distinct monomials in the output variables occurring across the equations of type $i$, with a minimum of one. Set $h=\sum_i h_i$. If there is no common answer on a nonempty class of worlds, at most $h_i$ worlds already exclude type $i$. Indeed the active equations specialized at all these worlds span a vector space of polynomials in $a$ of dimension at most $h_i$. Select a basis from the equations and retain their source worlds. Vanishing on that basis gives exactly the same admissible points of $A_i$. If the allowed set itself is empty take any one world.

Consequently a failure is witnessed by an ordered $h$-tuple, with $h_i$ entries for each type and repetitions allowed. Call such a tuple bad if all entries are legal and each type fails on its assigned entries. Eliminate the output variables to express badness as a Boolean combination of polynomial tests on $K^N$ with $N=nh$. For each question $q$, let $D_q$ be the tuple predicate that its bits are not all identical. A list of questions suffices exactly when the complement of badness and the predicates $D_q$ together cover $K^N$. An uncovered tuple has no common answer in its observation cell. Conversely any cell without an answer supplies an uncovered tuple by the basis argument.

## 2. A subcover estimate

Give a constructible predicate degree cost equal to the sum of the total degrees of its distinct tested polynomials. Negation does not increase this cost. Suppose a finite family of predicates, each of degree cost at most $D$, covers $K^N$. There is a subcover of size at most
$$H=\sum_{j=0}^{N}D^j.$$

Use degree summed over the irreducible components of an affine variety, as in the [affine Bézout inequality, Guo, Volk, Jalan and Zuckerman, Lemma 4.2](https://eccc.weizmann.ac.il/report/2022/169/revision/1/download/#page=24). Intersecting with a hypersurface of degree $d$ increases the degree by a factor at most $d$ for a nonzero defining polynomial of positive degree.

On any irreducible component $V$ of dimension $s$, all the finitely many atomic tests have fixed generic truth values. Indeed a polynomial either vanishes throughout $V$ or its nonvanishing locus is dense open there. Their common dense open is nonempty. At least one covering predicate holds there. Outside the chosen predicate the remaining points lie on the zero sets of its nonconstant tested polynomials that do not vanish identically on $V$. The resulting proper intersections have dimensions at most $s-1$ and summed degrees at most $D\deg V$. Recurse on every irreducible component of those intersections. Starting from space of degree one, at stage $j$ the total degrees are at most $D^j$, so there are at most that many selected predicates. At stage $N$ the dimension is at most zero. This proves the bound, with $H=1$ when $D=0$.

The leading order for general constructible covers cannot be decreased for fixed $N$. Choose $D\ge N\ge1$ distinct scalars per coordinate. Include for each coordinate the predicate that it avoids those scalars, written as a degree-$D$ nonvanishing test. Add one predicate per point of the resulting grid specifying its $N$ coordinates by equalities. Every grid predicate is needed at its own point and every avoidance test has a private point as well. The irredundant cover has $D^N+N$ members. This example concerns constructible covers in general, without a claim of tightness for every observation task.

## 3. Consequences for scans

Use for $D$ the larger of the degree cost of the eliminated bad predicate and $h$ times the largest question degree cost in the world variables. Specializing a parameter cannot increase those degrees. A successful finite tree uses finitely many questions. Their joint observations determine its path, so they form a sufficient list. Apply the subcover estimate, retaining the complement of badness for free whether selected or not. At most $H$ of those questions suffice. Nonnegative prices make every individual tree question cost at most the worst-case branch price $b$. This proves the price bound. Applying the same thinning to a minimum fixed list preserves optimality.

The solver enumerates multisets of query families through size $H$ in increasing price, with fresh parameters for repeated families. It need never repeat an unparametrized test. For each multiset it eliminates all tuple coordinates from the condition that there is an uncovered bad tuple. Negating this and imposing parameter legality gives a formula describing exactly the sufficient parameter choices. Existentially closing the parameters tests feasibility. For a prescribed characteristic the first feasible price is optimal. For all characteristics the solver maintains the characteristic-zero outcome and the exceptional primes of the closed tests seen so far. Whenever all possibilities have been settled it stops, since later multisets cannot lower the price. Exact integer factorization and successive elimination can be expensive.

An optional early failure test allows some witness worlds to be fixed and leaves the others generic. Require both badness and identical replies to each allowed question to hold generically in the remaining coordinates. For each polynomial, generic vanishing means all coefficients in those coordinates vanish. If this test succeeds, every finite list misses a tuple, because finitely many generic conditions hold simultaneously on a nonempty dense open. Failure of this shortcut does not determine feasibility. The finite bound handles the remaining cases.

## Interface and checks

Install closed_fields.py from ClosedFields and call `field_scan.register()`. Use kind field_scan, characteristic zero, a prime or all, a nonnegative integer budget, distinct variable names in world, and a legal formula in those variables. Formulas and polynomials use the ClosedFields syntax.

* Each entry of answers is either a formula giving the validity of one fixed answer or a dictionary with output variable names, an allowed formula in those names and rules. A rule is a pair containing a world-only activation formula and a polynomial in world and output variables that must vanish when activated.
* Each entry of families gives params, an allowed formula in those parameter names, a bit formula in world and parameter variables and a nonnegative integer cost. New output and parameter names must be disjoint from world names.
* The main plan is for the chosen characteristic or the generic plan when all are requested. Exceptions pair a prime with its replacement plan. Null means no finite scan. The Boolean answer requires the fixed price to meet the budget in every requested characteristic. Parameter choices may vary across fields.
* Slots are zero-based family indices. The parameter condition is a disjunction of conjunctions of pairs [zero, polynomial], where the Boolean indicates whether the polynomial must vanish. Empty conjunctions are true and an empty disjunction is false. The verifier replays the reduction.

After extraction run `python test_field_scan.py`. Tests passed six field examples and 32 direct scan comparisons. They include a unique point test with unknown parameter, its exclusion even when all remaining point tests are available, a price increase in characteristic 2 and recovery of a field-valued output on finite and infinite world sets.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as FieldScans.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("FieldScans.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## field_scan.py

~~~python
"""Quantitative compression of observations over algebraically closed fields."""
from heapq import heappop,heappush
import engine
import closed_fields as cf
from closed_fields import TRUE,FALSE,either,both,neg,need


def renamed(D,alias):
    def poly(P):
        return cf.normal({tuple(sorted((alias.get(x,x),k) for x,k in m)):c for m,c in P})
    return frozenset(frozenset((poly(P),z) for P,z in clause) for clause in D)


def quantify(D,xs):
    for x in reversed(xs):
        D = cf.exists(D,x)
    return D


def names(L):
    need(type(L) is list and all(map(cf.name,L)) and len(set(L))==len(L))
    return set(L)


def degree(D,X):
    polynomials = {A for c in D for A,z in c}
    return sum(max(sum(k for x,k in m if x in X) for m,d in A) for A in polynomials)


def generic(D,xs):
    # The truth value away from finitely many proper hypersurfaces.
    def test(A,z):
        parts = {}
        for m,c in A:
            x = tuple((v,k) for v,k in m if v in xs)
            y = tuple((v,k) for v,k in m if v not in xs)
            parts.setdefault(x,{})[y] = c
        eq = both(*(cf.literal(cf.normal(P)) for P in parts.values()))
        return eq if z else neg(eq)
    return either(*(both(*(test(P,z) for P,z in C)) for C in D))


def equal(A,B):
    return either(both(A,B),both(neg(A),neg(B)))


def export(D):
    return [[[bool(z),[[c,dict(m)] for m,c in P]] for P,z in sorted(C)]
            for C in sorted(D,key=lambda c:tuple(sorted(c)))]


class Cover:
    def __init__(self,P):
        need(type(P) is dict and set(P)=={"kind","world","legal","answers","families",
             "characteristic","budget"} and P["kind"]=="field_scan" and P["world"]
             and cf.valid_characteristic(P["characteristic"]) and type(P["budget"]) is int
             and P["budget"]>=0 and type(P["answers"]) is list and P["answers"]
             and type(P["families"]) is list)
        W = names(P["world"])
        self.x = ["x"+str(i) for i in range(len(W))]
        alias = dict(zip(P["world"],self.x))
        legal = renamed(cf.parse_formula(P["legal"],W),alias)
        self.maps,conditions = [],[]
        for item in P["answers"]:
            if type(item) is not dict:
                item = dict(output=[],allowed=True,rules=[[["not",item],[[1,{}]]]])
            need(set(item)=={"output","allowed","rules"} and type(item["rules"]) is list)
            A = names(item["output"])
            need(A.isdisjoint(W))
            a = ["a"+str(i) for i in range(len(A))]
            rename = {**alias,**dict(zip(item["output"],a))}
            support = set()
            rules = []
            for row in item["rules"]:
                need(type(row) is list and len(row)==2)
                guard = renamed(cf.parse_formula(row[0],W),alias)
                atom = renamed(cf.parse_formula(["zero",row[1]],W|A),rename)
                for C in atom:
                    for poly,z in C:
                        support.update(tuple((x,k) for x,k in m if x in a) for m,c in poly)
                # The identically false equality 1=0 still has a constant term.
                if atom==FALSE:
                    support.add(())
                rules.append(either(neg(guard),atom))
            accept = both(*rules)
            chosen = []
            for _ in range(max(1,len(support))):
                j = len(self.maps)
                M = {x:f"w{j}_{i}" for i,x in enumerate(self.x)}
                self.maps.append(M)
                conditions.append(renamed(legal,M))
                chosen.append(renamed(accept,M))
            allowed = renamed(cf.parse_formula(item["allowed"],A),rename)
            conditions.append(neg(quantify(both(allowed,*chosen),a)))
        self.bad = both(*conditions)
        self.y = [v for M in self.maps for v in M.values()]
        D = degree(self.bad,self.y)
        self.menu = []
        for row in P["families"]:
            need(type(row) is dict and set(row)=={"params","allowed","bit","cost"}
                 and type(row["cost"]) is int and row["cost"]>=0)
            U = names(row["params"])
            need(U.isdisjoint(W))
            u = ["t"+str(i) for i in range(len(U))]
            table = {**alias,**dict(zip(row["params"],u))}
            guard = renamed(cf.parse_formula(row["allowed"],U),table)
            bit = renamed(cf.parse_formula(row["bit"],W|U),table)
            D = max(D,len(self.maps)*degree(bit,self.x))
            bits = [renamed(bit,M) for M in self.maps]
            same = both(*(equal(bits[0],b) for b in bits[1:]))
            self.menu.append((row["cost"],u,guard,same))
        self.degree = D
        self.bound = sum(D**i for i in range(len(self.y)+1))

    def blind(self):
        # Some witnesses may remain generic while others are fixed.
        results = []
        for mask in range(1<<len(self.maps)):
            X = {v for i,M in enumerate(self.maps) if mask>>i&1 for v in M.values()}
            candidate = generic(self.bad,X)
            if candidate:
                for c,u,g,s in self.menu:
                    candidate = both(candidate,neg(quantify(both(g,neg(generic(s,X))),u)))
                results.append(quantify(candidate,[x for x in self.y if x not in X]))
        return either(*results)

    def possible(self,slots):
        hidden,guard,parameters = self.bad,TRUE,[]
        for j,i in enumerate(slots):
            price,u,g,same = self.menu[i]
            new = [f"p{j}_{k}" for k in range(len(u))]
            names = dict(zip(u,new))
            parameters.append(new)
            hidden = both(hidden,renamed(same,names))
            guard = both(guard,renamed(g,names))
        condition = both(guard,neg(quantify(hidden,self.y)))
        closed = quantify(condition,[x for group in parameters for x in group])
        return closed,dict(slots=list(slots),parameters=parameters,condition=export(condition))

    def candidates(self):
        queue = [(0,0,())]
        while queue:
            c,k,L = heappop(queue)
            yield c,L
            if k==self.bound:
                continue
            for i in range(L[-1] if L else 0,len(self.menu)):
                if L and i==L[-1] and not self.menu[i][1]:
                    continue
                heappush(queue,(c+self.menu[i][0],k+1,L+(i,)))


def recognizes(P):
    try:
        Cover(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    S = Cover(P)
    return dict(law="constructible subcovers",obstruction=len(S.maps),cutoff=S.bound)


def solve(P):
    S = Cover(P)
    chosen = P["characteristic"]
    wins,primes = [],set()
    done = S.blind()

    def note(D):
        if chosen!='all':
            return
        for c in cf.constants(D):
            primes.update(cf.factors(c))

    note(done)
    for cost,L in S.candidates():
        active = [0,*primes] if chosen=="all" else [chosen]
        if all(cf.truth(done,p) for p in active):
            break
        D,plan = S.possible(L)
        note(D)
        active = [0,*primes] if chosen=="all" else [chosen]
        if any(cf.truth(D,p) and not cf.truth(done,p) for p in active):
            wins.append((D,dict(plan,cost=cost)))
            done = either(done,D)

    def value(p):
        return next((plan for D,plan in wins if cf.truth(D,p)),None)

    if chosen=="all":
        first = value(0)
        special = [[p,value(p)] for p in sorted(primes) if value(p)!=first]
    else:
        first,special = value(chosen),[]
    return dict(answer=all(v is not None and v["cost"]<=P["budget"]
                           for v in [first]+[z for _,z in special]),
                main=first,exceptions=special,cutoff=S.bound,
                degree=S.degree,tuple_length=len(S.maps))


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["field_scan"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_field_scan.py

~~~python
from random import Random
import field_scan as fs
import engine


def eq(a):
    return ["zero",[[1,{"x":1}],[-a,{}]]]


def ask(bit,cost=1):
    return dict(params=[],allowed=True,bit=bit,cost=cost)


def task():
    probe = dict(params=["t"],allowed=True,cost=1,
                 bit=["zero",[[1,{"x":1}],[-1,{"t":1}]]])
    return dict(kind="field_scan",world=["x"],legal=True,answers=[eq(0),["not",eq(0)]],
                families=[probe],budget=1,characteristic="all")


def check(P,expected):
    R = fs.solve(P)
    assert (None if R["main"] is None else R["main"]["cost"])==expected,R
    assert fs.verify(P,R)
    assert not fs.verify(P,dict(R,answer=not R["answer"]))
    return R


if __name__=="__main__":
    fs.register()
    P = task()
    check(P,1)
    assert engine.verify(P,engine.solve(P))
    P["families"][0]["allowed"] = ["not",["zero",[[1,{"t":1}]]]]
    check(P,None)
    P = task()
    P["families"] = [ask(["zero",[[2,{"x":1}]]]),ask(eq(0),3)]
    R = check(P,1)
    assert not R["answer"] and R["exceptions"][0][0]==2 and R["exceptions"][0][1]["cost"]==3
    P = task()
    P["answers"] = [dict(output=["a"],allowed=True,rules=[[True,[[1,{"a":1}],[-1,{"x":1}]]]])]
    check(P,None)
    P["legal"] = ["or",eq(0),eq(1)]
    check(P,1)
    P["characteristic"] = 0
    P["legal"] = ["or",eq(0),eq(1),eq(2)]
    check(P,2)
    rng = Random(33)
    for _ in range(32):
        costs = [rng.randrange(5) for _ in range(3)]
        mask = rng.randrange(8)
        P = task()
        P["characteristic"] = 0
        P["legal"] = ["or",eq(0),eq(1),eq(2)]
        P["families"] = [ask(eq(i),c) for i,c in enumerate(costs)]
        pos = ["or"]+[eq(i) for i in range(3) if mask>>i&1]
        P["answers"] = [pos,["not",pos]]
        a = sum(c for i,c in enumerate(costs) if mask>>i&1)
        result = fs.solve(P)
        assert result["main"]["cost"]==min(a,sum(costs)-a)
    print("6 geometry cases and 32 minimum scan comparisons passed.")
~~~
