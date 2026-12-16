# Sharp uniform capacity for prescribed trace and norm

For a prime power $q$, a positive height $L$, $a\in\mathbb F_q$ and $b\in\mathbb F_q^\times$, let $I_{q,L}(a,b)$ count monic irreducible polynomials of degree $L$ whose roots have relative trace $a$ and norm $b$. We give the **exact minimum over all prime powers and all labels** at each $L\ge3$ and extend the TraceNorm decision procedure to every such height.

Define positive integers $W(s)$ by the triangular recursion
$$\sum_{\substack{d\mid s\\ d\ {\rm odd}}} W(s/d)=2^{s-1}.$$
Use zero for $W(s/2)$ when $s$ is odd.

**Theorem.** For every $L\ge3$ the minimum is attained at $q=2,a=0,b=1$ and is
$$M(L)=\frac{W(L)-2W(L/2)}{L}.$$
It starts $1,1,3,4,9,14,28,48,93,165,315$ from height three and is strictly increasing from height four onward. In particular for every $k\ge1$ there is a computable sharp height from which **every** pair of trace and nonzero norm has at least $k$ disjoint orbits of full degree over every finite field.

This proof is informal. The supplementary procedure uses integer arithmetic throughout and includes the finite checks in the proof.

## Binary degrees

Over $\mathbb F_2$ let $W(s)$ count exact-degree-$s$ elements of trace one. The trace on $\mathbb F_{2^s}$ takes each value $2^{s-1}$ times. Indeed its polynomial has degree $2^{s-1}$, so it is a nonzero linear functional. An element of degree $s/d$ has trace multiplied by $d$ in the large field. Only odd $d$ can contribute to trace one, proving the recursion.

The total number of elements of exact degree $s$ is $2W(s)-2W(s/2)$. Summing this expression over all divisors of $s$ cancels all terms except twice those with odd complementary divisor, giving $2^s$. This determines the exact-degree totals uniquely. Subtracting $W(s)$ gives the smaller of the two trace counts. At degree greater than one all these elements are nonzero, and each orbit contributes $s$ roots. This proves the formula at the stated binary label.

For $L\ge7$ the trace-zero count is at least $2^{L-1}-2^{\lfloor L/2\rfloor+1}$ by subtracting the sizes of all possible proper subfields. This exceeds $L2^{L-2}/(L-1)$ since $2^{\lfloor L/2\rfloor+1}/2^{L-2}\le1/2<(L-2)/(L-1)$. Its quotient by $L$ therefore exceeds the preceding minimum in the binary field. The first four entries follow from the recursion. The same lower bound shows divergence.

## Cubics and elliptic curves

Fix $a,b$ with $b\ne0$. For $c\in\mathbb F_q$ consider
$$X^3-aX^2+cX-b.$$
Write $n_i$ for the number of choices with exactly $i$ distinct rational roots. Each nonzero potential root fixes $c$ uniquely, so $\sum i n_i=q-1$ and $\sum n_i=q$. It follows that
$$I_{q,3}(a,b)=n_0=1+n_2+2n_3.$$
This already proves the minimum at height three. We need a growing lower bound for arbitrary capacity tests.

The projective cubic $C$ with equation
$$XY(X+Y-aZ)+bZ^3=0$$
has three distinct rational points at infinity. Its affine points parameterize ordered triples with sum $a$ and product $b$. Thus
$$3 I_{q,3}(a,b)=\#C(\mathbb F_q)-\tau,$$
where $\tau$ counts triple roots, equivalently solutions $3r=a,r^3=b$. There is at most one, including in characteristic three where cubing is bijective. Indeed the fully split polynomials contribute six triples for three distinct roots, three for two distinct roots and one for a triple root.

Over an algebraic closure there is no line component. The line at infinity is excluded by the equation and every affine line meets at least one coordinate axis, both disjoint from the affine curve. Hence the cubic is geometrically irreducible. Its points at infinity are smooth since the leading binary cubic has simple factors. At an affine singularity both variables are nonzero, so the derivatives force $2x+y=a=x+2y$, hence $x=y=r$ with $3r=a$ and $r^3=b$. Every such point is rational.

