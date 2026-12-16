# Counting logic on alternating spaces of unbounded rank and nullity

**Result.** Fix a prime $p$, including 2. Work in all finite vector spaces with an alternating bilinear form over $\mathbb F_p$. Its rank $2u$ and nullity $v$ vary independently. The solver handles linear equations, form evaluations, quantifiers over vectors, and comparisons between integer linear combinations of numbers of satisfying tuples. Comparisons can themselves occur inside quantified and counted formulas. The two dimension variables can be quantified in either order and the formulas can include linear arithmetic on them.

The algorithm translates a sentence to the Engine's integer arithmetic backend. There is no dimension cutoff or enumeration of ambient spaces. The reduction has an informal proof. Verification recomputes the translation and checks the arithmetic certificate.

## 1. Finite descriptions of vector tuples

Choose a complement of the radical. Its restricted form is nondegenerate, because a vector orthogonal to the complement already pairs to zero with the radical. A nonzero vector there has a partner pairing to one, and splitting off their nondegenerate plane and iterating shows that the rank is even. Conversely a sum of $u$ such planes and a radical of dimension $v$ realizes any required dimensions.

Keep independent lists spanning the projections of the previously chosen vectors onto the two summands. Write $s$ and $t$ for the lengths. Record the coordinates of all projections in these lists and the $s\times s$ Gram matrix $G$ of the first list. This determines every linear equality and every pairing. It suffices to compute the number of extensions of each recorded kind, without needing any global classification of orbits.

For a new radical projection every old coordinate combination has multiplicity one. One further case appends an independent vector as the last basis element, with multiplicity $p^v-p^t$. For a symplectic projection every old combination likewise occurs once. To append an independent vector, guess its pairing column $g$ with the $s$ basis vectors. Nondegeneracy and independence make the corresponding linear map onto $\mathbb F_p^s$, so there are $p^{2u-s}$ solutions before rejecting old-span vectors. Subtract
$$\#\{z\in\mathbb F_p^s:Gz=g\}.$$
The result is the multiplicity. The Gram matrix grows by the column $g$, the row $-g^\mathsf T$ and a final diagonal zero. All choices on the two summands multiply independently.

If $g$ lies outside the image of $G$, this new case is always possible for a realizable parent. Otherwise the subtracted count is $p^d$ for the nullity $d$ of $G$, so the condition is $2u>s+d$. The new radical case requires $v>t$. These are linear tests.

## 2. Quantifiers and nested counts

For existential quantification take the disjunction over extensions of their possibility condition and the translated child formula together. For universal quantification require the child formula whenever its extension is possible. The construction is valid on realizable states, which is all the induction needs.

For a comparison of tuple counts, multiply extension multiplicities along each path. Each product is a polynomial over the rationals in $p^{2u}$ and $p^v$. An impossible path has a first impossible step at which the multiplicity is zero, so every descendant contributes zero regardless of the symbolic calculations there. Sum path polynomials for identical translated child predicates, including the signed integer weights in the comparison. Split on the truth of the distinct predicates and test the resulting polynomial's sign. This gives an induction through arbitrary nesting of the operators.

## 3. Exact sign reduction

After clearing denominators a sign test concerns
$$\sum_i c_i p^{L_i(u,v)}\ge0$$
with integer coefficients and linear exponents. Combine like terms and discard zero terms. If only one sign remains the test is immediate. Otherwise branch on a maximum exponent among positive terms and a maximum among negative terms, enforcing both choices by linear comparisons. Componentwise dominated exponent vectors can be omitted as candidates since $u,v$ are nonnegative.

Choose $K$ with $p^K>\sum_i |c_i|$. If the positive maximum exceeds the negative one by at least $K$, its single term dominates every negative term together. The reverse gap gives a negative sum. Otherwise branch on the exact difference in $\{1-K,\ldots,K-1\}$. Combine the selected pair using the smaller exponent and absorb the fixed power into the coefficient. The number of terms decreases. The recursion produces a finite Boolean formula of linear integer comparisons. The backend guards the two quantifiers so they range over nonnegative integers.

## 4. Examples

Let $V$ be the space and $R$ its radical. The comparison $|R|^2\ge |V|$ can be written by counting pairs of vectors each orthogonal to every other vector. The solver verifies its equivalence to $v\ge2u$ in all dimensions. Consequently $\forall u\,\exists v$ makes this comparison true, while $\exists v\,\forall u$ makes it false.

Write $Z$ for the number of ordered orthogonal pairs. The tests also establish
$$pZ=|V|^2+(p-1)|V|\,|R|.$$
A radical first vector permits every second vector, and any other first vector imposes one nontrivial linear equation. This gives the same identity independently of the type computation.

