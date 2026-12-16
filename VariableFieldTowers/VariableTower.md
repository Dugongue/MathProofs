# Two unbounded field degrees with arithmetic on conjugacy cycles

Fix a prime $p$. Both $n\ge1$ and $L\ge3$ now vary without an upper bound. Write $q=p^n$. Use the additive and nonzero multiplicative base sorts of $\mathbb F_q$ and the sort of elements of exact relative degree $L$ in $\mathbb F_{q^L}$. Equip the latter with relative trace, norm and conjugacy.

Within the same orbit define $d(x,y)$ to be the unique integer $0\le d<L$ with $x=y^{q^d}$. A distance test is false between different orbits. Allow arbitrary Presburger tests on this directed distance, the two degree parameters and other integer variables. Integer quantification can occur **inside** field quantifiers and conversely. Signed nested comparisons can count tuples of base variables, even if the membership formula quantifies over integers or full-degree elements.

**Theorem.** Every such sentence with free integer parameters, including $n,L$, defines an effectively computable Presburger set. Consequently arbitrary quantified linear integer queries on these spectra are decidable. Base equations and fixed capacity predicates have the scope specified in TraceNorm. The proof is informal. The listing implements the reduction and returns the resulting arithmetic problem with a certificate.

For instance the existence of a conjugate at distance exactly $n$ holds precisely on $n<L$. A conjugate at exactly half the cycle length exists exactly for even $L$. Combining availability with the orbit geometry, over $p=2$ the assertion that every label admits two distinct orbits holds exactly on
$$L\ge5\quad\text{or}\quad n+L\ge6.$$
Thus the two degrees need not enter independently. Directed distances can also be compared across different pairs by quantifying local integer variables for their values.

## 1. Reduction to arithmetic guards and base formulas

At any point of the recursion represent each occupied orbit by two base variables for its trace and norm. Its first chosen element fixes phase zero. Later references to that orbit reuse both labels and have integer phases between zero and $L-1$. Changing the initial choice of phase has no effect on any visible relation because only differences within the same orbit are measurable. Distinct orbits may have exactly the same labels.

For a fixed pattern of occupied orbits the invariant is a finite partition into arithmetic guards $G_i$ and corresponding base formulas $B_i$. On guard $G_i$ the input formula is equivalent to $B_i$. Guards involve only integer parameters and phases. Base formulas use label variables, ordinary base variables and fixed capacity predicates. All equivalences are required on admissible assignments with the given orbit pattern.

* An additive or multiplicative equation aggregates coefficients of aliases. A capacity test uses the original labels with the indices adjusted. These are base formulas.
* Orbit identity is already decided by the pattern. For the same orbit let $\delta$ be the first phase minus the second. Substitute $\delta$ when nonnegative and $\delta+L$ otherwise in the distance test. The result is arithmetic. A fixed shift $c$ can also be expressed this way. For $L>|c|$ the residue is $c$ or $L+c$ according to sign, and only finitely many smaller heights remain.
* Refine partitions by intersecting their guards for Boolean operations. Apply base quantifiers to the base side. For signed comparisons take a common refinement for all terms, then apply the comparison to the corresponding base formulas. This works even for an inequality because every counted tuple sees the same arithmetic guard.
* For an integer variable $t$ project each guard to $H_i=\exists t\,G_i$. These projections can overlap. For an existential quantifier combine $\bigvee_i(H_i\land B_i)$, and for a universal quantifier combine $\bigwedge_i(H_i\Rightarrow B_i)$. Refining the resulting two-way tests restores the partition. This uses only ordinary Presburger projection. The same construction with $0\le t<L$ included in the projection handles choosing an arbitrary phase of an occupied orbit.

A fresh orbit requires a separate availability test. For prospective labels $a,b$, let $E_j$ say that occupied orbit $j$ has this same label pair. Check
$$\bigwedge_{S\subseteq\{\text{occupied orbits}\}}
  \left(\bigwedge_{j\in S}E_j\Rightarrow I_{q,L}(a,b)\ge |S|+1\right).$$
Taking $S$ to be all matches shows necessity and sufficiency for one unused orbit. Bind $a,b$ by ordinary base quantifiers, conjoining availability for an existential choice and using implication for a universal choice. Set the new phase to zero. Combine this fresh case with all occupied-orbit cases by disjunction for an existential root and conjunction for a universal root. These operations preserve the invariant. In particular the procedure never needs to list $L$ phases.

