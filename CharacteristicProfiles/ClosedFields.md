# Algebraically closed fields in all characteristics

A sentence has a finite prefix of existential and universal field quantifiers followed by a Boolean combination of polynomial equalities with integer coefficients. The solver returns its truth in characteristic zero and a finite list of primes where the answer flips. This gives truth over every algebraically closed field, independently of transcendence degree. The proof is informal.

For example the map $(x,y)\mapsto(x^2+y^2,x^2-y^2)$ is onto in every characteristic except 2. In odd characteristic and characteristic zero solve the linear equations for $x^2,y^2$, then extract roots. In characteristic 2 every image has equal coordinates. The implementation obtains the same classification from a sentence with four quantifiers.

## Elimination without division

Work from the innermost variable $y$ outward. Negation reduces universal quantification to existential quantification. Distribute the Boolean formula into disjunctive normal form and handle each conjunction separately. Literals independent of $y$ can stay outside the elimination. Multiply all polynomials required to be nonzero into one $Q$, taking $Q=1$ for an empty list. Let $E$ be the remaining polynomials required to vanish. Their coefficients are integer polynomials in the outer variables.

All steps below are justified after any specialization of the outer variables in any field characteristic. They use only integer polynomial operations and zero tests.

* If $E$ is empty, some $y$ satisfies $Q(y)\ne0$ exactly when $Q$ is a nonzero polynomial. An algebraically closed field is infinite, since over a finite field the polynomial $\prod_a(Y-a)+1$ would have no root. Thus the test is the disjunction of nonvanishing of the coefficients.
* If an equation is constant in $y$, require it to vanish and remove it.
* Otherwise choose an equation $A$ of least positive degree $d$. Split on whether its leading coefficient $c$ vanishes. On the zero branch discard the leading term, removing the equation if empty. On the nonzero branch reduce every other equation modulo $A$ by pseudo-remainders. A single step replaces $B$ of degree $e\ge d$ with $cB-\operatorname{lc}(B)y^{e-d}A$. At a root of $A$ this multiplies the value by the nonzero scalar $c$. Repeat until degree below $d$, dropping identically zero remainders. If some remain, recurse on them and $A$.

On the nonzero branch with all other equations removed, we need a root of $A$ outside the zeros of $Q$. This is equivalent to $A$ **not dividing** $Q^d$ after specialization. Indeed every root of $A$ has multiplicity at most $d$ and all irreducible factors of $A$ are linear. The pseudodivision calculation reduces $Q^d$ one factor at a time. Each reduction preserves the residue up to a nonzero scalar, even when the dividend loses degree after specialization. The final polynomial of degree less than $d$ has a nonzero coefficient exactly when the desired root exists. The power is essential for repeated roots and inseparable polynomials.

The sum of the numbers degree plus one over the remaining nonzero equations decreases at recursive calls. Each individual pseudodivision also decreases degree. These rules produce a finite quantifier-free formula in the outer variables. Repeating gives a Boolean combination of integer zero tests. Only prime divisors of the nonzero integer constants can change such tests from their characteristic-zero values. The code factors these constants by trial division and keeps exactly the primes where the final truth differs.

## Interface

Call `closed_fields.register()` to add the closed_fields kind. Supply characteristic equal to zero, a prime, or the string all. The Boolean output in the last case means the sentence holds in every characteristic. The profile's generic field is its characteristic-zero truth and exceptions lists the primes with opposite truth. Verification replays elimination.

The prefix lists distinct bound names in outer-to-inner order, for example [["forall","u"],["exists","x"]]. A formula is a Boolean, a Boolean combination with and, or or not, or ["zero", polynomial]. Each polynomial is a list of terms. A term consists of an integer coefficient and a dictionary of nonnegative exponents by variable name. For instance the equation $x^3=u$ is represented by the following JSON.

~~~json
["zero", [[1, {"x": 3}], [-1, {"u": 1}]]]
~~~

