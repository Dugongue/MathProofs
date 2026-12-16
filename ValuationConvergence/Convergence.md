# A convergence region and sharp logarithmic thresholds for p-adic integrals

Fix a prime $p$. Let $E\subseteq\mathbb Z_p^n$ be given by a mixed quantified formula as in **Valuations.md**. Let $F_1,\ldots,F_m$ be nonzero rational affine forms in these $n$ coordinates. With $v(p)=1$ and normalized Haar measure consider
$$
J(s,\alpha)=\int_E \prod_j |F_j(x)|_p^{s_j}
\left(1+\sum_j\max(0,v(F_j(x)))\right)^{-\alpha}dx.
$$
Discard the zero loci of the forms. Each is null by integrating in a coordinate with nonzero coefficient, or empty in the constant case.

The algorithm gives a list of integer affine strict inequalities describing the entire real convergence region for $J(s,0)$. For rational input $s,\alpha$ it decides convergence of $J(s,\alpha)$. On the boundary it gives the exact logarithmic threshold $k$. In the interior set $k=0$. At either kind of point it also computes the exact coefficient
$$
C=\lim_{z\downarrow0} z^k\int_E \prod_j |F_j(x)|_p^{s_j}
(1-z)^{\sum_j v(F_j(x))}dx.
$$
In the interior this is the integral with $\alpha=0$. On the boundary the radial factor uses **all** listed forms, even those with exponent zero. Outside the weak inequalities the answer is divergence for every $\alpha$ and no coefficient is returned.

For instance, over the full cube with $F=(x-y,x-z,y-z)$, the common exponent $s$ is allowed exactly for $s>-2/3$. At $s=-2/3$ the threshold is $k=1$. At $p=2$ the radial coefficient is $(1+2^{1/3}+2^{2/3})/4$.

## The positive scale sum

Use the disjoint first-closest-center construction of **Haar.md** and its integration convention. A branch has unit precision $M$, multiplicity $b>0$ and scales $\lambda\in\mathbb N^n$ constrained by a Presburger formula after eliminating inner quantifiers. The valuation of each retained form is $c_j+\lambda_{i(j)}$, with an omitted scale term for constant valuation. The measure times the ordinary weight of the branch is
$$
b p^{-Mn-s\cdot c}\,p^{-w\cdot\lambda},\qquad
w_i=1+\sum_{j:i(j)=i}s_j.
$$
Write $d_i$ for the number of forms using scale $i$. Then $\sum_j v(F_j)=\sum_j c_j+d\cdot\lambda$. The logarithmic weight is comparable, with constants depending on the branch and $\alpha$, to $(1+d\cdot\lambda)^{-\alpha}$ since all offsets are bounded.

For convergence and growth, split the scale set into a finite union of clauses. Overlap is harmless for upper bounds by sums and lower bounds by individual clauses. For exact coefficients use the disjoint summation of **LatticeSeries.md**. Discard a clause unless the integer solver finds it feasible including congruences, negated congruences and nonnegativity. Let its linear inequalities, with equalities imposed both ways, be $A\lambda\le b'$ including nonnegativity. The recession cone is $K=\{u:Au\le0\}$. Its nonzero rays have nonnegative coordinates.

### Why the finite ray list suffices

Intersect $K$ with $\sum_i u_i=1$. This is compact. At a vertex the active homogeneous constraints have rank $n-1$, since a further tangent direction preserving all active equations and the sum would allow small steps of both signs. Enumerate these rank-$n-1$ selections. In a one-dimensional nullspace with nonnegative generator the free coordinate is positive, so normalize it to one and clear denominators. This produces integer generators $u$ for the vertex rays. A compact polytope is the convex hull of its vertices by moving along a nonzero direction preserving active equations to the two endpoints, expressing a point as their convex combination, and iterating as the active rank increases.

The full polyhedron lies in a bounded set plus $K$. To see this, apply the same compact argument to
$$
x\ge0,\quad t\ge0,\quad Ax\le b't,\quad t+\sum_i x_i=1.
$$
Normalize $(\lambda,1)$ to this section. Vertices with $t>0$ give a convex combination of bounded points $x/t$ after undoing normalization. Vertices with $t=0$ contribute recession directions. The case of zero coordinates in dimension zero requires no rays.