## 2. Eliminating capacities uniformly

Once all field variables are bound, each $B_i$ is a sentence over the base sorts with fixed capacity tests. Let $k$ dominate the number of simultaneously bound roots and all input thresholds. All introduced tests have thresholds at most $k$.

By LowTower, compute the first height $h$ from which the minimum capacity over **all** prime powers is at least $k$. At each $3\le L<h$ the quantitative bounds there give a finite initial list of degrees $n$ to check directly. The union is a finite set of points $(n,L)$. Outside this set replace all capacity tests by true. The remaining base sentence has an effectively ultimately periodic profile in $n$ by MixedTower at height one, hence a Presburger formula. At exceptional points evaluate the entire base sentence by the finite histogram and correct the truth values. This includes capacities nested inside counts or under negations.

Disjoin the conjunctions of the guards and the corrected spectra. The result has only integer variables. Quantify the two degree parameters in any order with the corresponding lower bounds, using an implication for a universal binder and a conjunction for an existential binder. Other integer variables range over all integers. With a prenex input prefix the lower bounds can be placed around the matrix in reverse prefix order since each bound is independent of subsequent variables. This proves the theorem.

## 3. Interface and checks

Install low_tower.py and its dependencies from LowTower. Use variable_tower.register() to register kind variable_tower. Supply prime, prefix and formula. Prefix uses the EngineArithmetic list of quantifier and name pairs, including exactly one binder for n and one for L. These binders range over the permitted degrees. Reserve the name d and names beginning with #. The formula uses TraceNorm syntax with the following additions.

* ["integer", g] tests a quantifier-free arithmetic formula on the integer variables in scope.
* ["integer_exists", name, f] and ["integer_forall", name, f] introduce a fresh integer variable in the nested formula.
* ["arc", i, j, g] requires the indicated roots to be conjugate and evaluates the arithmetic formula g with d equal to the directed distance from root j to root i.
* ["iff", f, g] tests equivalence of two formulas.

The solver returns the reduced arithmetic sentence and an EngineArithmetic proof. Verification recomputes the field and local projection steps, then invokes the arithmetic checker for the final sentence. Local projections use the arithmetic.py internal clause interface, including _plan and _solve_clause, and therefore depend on that interface. This is a replay check of the reduction. No computational efficiency bound is claimed. Refining guards, expanding fresh cases and enumerating exceptional fields can all be costly.

