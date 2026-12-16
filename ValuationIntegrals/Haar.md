# Exact Haar measures and local integrals from valuation cells

Let $p$ be a fixed prime. Give $\mathbb Z_p^d$ its product probability measure. For a predicate $\Phi$ in the mixed integer and valued-field language of **Valuations.md**, and rational affine forms $F_1,\ldots,F_r$ in the integrated coordinates, compute
$$
I(k_1,\ldots,k_r)=\int_{\mathbb Z_p^d}
\mathbf 1_{\Phi(x)}\prod_{i=1}^r |F_i(x)|_p^{k_i}\,dx
$$
for positive integer exponents. Taking no factors gives the Haar measure. The procedure returns an exact rational number and an expansion reusable for **all positive integer exponent vectors** with that list of factors. It permits alternating quantifiers inside the predicate.

## Turning a cover by centers into disjoint cells

Use the affine difference families and unit precision $m$ of the closest-center procedure, including every integrand factor among the required forms. Each integrated variable is treated as an outer $\mathbb Z_p$ coordinate. Keep the original truth-value elimination for all subsequent quantified variables.

Fix the earlier coordinates. The centers for the current coordinate form a finite ordered list containing zero. Exclude the centers themselves from integration. They have measure zero in each fiber and hence their union has measure zero by successive integration. This exclusion is used only on integrated coordinates. Quantifiers still include exact centers.

For every other point $x$, choose the **first** closest center $c_j$. Set
$$
\lambda=v(x-c_j)\in\mathbb N,\qquad
u=p^{-\lambda}(x-c_j)\bmod p^m.
$$
The center is integral since zero was available. The noncancellation tests of the valuation procedure guarantee that no center is closer. For each earlier center $c_i$, impose also $v(c_j-c_i)<\lambda$. This is equivalent to requiring $c_i$ to be strictly farther than $c_j$: if the difference valuation is smaller, it is the valuation of $x-c_i$; otherwise $v(x-c_i)\ge\lambda$. In particular an identical earlier center always rules out $c_j$.

For fixed earlier coordinates, a surviving choice of center, finite scale and unit gives the **entire** ball
$$
c_j+p^\lambda u+p^{\lambda+m}\mathbb Z_p.
$$
Its measure is $p^{-(\lambda+m)}$ by the equal measures of residue classes. All elements of the ball have the same required data by the clipped-gap computation. The added order rule makes the balls disjoint. Their centers can depend on the earlier coordinates without changing these conditional measures.

## Exact summation

A branch fixes all unit choices and clipped scale comparisons. The remaining possible scale vectors $\lambda\in\mathbb N^d$ form a Presburger set. Indeed integrality, gap and tie-breaking guards are linear, and projection of the inner quantifiers leaves a Presburger condition by **Valuations.md**. Each integrand form is either zero or has valuation
$$
b_i+\lambda_{j(i)}
$$
for a fixed integer offset, allowing a missing scale term for a constant valuation. Drop branches with a zero factor, since all exponents are positive. For the other branches the contribution is
$$
p^{-md-\sum_i k_i b_i}
\sum_{\lambda\text{ allowed}}\prod_{j=1}^d
\left(p^{-1-\sum_{i:j(i)=j} k_i}\right)^{\lambda_j}.
$$
This follows by multiplying the conditional measures and the integrand. The affine factors are bounded in absolute value on the compact integration domain. The nonnegative series can be grouped by branch. Unit choices giving identical data on the same branch are counted with multiplicity.

The inner sum is a lattice series at rational weights strictly between zero and one. **LatticeSeries.md** supplies its signed rational expansion and the specialization rule even when separate denominators vanish. The stored offsets and scale indices give the exponent substitution for any new positive integer powers. This is an exact algorithm, with potentially large residue enumerations and projection expressions.

### Three-point Vandermonde check

For independent uniform $X,Y,Z$ in $\mathbb Z_p$, put
$$
P_s=\mathbb E|X-Y|_p^s,\qquad
V_s=\mathbb E|(X-Y)(Y-Z)(Z-X)|_p^s.
$$
Subtracting a fixed value preserves the uniform distribution on every residue quotient, so
$P_s=(1-p^{-1})/(1-p^{-1-s})$ by the geometric distribution of the valuation. Split $V_s$ by the first digits of the three variables. All different contributes $(p-1)(p-2)/p^2$. Exactly two equal contributes $3(p-1)p^{-2-s}P_s$. All equal contributes $p^{-2-3s}V_s$, since the remaining digit tails are again independent and uniform. Thus
$$
V_s=\frac{(p-1)(p-2)/p^2+3(p-1)p^{-2-s}P_s}
{1-p^{-2-3s}}.
$$
The tests recover these values at five exponents for each of three primes by reusing one expansion per prime.

