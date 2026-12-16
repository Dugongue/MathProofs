# Exact lattice series with quantifiers and coincident weights

For a Presburger predicate $\Phi(x)$, this adapter computes the rational generating function
$$
G(Z)=\sum_{x\in\mathbb N^n\mid\Phi(x)} Z_1^{x_1}\cdots Z_n^{x_n}
$$
and its exact value at any rational weights $0<Z_i<1$. The free indices are nonnegative. The quantifiers in $\Phi$ range over all integers and may alternate. Equality of some or all weights is permitted.

For example, at $Z_1=Z_2=1/2$ the series for $x_1+x_2\le4$ is $57/16$. A naive geometric summation produces terms with denominators $1-Z_1/Z_2$ and division by zero. The implementation retains signed terms and takes a common limit that evaluates exactly.

This is a direct elimination procedure. It has no dimension or period bound in the mathematical specification, but the number of residue classes and rational terms can grow very quickly. The implementation is for small inputs.

## From arithmetic to disjoint lattice regions

The Universal Engine integer solver projects away the bound variables one at a time. Universal elimination complements before and after existential projection. The code cross-checks the Boolean compilation and each clause rule with the arithmetic module's audit functions.

For a disjunction of clauses, assign each point to its first true clause. To subtract an earlier clause, partition its failure by the first literal that fails. Failure of an equality is the disjoint union of two strict inequalities. This gives disjoint pieces, so no multiplicity enters the series. For each piece use the common multiple $M$ of its congruence moduli and enumerate $x=M t+r$ with $0\le r_i<M$. Congruences are now constant, leaving only linear inequalities in nonnegative indices. Equalities are pairs of inequalities.

## Triangular summation

At any step the original exponent vector is $a+\sum_i v_i t_i$, with integer vectors $a,v_i$. Previously extracted denominators are independent of the remaining indices. Slice in the last index $s=t_k$. Each inequality is
$$
u\cdot t'+c s\le b.
$$
Let $D$ be the least common multiple of the nonzero $|c|$, or one for an empty family. Split $t'=D y+r$ into residue classes. For $c>0$ the resulting upper bound on $s$ is
$$
\left\lfloor\frac{b-u\cdot r}{c}\right\rfloor
 -\frac D c u\cdot y.
$$
For $c<0$ use the ceiling instead. These are integer affine functions of $y$. Keep $c=0$ inequalities on $y$ and include the lower bound zero. Choose the first maximizing lower bound $L$ and the first minimizing upper bound $U$ when present. Enforce the corresponding strict or weak comparisons and $L\le U$. The choice of first index makes these regions disjoint.

With $v=v_k$ the geometric factor from the fiber is
$$
\frac{Z^{vL}-Z^{v(U+1)}}{1-Z^v}
$$
when the upper bound is finite. For an unbounded fiber only the first numerator occurs. Substituting either affine endpoint updates the offset and all remaining columns. Repeat until there are no indices. The output is a finite signed sum
$$
\sum_\nu c_\nu\,\frac{Z^{a_\nu}}{\prod_j(1-Z^{v_{\nu j}})}.
$$
Exponents in these terms may be negative. Zero coefficients are collected away.

### Why the substitutions are valid

Every remaining column has a positive diagonal coordinate and zeros above it. This holds initially for the diagonal residue substitution. A new column is a positive multiple of its old column plus an integer multiple of the last column, preserving this property. In particular no denominator has an identically zero exponent vector.

On each feasible domain the exponent vector has a uniform coordinatewise lower bound. Initially it is nonnegative. Substitution at $L$ or $U$ preserves the previous bound since each is feasible. Replacing $U$ by $U+1$ merely adds the fixed last column to the bound. Therefore a nonempty infinite last fiber cannot have any negative coordinate in its last column. This justifies skipping such putative regions. For a nonempty infinite fiber $Z^v<1$ throughout the positive open unit box. Moreover the triangular columns make the exponent map injective on the remaining indices. A coordinatewise lower bound and injectivity bound the absolute sum by a shifted orthant series, so each separate signed subproblem converges away from the fixed denominator zeros.

## Exact specialization at a removable pole