Run python test_variable_tower.py after extraction. Nineteen quantified tests passed, including directed wraparound with three roots, alternating degree binders, a base count inside a root quantifier, local integer quantification and rejection of altered arithmetic reports.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as VariableTower.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("VariableTower.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## variable_tower.py

~~~python
"""Uniform trace and norm towers with two unbounded degree parameters."""
from itertools import combinations,product
import engine
import arithmetic
import frobenius_logic as fl
import mixed_tower as mt
import trace_norm_logic as tn
import low_tower as lt
from frobenius_logic import need


def both(*g):
    return tn.andor("and",list(g))


def either(*g):
    return tn.andor("or",list(g))


def neg(g):
    return not g if type(g) is bool else g[1] if g[0]=="not" else ["not",g]


def lift(fn,*parts):
    out = []
    for row in product(*parts):
        g = both(*(a for a,b in row))
        if g is not False:
            out.append((g,fn(*(b for a,b in row))))
    grouped = {}
    for g,b in out:
        key = engine.canonical(b)
        if key not in grouped:
            grouped[key] = ([],b)
        grouped[key][0].append(g)
    if len(grouped)==1:
        return fixed(out[0][1])
    entries = [(either(*guards),b) for guards,b in grouped.values()]
    if len(entries)==2:
        entries.sort(key=lambda pair:len(engine.canonical(pair[0])))
        return [entries[0],(neg(entries[0][0]),entries[1][1])]
    return entries


def fixed(f):
    return [(True,f)]


def test(g):
    return fixed(g) if type(g) is bool else [(g,True),(neg(g),False)]


def shift(d):
    large = ["=",{"d":1},d] if d>=0 else ["=",{"d":1,"L":-1},d]
    if abs(d)<3:
        return large
    return either(both([">",{"L":1},abs(d)],large),
                  *(both(["=",{"L":1},j],["=",{"d":1},d%j]) for j in range(3,abs(d)+1)))


def arc(g,u,v):
    delta = {}
    for t,c in ((u,1),(v,-1)):
        if t:
            delta[t] = delta.get(t,0)+c

    def subst(f,carry):
        if type(f) is bool:
            return f
        op,*a = f
        if op in ("and","or","not"):
            return [op]+[subst(x,carry) for x in a]
        h = a[0].copy()
        c = h.pop("d",0)
        for t,r in delta.items():
            h[t] = h.get(t,0)+c*r
        h["L"] = h.get("L",0)+carry*c
        return [op,h,*a[1:]]

    if not v or u==v:
        return subst(g,0)
    return either(both([">=",delta,0],subst(g,0)),both(["<",delta,0],subst(g,1)))


def available(roots,x,y):
    matches = []
    for s,i,j,t in roots:
        if s=="new":
            linear = [[int(h==x)-int(h==i)] for h in range(x+1)]
            mono = [int(h==y)-int(h==j) for h in range(y+1)]
            matches.append(both(["lin",linear,0],["mon",mono,1]))
    return both(*(either(neg(both(*S)),["capacity",k+1,x,y])
                  for k in range(len(matches)+1) for S in combinations(matches,k)))


class Reduction:
    def __init__(self,P):
        need(type(P) is dict and set(P)=={"kind","prime","prefix","formula"}
             and P["kind"]=="variable_tower"
             and fl.recognizes(dict(kind="frobenius_logic",prime=P["prime"],degree="all",formula=True)))
        self.p,self.prefix,self.k = P["prime"],P["prefix"],0
        self.valid(True,False)
        names = {x for _,x in self.prefix}
        need({"n","L"}<=names and "d" not in names and all(not x.startswith("#") for x in names))
        self.pieces = self.reduce(P["formula"],[])

    def valid(self,g,d):
        prefix = self.prefix
        need(type(prefix) is list)
        if d:
            prefix = prefix+[["exists","d"]]
        need(arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=g)))

    def reduce(self,f,env):
        if type(f) is bool:
            return fixed(f)
        need(type(f) is list and f)
        op,*a = f
        X = [e[1] for e in env if e[1] is not None]
        Y = [e[2] for e in env if e[2] is not None]
        Z = [e for e in env if e[0] in ("new","alias")]
        self.k = max(self.k,len(Z))
        if op in ("lin","mon","capacity"):
            tn.Compiler(self.p,3).compile(f,env)
            if op=="capacity":
                self.k = max(self.k,a[0])
                return fixed([op,a[0],X[a[1]],Y[a[2]]])
            if op=="lin":
                rows = [[] for _ in set(X)]
                for j,row in zip(X,a[0]):
                    while len(rows[j])<len(row):
                        rows[j].append(0)
                    for i,c in enumerate(row):
                        rows[j][i] += c
            else:
                rows = [0]*len(set(Y))
                for j,c in zip(Y,a[0]):
                    rows[j] += c
            return fixed([op,rows,a[1]])
        if op=="integer":
            need(len(a)==1)
            self.valid(a[0],False)
            return test(a[0])
        if op in ("orbit","shift","arc"):
            need(len(a)==(2 if op=="orbit" else 3) and all(type(i) is int and 0<=i<len(Z)
                                                          for i in a[:2]))
            i,j = Z[a[0]],Z[a[1]]
            if op=="shift":
                need(type(a[2]) is int)
                g = shift(a[2])
            elif op=="arc":
                self.valid(a[2],True)
                g = a[2]
            if i[1]!=j[1] or op=="orbit":
                return fixed(i[1]==j[1])
            return test(arc(g,i[3],j[3]))
        if op=="iff":
            need(len(a)==2)
            return lift(lambda b,c:either(both(b,c),both(neg(b),neg(c))),
                        self.reduce(a[0],env),self.reduce(a[1],env))
        if op=="not":
            need(len(a)==1)
            return lift(neg,self.reduce(a[0],env))
        if op in ("and","or"):
            need(a)
            return lift(both if op=="and" else either,*(self.reduce(child,env) for child in a))
        if op in ("integer_exists","integer_forall"):
            need(len(a)==2 and type(a[0]) is str and a[0] and a[0]!="d" and not a[0].startswith("#")
                 and all(a[0]!=x for _,x in self.prefix))
            some = op=="integer_exists"
            outer = self.prefix
            self.prefix = outer+[["exists",a[0]]]
            pieces = self.reduce(a[1],env)
            prefix = self.prefix+[["exists","#phase"+str(h)] for h in range(len(Z))]
            self.prefix = outer
            parts = []
            for g,b in pieces:
                if b is (not some):
                    continue
                guard = project(prefix,g,a[0])
                parts.append([(guard,b),(neg(guard),not some)])
            return lift(either if some else both,*parts)
        if op in ("exists","forall"):
            need(len(a)==2 and a[0] in ("+","*","root"))
            if a[0]!="root":
                return lift(lambda b:[op,a[0],b],self.reduce(a[1],tn.append(env,a[0])))
            self.k = max(self.k,len(Z)+1)
            some = op=="exists"
            ctx = tn.append(env,"new")
            _,x,y,_ = ctx[-1]
            allow = available(Z,x,y)

            def fresh(b):
                v = both(allow,b) if some else either(neg(allow),b)
                return v if type(v) is bool else [op,"+",[op,"*",v]]

            parts = [lift(fresh,self.reduce(a[1],ctx))]
            t = "#phase"+str(len(Z))
            domain = both([">=",{t:1},0],["<",{t:1,"L":-1},0])
            for s,i,j,_ in Z:
                if s=="new":
                    for g,b in self.reduce(a[1],env+[("alias",i,j,t)]):
                        if b is (not some):
                            continue
                        prefix = self.prefix+[["exists","#phase"+str(h)] for h in range(len(Z)+1)]
                        guard = project(prefix,both(domain,g),t)
                        parts.append([(guard,b),(neg(guard),not some)])
            return lift(either if some else both,*parts)
        need(op=="count" and a and a[0] in ("=",">="))
        parts = []
        for term in a[1:]:
            need(type(term) is list and len(term)==3 and type(term[0]) is int
                 and type(term[1]) is list and all(s in ("+","*") for s in term[1]))
            ctx = env
            for s in term[1]:
                ctx = tn.append(ctx,s)
            parts.append(self.reduce(term[2],ctx))
        return lift(lambda *bs:[op,a[0]]+[[c,sorts,b] for (c,sorts,_),b in zip(a[1:],bs)],*parts)