## Input and checks

Save **haar.py** and **test_haar.py** next to **valuations.py**, **lattice_series.py**, **arithmetic.py** and the Universal Engine modules. Use **haar.install()** for the portfolio. A problem has **kind** equal to **haar**, a **prime**, a list of **integrate** variable names, a mixed **prefix**, a **formula**, **factors** listed as positive exponent and affine form pairs, and a rational **at_least** threshold. The factor forms refer only to integrated variables. The formula additionally has access to the prefix variables. Use the syntax of **Valuations.md**.

**solve** returns the rational integral, the threshold decision and the reusable expansion. Evaluate **haar.integral(expansion,exponents)** with the same number and order of factors. To omit a factor recompute the expansion without it. **verify** recomputes the calculation, including arithmetic projection rule checks. The arguments are informal.

Run **python test_haar.py** for 90 full residue-quotient comparisons, the three-point integral, valuation congruences, a quantified divisibility test and the measures of squares in the $2$-adic and $3$-adic integers.

## haar.py

```python
"""Exact normalized Haar measures and local integrals of affine valuations."""
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter
import engine
import valuations as v
import lattice_series as s

need = v.need


def layout(p):
    need(type(p) is dict and set(p)=={"kind","prime","integrate","prefix","formula",
                                      "factors","at_least"} and p["kind"]=="haar")
    names = p["integrate"]
    need(type(names) is list and type(p["prefix"]) is list and type(p["factors"]) is list)
    prefix = [["exists","Zp",x] for x in names]+p["prefix"]
    formula = ["and",p["formula"]]
    for pair in p["factors"]:
        need(type(pair) is list and len(pair)==2 and type(pair[0]) is int and pair[0]>0)
        atom = ["zero",pair[1]]
        formula.append(["or",atom,["not",atom]])
    problem = dict(kind="valuations",prime=p["prime"],prefix=prefix,formula=formula)
    q,order,fields,zero,forms,evaluate,m = v.parse(problem,[])
    factors = []
    for k,(c,h) in p["factors"]:
        need(all(x in names for x in h))
        row = list(zero)
        row[0] = v.ratio(c)
        for x,a in h.items():
            row[fields[x]] = v.ratio(a)
        factors.append((k,tuple(row)))
    return q,prefix,order,fields,zero,forms,evaluate,m,factors,s.number(p["at_least"])


def recognizes(p):
    try:
        layout(p)
        return True
    except (ValueError,KeyError,IndexError,TypeError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    q,prefix,order,fields,zero,forms,evaluate,m,factors,target = layout(p)
    return dict(law="disjoint p-adic cells",dimension=len(p["integrate"]),prime=q,
                unit_precision=m,factors=len(factors))


def cells(p,x,env,stage,m):
    family,roots,types = stage
    for j,c in enumerate(roots):
        diff = {y:env[v.sub(c,y)] for y in roots}
        basic = []
        if env[c] is not None:
            basic.append(v.linear(">=",{},[(1,env[c])],0))
        cuts = list(dict.fromkeys(w[:2] for w in diff.values() if w is not None))
        for order in v.positions(cuts,m):
            # Earlier centers must all be strictly farther away.
            if any(diff[y] is None or order[diff[y][:2]]<=0 for y in roots[:j]):
                continue
            guard = list(basic)
            for (i,k),gap in order.items():
                a = {x:1}
                if i is not None:
                    a[i] = -1
                guard.append(["<=" if gap==-m else ">=" if gap==m else "=",a,k+gap])
            counts = Counter()
            for u in range(1,p**m):
                if u%p==0:
                    continue
                distances = {}
                for y,w in diff.items():
                    if w is None:
                        z = (x,0,u)
                    else:
                        gap = order[w[:2]]
                        digit = (u*p**max(0,gap)+w[2]*p**max(0,-gap))%p**m
                        if not digit%p:
                            break
                        z = (x,0,digit) if gap<=0 else (w[0],w[1],digit)
                    distances[y] = z
                else:
                    row = []
                    for f in family:
                        if f in types:
                            center,a = types[f]
                            row.append((f,v.scale(distances[center],a,p,m)))
                        else:
                            row.append((f,env[f]))
                    counts[tuple(row)] += 1
            for state,num in counts.items():
                yield guard,state,num


def expansion(problem):
    q,prefix,names,fields,zero,forms,evaluate,m,factors,target = layout(problem)
    n = len(problem["integrate"])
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

    result = Counter()
    def visit(i,state,guards,mult):
        env = dict(state)
        if i<n:
            for extra,row,z in cells(q,names[i],env,stages[i],m):
                visit(i+1,row,guards+extra,mult*z)
            return
        offsets,dependencies = [],[]
        for k,f in factors:
            if env[f] is None:
                return
            var,b,unit = env[f]
            offsets.append(b)
            dependencies.append(names.index(var) if var is not None else None)
        phi = ["and",*guards,tail(n,state)]
        dnf = s.project(names[:n],[],phi)
        for z,a,d in s.cones(n,dnf):
            result[tuple(offsets),tuple(dependencies),a,d] += mult*z
    visit(0,tuple((f,v.point(f[0],q,m)) for f in initial),[],1)
    return dict(prime=q,dimension=n,precision=m,
                terms=[[z,list(c),list(ind),list(a),list(map(list,d))]
                       for (c,ind,a,d),z in result.items() if z])


def integral(data,exponents):
    q,n,m = data["prime"],data["dimension"],data["precision"]
    need(all(type(k) is int and k>0 for k in exponents))
    groups = {}
    for z,c,ind,a,d in data["terms"]:
        need(len(c)==len(exponents))
        powers = [1]*n
        for j,k in zip(ind,exponents):
            if j is not None:
                powers[j] += k
        factor = F(q)**(-m*n-s.dot(exponents,c))
        groups.setdefault(tuple(powers),[]).append((z*factor,a,d))
    total = F(0)
    for w,terms in groups.items():
        total += s.evaluate(terms,[F(q)**(-k) for k in w])
    return total


def solve(p):
    if not recognizes(p):
        return None
    data = expansion(p)
    value = integral(data,[k for k,f in p["factors"]])
    return dict(answer=value>=s.number(p["at_least"]),integral=str(value),expansion=data)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(z)==engine.canonical(solve(p))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["haar"] = sys.modules[__name__]
```

