# Quantifying p-adic points, valuations and integer scales together

For a specified prime $p$, the adapter decides sentences with any finite alternation over $\mathbb Q_p$, $\mathbb Z_p$, $\mathbb Z$ and $\mathbb N$. It permits affine forms in field variables, comparison of their valuations, arbitrary specified unit precision, integer linear constraints and congruences on valuations, and power tests on products of affine forms. Free integer parameters survive as a quantifier-free formula in the original integer arithmetic language.

The construction works by choosing a closest affine center at each field quantifier and projecting the resulting scale with the Universal Engine integer eliminator. It does not need a bound on the unknown valuations. The proof below is for this fragment. It does not handle unrestricted polynomial field expressions or quantification over primes.

## The data retained for an affine form

Use $v(p)=1$ and $v(0)=+\infty$. For $x\ne0$ retain the pair
$$
\left(v(x),\operatorname{ac}_m(x)\right),\qquad
\operatorname{ac}_m(x)=p^{-v(x)}x\bmod p^m,
$$
where $m\ge1$ suffices for all the tests in the sentence. Give zero a separate symbol. Multiplication by a known nonzero rational adds a fixed integer to the valuation and multiplies the unit by a fixed invertible residue. Thus a nonzero stored valuation can have the form of a single integer scale variable plus a constant, or simply a constant.

### Power tests

For $n\ge1$, let $d=v(n)$. A nonzero number is an $n$th power in $\mathbb Q_p$ exactly when its valuation is divisible by $n$ and its unit is an $n$th power modulo $p^{2d+1}$. Necessity is immediate. For sufficiency, write $u$ for the unit. Start from a unit $z_k$ with $z_k^n\equiv u\bmod p^k$ at $k=2d+1$. Replace it by $z_k+t p^{k-d}$ for a digit $t$. The linear term of the binomial expansion divided by $p^k$ has invertible coefficient $(n/p^d)z_k^{n-1}$ modulo $p$. Higher terms are divisible by $p^{2(k-d)}$, hence by $p^{k+1}$. Choose $t$ to correct the discrepancy by one digit. These successive approximations converge to a unit root, which can be scaled by the required integral power of $p$. Zero is always an $n$th power.

For a product of positive powers of affine factors, test zero separately. Otherwise add the weighted valuations and multiply the unit residues. Taking $m$ at least $2v(n)+1$ for every power test therefore suffices. This also works at $p=2$.

## Closest-center projection

Eliminate the innermost field variable $x$ relevant to a family of affine forms. Write each dependent form as
$$
a_i(x-c_i),\qquad a_i\in\mathbb Q^\times,
$$
where $c_i$ is affine in the earlier field variables. Add $0$ to the centers. Ask the preceding level for the data of the independent forms and every difference $c_j-c_i$. In particular this includes each $c_j$. Repeat backwards through the prefix. These finite lists specify exactly which data will be used by the forward computation.

For a given $x$ choose $c_j$ maximizing $v(x-c_j)$. The exact-center case $x=c_j$ uses the difference table directly. Otherwise set
$$
\lambda=v(x-c_j),\qquad u=\operatorname{ac}_m(x-c_j).
$$
For $\mathbb Z_p$ require $c_j\in\mathbb Z_p$ and $\lambda\ge0$ in the finite case. These conditions are necessary since zero is among the centers. For $\mathbb Q_p$ signed scales are unrestricted.

For each nonzero difference $c_j-c_i$ of valuation $\delta$ and unit $w$, compute the clipped gap
$$
g=\max(-m,\min(m,\lambda-\delta)).
$$
All its cases are integer equalities or inequalities. At scale $\min(\lambda,\delta)$ the unit of $x-c_i$ is
$$
u p^{\max(0,g)}+w p^{\max(0,-g)}\pmod {p^m}.
$$
Clipping is exact because the larger exponent term is zero at the chosen precision once its exponent reaches $m$. Discard a case if this residue is divisible by $p$. Such cancellation would imply $v(x-c_i)>\lambda$ at a tie, contrary to the closest choice. For a zero difference just reuse the pair $(\lambda,u)$. Multiply each result by the stored factor $a_i$.

Conversely, every surviving branch with its integer guards true is realized by
$x=c_j+u p^\lambda$,
using the ordinary positive representative of the invertible residue. Exact-center branches are realized by $x=c_j$. The integrality restrictions suffice in the integral sort. Ties may produce duplicate representations, which do not affect quantification.