def project(prefix,g,x):
    _,code = arithmetic._parse(dict(kind="arithmetic",prefix=prefix,formula=g))
    j = next(i for i,(_,t) in enumerate(prefix) if x==t)
    dnf = arithmetic._start(code,False)
    out = []
    for clause in dnf:
        rows,_ = arithmetic._solve_clause(clause,j,arithmetic._plan(clause,j))
        out.extend(rows)
    result = []
    for clause in arithmetic._dnf(out):
        literals = []
        for op,a,b,m in clause:
            need(a[j]==0)
            coeff = {t:c for (_,t),c in zip(prefix,a) if c}
            literals.append([op,coeff,b,m] if m else ["=" if op=="eq" else "<=",coeff,b])
        result.append(both(*literals))
    return either(*result)


def compile_problem(P):
    R = Reduction(P)
    exceptions = []
    for L in range(3,lt.first_height(R.k)):
        n = 1
        while not lt.sufficient(R.p**n,L,R.k):
            K = tn.Field(R.p,n)
            point = both(["=",{"L":1},L],["=",{"n":1},n])
            exceptions.append((point,K,L,K.histogram(L)))
            n += 1
    terms = []
    for guard,base in R.pieces:
        f = tn.Compiler(R.p,3).compile(base,[])
        C = mt.Mixed(R.p,1).sentence(f)
        degree = fl.degree_formula(C,"n")
        for point,K,L,H in exceptions:
            direct = tn.direct(base,K,L,H)
            if direct==fl.at(C,K.n):
                continue
            if direct:
                degree = either(degree,point)
            else:
                degree = both(degree,neg(point))
        terms.append(both(guard,degree))
    raw = either(*terms)
    for quant,x in reversed(R.prefix):
        if x in ("n","L"):
            bound = [">=",{x:1},1 if x=="n" else 3]
            raw = both(bound,raw) if quant=="exists" else either(neg(bound),raw)
    return dict(kind="arithmetic",prefix=R.prefix.copy(),formula=raw)


def recognizes(P):
    try:
        Reduction(P)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="Presburger tower spectrum",prime=P["prime"])


def solve(P):
    Q = compile_problem(P)
    r = arithmetic.solve(Q)
    return dict(answer=r["answer"],arithmetic=Q,proof=r)