## test_haar.py

```python
from fractions import Fraction as F
from random import Random
from itertools import product
import engine
import haar


def task(p,names,formula=True,factors=None,prefix=None):
    return dict(kind="haar",prime=p,integrate=list(names),formula=formula,prefix=prefix or [],
                factors=factors or [],at_least=0)


def check(p,want):
    p["at_least"] = str(want)
    z = haar.solve(p)
    assert z["answer"] and F(z["integral"])==want,(p,z,want)
    assert haar.verify(p,z)
    return z["expansion"]


def examples():
    x,y = [0,{"x":1}],[0,{"y":1}]
    check(task(2,"",True),1)
    check(task(2,"x",["zero",x]),0)
    check(task(2,"xy",["eq",x,y]),F(1,3))
    check(task(2,"xy",["lt",x,y]),F(1,3))
    check(task(2,"x",["power",[[1,x]],2]),F(1,6))
    check(task(3,"x",["power",[[1,x]],2]),F(3,8))
    check(task(2,"x",["zero",[0,{"x":1,"y":-2}]],prefix=[["exists","Zp","y"]]),F(1,2))
    check(task(2,"x",["lin","mod",{},[[1,x]],0,3]),F(4,7))
    check(task(3,"x",factors=[[1,[0,{"x":"1/3"}]]]),F(9,4))
    # Reuse an expansion for infinitely many moment choices.
    for p in (2,3,5):
        def pair(s):
            return (1-F(1,p))/(1-F(1,p)**(s+1))
        forms = [[0,{"x":1,"y":-1}],[0,{"x":1,"z":-1}],[0,{"z":1,"y":-1}]]
        def vandermonde(s):
            a = F((p-1)*(p-2),p*p)
            b = F(3*(p-1),p*p)
            return (a+b*F(1,p)**s*pair(s))/(1-F(1,p)**(2+3*s))
        t = task(p,"xyz",factors=[[1,f] for f in forms])
        data = check(t,vandermonde(1))
        for k in (2,3,5,17):
            assert haar.integral(data,[k]*3)==vandermonde(k)
    haar.install()
    t = task(2,"x",["zero",x])
    t["at_least"] = "1/2"
    z = engine.solve(t)
    assert not z["answer"] and engine.verify(t,z)


def boxes():
    rng = Random(83)
    for _ in range(90):
        q = rng.choice([2,3,5])
        k = rng.randrange(1,4)
        m = q**k
        a,b = [[rng.randrange(-5,6) for j in range(3)] for i in range(2)]
        def divisible(row):
            f = [row[0],{"x":row[1],"y":row[2]}]
            return ["or",["zero",f],["lin",">=",{},[[1,f]],k]]
        def accept(x,y):
            return any((u[0]+u[1]*x+u[2]*y)%m==0 for u in (a,b))
        formula = ["or",divisible(a),divisible(b)]
        count = sum(accept(x,y) for x,y in product(range(m),repeat=2))
        check(task(q,"xy",formula),F(count,m*m))
    return 90


if __name__=="__main__":
    examples()
    print("Haar examples and Vandermonde moments passed")
    print(boxes(),"quotient comparisons")
```