This proves that, for every fixed earlier assignment, the procedure produces **exactly** the possible data of the required forms. When several difference valuations share a scale variable, the code considers the clipped gap vector as that single integer difference varies. Each entry changes only within $m$ of its offset, so the union of those short integer ranges gives all vectors, including the constant tails.

## Alternations and replay

Run forward through the finite dependency lists, branching over center, unit and clipped comparisons, then work back out through the prefix. A field existential projects the disjunction of each branch guard conjoined with its continuation. For a universal, project the disjunction of guards conjoined with **failure** of the continuation and negate. Each projection uses one integer scale. The exact-center branch assigns this auxiliary scale zero. Ordinary integer quantifiers use the same procedure with no center choices, and the natural sort adds nonnegativity.

Correctness follows by induction down the prefix. Once the preceding form data are fixed, the set of possible next data is exact regardless of which earlier assignment provided the data. Therefore different quantified witnesses may depend on earlier choices in precisely the order specified. No commuting of existential and universal choices is used.

Integer projections use the existing arithmetic module's clause planner and projection rules. Replay uses its separate Boolean compilation and rule checker. Intermediate projected literals are rendered over the remaining integer names. With free parameters, the returned quantifier-free formula defines the exact parameter set. Enumeration can grow very rapidly in unit precision, numbers of centers and quantifier alternations. The arguments are informal and resource exhaustion remains possible.

## Language and examples

Save **valuations.py** and **test_valuations.py** beside **arithmetic.py** and the engine. Call **valuations.install()** to register **valuations**. A problem has **kind**, **prime**, **prefix** and **formula**. Each prefix item is **[quantifier,sort,name]**, with quantifier **exists** or **forall** and sort **Z**, **N**, **Qp** or **Zp**. Names are distinct. Use nonnegative naturals. Encode an affine form by **[constant,coefficient_dictionary]** with integer or rational-string entries and field variable names.

Use Boolean constants, **and**, **or**, **not** and the following atoms.

| Atom | Meaning |
|---|---|
| **["zero",F]** | $F=0$ |
| **["lt",F,G]**, **["eq",F,G]** | Compare valuations, including infinity |
| **["lead",F,u]** | First nonzero digit $u$ |
| **["unit",F,k,u]** | Nonzero $F$ with $\operatorname{ac}_k(F)=u$ |
| **["power",[[e,F],...],n]** | Product of $F^e$ is an $n$th power in the field, with positive exponents |
| **["lin",relation,terms,[[e,F],...],rhs]** | Integer linear form given by the dictionary **terms**, plus $\sum e\,v(F)$, compared with **rhs** |

The last atom is false if **any listed form is zero**, including in the disequality case. Combine with explicit zero tests when needed. Its weights are nonzero signed integers. Use ordinary comparisons or **mod** and **nmod** with an extra positive modulus as final argument. The residue refers to the difference from the right-hand side.

**eliminate(problem,parameters)** accepts additional free integer names and returns a formula and replay data. For example, requiring $v(x)=n$ and even $v(x)$ with $x\in\mathbb Z_p$ gives exactly the nonnegative even integers, checked by a universal integer equivalence in the tests.

Run **python test_valuations.py** for mixed unbounded statements, unit and power tests, 60 angular-component comparisons and 120 full finite-quotient comparisons with alternating quantifiers. The quotient tests use congruences whose truth depends only on the residue class modulo the tested prime power. Every residue class is realized, so exhaustive enumeration is an independent check on those instances.

## valuations.py