After extraction run `python test_closed_fields.py`. The tests checked nine characteristic profiles, including prime-power roots of unity and the example above. They also compared 240 sentences of the form $\forall x\,\exists y,\ A(x)y^2+B(x)y+C(x)=0$ with direct arithmetic in fields of four and nine elements. Here $A,B,C$ have degree at most two over the corresponding prime field. Failure requires $A=B=0,C\ne0$. If either of $A,B$ is nonzero all candidate roots lie in the quadratic extension. If both vanish identically, a nonzero $C$ cannot vanish on the whole extension. These are exact checks for those sentences. General elimination can be costly because case splitting, polynomial degrees and normal forms can all grow.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as ClosedFields.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("ClosedFields.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## closed_fields.py

~~~python
"""Division-free field elimination with exact characteristic separation."""
from functools import lru_cache
from math import isqrt
import engine


TRUE = frozenset([frozenset()])
FALSE = frozenset()
ONE = (((),1),)


def need(ok):
    if not ok:
        raise ValueError("invalid closed-field input")


def name(x):
    return type(x) is str and bool(x)


def normal(terms):
    return tuple(sorted((m,c) for m,c in terms.items() if c))


def mul(A,B):
    out = {}
    for a,c in A:
        for b,d in B:
            m = dict(a)
            for v,k in b:
                m[v] = m.get(v,0)+k
            j = tuple(sorted(m.items()))
            out[j] = out.get(j,0)+c*d
    return normal(out)


def add(A,B,k=1):
    D = dict(A)
    for m,c in B:
        D[m] = D.get(m,0)+k*c
    return normal(D)


def literal(A,zero=True):
    if not A:
        return TRUE if zero else FALSE
    if A[0][1]<0:
        A = tuple((m,-c) for m,c in A)
    if A==ONE:
        return FALSE if zero else TRUE
    return frozenset([frozenset([(A,zero)])])


def merge(clauses):
    out = set()
    for c in clauses:
        if any((u,not z) in c for u,z in c):
            continue
        if any(s<=c for s in out):
            continue
        out = {s for s in out if not c<s}
        out.add(c)
    return frozenset(out)


def either(*parts):
    return merge(c for part in parts for c in part)


def both(*parts):
    out = TRUE
    for D in parts:
        out = merge(x|y for x in out for y in D)
        if not out:
            break
    return out


def neg(D):
    return both(*(either(*(literal(u,not z) for u,z in c)) for c in D))


def parse_formula(f,names):
    if type(f) is bool:
        return TRUE if f else FALSE
    need(type(f) is list and f)
    op,*a = f
    if op in ("and","or"):
        return (both if op=="and" else either)(*(parse_formula(g,names) for g in a))
    if op=="not" and len(a)==1:
        return neg(parse_formula(a[0],names))
    need(op=="zero" and len(a)==1 and type(a[0]) is list)
    P = {}
    for term in a[0]:
        need(type(term) is list and len(term)==2 and type(term[0]) is int
             and type(term[1]) is dict and set(term[1])<=names
             and all(type(k) is int and k>=0 for k in term[1].values()))
        m = tuple(sorted((v,k) for v,k in term[1].items() if k))
        P[m] = P.get(m,0)+term[0]
    return literal(normal(P))


def split(A,x):
    D = {}
    for m,c in A:
        powers = dict(m)
        k = powers.pop(x,0)
        D.setdefault(k,{})[tuple(sorted(powers.items()))] = c
    return tuple(normal(D.get(i,{})) for i in range(max(D,default=-1)+1))


def trim(L):
    while L and not L[-1]:
        L.pop()
    return tuple(L)


def convolution(A,B):
    if not A or not B:
        return ()
    L = [()]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):
            L[i+j] = add(L[i+j],mul(a,b))
    return trim(L)


def remainder(A,B):
    while len(A)>=len(B):
        t = len(A)-len(B)
        L = [mul(c,B[-1]) for c in A]
        for i,b in enumerate(B):
            L[t+i] = add(L[t+i],mul(A[-1],b),-1)
        A = trim(L)
    return A


def exists(D,x):
    @lru_cache(None)
    def solve(E,Q):
        if not Q:
            return FALSE
        if not E:
            return either(*(literal(c,False) for c in Q))
        A = min(E,key=lambda v:(len(v),v))
        rest = E-{A}
        head = A[-1]
        if len(A)==1:
            return both(literal(head),solve(rest,Q))
        tail = trim(list(A[:-1]))
        zero = literal(head)
        low = both(zero,solve(rest|{tail} if tail else rest,Q)) if zero else FALSE
        R = frozenset(r for B in rest if (r:=remainder(B,A)))
        if R:
            high = solve(R|{A},Q)
        else:
            v = (ONE,)
            for _ in range(len(A)-1):
                v = remainder(convolution(v,Q),A)
                if not v:
                    break
            high = either(*(literal(c,False) for c in v))
        return either(low,both(literal(head,False),high))

    def clause(C):
        fixed,E,Q = set(),set(),(ONE,)
        for u,z in sorted(C):
            A = split(u,x)
            if len(A)<=1:
                fixed.add((u,z))
            elif z:
                E.add(A)
            else:
                Q = convolution(Q,A)
        return both(frozenset([frozenset(fixed)]),solve(frozenset(E),Q))
    return either(*(clause(C) for C in D))


