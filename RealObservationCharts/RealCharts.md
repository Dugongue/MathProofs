# Exact real quantifier elimination for observation games

Can every complex number have a square root? Which lines meet a unit circle when their coefficients are hidden? How expensive is it to recover an answer from sign measurements if validity itself involves alternating real quantifiers?

One adapter handles all three questions. It adds **reals** for closed sentences and **real_hidden** for priced decisions over unknown real tuples. Its underlying **eliminate** function computes a quantifier-free sign table for many formulas at once. It uses integer and rational arithmetic. It does not call an external algebra system.

The method is an implementation of classical real quantifier elimination by recursive sign determination. The proof below explains the particular projection, replay and observation reduction. The algorithm has no fixed degree, dimension or quantifier-alternation cutoff. Complexity can grow very quickly. The implementation is for small instances and can exhaust ordinary computation limits. The arguments are informal.

## Mathematical interface

Take free coordinates $u$ and a block of named variables $x_1,\ldots,x_n$ with a prescribed quantifier $Q_i\in\{\exists,\forall\}$ for each. Supply Boolean combinations $f_j(u,x)$ of integer polynomial comparisons. The output represents the vector
$$
\left(Q_1 x_1\cdots Q_n x_n\, f_j(u,x)\right)_j.
$$
Each component has its own quantified witnesses. A requirement for shared witnesses must be placed inside a single formula. Different prefixes can be merged by using separate bound variables and inserting unused quantifiers, because the domain is nonempty.

The returned polynomials $P$ in $u$, sign rows $S$ and Boolean rows $V$ have the following properties.

1. $S$ consists of exactly the realizable sign vectors of $P$.
2. Every $u$ with sign vector $S_i$ has answer vector $V_i$.

Thus for any output component $j$ a quantifier-free formula is the disjunction over rows with $V_{ij}$ true of their conjunctions of polynomial sign tests. Disconnected regions may share a row. Only the joint sign invariant is needed.

## How one coordinate is lifted

Hold the lower coordinates fixed abstractly. The only access to their values is through signs of polynomials in those coordinates. For a finite family in one further variable $t$, construct the ordered sign chart consisting of the intervals and individual roots of its nonzero nonconstant members. Zero and constant polynomials simply contribute fixed signs. Trim vanishing leading coefficients using the sign oracle before doing any division. This is essential for arbitrary specializations.

Choose a surviving polynomial $f$ of greatest degree. Let $G$ comprise the other surviving polynomials and $f'$. For each positive-degree $g$ in $G$ compute a polynomial of smaller degree than $g$ agreeing in sign with $f$ at every root of $g$. The usual pseudo-division suffices. If $a$ is the leading coefficient of $g$ and $h$ is the current dividend, replace $h$ by
$$
\operatorname{sign}(a)\bigl(ah-\operatorname{lc}(h)t^{\deg h-\deg g}g\bigr).
$$
This lowers the formal degree and multiplies the value at a root of $g$ by the positive number $|a|$. Division by a positive integer content is harmless. The specialization of an intermediate dividend may have lower degree, but the same value identity still holds.

Recursively construct the chart for $G$ and all these remainders. The multiset of positive degrees decreases, since removing one occurrence of the largest degree introduces only smaller degrees. Equivalently, compare the counts at each degree in descending lexicographic order up to the original maximum. Recursion terminates.

Discard event points introduced only by remainders by merging consecutive identical rows on the $G$ columns. This leaves the root chart for $G$. At each surviving root, choose any $g$ vanishing there and read the corresponding remainder sign from the original row. Such a root is isolated from its neighboring intervals by the zero entry in its own column. At the outer ends use the leading sign of $f$ and its degree parity.

Between adjacent events $f'$ never vanishes. There $f$ is strictly monotone. Opposite endpoint signs give exactly one interior zero and hence three successive signs. Otherwise the nonzero endpoint sign gives the sole interval sign. Both endpoints cannot have value zero. Keep the point values and merge consecutive equal rows after removing the derivative. These operations give precisely the desired chart, including even-multiplicity roots and shared roots. For a linear $f$ the derivative is a nonzero constant and contributes no event.

### The first coordinate