def verify(P,R):
    try:
        Q = compile_problem(P)
        return (type(R) is dict and set(R)=={"answer","arithmetic","proof"}
                and engine.canonical(R["arithmetic"])==engine.canonical(Q)
                and R["answer"] is R["proof"]["answer"] and arithmetic.verify(Q,R["proof"]))
    except (TypeError,IndexError,ValueError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["variable_tower"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_variable_tower.py

~~~python
import variable_tower as vt
import engine


def check(f,answer=True,x="forall",y="forall",p=2,extra=()):
    P = dict(kind="variable_tower",prefix=list(extra)+[[x,"n"],[y,"L"]],prime=p,formula=f)
    assert vt.recognizes(P)
    R = vt.solve(P)
    print(R["answer"],len(R["arithmetic"]["prefix"]),R["proof"]["work"],flush=True)
    assert R["answer"] is answer and vt.verify(P,R)
    R["arithmetic"]["prefix"].append(["forall","t"])
    assert not vt.verify(P,R)
    return P


def iff(f,g):
    return ["iff",f,g]


def turn(g):
    return ["forall","root",["exists","root",["arc",1,0,g]]]


if __name__=="__main__":
    vt.register()
    pair = ["and",["lin",[[1],[-1]],0],["mon",[1,-1],1]]
    surj = ["forall","+",["forall","*",["exists","root",pair]]]
    P = check(surj)
    assert engine.verify(P,engine.solve(P))
    check(iff(turn(["=",{"d":2,"L":-1},0]),["integer",["mod",{"L":1},0,2]]))
    check(iff(turn(["=",{"d":1,"n":-1},0]),["integer",["<",{"n":1,"L":-1},0]]))
    check(turn(["=",{"d":1,"n":-1},0]),False)
    check(turn(["=",{"d":1,"n":-1},0]),y="exists")
    check(["and",["integer",["=",{"L":1,"n":-1},3]],
           turn(["=",{"d":1,"n":-1},0])],y="exists")
    check(["exists","root",["shift",0,0,-6]],False)
    check(iff(["exists","root",["shift",0,0,-6]],
              ["integer",["or",["=",{"L":1},3],["=",{"L":1},6]]]))
    full = ["forall","+",["forall","*",["capacity",2,0,0]]]
    check(iff(full,["integer",["or",[">=",{"L":1},5],[">=",{"n":1,"L":1},6]]]))
    other = ["forall","root",["exists","root",["and",pair,["not",["orbit",1,0]]]]]
    check(iff(full,other))
    check(["count","=",[1,["+","*"],["exists","root",pair]],[-1,["+","*"],True]])
    check(iff(["exists","root",["lin",[[-1,1]],1]],["integer",["mod",{"n":1},0,3]]),p=3)
    check(["and",["integer",[">",{"L":1,"m":-1},0]],turn(["=",{"d":2,"L":-1},0])],
          y="exists",extra=[["forall","m"]])
    step = lambda i,j:["arc",i,j,["=",{"d":1,"m":-1},0]]
    wrap = ["arc",2,0,["=",{"d":1,"m":-2,"L":1},0]]
    chain = ["forall","root",["exists","root",["exists","root",
             ["and",step(1,0),step(2,1),wrap]]]]
    region = ["integer",["and",["<",{"m":1,"L":-1},0],[">=",{"m":2,"L":-1},0]]]
    check(iff(chain,region),extra=[["forall","m"]])
    half = ["arc",1,0,["=",{"d":2,"L":-1},0]]
    count = ["forall","root",["count","=",[1,["+"],["exists","root",
             ["and",half,["lin",[[],[1],[-1]],0]]]],[-1,[],True]]]
    check(iff(count,["integer",["mod",{"L":1},0,2]]))
    check(["forall","root",["forall","root",["or",["not",["orbit",0,1]],
          ["arc",1,0,["and",[">=",{"d":1},0],["<",{"d":1,"L":-1},0]]]]]])
    check(["forall","root",["integer_forall","m",["or",
           ["integer",["or",["<",{"m":1},0],[">=",{"m":1,"L":-1},0]]],
           ["exists","root",step(1,0)]]]])
    check(["forall","root",["forall","root",["or",["not",["orbit",0,1]],
           ["integer_exists","m",step(1,0)]]]])
    residue = ["integer_exists","m",["and",["integer",["=",{"m":3,"n":-1},0]],
               ["exists","root",["lin",[[-1,1]],1]]]]
    check(iff(residue,["integer",["mod",{"n":1},0,3]]),p=3)
    print("19 quantified tower tests passed.")
~~~