A nonnegative combination of rays can be reduced to linearly independent rays by subtracting a dependence with one positive coefficient until some coefficient vanishes. Taking integer parts leaves bounded remainder. Hence all lattice points of the clause lie in a finite union of sets
$$
a+\sum_{u\in B}\mathbb N u
$$
with $B$ independent and $a$ one of finitely many integer offsets. For a lower bound start at one actual feasible lattice point and add arbitrary nonnegative multiples of any rays scaled by the product of the clause moduli. This preserves every congruence and its negation.

## Convergence and logarithmic correction

Require
$$
w\cdot u=\sum_i u_i+\sum_{j:i(j)\ {\rm defined}}s_j u_{i(j)}>0
$$
for every ray of every feasible clause. The output removes constant positive conditions, divides by common factors and can contain redundant inequalities. This is necessary and sufficient for ordinary convergence by the preceding upper and lower bounds and geometric summation. Strict positivity allows any polynomial factor. A negative value forces divergence even with any logarithmic correction.

Assume weak positivity. A critical ray has $w\cdot u=0$, and then $d\cdot u>0$ since otherwise $w\cdot u=\sum_i u_i>0$. Let $k$ be the maximum over individual clauses and branches of the rank of their critical rays, with default zero. On an independent family the noncritical directions remain geometrically summable. For $j>0$ independent critical directions the number of tuples with total coefficient $N$ is $\binom{N+j-1}{j-1}$, comparable to $(1+N)^{j-1}$. The logarithmic factor along these directions has order $(1+N)^{-\alpha}$. For the upper bound with $\alpha>k$ the other nonnegative increments can only decrease this factor up to a fixed multiplier. For the lower bound choose $k$ independent critical rays in a maximizing clause and use the congruence-preserving multiples. The result is convergence exactly for $\alpha>k$ when $k>0$. The borderline $\alpha=k$ diverges.

For the radial integral each critical geometric factor contributes order $z^{-1}$ since $1-(1-z)^{d\cdot u}$ has a simple zero. Noncritical directions are uniformly summable for small $z>0$. The same covers and lower bounds give order $\Theta(z^{-k})$ whenever the support has positive measure. With the additional factor $1+\sum_i\lambda_i$ the upper bound is $O(z^{-k-1})$ by summing one differentiated geometric series at a time.

## Computing the leading coefficient even at coincident denominators

For a branch, choose integers $h=(1,B,\ldots,B^{n-1})$ having nonzero dot product with every denominator vector in the signed expansion. Only finitely many $B$ are excluded by nonzero polynomials. Use an empty vector at $n=0$. Substitute
$$
X_i=p^{-w_i}(1-z)^{d_i}(1-z^2)^{h_i}
$$
into the lattice series. Restore the branch factor $b p^{-Mn-s\cdot c}(1-z)^{\sum_j c_j}$. The extra perturbation changes the positive sum by at most $O(z^2)O(z^{-k-1})$ since $1-(1-z^2)^{h\cdot\lambda}\le z^2h\cdot\lambda$. Thus the coefficient at $z^{-k}$ is unchanged.

Some individual $X_i$ may exceed one. The signed identity nevertheless applies wherever the original series is absolutely convergent and the denominators are nonzero. Indeed multiply through by the finite common Laurent-polynomial denominator. Equality for weights inside the unit cube implies equality of coefficients after clearing negative powers, by uniqueness of power series. The resulting identity can be summed at every point of absolute convergence since multiplication used only finitely many shifts. The perturbed positive sum converges for small $z>0$ by the ray argument.

For a denominator $1-X^v$, let $a$ be the denominator of $w\cdot v$ in lowest terms. Replace the reciprocal by $(1+X^v+\cdots+X^{(a-1)v})/(1-X^{av})$. Each new denominator has rational coefficients and vanishes to order zero if $w\cdot v\ne0$, one if only $d\cdot v\ne0$ among these two tests, and two otherwise by the choice of $h$. For total denominator order $D$ remove the zero factors and take Taylor coefficient $D-k$ of the resulting regular quotient, contributing zero when $D<k$. The binomial theorem and formal series division through this finite order suffice. The result is a finite sum of rational multiples of $p^r$ with rational $0\le r<1$. Existence of the stated limit follows because this perturbed expression is meromorphic at zero, has growth $O(z^{-k})$, and differs from the original integral by $O(z^{1-k})$.

### Check on three differences

