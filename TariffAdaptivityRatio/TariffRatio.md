# The sharp multiplicative price of fixed observation

Use the finite adversarial reply model of TariffGame. Assume some strategy exists when all types are available and no answer works without observations. For arbitrary nonnegative real tariffs $c$ write $A(c)$ and $S(c)$ for the optimal adaptive and fixed prices. Define
$$\rho=\sup_{A(c)>0} S(c)/A(c).$$

**Theorem.** The supremum is a rational maximum attained by **nonnegative integer tariffs**. One can compute it with a single integer witness for the lower bound and a list of nonnegative linear combinations for the upper bound. The verifier need not run an optimizer. The bound continues to hold if some types are unavailable, whenever the task remains feasible.

## 1. Path normalization

Compute the undominated families of maximal path masks from TariffGame. For each family $F$ write $U_F=\bigcup_{D\in F}D$ and $x(E)=\sum_{i\in E}x_i$. Solve the following linear program in $x_i$ for $i\in U_F$ and a scalar $t$.

$$\begin{aligned}
\text{maximize}\quad &t\\
x_i,\ t &\ge0\\
x(D)&\le1 &&(D\in F)\\
t&\le x(U_G) &&(U_G\subseteq U_F).
\end{aligned}$$

The last line ranges over every retained family $G$ with the indicated containment. The zero vector is feasible. Every coordinate $x_i$ is at most one because it occurs on a path. The constraint for $G=F$ gives $t\le |U_F|$. Let $\lambda$ be the largest of these finitely many optima.

Given a tariff with positive finite adaptive optimum, choose an optimal adaptive family $F$. Set $x_i=c_i/A(c)$ on its union and $t=S(c)/A(c)$. The path constraints follow from optimality, and every $U_G\subseteq U_F$ is a valid fixed list, so the last line holds. This proves $\rho\le\lambda$ and also covers unavailable types outside $U_F$. If a zero-price adaptive solution exists, its union is a zero-price fixed solution.

For the reverse direction use an optimal vector for a maximizing family. Give each outside type price $|U_F|+1$. Then $A(c)\le1$ while every fixed list has price at least $\lambda$ by the fixed-union formula. With all tariffs one the problem has positive finite adaptive price, hence $\lambda\ge1$. In particular the constructed adaptive price cannot vanish. The upper bound forces equality in the ratio. A rational optimal vector yields integer prices by clearing denominators.

## 2. Producing and checking certificates

Here is a short justification of the rational basis search. In each bounded nonempty polytope choose an optimum having maximal rank of active constraint normals. If that rank is below the dimension, move along a nonzero direction orthogonal to the active normals. Both small signs are feasible, so the objective is constant on this line. Boundedness gives a first new active constraint in the positive direction, necessarily increasing the rank. Thus there is a full-rank active set.

At such an optimum the objective vector belongs to the cone of active normals. To see this, first note that any nonnegative combination can be reduced to one using independent normals. For a dependence among positive-weight normals choose the sign with at least one positive coefficient and subtract the largest multiple preserving nonnegativity, eliminating at least one weight. Hence the cone is a finite union of closed cones on independent families, each closed by continuity of coordinates on its span. If the objective lay outside, take its nearest point in the cone, which exists by restricting to a large closed ball. The difference from that point to the objective has nonpositive inner product with each active normal, by testing small positive moves of the nearest point along that normal. It is perpendicular to the nearest point by testing rescaling in both directions. Thus the difference strictly improves the objective while preserving all active inequalities, and a sufficiently small move also preserves every inactive constraint. This contradicts optimality.

Choose independent supporting normals in the nonnegative combination, then extend to a basis of active normals with zero additional weights. For a constraint matrix $C$, right side $b$ and objective $e$ selecting the last coordinate, this basis gives
$$C_I x=b_I,\qquad C_I^{\mathsf T}y=e,\qquad y\ge0.$$
The systems have rational solutions. The program enumerates bases until it finds a feasible point and such weights. Their objective values agree by the two equations, establishing optimality without approximation.