## 5. Input language

Call `alternating_counts.register()` with the standard Engine modules. The kind is alternating_counts. Supply prime, prefix and formula. The prefix is an ordered pair of quantifiers as in [["forall","u"],["exists","v"]], using each dimension variable exactly once. Start with no bound vectors. A coefficient row has one integer for each currently bound vector in binding order. Coefficients and form values reduce modulo $p$.

| Form | Meaning |
|---|---|
| ["zero", row] | The linear combination vanishes |
| ["pair", row, row, value] | The alternating form on the two combinations equals the value |
| ["dimension", formula] | A quantifier-free Engine arithmetic formula in $u,v$ |
| ["exists", body] or ["forall", body] | Append one vector for the body |
| ["balance", [c,k,body], ...] | The sum of $c$ times the number of satisfying ordered $k$-tuples over the listed terms is nonnegative |

In each balance term the $k$ vectors append to the current context. The term $[c,0,\mathrm{true}]$ gives a constant. Booleans and the connectives and, or and not are supported. Use negation for strict comparisons. The number of tuple types, case splits and arithmetic clauses can grow rapidly. Small formulas can nevertheless cover every dimension.

After extraction run `python test_alternating_counts.py`. The tests passed 14 unbounded sentences in characteristics 2 and 3, 100 comparisons with explicit vector enumeration, checks of modified arithmetic answers and an Engine integration test.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Alternating.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Alternating.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## alternating_counts.py

~~~python
"""Counting logic for alternating spaces of arbitrary rank and nullity."""
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm
import arithmetic
import engine


def need(x):
    if not x:
        raise ValueError("invalid alternating-space problem")


def neg(a):
    if type(a) is bool:
        return not a
    return a[1] if a[0]=="not" else ["not",a]


def logical(op,parts):
    unit = op=="and"
    seen = {}
    for part in parts:
        if part is unit:
            continue
        if part is (not unit):
            return not unit
        for a in part[1:] if part[0]==op else [part]:
            if type(a) is bool:
                if a!=unit:
                    return a
                continue
            if engine.canonical(neg(a)) in seen:
                return not unit
            seen[engine.canonical(a)] = a
    if not seen:
        return unit
    if len(seen)==1:
        return next(iter(seen.values()))
    return [op,*seen.values()]


def both(*parts):
    return logical("and",parts)


def either(*parts):
    return logical("or",parts)


def difference(x,y,op,k):
    coeff = {v:a-b for v,a,b in zip(("u","v"),x,y) if a!=b}
    if not coeff:
        return 0>=k if op==">=" else 0==k
    if op=="=" and k%gcd(*coeff.values()):
        return False
    if op==">=" and k<=0 and all(a>=0 for a in coeff.values()):
        return True
    if op==">=" and k>0 and all(a<=0 for a in coeff.values()):
        return False
    return [op,coeff,k]


def nonnegative(A,p):
    """Compile the sign of a finite exponential sum to linear integer logic."""
    scale = lcm(*(v.denominator for v in A.values()))
    terms = {i:int(v*scale) for i,v in A.items() if v}

    def rec(B):
        pos = [i for i in B if B[i]>0]
        minus = [j for j in B if B[j]<0]
        if not minus:
            return True
        if not pos:
            return False
        size = sum(abs(c) for c in B.values())
        K = 1
        while p**K<=size:
            K += 1
        def maxima(indices):
            return [a for a in indices if not any(a!=b and a[0]<=b[0] and a[1]<=b[1]
                                              for b in indices)]
        pos,minus = maxima(pos),maxima(minus)
        out = []
        for i in pos:
            for j in minus:
                guard = both(*(difference(i,t,">=",0) for t in pos),
                             *(difference(j,t,">=",0) for t in minus))
                cases = [difference(i,j,">=",K)]
                for d in range(1-K,K):
                    eq = difference(i,j,"=",d)
                    if eq is False:
                        continue
                    rest = {t:c for t,c in B.items() if t!=i and t!=j}
                    new = B[i]*p**max(d,0)+B[j]*p**max(-d,0)
                    if new:
                        rest[j if d>=0 else i] = new
                    cases.append(both(eq,rec(rest)))
                out.append(both(guard,either(*cases)))
        return either(*out)

    return rec(terms)


def add(A,B,c=1):
    R = A.copy()
    for t,v in B.items():
        R[t] = R.get(t,0)+c*v
    return {t:v for t,v in R.items() if v}


def mul(A,B):
    R = {}
    for (a,b),x in A.items():
        for (c,d),y in B.items():
            k = (a+c,b+d)
            R[k] = R.get(k,0)+x*y
    return {t:v for t,v in R.items() if v}