For a common real exponent $s$, put $t=p^{-s}$ and use a common radial multiplier by replacing $t$ with $t(1-z)$. For a single pair the ordinary generating function of its difference valuation is $(1-1/p)/(1-t/p)$ by counting shared digits. Split triples by whether their first digits are all distinct, exactly two equal, or all equal. In the last case remove the common digit and recurse. This gives
$$
\frac{(p-1)(p-2)/p^2+3(p-1)t(1-1/p)/(p^2(1-t/p))}
{1-t^3/p^2}.
$$
The last geometric sum forces $t^3<p^2$, which also suffices since $t<p$. At equality the radial denominator has a simple zero with leading term $3z$, giving the coefficient above. The tests also cover unequal exponents, repeated forms, congruences, null sets, and triangular regions where signed terms have removable singularities.

## Running the solver

Place the listings beside the modules from **Haar.md**, **Valuations.md**, **LatticeSeries.md** and the Universal Engine modules engine.py and arithmetic.py. Run test_convergence.py with assertions enabled. Call convergence.install() to register it. Each output inequality lists the constant then the coefficients in input form order. The order is null outside weak positivity. Each leading pair lists $r$ then the coefficient of $p^r$. An empty list is zero. Verification replays the computation. The proof treats real exponents, while the evaluated inputs use rational numbers. The method can require large residue searches, ray lists and denominator expansions.

## convergence.py