For checking only the upper bound, pad the weights by zero outside the basis. Verify $y\ge0$, $C^{\mathsf T}y=e$ and $b^{\mathsf T}y\le\rho$ separately for each family. These relations imply $t\le\rho$ for every feasible vector. For the lower bound evaluate the integer tariff directly on the frontier and check equality with positive adaptive price. This completes the informal proof.

## 3. An unbounded family

For $k\ge1$ take $k$ pairs of hypotheses. One question returns the pair and each pair has a private binary test isolating its first member from all other hypotheses. Charge zero for the pair question and one for each private test. An adaptive strategy pays one. A fixed list must buy every private test since no other question distinguishes that pair.

For arbitrary tariffs all private tests are necessary on some paths, and for $k>1$ the pair question is necessary to separate the second members. On each second member the adaptive path must ask both its private test and the pair question. Thus the fixed list of all questions costs at most $k$ times the adaptive optimum. At $k=1$ the private test alone suffices. The sharp factor is exactly $k$.

## Interface

Install tariff_game.py and its dependencies from TariffGame. Register with tariff_ratio.register(). Supply kind tariff_ratio, worlds and accept as before and supports as a list of lists of hypothesis masks, one list per type. The answer flag asks whether some tariff gives a strict adaptive advantage. The ratio field is a numerator-denominator pair, tariff is an integer witness and dual contains sparse upper certificates in frontier order.

Run python test_tariff_ratio.py after extraction. The checks passed an overlapping-support example with factor two, the first four members of the family above and 37 generated solvable games. For each game the check also enumerates all prices in $\{0,1,2\}$ and rejects a deleted upper certificate. Frontier and basis enumeration are intended for small explicit games.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as TariffRatio.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("TariffRatio.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## tariff_ratio.py

~~~python
"""Sharp multiplicative adaptivity gap for all tariffs."""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
import engine
import tariff_game as tg
from frobenius_logic import need


def parse(P):
    need(type(P) is dict and set(P)=={"kind","worlds","accept","supports"}
         and P["kind"]=="tariff_ratio" and type(P["supports"]) is list)
    Q = dict(kind="tariff_game",worlds=P["worlds"],accept=P["accept"],objective="adaptive",
             menus=[dict(sorts=[],supports=s,offer=True) for s in P["supports"]])
    pool = tg.parse(Q)
    need(pool and (0,) not in pool)
    return pool


def problem(pool,f):
    bits = tg.union(f)
    V = [j for j in range(bits.bit_length()) if bits>>j&1]
    goals = sorted(set(tg.union(g) for g in pool if tg.union(g)&bits==tg.union(g)))
    n = len(V)+1
    C = [([int(i==j)*-1 for i in range(n)],0) for j in range(n)]
    C += [([(a>>j)&1 for j in V]+[0],1) for a in f]
    C += [([-((a>>j)&1) for j in V]+[1],0) for a in goals]
    return V,C


def linear(A,b):
    n = len(b)
    rows = [[F(x) for x in a]+[F(c)] for a,c in zip(A,b)]
    for i in range(n):
        j = next((k for k in range(i,n) if rows[k][i]),None)
        if j is None:
            return None
        rows[i],rows[j] = rows[j],rows[i]
        rows[i] = [x/rows[i][i] for x in rows[i]]
        for j in range(n):
            if j!=i and rows[j][i]:
                rows[j] = [a-rows[j][i]*c for a,c in zip(rows[j],rows[i])]
    return [row[-1] for row in rows]


def dot(a,x):
    return sum(c*v for c,v in zip(a,x))


def optimize(C):
    n = len(C[0][0])
    objective = [0]*(n-1)+[1]
    for indices in combinations(range(len(C)),n):
        A,b = zip(*(C[i] for i in indices))
        x = linear(A,b)
        if x is None or any(dot(row,x)>v for row,v in C):
            continue
        y = linear(list(zip(*A)),objective)
        if min(y)<0:
            continue
        return x,dict(zip(indices,y))
    raise ArithmeticError("no basis")


def unpack(a):
    need(type(a) is list and len(a)==2 and all(type(v) is int for v in a) and a[1]>0)
    return F(*a)


def pack(x):
    return [x.numerator,x.denominator]


def evaluate(pool,prices):
    cost = lambda a:sum(p for j,p in enumerate(prices) if a>>j&1)
    return (min(max(map(cost,f)) for f in pool),
            min(cost(tg.union(f)) for f in pool))


def solve(P):
    pool = parse(P)
    cert,top,prices = [],F(0),[]
    for f in pool:
        V,C = problem(pool,f)
        x,y = optimize(C)
        cert.append([[i,pack(v)] for i,v in y.items() if v])
        if x[-1]>top:
            top = x[-1]
            k = lcm(*(v.denominator for v in x))
            prices = [k*(len(V)+1)]*len(P["supports"])
            for j,v in zip(V,x):
                prices[j] = int(k*v)
    return dict(answer=top>1,ratio=pack(top),tariff=prices,dual=cert)


def verify(P,R):
    try:
        pool = parse(P)
        need(type(R) is dict and set(R)=={"answer","ratio","tariff","dual"})
        top = unpack(R["ratio"])
        need(R["answer"] is (top>1))
        prices,cert = R["tariff"],R["dual"]
        need(type(prices) is list and len(prices)==len(P["supports"])
             and all(type(x) is int and x>=0 for x in prices))
        a,s = evaluate(pool,prices)
        need(a>0 and top*a==s and type(cert) is list and len(cert)==len(pool))
        for f,proof in zip(pool,cert):
            V,C = problem(pool,f)
            y = [F(0)]*len(C)
            need(type(proof) is list)
            for i,pair in proof:
                need(type(i) is int and 0<=i<len(C))
                y[i] += unpack(pair)
            need(min(y)>=0)
            A,b = zip(*C)
            need([dot(row,y) for row in zip(*A)]==[0]*len(V)+[1] and dot(b,y)<=top)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="path normalization and nonnegative linear combinations")