```python
"""Affine p-adic quantifiers mixed with integer linear arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import isqrt
from functools import lru_cache
import engine
import arithmetic as ar

need = ar._require


def point(x,p,m):
    if x==0:
        return None
    a,b,k = x.numerator,x.denominator,0
    while a%p==0:
        a //= p
        k += 1
    while b%p==0:
        b //= p
        k -= 1
    return (None,k,a*pow(b,-1,p**m)%p**m)


def scale(u,c,p,m):
    if u is None:
        return None
    _,j,d = point(c,p,m)
    return (u[0],u[1]+j,u[2]*d%p**m)


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


def linear(op,terms,values,rhs,mod=None):
    v = dict(terms)
    for k,x in values:
        if x is None:
            return False
        i,c,_ = x
        rhs -= k*c
        if i is not None:
            v[i] = v.get(i,0)+k
    return [op,{i:k for i,k in v.items() if k},rhs]+([] if mod is None else [mod])


def ratio(z):
    need(type(z) in (str,int))
    return F(z)


def parse(p,params):
    need(type(p) is dict and set(p)=={"kind","prime","prefix","formula"}
         and p["kind"]=="valuations")
    q = p["prime"]
    need(type(q) is int and q>=2 and all(q%i for i in range(2,isqrt(q)+1)))
    need(type(p["prefix"]) is list and type(params) is list)
    names,integers,fields = list(params),set(params),{}
    need(all(type(i) is str and i for i in params) and len(set(names))==len(names))
    for h in p["prefix"]:
        need(type(h) is list and len(h)==3)
        mode,d,x = h
        need(mode in ("exists","forall") and d in ("Z","N","Qp","Zp")
             and type(x) is str and x and x not in names)
        names.append(x)
        if d in ("Z","N"):
            integers.add(x)
        else:
            fields[x] = len(fields)+1
    zero = (F(0),)*(1+len(fields))
    forms = {}
    def affine(z):
        need(type(z) is list and len(z)==2 and type(z[1]) is dict)
        coeff = list(zero)
        coeff[0] = ratio(z[0])
        for x,v in z[1].items():
            need(x in fields)
            coeff[fields[x]] = ratio(v)
        f = tuple(coeff)
        forms[f] = None
        return f
    precision = 1
    def formula(z):
        nonlocal precision
        if type(z) is bool:
            return lambda env:z
        need(type(z) is list and z and type(z[0]) is str)
        op = z[0]
        if op in ("and","or","not"):
            need(op!="not" or len(z)==2)
            items = [formula(a) for a in z[1:]]
            return lambda env:[op]+[f(env) for f in items]
        if op=="lin":
            need(len(z) in (5,6) and type(z[1]) is str)
            rel,terms,vals,rhs = z[1:5]
            need(type(terms) is dict and type(rhs) is int and type(vals) is list)
            need(all(i in integers and type(k) is int for i,k in terms.items()))
            mod = None
            if rel in ("mod","nmod"):
                need(len(z)==6 and type(z[5]) is int and z[5]>0)
                mod = z[5]
            else:
                need(len(z)==5 and rel in ("<","<=",">",">=","=","!="))
            weights = []
            for a in vals:
                need(type(a) is list and len(a)==2 and type(a[0]) is int and a[0]!=0)
                weights.append((a[0],affine(a[1])))
            return lambda env:linear(rel,terms,[(k,env[f]) for k,f in weights],rhs,mod)
        if op=="power":
            need(len(z)==3 and type(z[1]) is list and type(z[2]) is int and z[2]>0)
            fs,n = [],z[2]
            for t in z[1]:
                need(type(t) is list and len(t)==2 and type(t[0]) is int and t[0]>0)
                fs.append((t[0],affine(t[1])))
            k = 2*point(F(n),q,1)[1]+1
            precision = max(precision,k)
            modulus = q**k
            units = {pow(j,n,modulus) for j in range(1,modulus) if j%q}
            def power(env):
                if any(env[f] is None for e,f in fs):
                    return True
                u = 1
                for e,f in fs:
                    u = u*pow(env[f][2],e,modulus)%modulus
                return u in units and linear("mod",{},[(e,env[f]) for e,f in fs],0,n)
            return power
        need(len(z)>=2)
        f = affine(z[1])
        if op=="unit":
            need(len(z)==4 and type(z[2]) is int and z[2]>0 and type(z[3]) is int
                 and 1<=z[3]<q**z[2] and z[3]%q!=0)
            precision = max(precision,z[2])
            return lambda env:env[f] is not None and env[f][2]%q**z[2]==z[3]
        if op=="zero":
            need(len(z)==2)
            return lambda env:env[f] is None
        if op=="lead":
            need(len(z)==3 and type(z[2]) is int and 1<=z[2]<q)
            return lambda env:env[f] is not None and env[f][2]%q==z[2]
        need(op in ("lt","eq") and len(z)==3)
        g = affine(z[2])
        def compare(env):
            x,y = env[f],env[g]
            if x is None or y is None:
                return (x is None and y is None) if op=="eq" else (x is not None and y is None)
            return linear("=" if op=="eq" else "<",{},[(1,x),(-1,y)],0)
        return compare
    evaluator = formula(p["formula"])
    return q,names,fields,zero,tuple(forms),evaluator,precision


def backward(prefix,fields,zero,family):
    data = []
    for mode,d,x in reversed(prefix):
        if d in ("N","Z"):
            data.append(None)
            continue
        k = fields[x]
        roots,keep = {zero:None},{}
        types = {}
        for f in family:
            if f[k]:
                center = tuple(-a/f[k] if j!=k else F(0) for j,a in enumerate(f))
                roots[center] = None
                types[f] = (center,f[k])
            else:
                keep[f] = None
        for c in roots:
            for y in roots:
                keep[sub(c,y)] = None
        data.append((family,tuple(roots),types))
        family = tuple(keep)
    return family,list(reversed(data))


def positions(cuts,m):
    # Equal source variables share one difference lambda - variable.
    groups = {}
    for i,k in cuts:
        groups.setdefault(i,[]).append(k)
    choices = []
    for i,offsets in groups.items():
        samples = sorted({k+d for k in offsets for d in range(-m,m+1)})
        rows = dict.fromkeys(tuple(max(-m,min(m,t-k)) for k in offsets) for t in samples)
        choices.append([dict(zip(((i,k) for k in offsets),row)) for row in rows])
    for sequence in product(*choices):
        yield {k:v for row in sequence for k,v in row.items()}


def branches(p,d,x,env,stage,m):
    if stage is None:
        yield ([">=",{x:1},0] if d=="N" else True),tuple(env.items())
        return
    family,roots,types = stage
    for c in roots:
        diff = {y:env[sub(c,y)] for y in roots}
        guards = []
        if d=="Zp":
            guards.append([">=",{x:1},0])
            if env[c] is not None:
                guards.append(linear(">=",{},[(1,env[c])],0))
        cuts = list(dict.fromkeys(v[:2] for v in diff.values() if v is not None))
        for digit in range(p**m):
            if digit and digit%p==0:
                continue
            options = positions(cuts,m) if digit else [{}]
            for order in options:
                guard = list(guards)
                if digit:
                    for (i,k),rel in order.items():
                        a = {x:1}
                        if i is not None:
                            a[i] = -1
                        op = "<=" if rel==-m else ">=" if rel==m else "="
                        guard.append([op,a,k+rel])
                else:
                    guard.append(["=",{x:1},0])
                distances = {}
                for y,v in diff.items():
                    if not digit:
                        z = v
                    elif v is None:
                        z = (x,0,digit)
                    else:
                        gap = order[v[:2]]
                        unit = (digit*p**max(0,gap)+v[2]*p**max(0,-gap))%p**m
                        if not unit%p:
                            break
                        z = (x,0,unit) if gap<=0 else (v[0],v[1],unit)
                    distances[y] = z
                else:
                    row = []
                    for f in family:
                        if f in types:
                            center,a = types[f]
                            row.append((f,scale(distances[center],a,p,m)))
                        else:
                            row.append((f,env[f]))
                    yield ["and"]+guard,tuple(row)


def render(dnf,names):
    def atom(z):
        op,a,b,m = z
        need(all(not k for k in a[len(names):]))
        sign = {"le":"<=","eq":"="}.get(op,op)
        terms = {x:k for x,k in zip(names,a) if k}
        return [sign,terms,b]+([m] if m else [])
    if not dnf:
        return False
    if dnf==ar._TRUE:
        return True
    return ["or"]+[["and"]+[atom(z) for z in c] for c in dnf]


def eliminate(p,parameters=None,receipt=None):
    params = [] if parameters is None else parameters
    q,names,fields,zero,forms,evaluate,m = parse(p,params)
    prefix = p["prefix"]
    initial,stages = backward(prefix,fields,zero,forms)
    trace = []
    @lru_cache(None)
    def visit(i,values):
        env = dict(values)
        if i==len(stages):
            return evaluate(env)
        mode,d,x = prefix[i]
        j = len(params)+i
        bad = mode=="forall"
        matrix = ["or"]
        for guard,v in branches(q,d,x,env,stages[i],m):
            tail = visit(i+1,v)
            matrix.append(["and",guard,["not",tail] if bad else tail])
        variables = [["exists",k] for k in names[:j+1]]
        if receipt is None:
            _,code = ar._parse(dict(kind="arithmetic",prefix=variables,formula=matrix))
            dnf = ar._start(code,False)
            projected,rules = [],[]
            for c in dnf:
                plan = ar._plan(c,j)
                out,detail = ar._solve_clause(c,j,plan)
                projected.extend(out)
                method,rows,period,work = plan
                rules.append([method,rows,hex(period),hex(work),detail])
            trace.append(rules)
        else:
            dnf = ar._audit_formula(matrix,variables,False)
            rules = receipt[len(trace)]
            need(type(rules) is list and len(rules)==len(dnf))
            projected = []
            for c,rule in zip(dnf,rules):
                out,_ = ar._audit_rule(c,j,rule)
                projected.extend(out)
            trace.append(rules)
        phi = render(ar._dnf(projected),names[:j])
        if bad:
            return not phi if type(phi) is bool else ["not",phi]
        return phi
    raw = visit(0,tuple((f,point(f[0],q,m)) for f in initial))
    if receipt is not None:
        need(type(receipt) is list and len(receipt)==len(trace))
    return raw,trace


def recognizes(p):
    try:
        parse(p,[])
        return True
    except (ValueError,KeyError,TypeError,IndexError,RecursionError,ArithmeticError):
        return False


def bounds(p):
    q,names,fields,zero,forms,_,m = parse(p,[])
    return dict(law="closest p-adic center",prime=q,forms=len(forms),unit_precision=m,
                field_quantifiers=len(fields),integer_quantifiers=len(names)-len(fields))


def solve(p):
    if not recognizes(p):
        return None
    f,trace = eliminate(p)
    t = ar.solve(dict(kind="arithmetic",prefix=[],formula=f))
    return dict(answer=t["answer"],trace=trace,final=t)


def verify(p,z):
    try:
        need(type(z) is dict and set(z)=={"answer","trace","final"})
        need(type(z["trace"]) is list and type(z["answer"]) is bool)
        f,_ = eliminate(p,receipt=z["trace"])
        return (ar.verify(dict(kind="arithmetic",prefix=[],formula=f),z["final"])
                and z["answer"]==z["final"]["answer"])
    except (ValueError,KeyError,TypeError,IndexError,RecursionError,ArithmeticError):
        return False


def install():
    import sys
    engine.MODULES["valuations"] = sys.modules[__name__]
```