For efficiency the bottom nontrivial level instead uses Sturm counts over the rationals. Form the square-free part $F$ of the least common multiple of nonconstant polynomials, made monic. The empty case uses $1$. To count roots in an interval with endpoints off the roots, use the variation drop of the sequence beginning with $F,F'$ and continuing with negative remainders. Zeros in interior positions have opposite neighbors and do not change variation. Each root of $F$ lowers variation by one because it is simple. The constant case has count zero.

Geometric summation bounds the root moduli by two plus the largest absolute nonleading coefficient. Split at midpoints, halving toward the left endpoint if a split point is a root. At most $\deg F$ such retries occur per split. Distinct roots are separated, so eventually every retained interval isolates a single root. An input polynomial $p$ is zero at the isolated root exactly when the interval contains a root of $\gcd(F,p)$. Otherwise its sign there is its sign at the left endpoint. Outer and intermediate rational samples supply the open interval signs. This implementation uses ordered real arithmetic only through polynomial sign and root-count identities.

## Projection with replay

An attempted lift asks for finitely many signs of lower-coordinate polynomials. The code can factor out integer content, an overall sign and powers of coordinate monomials. The residual sign and the coordinate signs recover the original sign exactly, including zero. Start with the factors of the input coefficients. Recursively build the lower table and try the lift at every reachable lower sign row. If a requested sign is missing, add its polynomial and rebuild. The implementation collects missing tests from different rows before rebuilding.

For fixed input, the total set of potential requests is finite. At any one recursive chart step there are finitely many specialization degrees and sign choices. Pseudo-division takes finitely many steps and introduces only finitely many possible expressions. The degree argument bounds each branch of the chart construction, which is finitely branching and has no infinite path. Its tree is therefore finite. Every failed pass adds at least one new test from this finite tree. The recursive construction of the lower table terminates by induction on dimension.

Starting from the unique empty assignment, each level records the reachable sign rows and, for every parent row, the possible child rows over **every** realization of that parent. Uniformity follows because each requested sign is available in the parent row and the lifting argument works for any realizing tuple. For existential elimination take the disjunction over the children. For universal elimination take their conjunction. Iterate from the last quantifier back to the free coordinates. This proves the two output properties.

A projection certificate lists the lower polynomial families. Replay starts with those families, reconstructs the rows and transitions independently of the search for missing signs, and rejects a missing request. Extra tests merely refine the lower rows. The verifier compares reconstructed values and sign rows, so it does not trust claims about realizability or universal coverage. It shares the sign-chart arithmetic with the producer.

## Prices and partial information

In the hidden problem, each legal tuple supplies its true questions and its allowed answers. All these predicates may themselves be quantified. For each reachable complete bit vector intersect the allowed-answer sets over all legal sign rows with that vector. If the intersection is empty, even asking every question fails because the tree must return one answer on that entire class. Otherwise make one finite world per reachable bit vector, with the intersection as its allowed set. Every tree and its price are preserved in both directions. The Universal Engine's finite optimizer therefore gives the exact optimum on the real problem. Replay checks the tree and disproves every cheaper price by testing feasibility one integer below the reported price. An empty legal set permits a constant answer at price zero.

## Input and tests

Save the listings as **real_charts.py** and **test_real_charts.py** next to the Universal Engine modules. Call **real_charts.install()** for use in a portfolio. The standalone function **real_charts.eliminate(free,prefix,forms)** accepts lists of free variable names, quantifier/name pairs and Boolean formulas. A polynomial is an integer, a variable name or a list beginning with **+**, **-**, **\*** or **pow**. Subtraction is binary. Exponents are nonnegative integers. Rational constants can be cleared by positive denominators in comparisons. Use comparisons **<**, **<=**, **=**, **!=**, **>=**, **>**, the Boolean operations **and**, **or**, **not**, and Boolean constants.

A **reals** instance contains **kind**, **prefix** and **formula**. A **real_hidden** instance contains **kind**, **free**, **prefix**, **legal**, **questions**, **accept** and the nonnegative integer **budget**. Each question maps a name to a pair of a formula and a positive price. Each answer maps a name to its validity formula. Output polynomials are lists of pairs of an exponent vector and a coefficient, in the declared variable order.