ONE = {(0,0):1}
EMPTY = ((),0,(),())


def tuples(n,p):
    return product(range(p),repeat=n)


def dot(a,b,p):
    return sum(x*y for x,y in zip(a,b))%p


def vector(A,c,n,p):
    return tuple(sum(w*r[j] for w,r in zip(c,A))%p for j in range(n))


def extend(state,p):
    G,t,U,V = state
    s = len(G)
    image = {}
    for a in tuples(s,p):
        g = tuple(dot(r,a,p) for r in G)
        image[g] = image.get(g,0)+1
    rad = [(t,V+(b,),ONE,True) for b in tuples(t,p)]
    rad.append((t+1,tuple(w+(0,) for w in V)+((0,)*t+(1,),),
                {(0,1):1,(0,0):-p**t},[">",{"v":1},t]))
    for a in tuples(s,p):
        for m,W,count,guard in rad:
            yield (G,m,U+(a,),W),count,guard
    for g in tuples(s,p):
        gram = tuple(r+(a,) for r,a in zip(G,g))+(tuple(-a%p for a in g)+(0,),)
        coords = tuple(w+(0,) for w in U)+((0,)*s+(1,),)
        weight = {(2,0):F(1,p**s)}
        if g in image:
            weight[0,0] = -image[g]
        cond = True if g not in image else [
            ">",{"u":2},s+nullity(image[g],p)]
        for m,W,count,guard in rad:
            yield (gram,m,coords,W),mul(weight,count),both(cond,guard)


def nullity(c,p):
    n = 0
    while c>1:
        c //= p
        n += 1
    return n


def descend(state,p,k):
    if k==0:
        yield state,ONE
    else:
        for nxt,c,_ in extend(state,p):
            for final,total in descend(nxt,p,k-1):
                yield final,mul(c,total)


def balance(groups,p):
    base,tests = {},[]
    for condition,A in groups.values():
        if condition is True:
            base = add(base,A)
        elif condition is not False and A:
            tests.append((condition,A))

    def rec(j,poly):
        if j==len(tests):
            return nonnegative(poly,p)
        f,A = tests[j]
        yes,no = rec(j+1,add(poly,A)),rec(j+1,poly)
        if yes==no:
            return yes
        return either(both(f,yes),both(neg(f),no))
    return rec(0,base)


def validate(f,n):
    if type(f) is bool:
        return
    need(type(f) is list and f and type(f[0]) is str)
    op,*a = f
    row = lambda r:type(r) is list and len(r)==n and all(type(v) is int for v in r)
    if op=="zero":
        need(len(a)==1 and row(a[0]))
    elif op=="pair":
        need(len(a)==3 and row(a[0]) and row(a[1]) and type(a[2]) is int)
    elif op=="dimension":
        need(len(a)==1 and arithmetic.recognizes(dict(kind="arithmetic",
             prefix=[["exists","u"],["exists","v"]],formula=a[0])))
    elif op in ("and","or","not"):
        need(a and (op!="not" or len(a)==1))
        for g in a:
            validate(g,n)
    elif op in ("exists","forall"):
        need(len(a)==1)
        validate(a[0],n+1)
    elif op=="balance":
        for t in a:
            need(type(t) is list and len(t)==3 and type(t[0]) is int
                 and type(t[1]) is int and t[1]>=0)
            validate(t[2],n+t[1])
    else:
        raise ValueError("unknown alternating-space connective")


def translate(f,state,p):
    if type(f) is bool:
        return f
    op,*args = f
    G,t,U,V = state
    if op=="zero":
        return not any(vector(U,args[0],len(G),p)) and not any(vector(V,args[0],t,p))
    if op=="pair":
        x,y = (vector(U,c,len(G),p) for c in args[:2])
        return dot(x,[dot(r,y,p) for r in G],p)==args[2]%p
    if op=="dimension":
        return args[0]
    if op=="not":
        return neg(translate(args[0],state,p))
    if op in ("and","or"):
        return logical(op,(translate(g,state,p) for g in args))
    if op in ("exists","forall"):
        ex = op=="exists"
        return logical("or" if ex else "and",
                (both(guard,translate(args[0],s,p)) if ex else
                 either(neg(guard),translate(args[0],s,p))
                 for s,_,guard in extend(state,p)))
    groups = {}
    for c,k,g in args:
        for s,w in descend(state,p,k):
            condition = translate(g,s,p)
            key = engine.canonical(condition)
            A = groups.get(key,(None,{}))[1]
            groups[key] = condition,add(A,w,c)
    return balance(groups,p)