Given weights $w$, set $Z_i=w_i(1+s)^{h_i}$ with $h=(1,m,m^2,\ldots)$ for a positive integer $m$. Increase $m$ until $v\cdot h\ne0$ for every denominator vector. Only finitely many integers fail, since every excluded equality is a nonzero polynomial equation. Along this curve each denominator becomes
$$
1-w^v(1+s)^{v\cdot h}.
$$
It has a simple zero at $s=0$ precisely when $w^v=1$.

If a term has $d$ vanishing denominators, divide each of those factors by $s$ and compute the Taylor coefficient of degree $d$ of the resulting regular quotient. That coefficient is the constant Laurent coefficient of the original term. Integer binomial recurrences, valid also for negative exponents, and formal power series division suffice. Sum these rational constants. The original orthant series converges uniformly near $w$ by geometric domination. The rational sum agrees with it for sufficiently small nonzero $s$, so its polar part cancels and the constant term is $G(w)$.

## Implementation

Save the two listings beside **arithmetic.py** and the Universal Engine modules. Call **lattice_series.install()** for portfolio use. A **lattice_series** problem has a **weights** dictionary, an integer **prefix** of quantifier and name pairs, a **formula** in the engine arithmetic language, and a rational **at_least** threshold. Use integer or rational-string scalars. The result contains the exact rational value, the sorted variable order and triples of signed coefficient, exponent offset and denominator vectors. These terms describe the whole multivariate series independently of the weights. The Boolean answer compares the value with the threshold.

**verify** recomputes the elimination and specialization, including the arithmetic rule checks. The reasoning is informal. Run **python test_lattice_series.py** for quantified and unbounded examples, removable poles and 180 comparisons with explicit box enumeration.

## lattice_series.py