If $\tau=0$, the smooth plane cubic with a rational point is an elliptic curve. Apply [Hasse's bound, Theorem 8.3.3](https://www.rnta.eu/Algiers2026/Notes_on_elliptic_curves.pdf#page=83). If $\tau=1$, the quadratic part at the singular point is $r(u^2+uv+v^2)$ in translated coordinates. At most two of the $q+1$ rational lines through the singularity annihilate this quadratic part. On each remaining line the cubic has a double root and one further rational point, distinct for each such line. Including the singularity gives at least $q$ points. Together these cases give
$$3 I_{q,3}(a,b)\ge q+1-2\sqrt q,$$
since $q-1\ge q+1-2\sqrt q$.

## Quartics

We refine the Fourier estimate of TraceNorm. Let $B_m(a,b)$ count nonzero elements in $\mathbb F_{q^m}$ with these labels, including those of smaller degree. Fix a nontrivial additive character $\psi$. The additive characters are $\psi(ux)$ for $u\in\mathbb F_q$ by injectivity and cardinality. For each multiplicative character $\eta$ and $u\ne0$ the Fourier transform of $B_m$ is
$$(-1)^{m-1}\eta(u)^{-m}G(\eta)^m,\qquad G(\eta)=\sum_{x\ne0}\psi(x)\eta(x).$$
This follows from the Euler product in TraceNorm, Sections 1–2, and change of variable $x\mapsto ux$. The same proof gives $|G(\eta)|\le\sqrt q$. For $u=0$ only the trivial character contributes, yielding mean $(q^m-1)/(q(q-1))$ after inversion.

In the inverse transform group the $u\ne0$ terms for each fixed $\eta$. If $a\ne0$, the sum over $u$ of $\psi(-au)\eta(u)^{-m}$ has absolute value at most $\sqrt q$ by the same Gauss sum calculation. The total error is at most $q^{(m-1)/2}$ after division by $q(q-1)$. If $a=0$, this inner sum vanishes unless $\eta^m=1$, true for at most $m$ characters, each contributing $q-1$ to the inner sum. The error is then at most $m q^{m/2-1}$.

At height four all elements of smaller degree lie in $\mathbb F_{q^2}$. Their relative norm from height four is the square of the quadratic norm, so at most $2(q+1)$ can have norm $b$, by the polynomial degree bound. Subtracting them gives
$$4 I_{q,4}(a,b)\ge q^2-q-1-\max(q^{3/2},4q).$$
For $q\ge6$ this is at least four, by checking $q=6$ and dividing the required inequality by $q^2$ to see it persists. The remaining fields are checked below.

## Higher degrees and finite checks

For $L\ge5$ the general estimate in TraceNorm gives
$$L I_{q,L}(a,b)\ge q^{L-2}-3q^{L/2}.$$
At $q=3,L=7$ this exceeds $2^{L-1}$. After division by $q^{L-2}$ the relative error $3q^{2-L/2}$ and the target $2^{L-1}/q^{L-2}$ both decrease with either parameter for $q\ge3,L\ge7$. Thus every larger field beats the binary minimum there. For $L=5$ this estimate exceeds $5M(5)=15$ from $q=11$ onward and for $L=6$ it exceeds $6M(6)=24$ from $q=4$ onward.

These are the remaining minima from the polynomial counting recursion of TraceNorm, Section 1. The test below reproduces the table by finite additions, multiplications, divisions by degree and subtraction of proper divisor counts.

| $q$ | $L=4$ | $L=5$ | $L=6$ |
|---|---:|---:|---:|
| 3 | 2 | 7 | 18 |
| 4 | 4 | 16 | 48 |
| 5 | 4 | 28 | 124 |
| 7 | 12 | 73 | 442 |
| 8 | 14 | 112 | 765 |
| 9 | 16 | 159 | 1200 |

This exhausts the cases and proves the theorem.

## Decision procedure

Install trace_norm_logic.py and its dependencies from TraceNorm. The interface of low_tower.py is the same with kind low_tower and heights starting at three. Use minimum(L) for the sharp uniform capacity and first_height(k) for its left inverse on these heights. The latter uses doubling and binary search.

For a sentence requiring at most $k$ orbits per label, skip all exceptional fields if $k\le M(L)$. Otherwise use the bounds above until sufficient capacity holds at $q=p^n$, evaluating smaller degrees by the exact histogram. The cubic lower bound increases for $q\ge2$. For quartics, after division by $q^2$ the requirement reduces to a sum of decreasing nonnegative terms bounded by one. The higher-degree test persists by TraceNorm. Thus the symbolic tail and direct finite corrections of that procedure remain valid, and the profile in $n$ is effectively ultimately periodic. Large exceptional fields may still make enumeration expensive.

Run python test_low_tower.py after extraction. Tests passed 52 tables over 13 fields, the cubic identity against ordered triples over each field, 98 binary minima with their inverse thresholds and seven end-to-end spectra including checks rejecting altered reports. For example, at height three over $\mathbb F_{2^n}$ the universal capacity two holds exactly when $n\ge3$ and capacity three exactly when $n\ge4$.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as LowTower.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("LowTower.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## low_tower.py

~~~python
"""Joint trace and norm spectra at every height >=3."""
from functools import lru_cache
from math import isqrt
import engine
import arithmetic
import frobenius_logic as fl
import frobenius_tower as ft
import mixed_tower as mt
import trace_norm_logic as tn
from frobenius_logic import need


@lru_cache(None)
def trace_one(L):
    need(type(L) is int and L>=1)
    divisors = set()
    for j in range(1,isqrt(L)+1):
        if L%j==0:
            divisors.update((j,L//j))
    return 2**(L-1)-sum(trace_one(L//j) for j in divisors if j%2 and j>1)


def minimum(L):
    need(type(L) is int and L>=3)
    return (trace_one(L)-(0 if L%2 else 2*trace_one(L//2)))//L


def first_height(k):
    need(type(k) is int and k>=0)
    lo,hi = 2,3
    while minimum(hi)<k:
        lo,hi = hi,hi*2
    while hi-lo>1:
        mid = (lo+hi)//2
        if minimum(mid)<k:
            lo = mid
        else:
            hi = mid
    return hi


def sufficient(q,L,k):
    if k<=minimum(L):
        return True
    if L==3:
        v = q+1-3*k
        return v>=0 and v*v>=4*q
    if L==4:
        v = q*q-q-1-4*k
        return v>=4*q and v*v>=q**3
    return tn.sufficient(q,L,k)


def parse(P):
    need(type(P) is dict and set(P)=={"kind","prime","height","degree","formula"}
         and P["kind"]=="low_tower" and type(P["height"]) is int and P["height"]>=3
         and fl.recognizes(dict(kind="frobenius_logic",degree=P["degree"],prime=P["prime"],formula=True)))
    C = tn.Compiler(P["prime"],P["height"])
    return C.compile(P["formula"],[]),C.k


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,KeyError,IndexError,ValueError):
        return False


def bounds(P):
    return dict(law="full-degree trace and norm fibers",height=P["height"])


def compile_problem(P):
    f,k = parse(P)
    p,L = P["prime"],P["height"]
    C = mt.Mixed(p,1).sentence(f)
    pre,tail = ([],[C]) if type(C) is bool else (list(C[1]),list(C[2]))
    n,small = 1,[]
    while k and not sufficient(p**n,L,k):
        K = tn.Field(p,n)
        H = K.histogram(L)
        v = tn.direct(P["formula"],K,L,H)
        small.append([n,min(H.values()),v])
        if n<=len(pre):
            pre[n-1] = v
        else:
            pre.append(v)
        n += 1
    C = fl.clock(pre,tail)
    shown = dict(prefix=[],tail=[C]) if type(C) is bool else dict(prefix=list(C[1]),tail=list(C[2]))
    return shown,small,ft.degree_problem(C,P["degree"])


def solve(P):
    profile,small,Q = compile_problem(P)
    r = arithmetic.solve(Q)
    return dict(answer=r["answer"],profile=profile,small=small,proof=r)


def verify(P,R):
    try:
        profile,small,Q = compile_problem(P)
        return (type(R) is dict and set(R)=={"answer","profile","small","proof"}
                and engine.canonical([R["profile"],R["small"]])==engine.canonical([profile,small])
                and R["answer"] is R["proof"]["answer"] and arithmetic.verify(Q,R["proof"]))
    except (TypeError,IndexError,ValueError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["low_tower"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_low_tower.py

~~~python
from itertools import product
import trace_norm_logic as tn
import low_tower as lt
import engine


def plane(K):
    counts = {(a,b):3 for a in K.X for b in K.Y}
    for x,y,z in product(K.Y,repeat=3):
        a = K.plus[K.plus[x][y]][z]
        b = K.mul[K.mul[x][y]][z]
        counts[a,b] += int(x!=y or y!=z)
    return counts


def check(p,L,k,expected):
    f = ["forall","+",["forall","*",["capacity",k,0,0]]]
    P = dict(kind="low_tower",prime=p,height=L,degree="all",formula=f)
    R = lt.solve(P)
    assert lt.verify(P,R)
    pre,tail = R["profile"]["prefix"],R["profile"]["tail"]
    for n in range(1,20):
        got = pre[n-1] if n<=len(pre) else tail[n%len(tail)]
        assert got==(n>=expected),(P,R,n)
    assert engine.verify(P,engine.solve(P))
    R["small"].append([])
    assert not lt.verify(P,R)


if __name__=="__main__":
    lt.register()
    fields = [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2),(11,1),(13,1),(2,4),(17,1),(19,1),(23,1)]
    for p,n in fields:
        K = tn.Field(p,n)
        M = []
        for L in range(3,7):
            H = K.histogram(L)
            if L==3:
                assert plane(K)=={x:3*v for x,v in H.items()}
            m = min(H.values())
            assert m>=lt.minimum(L)
            assert not lt.sufficient(K.q,L,m+1)
            M.append(m)
        print(K.q,M)
    K = tn.Field(2,1)
    for L in range(3,101):
        m = lt.minimum(L)
        assert m==K.histogram(L)[0,1]
        assert lt.first_height(m)==(3 if L==4 else L)
        assert lt.first_height(m+1)==(5 if L==3 else L+1)
    for L in (3,4):
        check(2,L,1,1)
    check(2,3,2,3)
    check(2,3,3,4)
    check(3,3,2,2)
    check(2,4,4,2)
    check(2,5,4,2)
    print("Plane identities, 52 tables, 98 minima, thresholds and seven spectra passed.")
~~~