Run **python test_real_charts.py**. The tests compare the results with 343 specializations of the quadratic formula, including drops in degree, and 169 line-circle instances, including tangencies. They compare 240 lifted sign charts against univariate Sturm computations and test quantified sentences, partial observations, missing evidence, incorrect answers and invalid plans. One four-quantifier example is
$$
\forall a,b\ \exists x,y\quad x^2-y^2=a,\qquad 2xy=b.
$$
The shared pair of witnesses belongs to the conjunction, giving the square-root property for complex numbers.

## real_charts.py

```python
"""Sign charts over a real closed field. Coefficients are exact integers."""
from functools import lru_cache
from math import gcd
import json
import engine


def need(b):
    if not b:
        raise ValueError("invalid real formula, profile or projection")


def pack(terms):
    a = {}
    for e,c in terms:
        a[e] = a.get(e,0)+c
    return tuple(sorted((e,c) for e,c in a.items() if c))


def add(x,y):
    return pack(x+y)


def scale(x,a):
    return tuple((e,a*c) for e,c in x if a*c)


def mul(x,y):
    return pack((tuple(i+j for i,j in zip(u,v)),a*b)
                for u,a in x for v,b in y)


def primitive(x):
    if not x:
        return x
    g = gcd(*(c for e,c in x))
    return tuple((e,c//g) for e,c in x)


def coeffs(p):
    if not p:
        return ()
    d = max(e[-1] for e,c in p)
    return tuple(tuple((e[:-1],c) for e,c in p if e[-1]==j)
                 for j in range(d+1))


def trim(v):
    v = list(v)
    while v and not v[-1]:
        v.pop()
    return tuple(v)


def deriv(f):
    return tuple(scale(f[i],i) for i in range(1,len(f)))


def remainder(f,g,s):
    """A positive multiple of the remainder, assuming the leading term survives."""
    a = g[-1]
    while len(f)>=len(g):
        h = f[-1]
        u = ((),)*(len(f)-len(g))+g
        f = trim(scale(add(mul(a,x),scale(mul(h,y),-1)),s) for x,y in zip(f,u))
        if f:
            z = gcd(*(c for x in f for e,c in x))
            f = tuple(tuple((e,c//z) for e,c in x) for x in f)
    return f


class Missing(Exception):
    pass


@lru_cache(4096)
def parts(p):
    """Extract monomial powers and normalize the sign of a nonzero polynomial."""
    powers = tuple(min(a) for a in zip(*(e for e,c in p)))
    q = primitive(tuple((tuple(a-b for a,b in zip(e,powers)),c) for e,c in p))
    flag = 1 if q[0][1]>0 else -1
    factors = []
    for i,d in enumerate(powers):
        if d:
            e = tuple(int(i==j) for j in range(len(powers)))
            factors.append((((e,1),),d))
    if any(any(e) for e,c in q):
        factors.append((scale(q,flag),1))
    return flag,tuple(factors)


def chart(polys,base):
    def ask(p):
        if not p:
            return 0
        if len(p)==1 and not any(p[0][0]):
            return 1 if p[0][1]>0 else -1
        v,fs = parts(p)
        for q,d in fs:
            if q not in base:
                raise Missing(q)
            v *= base[q]**d
        return v

    @lru_cache(None)
    def reduce_degree(p):
        while p and ask(p[-1])==0:
            p = p[:-1]
        return p

    def rec(fam):
        # Remove identically zero, constant and repeated inputs at this fiber.
        where = {}
        layout = []
        for f in fam:
            v = reduce_degree(f)
            if len(v)<2:
                layout.append((None,ask(v[0]) if v else 0))
            else:
                layout.append((where.setdefault(v,len(where)),None))
        z = core(tuple(where))
        return tuple(tuple(c if i is None else row[i] for i,c in layout) for row in z)

    @lru_cache(None)
    def core(fam):
        if not fam:
            return ((),)
        j = max(range(len(fam)),key=lambda i:len(fam[i]))
        f = fam[j]
        lead = ask(f[-1])
        lower = fam[:j]+fam[j+1:]+(deriv(f),)
        r = tuple(remainder(f,g,ask(g[-1])) if len(g)>1 else () for g in lower)
        table = rec(lower+r)
        m = len(lower)
        rows = []
        for row in table:
            if not rows or rows[-1][:m]!=row[:m]:
                rows.append(row)
        need(len(rows)%2==1)
        endpoints = [lead*(-1)**(len(f)-1)]
        for row in rows[1::2]:
            i = row[:m].index(0)
            endpoints.append(row[m+i])
        endpoints.append(lead)
        out = []
        for k,row in enumerate(rows):
            def insert(s):
                v = row[:j]+(s,)+row[j:m-1]
                if not out or v!=out[-1]:
                    out.append(v)
            if k%2:
                insert(endpoints[k//2+1])
                continue
            a,b = endpoints[k//2:k//2+2]
            need(a or b)
            if a*b<0:
                insert(a)
                insert(0)
                insert(b)
            else:
                insert(a or b)
        return tuple(out)

    return rec(tuple(coeffs(p) for p in polys))


def encode(fam):
    return [[[list(e),c] for e,c in x] for x in fam]


def decode(data,n):
    need(type(data) is list)
    fam = []
    for x in data:
        need(type(x) is list)
        terms = []
        for t in x:
            need(type(t) is list and len(t)==2)
            e,c = t
            need(type(e) is list and len(e)==n and type(c) is int)
            need(all(type(a) is int and a>=0 for a in e))
            terms.append((tuple(e),c))
        need(tuple(terms)==pack(terms))
        fam.append(tuple(terms))
    need(len(set(fam))==len(fam))
    return tuple(fam)


@lru_cache(80)
def bottom(fam):
    return tuple(real_line(fam))


def real_line(fam):
    """Exact sign chart in the first coordinate via Sturm counts."""
    from fractions import Fraction as F
    def uni(x):
        return tuple(F(a[0][1]) if a else F(0) for a in coeffs(x))
    def prod(x,y):
        out = [F(0)]*(len(x)+len(y)-1)
        for i,a in enumerate(x):
            for j,b in enumerate(y):
                out[i+j] += a*b
        return tuple(out)
    def div(x,y):
        q = [F(0)]*(len(x)-len(y)+1)
        while len(x)>=len(y):
            d = len(x)-len(y)
            q[d] = x[-1]/y[-1]
            x = trim(x[:d]+tuple(a-q[d]*b for a,b in zip(x[d:],y)))
        return tuple(q),x
    def monic(x):
        return tuple(a/x[-1] for a in x)
    def common(x,y):
        while y:
            x,y = y,div(x,y)[1]
        return monic(x)
    def diff(x):
        return tuple(i*x[i] for i in range(1,len(x)))
    def sign(x,t):
        s = F(0)
        for a in reversed(x):
            s = s*t+a
        return (s>0)-(s<0)
    def sturm(x):
        a,b = x,diff(x)
        seq = [a]
        while b:
            seq.append(b)
            a,b = b,tuple(-v for v in div(a,b)[1])
        return seq
    def count(seq,l,r):
        def changes(t):
            nz = [s for f in seq if (s:=sign(f,t))]
            return sum(a!=b for a,b in zip(nz,nz[1:]))
        return changes(l)-changes(r)
    polys = tuple(map(uni,fam))
    f = (F(1),)
    for x in polys:
        if len(x)>1:
            f = monic(prod(f,div(x,common(x,f))[0]))
    f = div(f,common(f,diff(f)))[0]
    R = 2+max(map(abs,f[:-1]),default=F(0))
    seq = sturm(f)
    def split(a,b,n):
        if n<=1:
            if n:
                yield a,b
            return
        t = (a+b)/2
        while not sign(f,t):
            t = (a+t)/2
        k = count(seq,a,t)
        yield from split(a,t,k)
        yield from split(t,b,n-k)
    divisors = [sturm(common(f,x)) for x in polys]
    yield tuple(sign(x,-R) for x in polys)
    for a,b in split(-R,R,count(seq,-R,R)):
        yield tuple(0 if count(g,a,b) else sign(x,a) for x,g in zip(polys,divisors))
        yield tuple(sign(x,b) for x in polys)


def tower(n,fam,proof=None):
    """Level entries are (polynomials, sign rows, children for each prior row)."""
    if n==0:
        row = tuple(0 if not x else 1 if x[0][1]>0 else -1 for x in fam)
        return [(fam,(row,),())]
    if proof is None:
        lower = dict.fromkeys(q for x in fam for a in coeffs(x) if a
                              for q,d in parts(a)[1])
    else:
        lower = dict.fromkeys(decode(proof[n-1],n-1))
    while True:
        prev = tower(n-1,tuple(lower),proof)
        ids,children,missing = {},[],{}
        for row in prev[-1][1]:
            try:
                table = bottom(fam) if n==1 else chart(fam,dict(zip(lower,row)))
            except Missing as ex:
                need(proof is None)
                missing[ex.args[0]] = None
                continue
            children.append(tuple(ids.setdefault(s,len(ids)) for s in table))
        if not missing:
            return prev+[(fam,tuple(ids),tuple(children))]
        lower.update(missing)


def parse(free,prefix,forms):
    need(type(free) is list and type(prefix) is list and type(forms) is list)
    names = list(free)
    for r in prefix:
        need(type(r) is list and len(r)==2 and r[0] in ("exists","forall"))
        names.append(r[1])
    need(all(type(x) is str and x for x in names) and len(set(names))==len(names))
    m = len(names)
    one = (((0,)*m,1),)
    family = {}
    def expr(a):
        if type(a) is int:
            return scale(one,a)
        if type(a) is str:
            need(a in names)
            return ((tuple(int(x==a) for x in names),1),)
        need(type(a) is list and len(a)>=2)
        f = expr(a[1])
        if a[0]=="pow":
            need(len(a)==3 and type(a[2]) is int and a[2]>=0)
            b,k = one,a[2]
            while k:
                if k%2:
                    b = mul(b,f)
                k //= 2
                if k:
                    f = mul(f,f)
            return b
        if a[0]=="-":
            need(len(a)==3)
            return add(f,scale(expr(a[2]),-1))
        need(a[0] in ("+","*"))
        for x in a[2:]:
            f = (add if a[0]=="+" else mul)(f,expr(x))
        return f
    def compile_formula(z):
        if type(z) is bool:
            return lambda row:z
        need(type(z) is list and z and type(z[0]) is str)
        op = z[0]
        if op in ("and","or"):
            parts = [compile_formula(x) for x in z[1:]]
            return lambda row:(all if op=="and" else any)(f(row) for f in parts)
        if op=="not":
            need(len(z)==2)
            h = compile_formula(z[1])
            return lambda row:not h(row)
        cmp = {"<":(-1,),"<=":(-1,0),"=":(0,),"!=":(-1,1),">":(1,),">=":(0,1)}
        need(op in cmp and len(z)==3)
        p = primitive(add(expr(z[1]),scale(expr(z[2]),-1)))
        j = family.setdefault(p,len(family))
        return lambda row:row[j] in cmp[op]
    tests = [compile_formula(z) for z in forms]
    return tuple(family),tests


def eliminate(free,prefix,forms,proof=None):
    fam,tests = parse(free,prefix,forms)
    n = len(free)+len(prefix)
    need(proof is None or type(proof) is list and len(proof)==n)
    levels = tower(n,fam,proof)
    values = [[test(s) for test in tests] for s in levels[-1][1]]
    for j in range(n,len(free),-1):
        op = any if prefix[j-len(free)-1][0]=="exists" else all
        values = [[op(values[i][k] for i in kids) for k in range(len(tests))]
                  for kids in levels[j][2]]
    polys,rows,_ = levels[len(free)]
    return dict(projection=[encode(t[0]) for t in levels[:-1]],
                polynomials=encode(polys), signs=list(map(list,rows)), values=values)


def layout(p):
    need(type(p) is dict)
    if p.get("kind")=="reals":
        need(set(p)=={"kind","prefix","formula"})
        return [],p["prefix"],[p["formula"]],[],[],[]
    need(p.get("kind")=="real_hidden" and set(p)==
         {"kind","free","prefix","legal","questions","accept","budget"})
    need(type(p["budget"]) is int and p["budget"]>=0)
    q,a = p["questions"],p["accept"]
    need(type(q) is dict and type(a) is dict and a)
    need(all(type(k) is str and k for k in list(q)+list(a)))
    names,answers = sorted(q),sorted(a)
    costs = []
    for name in names:
        t = q[name]
        need(type(t) is list and len(t)==2 and type(t[1]) is int and t[1]>0)
        costs.append(t[1])
    formulas = [p["legal"]]+[q[k][0] for k in names]+[a[k] for k in answers]
    return p["free"],p["prefix"],formulas,names,costs,answers


def recognizes(p):
    try:
        parse(*layout(p)[:3])
        return True
    except (ValueError,TypeError,KeyError,IndexError,RecursionError):
        return False


def bounds(p):
    free,prefix,forms,names,costs,answers = layout(p)
    family,_ = parse(free,prefix,forms)
    return dict(law="real sign charts",variables=len(free)+len(prefix),
                questions=len(names),polynomials=len(family))


def reduce_game(p,proof=None):
    free,prefix,forms,names,costs,answers = layout(p)
    table = eliminate(free,prefix,forms,proof)
    if not answers:
        return table,None
    outcomes = {}
    for row in table["values"]:
        if not row[0]:
            continue
        mask = tuple(row[1:1+len(names)])
        ok = {a for a,b in zip(answers,row[1+len(names):]) if b}
        outcomes.setdefault(mask,set(answers)).intersection_update(ok)
    g = engine.Profile.from_tests(names,costs,answers)
    for i,(bits,allowed) in enumerate(outcomes.items()):
        g.worlds |= 1<<i
        for j,b in enumerate(bits):
            if b:
                g.bits[j] |= 1<<i
        for a in allowed:
            g.ok[a] |= 1<<i
        if not allowed:
            return table,list(bits)
    return table,g


def solve(p):
    if not recognizes(p):
        return None
    t,g = reduce_game(p)
    if g is None:
        return dict(answer=t["values"][0][0],table=t)
    if type(g) is list:
        return dict(answer=False,conflict=g,table=t)
    price,tree = g.optimize()
    return dict(answer=price<=p["budget"],price=price,tree=tree,table=t)


def verify(p,z):
    try:
        need(type(z) is dict and type(z["answer"]) is bool and type(z["table"]) is dict)
        proof = z["table"]["projection"]
        need(type(proof) is list)
        t,g = reduce_game(p,proof)
        need(engine.canonical(t)==engine.canonical(z["table"]))
        if g is None:
            return set(z)=={"answer","table"} and z["answer"]==t["values"][0][0]
        if type(g) is list:
            return (set(z)=={"answer","table","conflict"} and not z["answer"]
                    and engine.canonical(z["conflict"])==engine.canonical(g))
        need(set(z)=={"answer","price","tree","table"} and type(z["price"]) is int)
        price = g.check_plan(z["tree"],g.worlds)
        need(price==z["price"] and z["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def wins(s,b):
            if b<0:
                return False
            if g.common(s) is not None:
                return True
            for i,c in enumerate(g.costs):
                y = s & g.bits[i]
                if y and y!=s and wins(y,b-c) and wins(s^y,b-c):
                    return True
            return False
        return not wins(g.worlds,price-1)
    except (KeyError,TypeError,ValueError,IndexError,RecursionError,ArithmeticError):
        return False


def install():
    import sys
    for kind in ("reals","real_hidden"):
        engine.MODULES[kind] = sys.modules[__name__]
```