def eliminate(D,prefix):
    for q,x in reversed(prefix):
        D = exists(D,x) if q=="exists" else neg(exists(neg(D),x))
    return D


def factors(c):
    c,i = abs(c),2
    while i*i<=c:
        if c%i==0:
            yield i
            while c%i==0:
                c //= i
        i = i+1 if i==2 else i+2
    if c>1:
        yield c


def constants(D):
    values = set()
    for clause in D:
        for A,z in clause:
            need(len(A)==1 and A[0][0]==())
            values.add(A[0][1])
    return values


def truth(D,p):
    return any(all((p!=0 and A[0][1]%p==0)==zero for A,zero in c) for c in D)


def profile(D):
    primes = sorted({p for c in constants(D) for p in factors(c)})
    default = truth(D,0)
    return dict(generic=default,exceptions=[p for p in primes if truth(D,p)!=default])


def valid_characteristic(p):
    return p=="all" or type(p) is int and (p==0 or p>=2 and all(p%i for i in range(2,isqrt(p)+1)))


def parse(P):
    need(type(P) is dict and set(P)=={"kind","characteristic","prefix","formula"}
         and P["kind"]=="closed_fields" and valid_characteristic(P["characteristic"])
         and type(P["prefix"]) is list)
    names = set()
    for row in P["prefix"]:
        need(type(row) is list and len(row)==2 and row[0] in ("forall","exists")
             and name(row[1]) and row[1] not in names)
        names.add(row[1])
    return parse_formula(P["formula"],names)


def recognizes(P):
    try:
        parse(P)
        return True
    except (ValueError,TypeError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="univariate pseudo-remainders",variables=len(P["prefix"]))


def solve(P):
    D = eliminate(parse(P),P["prefix"])
    info = profile(D)
    p = P["characteristic"]
    answer = (info["generic"] and not info["exceptions"]) if p=="all" else truth(D,p)
    return dict(answer=answer,profile=info)


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (ValueError,TypeError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["closed_fields"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_closed_fields.py

~~~python
from itertools import product
from random import Random
import closed_fields as cf
import engine


def problem(prefix,formula,p="all"):
    return dict(kind="closed_fields",characteristic=p,prefix=prefix,formula=formula)


def check(P,default,exceptions):
    r = cf.solve(P)
    assert r["profile"]==dict(generic=default,exceptions=exceptions),(P,r)
    assert cf.verify(P,r) and not cf.verify(P,dict(r,answer=not r["answer"]))
    assert engine.verify(P,engine.solve(P))


def eval2(row,x,p):
    # Use t^2=t+1 over F_2 and t^2=-1 over F_3.
    a,b = x
    u,v = 0,0
    for c in reversed(row):
        u,v = (u*a+(1 if p==2 else -1)*v*b+c)%p,(u*b+v*a+(v*b if p==2 else 0))%p
    return u==0 and v==0


if __name__=="__main__":
    cf.register()
    X = ["zero",[[1,{"x":1}],[-1,{}]]]
    for d,bad in [(2,[2]),(3,[3]),(4,[2]),(5,[5]),(6,[]),(9,[3]),(12,[])]:
        root = ["zero",[[1,{"x":d}],[-1,{}]]]
        check(problem([["exists","x"]],["and",root,["not",X]]),True,bad)
    f = ["zero",[[1,{"x":2}],[1,{"y":2}],[-1,{"u":1}]]]
    g = ["zero",[[1,{"x":2}],[-1,{"y":2}],[-1,{"v":1}]]]
    check(problem([["forall","u"],["forall","v"],["exists","x"],["exists","y"]],
                  ["and",f,g]),True,[2])
    check(problem([["forall","u"],["exists","x"]],["zero",[[1,{"x":3}],[-1,{"u":1}]]]),
          True,[])
    rng = Random(42)
    for p in [2,3]:
        K = list(product(range(p),repeat=2))
        for _ in range(120):
            A,B,C = [[rng.randrange(-3,4) for _ in range(3)] for _ in range(3)]
            formula = ["zero",[[c,{"x":i,"y":j}] for j,row in enumerate([C,B,A])
                               for i,c in enumerate(row)]]
            P = problem([["forall","x"],["exists","y"]],formula,p)
            expected = all(not (eval2(A,x,p) and eval2(B,x,p)) or eval2(C,x,p) for x in K)
            assert cf.solve(P)["answer"]==expected,(P,expected)
    print("9 characteristic profiles and 240 quadratic-extension comparisons passed.")
~~~