```python
"""Convergence, logarithmic thresholds and boundary coefficients for affine p-adic integrals."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations,product
from math import gcd,lcm
import engine
import arithmetic as ar
import valuations as v
import lattice_series as s
import haar

need = ar._require


def parse(p):
    need(type(p) is dict and set(p)=={"kind","prime","integrate","prefix","formula",
                                      "forms","exponents","log_power"}
         and p["kind"]=="convergence")
    forms,weights = p["forms"],p["exponents"]
    need(type(forms) is list and type(weights) is list and len(forms)==len(weights))
    data = dict(kind="haar",prime=p["prime"],integrate=p["integrate"],
                prefix=p["prefix"],formula=p["formula"],
                factors=[[1,f] for f in forms],at_least=0)
    parsed = haar.layout(data)
    need(all(any(f) for k,f in parsed[-2]))
    return parsed,list(map(s.number,weights)),s.number(p["log_power"])


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,IndexError,KeyError,RecursionError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="recession cones and Laurent coefficients",dimension=len(p["integrate"]),
                forms=len(p["forms"]),quantifiers=len(p["prefix"]))


def pivots(a,n):
    a = [list(map(Q,row)) for row in a]
    cols = []
    for j in range(n):
        r = len(cols)
        idx = next((i for i in range(r,len(a)) if a[i][j]),None)
        if idx is None:
            continue
        a[r],a[idx] = a[idx],a[r]
        a[r] = [x/a[r][j] for x in a[r]]
        for i in range(len(a)):
            if i!=r and a[i][j]:
                a[i] = [x-a[i][j]*y for x,y in zip(a[i],a[r])]
        cols.append(j)
    return a,cols


@lru_cache(None)
def rays(n,cuts):
    if n==0:
        return ()
    rays = set()
    for sub in combinations(cuts,n-1):
        a,cols = pivots(sub,n)
        if len(cols)!=n-1:
            continue
        k, = set(range(n))-set(cols)
        v = [Q(1)]*n
        for i,j in enumerate(cols):
            v[j] = -a[i][k]
        if all(s.dot(u,v)<=0 for u in cuts):
            d = lcm(*(x.denominator for x in v))
            rays.add(tuple(int(d*x) for x in v))
    return tuple(sorted(rays))


@lru_cache(None)
def feasible(n,clause):
    names = ["v"+str(i) for i in range(n)]
    q = dict(kind="arithmetic",prefix=[["exists",x] for x in names],
             formula=v.render([clause],names))
    z = ar.solve(q)
    need(ar.verify(q,z))
    return z["answer"]


def recession(n,clause):
    cuts = {tuple(-int(i==j) for i in range(n)) for j in range(n)}
    for op,a,b,m in clause:
        if not m:
            cuts.add(a)
            if op=="eq":
                cuts.add(s.mul(-1,a))
    return rays(n,tuple(sorted(cuts)))


def decompose(parsed,n):
    q,prefix,names,fields,zero,forms,evaluate,m,factors,_ = parsed
    initial,stages = v.backward(prefix,fields,zero,forms)

    @lru_cache(None)
    def tail(i,state):
        env = dict(state)
        if i==len(stages):
            return evaluate(env)
        mode,domain,x = prefix[i]
        bad = mode=="forall"
        formula = ["or"]
        for guard,next_ in v.branches(q,domain,x,env,stages[i],m):
            body = tail(i+1,next_)
            formula.append(["and",guard,["not",body] if bad else body])
        dnf = s.project(names[:i],[["exists",x]],formula)
        z = v.render(dnf,names[:i])
        return ["not",z] if bad else z


    data = Counter()
    def visit(i,state,guards,mult):
        if i<n:
            for extra,row,z in haar.cells(q,names[i],dict(state),stages[i],m):
                visit(i+1,row,guards+extra,mult*z)
            return
        env = dict(state)
        c,ind = [],[]
        for _,f in factors:
            if env[f] is None:
                return
            var,b,_ = env[f]
            c.append(b)
            ind.append(names.index(var) if var is not None else None)
        pos = [[">=",{x:1},0] for x in names[:n]]
        dnf = s.project(names[:n],[],["and",*guards,tail(n,state),*pos])
        good = tuple(cl for cl in dnf if feasible(n,cl))
        if good:
            data[tuple(c),tuple(ind),good] += mult
    visit(0,tuple((f,v.point(f[0],q,m)) for f in initial),[],1)
    return data


def classify(n,data,weights):
    tests = set()
    rank,bad = 0,False
    for c,ind,dnf in data:
        for clause in dnf:
            critical = []
            for u in recession(n,clause):
                t = (sum(u),)+tuple(u[j] if j is not None else 0 for j in ind)
                t = tuple(x//gcd(*t) for x in t)
                if any(t[1:]):
                    tests.add(t)
                value = t[0]+s.dot(weights,t[1:])
                if value<0:
                    bad = True
                if not value:
                    critical.append(u)
            rank = max(rank,len(pivots(critical,n)[1]))
    return sorted(tests),None if bad else rank


def binom(a,b,k):
    # Coefficients of (1-z)^a (1-z^2)^b.
    u,v = s.binomials(a,k),s.binomials(b,k//2)
    return [sum((-1)**(i-j)*u[i-2*j]*v[j] for j in range(i//2+1))
            for i in range(k+1)]


def term(q,c,d,w,shift,height,rank,a,denom):
    # Clear fractional powers in each denominator independently.
    steps = [s.dot(w,u).denominator for u in denom]
    vectors = [s.mul(k,u) for k,u in zip(steps,denom)]
    blocks = []
    degree = 0
    for u in vectors:
        e = -s.dot(w,u)
        t,h = s.dot(d,u),s.dot(height,u)
        order = 0 if e else 1 if t else 2
        degree += order
        blocks.append((q**int(e),t,h,order))
    k = degree-rank
    if k<0:
        return
    factors = []
    for b,t,h,r in blocks:
        row = [-b*x for x in binom(t,h,k+r)]
        row[0] += 1
        need(row[r]!=0)
        factors.append(row[r:])
    for index in product(*(range(l) for l in steps)):
        x = s.shift(a,denom,index)
        e = shift-s.dot(w,x)
        whole = e//1
        vals = binom(sum(c)+s.dot(d,x),s.dot(height,x),k)
        for row in factors:
            for i in range(k+1):
                vals[i] = (vals[i]-sum(row[j]*vals[i-j] for j in range(1,i+1)))/row[0]
        yield e-whole,q**whole*vals[k]


def coefficient(parsed,n,data,weights,rank):
    p,m = parsed[0],parsed[7]
    q = Q(p)
    out = Counter()
    for (c,ind,dnf),mult in data.items():
        w,d = [Q(1)]*n,[0]*n
        for j,x in zip(ind,weights):
            if j is not None:
                w[j] += x
                d[j] += 1
        shift = -m*n-s.dot(c,weights)
        cones = s.cones(n,dnf)
        b = 1
        while True:
            height = [b**i for i in range(n)]
            if all(s.dot(u,height) for z,a,ds in cones for u in ds):
                break
            b += 1
        for z,a,ds in cones:
            for e,v in term(q,c,d,w,shift,height,rank,a,ds):
                out[e] += mult*z*v
    return [[str(i),str(v)] for i,v in sorted(out.items()) if v]


def solve(p):
    if not recognizes(p):
        return None
    parsed,weights,alpha = parse(p)
    n = len(p["integrate"])
    data = decompose(parsed,n)
    cuts,rank = classify(n,data,weights)
    leading = None if rank is None else coefficient(parsed,n,data,weights,rank)
    return dict(answer=rank is not None and (rank==0 or alpha>rank),
                inequalities=list(map(list,cuts)),order=rank,leading=leading)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["convergence"] = sys.modules[__name__]
```

