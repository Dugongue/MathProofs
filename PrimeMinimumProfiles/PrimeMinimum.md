# Exact minimum profiles over every prime

Consider a PrimeTowers sentence with an extra free integer $b$. This may be a budget or any other integer to minimize. Quantify the extension degrees $n,L$ and other integer variables in any order, allowing the Boolean conditions, signed counts, trace and norm data and cycle tallies of PrimeTowers and CycleCounts. For each prime $p$ let $m(p)$ be the least $b\ge0$ making the sentence true, or $\infty$ when none exists. No monotonicity in $b$ is needed.

**Theorem.** One can compute a finite table and a modulus $M$ such that on each reduced residue class modulo $M$, above the table, $m(p)$ is identically infinite or given by an explicit affine function $A p+B$ with rational coefficients. Hence one can distinguish infeasibility at some prime, feasibility everywhere with unbounded minima and feasibility everywhere with bounded minima. In the bounded case one can compute the exact maximum of the minima. For monotone budget predicates this is the least single budget valid over all primes.

For instance suppose the budget must be at least four whenever the base multiplicative group lacks a square root of $-1$, for every base degree and height. The resulting minimum is zero for $p=2$ and $p\equiv1\bmod4$ and four for $p\equiv3\bmod4$. The uniform budget is four. In contrast, requiring $3b\ge p$ yields a finite optimum at each prime but no uniform budget.

## Proof and construction

Apply the reduction of PrimeTowers leaving both $p$ and $b$ free. For primes above a computable $B$ the result is a quantifier-free Presburger formula $F(p,b)$. This uniformity in $b$ holds because arithmetic guards are separated from field tests before the large-characteristic computation. CycleCounts also preserves this separation. For the finite exceptional primes perform the fixed-characteristic reduction directly.

Include $b\ge0$ and expand $F$ into a disjunction of conjunctions. Within each conjunction split equalities into opposite inequalities. All non-modular constraints now have the form
$$a p+c b\le d.$$
Let $T$ be a common multiple of the congruence moduli, using one for an empty family. Take
$$M=T\,\operatorname{lcm}\{-c:c<0\}$$
over all lower bounds, including nonnegativity. Fix $p\equiv r\bmod M$ and $b\equiv j\bmod T$. Congruences and their negations are constant, so any incompatible residue pair can be discarded for the current conjunction.

A lower bound with $C=-c>0$ has least admissible value on this progression
$$j+T\left\lceil\frac{a p-d-Cj}{CT}\right\rceil.$$
Because $CT$ divides $M$, this is exactly affine in $p$ on the fixed class, with slope $a/C$ and intercept obtained by evaluating at $r$. For each conjunction and residue pair form these finitely many candidate lines, keeping the complete list of inequalities as validity tests. If the conjunction has any solution on the progression, its least solution is the largest of its individual lower-bound candidates. That candidate meets every upper bound since some feasible point does. Conversely every candidate passing all tests is a solution. Taking the minimum over all passing candidates therefore gives $m(p)$ exactly, with the empty minimum interpreted as infinite.