def recognizes(P):
    try:
        need(type(P) is dict and set(P)=={"kind","prime","prefix","formula"}
             and P["kind"]=="alternating_counts")
        p = P["prime"]
        from math import isqrt
        need(type(p) is int and p>=2 and all(p%i for i in range(2,isqrt(p)+1)))
        need(arithmetic.recognizes(dict(kind="arithmetic",prefix=P["prefix"],formula=True))
             and sorted(x[1] for x in P["prefix"])==["u","v"])
        validate(P["formula"],0)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="alternating space type counts",prime=P["prime"])


def compile_problem(P):
    need(recognizes(P))
    f = translate(P["formula"],EMPTY,P["prime"])
    for q,x in reversed(P["prefix"]):
        f = either(["<",{x:1},0],f) if q=="forall" else both([">=",{x:1},0],f)
    return dict(kind="arithmetic",prefix=P["prefix"],formula=f)


def solve(P):
    return arithmetic.solve(compile_problem(P))


def verify(P,R):
    try:
        return arithmetic.verify(compile_problem(P),R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["alternating_counts"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_alternating_counts.py

~~~python
from itertools import product
from random import Random
import engine
import alternating_counts as ac


def task(f,p=2,prefix=None):
    return dict(kind="alternating_counts",prime=p,formula=f,
                prefix=prefix or [["forall","u"],["forall","v"]])


def check(P,expected):
    R = ac.solve(P)
    assert R["answer"]==expected and ac.verify(P,R),(P,R)
    assert not ac.verify(P,dict(R,answer=not expected))


def iff(a,b):
    return ["and",["or",["not",a],b],["or",["not",b],a]]


def direct(f,p,u,v,env=()):
    if type(f) is bool:
        return f
    vectors = list(product(range(p),repeat=2*u+v))
    op,*args = f
    def val(c):
        return [sum(a*x for a,x in zip(c,col))%p for col in zip(*env)]
    if op=="pair":
        x,y = val(args[0]),val(args[1])
        return sum(x[2*i]*y[2*i+1]-x[2*i+1]*y[2*i] for i in range(u))%p==args[2]%p
    if op=="zero":
        return not any(val(args[0]))
    if op=="not":
        return not direct(args[0],p,u,v,env)
    if op in ("exists","forall"):
        return (any if op=="exists" else all)(direct(args[0],p,u,v,env+(x,)) for x in vectors)
    if op=="balance":
        return sum(c*sum(direct(g,p,u,v,env+z) for z in product(vectors,repeat=k))
                   for c,k,g in args)>=0
    raise ValueError("unsupported brute-force operation")


if __name__=="__main__":
    ac.register()
    pair = ["pair",[1,0],[0,1],0]
    rad = ["forall",pair]
    rad_first = ["forall",["pair",[1,0,0],[0,0,1],0]]
    rad_second = ["forall",["pair",[0,1,0],[0,0,1],0]]
    test = ["balance",[1,2,["and",rad_first,rad_second]],[-1,1,True]]
    for p in (2,3):
        check(task(iff(["exists",["exists",["not",pair]]],
                       ["dimension",[">",{"u":1},0]]),p),True)
        check(task(iff(["exists",["and",["not",["zero",[1]]],rad]],
                       ["dimension",[">",{"v":1},0]]),p),True)
        check(task(iff(test,["dimension",[">=",{"v":1,"u":-2},0]]),p),True)
        check(task(test,p,[["forall","u"],["exists","v"]]),True)
        check(task(test,p,[["exists","v"],["forall","u"]]),False)
        coeff = [[p,2,pair],[-1,2,True],[1-p,2,rad_first]]
        for sign in (-1,1):
            check(task(["balance"]+[[sign*c,k,g] for c,k,g in coeff],p),True)
    assert engine.verify(task(test),engine.solve(task(test)))
    rng = Random(88)
    for _ in range(100):
        p,u,v = rng.choice([2,3]),rng.randrange(2),rng.randrange(2)
        A = [rng.randrange(-2,3) for _ in range(2)]
        B = [rng.randrange(-2,3) for _ in range(2)]
        f = ["balance",[rng.choice([-2,1,3]),2,["pair",A,B,rng.randrange(p)]],
             [rng.choice([-1,1]),2,["zero",A]],[rng.randrange(-8,9),0,True]]
        here = ["dimension",["and",["=",{"u":1},u],["=",{"v":1},v]]]
        check(task(["and",here,f],p,[["exists","u"],["exists","v"]]),direct(f,p,u,v))
    print("14 unbounded sentences and 100 finite vector enumerations passed.")
~~~