## test_valuations.py

```python
from random import Random
from copy import deepcopy
import json
import engine
import arithmetic
import valuations as v


def sentence(p,prefix,f):
    return dict(kind="valuations",prime=p,prefix=prefix,formula=f)


def check(s,b):
    z = v.solve(s)
    assert z["answer"]==b and v.verify(s,json.loads(json.dumps(z))),(s,b,z)
    other = deepcopy(z)
    other["trace"].append([])
    assert not v.verify(s,other)


def divisible(f,k):
    terms,rhs = ({"n":-1},0) if k=="n" else ({},k)
    return ["or",["zero",f],["lin",">=",terms,[[1,f]],rhs]]


def examples():
    x = [0,{"x":1}]
    y = [0,{"y":1}]
    for p in (2,3,5):
        for k in (2,3):
            f = [0,{"x":-1,"y":k}]
            a = [["forall","Zp","x"],["exists","Zp","y"]]
            check(sentence(p,a,["zero",f]),p!=k)
            a[1][1] = "Qp"
            check(sentence(p,a,["zero",f]),True)
        f = [-1,{"x":2}]
        for pref in ([["forall","N","n"],["exists","Zp","x"]],
                     [["exists","Zp","x"],["forall","N","n"]]):
            check(sentence(p,pref,divisible(f,"n")),p!=2)
        z = [-1,{"x":1}]
        prod = ["or",["zero",x],["zero",z],["lin",">=",{},[[1,x],[1,z]],1]]
        check(sentence(p,[["forall","Zp","x"]],prod),p==2)
        f = ["and",["lead",x,1],["lin","=",{"n":-1},[[1,x]],0]]
        check(sentence(p,[["forall","Z","n"],["exists","Qp","x"]],f),True)
        check(sentence(p,[["forall","Z","n"],["exists","Zp","x"]],f),False)
    # Every nonzero p-adic has some finite integer valuation.
    check(sentence(3,[["forall","Qp","x"],["exists","Z","n"]],
                   ["or",["zero",x],["lin","=",{"n":-1},[[1,x]],0]]),True)
    # The residue class of a rational unit, including a negative valuation.
    check(sentence(3,[],["and",["lead",["-2/3",{}],1],
                   ["lin","mod",{},[[1,["-2/3",{}]]],3,4]]),True)
    check(sentence(2,[],["eq",[0,{}],[0,{}]]),True)
    check(sentence(2,[],["lt",[0,{}],[1,{}]]),False)
    # A free integer n admits v(x)=n with even valuation exactly on 2N.
    f = ["and",["lin","=",{"n":-1},[[1,x]],0],["lin","mod",{},[[1,x]],0,2]]
    s = sentence(2,[["exists","Zp","x"]],f)
    ans,receipt = v.eliminate(s,["n"])
    assert v.eliminate(s,["n"],receipt)[0]==ans
    want = ["and",[">=",{"n":1},0],["mod",{"n":1},0,2]]
    same = ["or",["and",ans,want],["and",["not",ans],["not",want]]]
    q = dict(kind="arithmetic",prefix=[["forall","n"]],formula=same)
    z = arithmetic.solve(q)
    assert z["answer"] and arithmetic.verify(q,z)
    v.install()
    example = sentence(2,[["exists","Qp","x"]],["zero",[-1,{"x":2}]])
    z = engine.solve(example)
    assert z["answer"] and engine.verify(example,z)


def finite():
    rng = Random(36)
    for _ in range(120):
        p = rng.choice([2,3])
        k = rng.randrange(1,4)
        M = p**k
        a,b = [[rng.randrange(-4,5) for _ in range(3)] for j in range(2)]
        p1,p2 = (rng.choice(["exists","forall"]) for j in range(2))
        op = rng.choice(["and","or"])
        def form(row):
            return [row[0],dict(x=row[1],y=row[2])]
        def works(x,y):
            def ok(row):
                return (row[0]+row[1]*x+row[2]*y)%M==0
            return (ok(a) and ok(b)) if op=="and" else (ok(a) or ok(b))
        f = [op,divisible(form(a),k),divisible(form(b),k)]
        outer = all if p1=="forall" else any
        inner = all if p2=="forall" else any
        truth = outer(inner(works(x,y) for y in range(M)) for x in range(M))
        check(sentence(p,[[p1,"Zp","x"],[p2,"Zp","y"]],f),truth)
    return 120


def powers():
    for p in (2,3,5):
        x = [0,{"x":1}]
        a = [["forall","Zp","x"]]
        power = lambda k:["power",[[1,[1,{"x":p**k}]]],p]
        depth = 3 if p==2 else 2
        check(sentence(p,a,power(depth)),True)
        check(sentence(p,a,power(depth-1)),False)
        check(sentence(p,[["forall","Qp","x"]],["power",[[2,x]],2]),True)
        for n in (2,3,4):
            for unit in (1,2,5,7):
                if unit%p==0:
                    continue
                # Compare constants with brute unit powers at one extra digit.
                d,t = 0,n
                while t%p==0:
                    d,t = d+1,t//p
                modulus = p**(2*d+2)
                expected = any(pow(j,n,modulus)==unit%modulus for j in range(modulus))
                check(sentence(p,[],["power",[[1,[unit,{}]]],n]),expected)
    good = ["and",["unit",x,3,3],["lin","=",{},[[1,x]],0]]
    for u in (1,3,5,7):
        f = ["and",good,["unit",[2,{"x":1}],3,u]]
        check(sentence(2,[["exists","Qp","x"]],f),u==5)
    rng = Random(401)
    for _ in range(60):
        p = rng.choice([2,3])
        k = rng.choice([1,2,3])
        M = p**k
        a,b = rng.randrange(-8,9),rng.randrange(-8,9)
        r1,r2 = [rng.choice([j for j in range(1,M) if j%p]) for _ in range(2)]
        def congruent(f,u):
            return ["and",["unit",f,k,u],["lin","=",{},[[1,f]],0]]
        f = ["and",congruent(x,r1),congruent([a,{"x":b}],r2)]
        check(sentence(p,[["exists","Zp","x"]],f),(a+b*r1)%M==r2)
    return 60


if __name__=="__main__":
    print(powers(),"angular component comparisons")
    examples()
    print("unbounded examples passed")
    print(finite(),"full quotient comparisons")
```