After substitution every validity test is a comparison of an affine function with zero. Every pairwise ordering of candidate lines has the same form. For a function $u p+v$ with $u\ne0$ its sign is fixed once $p>|v/u|$. Use the maximum of the floors of these ratios, $B$ and $M$ as cutoff $N$. Test a single integer in each unit residue class above $N$ to find the winning line or certify absence. This evaluation only compares the affine expressions, so the test integer need not itself be prime. Every such class has arbitrarily large primes by [Dirichlet's theorem on arithmetic progressions](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec18.pdf#page=1).

For $B<p\le N$ test the candidates directly. At smaller primes first decide whether any nonnegative value exists, then use doubling and binary search on the predicate that a solution exists in $[0,t]$. This predicate is monotone even if the original formula is not. Retain arithmetic certificates for existence through the optimum and failure below it, or for total infeasibility. This completes the informal proof.

An infinite entry witnesses infeasibility, whether in the finite table or a retained unit class. Otherwise every tail line has nonnegative slope by nonnegativity at unbounded primes. A positive slope makes the minima unbounded. If all slopes vanish, take the maximum of the finite entries and the constant tails. Without monotonicity this maximum is only a common upper bound for separately chosen solutions.

## Interface and checks

Install cycle_counts.py and its dependencies from CycleCounts. Use kind prime_minimum with prefix and formula as in prime_cycle_counts. The variables p and b are implicit and precede the prefix. Use the variable-characteristic equation restrictions of PrimeTowers. The report contains a finite table through the indicated cutoff and a tail list indexed by residues modulo modulus. An affine line [a,c,d,e] represents $(a/c)p+d/e$. A null entry denotes infeasibility. Use value(report,p) for a prime lookup. The answer flag is true precisely in the bounded case.

Verification recomputes the symbolic calculation and checks the exceptional arithmetic certificates. Large moduli, crossing thresholds and exceptional fields can make literal enumeration expensive. Run python test_prime_minimum.py after extraction. The checks passed nine complete prime profiles, rejection of altered cutoffs and 4,860 comparisons of the candidate procedure with direct integer searches.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as PrimeMinimum.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("PrimeMinimum.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## prime_minimum.py

~~~python
"""Exact least nonnegative integer profiles on all prime characteristics."""
from fractions import Fraction as F
from math import gcd,lcm,ceil
from itertools import combinations
import arithmetic
import engine
import cycle_counts as cc
import prime_towers as pt
import variable_tower as vt
from frobenius_logic import need


def parse(P):
    need(type(P) is dict and set(P)=={"kind","formula","prefix"} and
         P["kind"]=="prime_minimum" and type(P["prefix"]) is list)
    Q = dict(P,kind="prime_cycle_counts",prefix=[["exists","b"]]+P["prefix"],primes="all")
    return cc.translate(Q)[1]


def generic(P):
    R = pt.parse(P)
    G = pt.Generic()
    for L in range(3,pt.lt.first_height(R.k)):
        while not pt.lt.sufficient(G.bound+1,L,R.k):
            G.bound += 1
    f = vt.either(*(vt.both(g,pt.power_clock(G.sentence(b))) for g,b in R.pieces))
    prefix = R.prefix.copy()
    while len(prefix)>2:
        quant,x = prefix[-1]
        h = f if quant=="exists" else vt.neg(f)
        if x in ("n","L"):
            h = vt.both([">=",{x:1},1 if x=="n" else 3],h)
        value = vt.project(prefix,h,x)
        f = value if quant=="exists" else vt.neg(value)
        prefix.pop()
    return G.bound,f


def clauses(f):
    Q = dict(kind="arithmetic",prefix=[["exists","p"],["exists","b"]],
             formula=vt.both(f,[">=",{"b":1},0]))
    dnf = arithmetic._start(arithmetic._parse(Q)[1],False)
    out = []
    for clause in dnf:
        mods,le = [],[(0,-1,0)]
        for op,(a,c),d,m in clause:
            if m:
                mods.append((op,a,c,d,m))
            else:
                le.append((a,c,d))
                if op=="eq":
                    le.append((-a,-c,-d))
        out.append((mods,le))
    return out


def candidates(rows):
    T = lcm(*(m for mods,le in rows for op,a,c,d,m in mods))
    M = T*lcm(*(-c for mods,le in rows for a,c,d in le if c<0))
    data,N = {},M
    for r in range(M):
        lines = []
        for mods,le in rows:
            for j in range(T):
                if not all(((a*r+c*j-d)%m==0)==(op=="mod") for op,a,c,d,m in mods):
                    continue
                for a,c,d in le:
                    if c>=0:
                        continue
                    A = F(a,-c)
                    B = j+T*ceil(F(a*r-d+c*j,-c*T))-A*r
                    tests = [(a0+c0*A,c0*B-d0) for a0,c0,d0 in le]
                    lines.append((A,B,tests))
                    for u,v in tests:
                        if u:
                            N = max(N,int(abs(v/u)))
        for (a,b,_),(c,d,_) in combinations(lines,2):
            if a!=c:
                N = max(N,int(abs((b-d)/(a-c))))
        data[r] = lines
    return M,N,data


def local(lines,p):
    good = [(a*p+b,a,b) for a,b,tests in lines if all(u*p+v<=0 for u,v in tests)]
    if not good:
        return None,None
    value,a,b = min(good)
    need(value.denominator==1 and value>=0)
    return int(value),[a.numerator,a.denominator,b.numerator,b.denominator]


def at_least(Q,limit):
    f = vt.both(Q["formula"],[">=",{"b":1},0])
    if limit is not None:
        f = vt.both(f,["<=",{"b":1},limit])
    return dict(Q,formula=f)


def exceptional(Q,saved=None):
    if saved is None:
        r = arithmetic.solve(at_least(Q,None))
        if not r["answer"]:
            return [None,r]
        lo,hi = -1,0
        while not arithmetic.solve(at_least(Q,hi))["answer"]:
            lo,hi = hi,2*hi+1
        while hi-lo>1:
            mid = (lo+hi)//2
            if arithmetic.solve(at_least(Q,mid))["answer"]:
                hi = mid
            else:
                lo = mid
        return [hi,arithmetic.solve(at_least(Q,hi)),arithmetic.solve(at_least(Q,hi-1))]
    need(type(saved) is list and len(saved) in (2,3))
    value = saved[0]
    if value is None:
        need(len(saved)==2 and arithmetic.verify(at_least(Q,None),saved[1])
             and saved[1]["answer"] is False)
    else:
        need(type(value) is int and value>=0 and len(saved)==3
             and arithmetic.verify(at_least(Q,value),saved[1]) and saved[1]["answer"] is True
             and arithmetic.verify(at_least(Q,value-1),saved[2]) and saved[2]["answer"] is False)
    return saved


def profile(P,saved=None):
    Q = parse(P)
    B,f = generic(Q)
    M,N,data = candidates(clauses(f))
    N = max(B,N)
    checks,finite,tail = [],[],[]
    for p in range(2,N+1):
        if not pt.prime(p):
            continue
        if p<=B:
            item = exceptional(pt.exceptional(Q,p),None if saved is None else saved[len(checks)])
            checks.append(item)
            value = item[0]
        else:
            value,_ = local(data[p%M],p)
        finite.append([p,value])
    if saved is not None:
        need(type(saved) is list and len(checks)==len(saved))
    for r,lines in data.items():
        if gcd(r,M)==1:
            _,line = local(lines,N+1+(r-N-1)%M)
            need(line is None or line[0]>=0)
            tail.append([r,line])
    if any(x is None for _,x in finite+tail):
        status,value = "infeasible",None
    elif any(x[0] for _,x in tail):
        status,value = "unbounded",None
    else:
        status = "bounded"
        value = max([x for _,x in finite]+[x[2] for _,x in tail])
    return dict(answer=status=="bounded",status=status,uniform=value,through=N,finite=finite,
                modulus=M,tail=tail,generic_after=B,checks=checks)


def value(R,p):
    need(type(p) is int and pt.prime(p))
    if p<=R["through"]:
        return dict(R["finite"])[p]
    line = dict(R["tail"])[p%R["modulus"]]
    if line is None:
        return None
    a,b,c,d = line
    x = F(a*p,b)+F(c,d)
    need(x.denominator==1)
    return int(x)


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="affine prime profiles")


def solve(P):
    return profile(P)


def verify(P,R):
    try:
        return type(R) is dict and engine.canonical(profile(P,R["checks"]))==engine.canonical(R)
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["prime_minimum"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_prime_minimum.py

~~~python
from random import Random
import engine
import prime_minimum as pm
import prime_towers as pt


def check(f,expected,status,uniform=None,n="forall",L="forall"):
    P = dict(kind="prime_minimum",prefix=[[n,"n"],[L,"L"]],formula=f)
    R = pm.solve(P)
    print(R["status"],R["uniform"],R["modulus"],R["through"],flush=True)
    assert pm.verify(P,R)
    assert R["status"]==status and R["uniform"]==uniform
    for p in range(2,250):
        if pt.prime(p):
            assert pm.value(R,p)==expected(p),(P,R,p)
    R["through"] += 1
    assert not pm.verify(P,R)
    return P


def random_checks():
    rng = Random(108)
    tested = 0
    for _ in range(60):
        a,c,d = rng.randrange(-3,4),rng.randrange(1,5),rng.randrange(-9,10)
        b,e,m = rng.randrange(-3,4),rng.randrange(1,6),rng.randrange(1,5)
        t = rng.randrange(0,4)
        f = ["or",["and",[">=",{"b":c,"p":-a},d],["mod",{"b":1,"p":b},e,m]],
             ["=",{"b":1,"p":-t},2]]
        M,N,rows = pm.candidates(pm.clauses(f))
        for p in range(2,83):
            h = next(x for x in range(t*p+3) if
                     (c*x-a*p>=d and (x+b*p-e)%m==0) or x==t*p+2)
            value,line = pm.local(rows[p%M],p)
            assert value==h
            if p>N:
                assert line==pm.local(rows[p%M],p+M)[1]
            tested += 1
    return tested


if __name__=="__main__":
    pm.register()
    sq = ["exists","*",["mon",[2],-1]]
    budget = lambda k:["integer",[">=",{"b":1},k]]
    P = check(["or",sq,budget(4)],lambda p:0 if p==2 or p%4==1 else 4,"bounded",4)
    assert engine.verify(P,engine.solve(P))
    check(["integer",[">=",{"b":3,"p":-1},0]],lambda p:(p+2)//3,"unbounded")
    check(["and",sq,budget(1)],lambda p:1 if p==2 or p%4==1 else None,"infeasible")
    check(["or",["exists","+",["lin",[[5]],1]],budget(12)],
          lambda p:12 if p==5 else 0,"bounded",12)
    check(["integer",["=",{"b":2,"p":-1},0]],lambda p:1 if p==2 else None,"infeasible")
    check(["or",budget(3),["forall","+",["forall","*",["capacity",2,0,0]]]],
          lambda p:3 if p<11 else 0,"bounded",3)
    check(["and",["integer",["=",{"n":1,"p":-1},0]],
           ["integer",[">=",{"b":2,"n":-1},0]]],
          lambda p:(p+1)//2,"unbounded",n="exists")
    check(["integer",["and",[">=",{"b":1,"p":-1},0],["mod",{"b":1},2,5]]],
          lambda p:p+(2-p)%5,"unbounded")
    check(["integer",[">=",{"b":1,"L":-1},0]],lambda p:None,"infeasible")
    print("Nine prime minima and",random_checks(),"direct minima passed.")
~~~