```python
"""Multivariate lattice series for Presburger sets in the nonnegative orthant."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd,lcm,prod
import arithmetic as ar
import engine

need = ar._require


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def mul(c,a):
    return tuple(c*x for x in a)


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def project(names,prefix,formula):
    pre = [["exists",x] for x in names]+prefix
    _,code = ar._parse(dict(kind="arithmetic",prefix=pre,formula=formula))
    dnf = ar._start(code,False)
    need(dnf==ar._audit_formula(formula,pre,False))
    for j in reversed(range(len(names),len(pre))):
        negate = pre[j][0]=="forall"
        if negate:
            dnf = ar._complement(dnf)
        branches = []
        for c in dnf:
            plan = ar._plan(c,j)
            vals,detail = ar._solve_clause(c,j,plan)
            mode,rows,period,cost = plan
            rule = [mode,rows,hex(period),hex(cost),detail]
            audit,_ = ar._audit_rule(c,j,rule)
            need(ar._dnf(vals)==ar._dnf(audit))
            branches.extend(vals)
        dnf = ar._dnf(branches)
        if negate:
            dnf = ar._complement(dnf)
    return tuple(tuple((op,a[:len(names)],b,m) for op,a,b,m in c) for c in dnf)


def disjoint(dnf):
    # Subtract each earlier clause by its first failed literal.
    for i,c in enumerate(dnf):
        left = [c]
        for old in dnf[:i]:
            next_ = set()
            for term in left:
                for j,t in enumerate(old):
                    for fail in ar._opposite(t):
                        v = ar._clause(term+old[:j]+fail)
                        if v is not None:
                            next_.add(v)
            left = sorted(next_)
        yield from left


def normalize(cuts):
    best = {}
    for a,b in cuts:
        d = gcd(*a)
        if not d:
            if b<0:
                return None
            continue
        u,k = tuple(x//d for x in a),b//d
        if mul(-1,u) in best and k+best[mul(-1,u)]<0:
            return None
        best[u] = min(k,best.get(u,k))
    return sorted(best.items())


def compare(a,b,strict=False):
    # a(t) <= b(t), optionally strict.
    return add(a[0],mul(-1,b[0])),b[1]-a[1]-int(strict)


def shift(origin,cols,residue):
    for v,r in zip(cols,residue):
        origin = add(origin,mul(r,v))
    return origin


def slices(cuts,origin,cols,denom,sign,emit):
    cuts = normalize(cuts)
    if cuts is None:
        return
    if not cols:
        emit[origin,tuple(sorted(denom))] += sign
        return
    v = cols[-1]
    k = len(cols)-1
    period = lcm(*(abs(a[-1]) for a,b in cuts if a[-1]))
    for residue in product(range(period),repeat=k):
        fixed,lower,upper = [],[((0,)*k,0)],[]
        for a,b in cuts:
            u,z = a[:-1],a[-1]
            t = b-dot(u,residue)
            if not z:
                fixed.append((mul(period,u),t))
            else:
                slope = mul(-period//z,u)
                if z<0:
                    lower.append((slope,-((-t)//z)))
                else:
                    upper.append((slope,t//z))
        lower = list(dict.fromkeys(lower))
        upper = list(dict.fromkeys(upper))
        for i,lo in enumerate(lower):
            region = fixed+[compare(w,lo,h<i) for h,w in enumerate(lower) if h!=i]
            for j,hi in enumerate(upper or [None]):
                sub = list(region)
                ends = [(lo[0],lo[1],sign)]
                if hi is not None:
                    sub += [compare(hi,w,h<j) for h,w in enumerate(upper) if h!=j]
                    sub.append(compare(lo,hi))
                    ends.append((hi[0],hi[1]+1,-sign))
                elif any(a<0 for a in v):
                    # An infinite fiber with a decreasing original coordinate
                    # would contradict the uniform coordinate lower bound.
                    continue
                for slope,t,polarity in ends:
                    start = add(shift(origin,cols[:-1],residue),mul(t,v))
                    nxt = tuple(add(mul(period,w),mul(s,v)) for w,s in zip(cols[:-1],slope))
                    slices(sub,start,nxt,denom+(v,),polarity,emit)


def cones(n,dnf):
    result = Counter()
    for c in disjoint(dnf):
        period = lcm(*(m for _,_,_,m in c if m))
        for rem in product(range(period),repeat=n):
            if not all(((dot(a,rem)-b)%m==0)==(op=="mod") for op,a,b,m in c if m):
                continue
            cuts = []
            for op,a,b,m in c:
                if m:
                    continue
                u,k = mul(period,a),b-dot(a,rem)
                cuts.append((u,k))
                if op=="eq":
                    cuts.append((mul(-1,u),-k))
            cols = tuple(tuple(period if i==j else 0 for j in range(n)) for i in range(n))
            slices(cuts,rem,cols,(),1,result)
    return [(mult,a,d) for (a,d),mult in sorted(result.items()) if mult]


def binomials(n,k):
    row = [F(1)]
    for j in range(1,k+1):
        row.append(row[-1]*(n-j+1)/j)
    return row


def monomial(weights,v):
    return prod((x**e for x,e in zip(weights,v)),start=F(1))


def evaluate(terms,weights):
    need(all(type(x) is F and 0<x<1 for x in weights))
    m = 1
    while True:
        h = [m**i for i in range(len(weights))]
        if all(dot(v,h) for z,a,ds in terms for v in ds):
            break
        m += 1
    total = F(0)
    for z,a,ds in terms:
        factors = [(monomial(weights,v),dot(v,h)) for v in ds]
        order = sum(q==1 for q,k in factors)
        series = [z*monomial(weights,a)*x for x in binomials(dot(a,h),order)]
        for q,k in factors:
            denominator = [-q*x for x in binomials(k,order+1)]
            denominator[0] += 1
            if not denominator[0]:
                denominator = denominator[1:]
            for j in range(order+1):
                series[j] = (series[j]-sum(denominator[i]*series[j-i]
                                          for i in range(1,j+1)))/denominator[0]
        total += series[order]
    return total


def number(x):
    need(type(x) in (int,str))
    return F(x)


def parse(p):
    need(type(p) is dict and set(p)=={"kind","weights","prefix","formula","at_least"}
         and p["kind"]=="lattice_series" and type(p["weights"]) is dict)
    names = sorted(p["weights"])
    weights = [number(p["weights"][x]) for x in names]
    need(all(0<x<1 for x in weights) and type(p["prefix"]) is list)
    pre = [["exists",x] for x in names]+p["prefix"]
    ar._parse(dict(kind="arithmetic",prefix=pre,formula=p["formula"]))
    return names,weights,number(p["at_least"])


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    names,_,_ = parse(p)
    return dict(law="triangular geometric summation",dimension=len(names),bound=len(p["prefix"]))


def solve(p):
    if not recognizes(p):
        return None
    names,weights,target = parse(p)
    terms = cones(len(names),project(names,p["prefix"],p["formula"]))
    value = evaluate(terms,weights)
    return dict(answer=value>=target,value=str(value),variables=names,
                terms=[[z,list(a),list(map(list,d))] for z,a,d in terms])


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["lattice_series"] = sys.modules[__name__]
```