## test_real_charts.py

```python
"""Differential and end-to-end tests for the real sign adapter."""
from random import Random
from itertools import product
from copy import deepcopy
import json
import engine
import real_charts as r


def at(p,x):
    v = 0
    for e,c in p:
        z = c
        for t,k in zip(x,e):
            z *= t**k
        v += z
    return (v>0)-(v<0)


def checkspecial(table,x,truth):
    key = [at(p,x) for p in table["polynomials"]]
    assert table["values"][table["signs"].index(key)] == truth


def fixed():
    pre = [["exists","x"]]
    poly = ["+",["*","a","x","x"],["*","b","x"],"c"]
    f = [["=",poly,0],["<",poly,0]]
    t = r.eliminate(["a","b","c"],pre,f)
    count = 0
    for a,b,c in product(range(-3,4),repeat=3):
        d = b*b-4*a*c
        root = d>=0 if a else bool(b or not c)
        negative = (a<0 or (a==0 and (b!=0 or c<0)) or (a>0 and d>0))
        checkspecial(t,(a,b,c),[root,negative])
        count += 1
    pre = [["exists","x"],["exists","y"]]
    circle = ["=",["+",["pow","x",2],["pow","y",2]],1]
    line = ["=",["+",["*","a","x"],["*","b","y"]],1]
    t = r.eliminate(["a","b"],pre,[["and",circle,line]])
    from fractions import Fraction
    for i,j in product(range(-6,7),repeat=2):
        checkspecial(t,(Fraction(i,5),Fraction(j,5)),[i*i+j*j>=25])
        count += 1
    return count


def chart_checks():
    rng = Random(310)
    for _ in range(240):
        # Evaluate parameter a at a rational integer. Preserve the symbolic
        # coefficients in the lifting algorithm, including vanishing leads.
        a = rng.randrange(-2,3)
        polys,uni = [],[]
        for j in range(rng.randrange(1,4)):
            p = r.pack(((d,i),rng.randrange(-2,3)) for d in range(2)
                       for i in range(rng.randrange(1,4)))
            polys.append(p)
            uni.append(r.pack(((i,),c*a**d) for (d,i),c in p))
        known = {}
        while True:
            try:
                row = r.chart(tuple(polys),known)
                break
            except r.Missing as ex:
                k = ex.args[0]
                known[k] = at(k,(a,))
        assert row==tuple(r.real_line(tuple(uni)))
    return 240


def closed():
    def case(prefix,formula,b):
        p = dict(kind="reals",prefix=prefix,formula=formula)
        z = r.solve(p)
        assert z["answer"] is b and r.verify(p,json.loads(json.dumps(z)))
        bad = deepcopy(z)
        bad["table"]["values"][0][0] = not b
        assert not r.verify(p,bad)
        return p,z
    f = ["and",["=",["-",["pow","x",2],["pow","y",2]],"a"],
               ["=",["*",2,"x","y"],"b"]]
    params = [["forall","a"],["forall","b"]]
    roots = [["exists","x"],["exists","y"]]
    p,z = case(params+roots,f,True)
    z["table"]["projection"][-1] = []
    assert not r.verify(p,z)
    r.install()
    s = engine.solve(p)
    assert s["answer"] and engine.verify(p,s)
    case([["forall","x"],["exists","y"],["forall","z"]],
         ["<=",["*","z",["-","x","z"]],"y"],True)
    case([["exists","y"],["forall","x"],["forall","z"]],
         ["<=",["*","z",["-","x","z"]],"y"],False)
    case([],["and",True,["=",["pow",0,0],1]],True)
    case([["exists","x"]],["=",["pow","x",4],-1],False)


def hidden():
    p = dict(kind="real_hidden",free=["a","b"],prefix=[["exists","x"]],
             legal=True,budget=3,questions={"sign_a":[[">=","a",0],2],
                                            "sign_b":[[">=","b",0],1]},
             accept={"yes":["and",["=",["pow","x",2],"a"],[">=","b",0]],
                     "no":["or",["<","a",0],["<","b",0]]})
    z = r.solve(p)
    assert z["price"]==3 and z["answer"] and r.verify(p,z)
    assert not r.solve(dict(p,budget=2))["answer"]
    z["tree"] = {"return":"no"}
    assert not r.verify(p,z)
    q = dict(p,questions={"sign_a":p["questions"]["sign_a"]})
    z = r.solve(q)
    assert "conflict" in z and r.verify(q,z)
    q = dict(p,legal=False)
    z = r.solve(q)
    assert z["price"]==0 and r.verify(q,z)


if __name__ == "__main__":
    print(fixed(),"specializations")
    print(chart_checks(),"charts")
    closed()
    hidden()
    print("sentence, strategy, replay and tamper checks passed")
```