## test_convergence.py

```python
from fractions import Fraction as Q
from random import Random
import engine
import convergence as c


x,y = [0,{"x":1}],[0,{"y":1}]


def task(q,names,forms,weights,formula=True,alpha=0,prefix=None):
    return dict(kind="convergence",prime=q,integrate=list(names),prefix=prefix or [],formula=formula,
                forms=forms,exponents=weights,log_power=alpha)


def check(t,k,value=None):
    z = c.solve(t)
    assert z["order"]==k,(t,z,k)
    assert z["answer"]==(k is not None and (k==0 or Q(t["log_power"])>k))
    if k is None:
        assert z["leading"] is None
    if value is not None:
        if type(value) is not list:
            value = [["0",str(value)]] if value else []
        assert z["leading"]==value,(t,z,value)
    return z


def examples():
    check(task(2,"",[],[]),0,1)
    check(task(2,"",[[2,{}]],["-1/2"]),0,[["1/2","1"]])
    check(task(2,"x",[x],["-1/2"]),0,[["0","1"],["1/2","1/2"]])
    assert not c.recognizes(task(3,"x",[[0,{}]],[-1]))
    for q in (2,3,5):
        r = Q(q-1,q)
        check(task(q,"x",[x],[-1]),1,r)
        check(task(q,"x",[x],[-2],alpha=100),None)
        check(task(q,"x",[x],[-100],["zero",x]),0,0)
        check(task(q,"x",[x,x],[-4,3]),1,r/2)
        check(task(q,"xy",[x,y],[-1,-1],alpha=2),2,r*r)
        check(task(q,"xy",[x,y],[-1,-1],alpha="2001/1000"),2,r*r)
        check(task(q,"xy",[x,y],[-3,2],["eq",x,y]),0,r)
        check(task(q,"xy",[x,y],[-2,0],["lt",x,y]),1,r/(2*q))
        check(task(q,"xy",[x,y],[-1,-1],["lin","mod",{},[[1,x],[-1,y]],0,3]),2,r*r/3)
        check(task(q,"x",[x],[-1],["lin","=",{"i":-3},[[1,x]],0],
                   prefix=[["exists","N","i"]]),1,r/3)
    forms = [[0,{"x":1,"y":-1}],[0,{"x":1,"z":-1}],[0,{"z":1,"y":-1}]]
    for q in (2,3):
        r = Q(q-1,q)
        v = Q(q-1,q*q)
        check(task(q,"xyz",forms,["-2/3"]*3),1,
              [["0",str(v+v*Q(q-2,3))],["1/3",str(v)],["2/3",str(v)]])
        check(task(q,"xyz",forms,[-1,0,-1]),2,2*r*r/3)
        check(task(q,"xyz",forms,[-1,0,0]),1,r)
        check(task(q,"xyz",forms,["-3/4"]*3),None)
    c.install()
    t = task(2,"xy",[x,y],[-1,-1],alpha=3)
    z = engine.solve(t)
    assert z["answer"] and engine.verify(t,z)
    z["evidence"]["test"]["order"] = 0
    assert not engine.verify(t,z)


def finite():
    rng = Random(511)
    for i in range(95):
        p = rng.choice([2,3,5])
        a,b = rng.randrange(-4,5),rng.randrange(-4,5)
        k = rng.randrange(12)
        formula = ["lin","<=",{},[[1,x],[1,y]],k]
        value = sum(Q(p)**(-(a+1)*u-(b+1)*v)
                    for u in range(k+1) for v in range(k+1-u))
        check(task(p,"xy",[x,y],[a,b],formula),0,value*Q(p-1,p)**2)
    return 95


if __name__=="__main__":
    examples()
    print("Convergence, logarithmic thresholds and Vandermonde coefficients passed")
    print(finite(),"finite triangular sums")
```