## test_lattice_series.py

```python
from fractions import Fraction as F
from itertools import product
from math import prod
from random import Random
import json
import engine
import lattice_series as s


def check(weights,f,want,prefix=None):
    p = dict(kind="lattice_series",weights={k:str(v) for k,v in weights.items()},
             formula=f,prefix=prefix or [],at_least=str(want))
    z = s.solve(p)
    assert z["answer"] and F(z["value"])==want,(p,z,want)
    assert s.verify(p,json.loads(json.dumps(z)))
    z["value"] = "0" if want else "1"
    assert not s.verify(p,z)


def examples():
    r = F(1,2)
    check({},True,1)
    check({},False,0)
    check({"x":r,"y":r},["<=",{"x":1,"y":1},4],F(57,16))
    check({"x":r,"y":r},[">=",{"x":1,"y":1},5],F(7,16))
    check({"x":r,"y":r},["=",{"x":1,"y":-1},0],F(4,3))
    check({"x":r,"y":r},["or",["<=",{"x":1,"y":-1},0],
                                 [">=",{"x":1,"y":-1},0]],4)
    # Three ordered coordinates give three independent geometric gaps.
    check({"x":r,"y":r,"z":r},["and",["<=",{"x":1,"y":-1},0],
             ["<=",{"y":1,"z":-1},0]],1/((1-r)*(1-r*r)*(1-r**3)))
    check({"x":r},["=",{"x":1,"u":-3},1],r/(1-r**3),[["exists","u"]])
    check({"x":r},["!=",{"x":1,"u":-3},1],2-r/(1-r**3),[["forall","u"]])
    check({"x":r},["or",["<=",{"x":1},1],["mod",{"x":1},0,2]],F(11,6))
    s.install()
    p = dict(kind="lattice_series",weights={"x":"1/2"},prefix=[],
             formula=True,at_least=2)
    z = engine.solve(p)
    assert z["answer"] and engine.verify(p,z)


def boxes():
    rng = Random(237)
    for trial in range(180):
        n = rng.randrange(1,4)
        names = list("xyz")[:n]
        weights = {k:rng.choice([F(1,2),F(2,3),F(1,4)]) for k in names}
        bound = rng.randrange(1,6)
        def random_atom(i):
            coefs = {k:rng.randrange(-2,3) for k in names}
            b = rng.randrange(-3,4)
            op = rng.choice(["<=","=","<",">","!="]+(["mod","nmod"] if i==0 else []))
            return [op,coefs,b]+([rng.randrange(2,4)] if op in ("mod","nmod") else [])
        row = [random_atom(i) for i in range(3)]
        f = ["and",["or",row[0],["and",row[1],row[2]]]]+[["<=",{i:1},bound] for i in names]
        total = F(0)
        for values in product(range(bound+1),repeat=n):
            def holds(t):
                a = sum(t[1][k]*v for k,v in zip(names,values))-t[2]
                m = t[3] if len(t)>3 else 1
                return {"<=":a<=0,"=":a==0,"<":a<0,">":a>0,"!=":a!=0,
                        "mod":a%m==0,"nmod":a%m!=0}[t[0]]
            if holds(row[0]) or (holds(row[1]) and holds(row[2])):
                total += prod(weights[k]**v for k,v in zip(names,values))
        check(weights,f,total)
    return 180


if __name__=="__main__":
    examples()
    print("unbounded and coincident weights passed")
    print(boxes(),"box comparisons")
```