def register():
    import sys
    engine.MODULES["tariff_ratio"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_tariff_ratio.py

~~~python
from itertools import product
from random import Random
from fractions import Fraction as F
import engine
import tariff_ratio as tr


def game(n,Q):
    return dict(kind="tariff_ratio",worlds=n,accept=[1<<i for i in range(n)],supports=Q)


def check(P):
    pool = tr.parse(P)
    R = tr.solve(P)
    assert tr.verify(P,R)
    top = tr.unpack(R["ratio"])
    for costs in product(range(3),repeat=len(P["supports"])):
        a,s = tr.evaluate(pool,costs)
        assert s<=a*top
    R["dual"][0].clear()
    assert not tr.verify(P,R)
    return top


if __name__=="__main__":
    tr.register()
    P = game(3,[[3,6],[5,6],[3,5]])
    assert check(P)==2
    assert engine.verify(P,engine.solve(P))
    for k in range(1,5):
        full = (1<<(2*k))-1
        Q = [[3<<(2*i) for i in range(k)]]
        for i in range(k):
            bit = 1<<(2*i)
            Q.append([bit,full^bit])
        assert check(game(2*k,Q))==k
    rng = Random(571)
    tested = 0
    for _ in range(40):
        n = rng.randrange(2,5)
        full = (1<<n)-1
        Q = []
        for i in range(4):
            s = rng.randrange(1,full)
            Q.append([s,full^s])
        P = game(n,Q)
        if tr.recognizes(P):
            check(P)
            tested += 1
    print("Adversarial example, four exact gaps and",tested,"random games passed.")
~~~
