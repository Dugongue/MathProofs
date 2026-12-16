# Identifying the minimal realization and square energy of a hidden real word series

Let a real weighted automaton have $n\ge1$ states, row $\alpha$, column $\beta$ and transition matrices $M_a$ indexed by a finite alphabet. The series on finite words is
$$
f(w)=\alpha M_{w_1}\cdots M_{w_k}\beta.
$$
The empty product is identity. Every entry may depend polynomially on hidden real parameters. Given semialgebraic legality and priced questions, determine the exact minimum worst-case price to identify simultaneously

* the shortest length of a word with nonzero value, or absence of one,
* the minimum real linear realization dimension, allowing zero,
* for each requested real polynomial scale $r$ and threshold $b$, whether
$$
\sum_w r^{2|w|} f(w)^2
$$
diverges, is below $b$, equals $b$, or exceeds $b$ while finite.

The method uses finite matrices and polynomial sign tests. A silent unstable state may produce a denominator zero even inside the interval of convergence. Removing such spurious poles is essential, including at the evaluation point itself.

## A rank calculation without listing words

For a fixed parameter setting let $A$ stack the rows $\alpha M_u$ with $|u|<n$, and $B$ collect the columns $M_v\beta$ with $|v|<n$. These rows and columns already span those for arbitrary words. Indeed once a length bound stops increasing a span, the span is stable under all one-letter extensions. Starting at dimension one if the initial vector is nonzero, at most $n-1$ strict increases are possible. A zero vector gives zero span from the outset.

Consequently some nonzero coefficient occurs before length $n$ if one occurs at all. Also $AB$ has the rank of the infinite Hankel matrix $(f(uv))_{u,v}$, since the remaining rows and columns are linear combinations of these. Every realization of dimension $k$ factors the Hankel matrix through dimension $k$, hence $k$ is at least this rank. For the reverse inequality use the space of functions $v\mapsto f(uv)$ spanned as $u$ varies. Its dimension is the rank, the empty prefix gives the initial function, and extension by $a$ acts by $g(v)\mapsto g(av)$. The output evaluates at the empty word. This realizes the claimed dimension.

Write
$$
K=\sum_a M_a\otimes M_a,\qquad u=\alpha\otimes\alpha,\qquad v=\beta\otimes\beta.
$$
The sum of squares of coefficients at length $j$ is $uK^jv$ by expansion. Reshape the pair-indexed entries of $\sum_{j<n}uK^j$ into $P=A^{\mathsf T}A$ and those of $\sum_{j<n}K^jv$ into $Q=BB^{\mathsf T}$. With $H=AB$,
$$
\det(I+tPQ)=\det(I+tHH^{\mathsf T}).
$$
This follows from $\det(I+XY)=\det(I+YX)$, obtained by eliminating either diagonal identity block in the block matrix with off-diagonal blocks $X,-Y$. Since $HH^{\mathsf T}$ is positive semidefinite and has the same rank as $H$ by the squared norm identity, the degree in $t$ gives the rank. The code computes it using only the $n$-dimensional determinant on the left.

## A cancellation-sensitive summability test

The ordinary series of level energies is
$$
G(t)=\sum_{j\ge0}(uK^jv)t^j=u(I-tK)^{-1}v=\frac{N(t)}{D(t)},
$$
with $D=\det(I-tK)$ and $N=\det(I-tK+vu)-D$. The rank-one determinant formula follows by factoring out $I-tK$ and applying the block identity above. Both polynomial degrees are at most $n^2$, and $D(0)=1$.

At a real $t$ there is no pole exactly when, for every $0\le j\le n^2$,
$$
D(t)=\cdots=D^{(j)}(t)=0\quad\Longrightarrow\quad N^{(j)}(t)=0.
$$
These tests compare the orders of vanishing after parameter specialization. Require this implication for all $t$ in $0<t\le s=r^2$ by one real universal quantifier.

Here is why positive real poles suffice. For a rational power series with nonnegative coefficients $a_j$, a finite radius $R$ must be a singularity on the positive real axis. Indeed if the rational function were regular there, all derivatives as $t$ increases to $R$ would tend to their finite values at $R$. Nonnegative termwise differentiation inside the radius and monotone limits then give
$$
\frac{G^{(k)}(R)}{k!}=\sum_{j\ge k}\binom jk a_j R^{j-k}.
$$
For some small $\delta>0$ the Taylor series about $R$ converges at $R+\delta$. Summing the displayed identity with weights $\delta^k$ and interchanging the nonnegative sums gives $\sum_j a_j(R+\delta)^j<\infty$, a contradiction. At a true pole $R$ the approaching values are unbounded, so the series diverges even at $R$. A pole cannot lie inside the radius by the power series identity. Thus the universal test is exact, including an infinite radius and the boundary case.

If finite, take the first $j$ with $D^{(j)}(s)\ne0$. The energy is $N^{(j)}(s)/D^{(j)}(s)$ by cancellation. Compare with $b$ using the sign of
$$
(N^{(j)}(s)-bD^{(j)}(s))D^{(j)}(s).
$$
All the calculations remain polynomial sign tests when $r$ and $b$ are themselves parameter polynomials.

## From parameters to an observation strategy

The real sign solver of **RealCharts.md** computes every realized simultaneous outcome, eliminating the extra pole variable. Each legal chart row receives the rank, first length and list of energy labels. Apply the finite planning routine of **Arrangement.md** to these labels and the question bits. Two different answers with the same bits certify impossibility. Otherwise the returned price is the minimum worst-case price and the tree identifies the label.

As an example, take one letter with transition $a$, initial and final scalars one, scale one and threshold two. The categories are separated by $a^2=1$ and $2a^2=1$. Ask $2a^2\le1$ for cost one. On the positive branch, equality at cost three distinguishes the two low categories. On the negative branch, $a^2\ge1$ at cost two detects divergence. The worst price is four. With these questions the cost-three equality test is needed to distinguish equality from values below, and equality also has to be distinguished from the values above by another test. This gives the matching lower bound.

## Interface

Place the listings with **Arrangement.md**, **RealCharts.md** and dependencies. Register using hankel.install(). A task supplies free parameter names, legality, questions with positive integer prices, a nonnegative budget, the initial row and final column as lists, letter matrices as lists of rows, and pairs of scale and threshold expressions. The real expressions use integer coefficients. The returned model, when scales are requested, stores numerator and denominator as exponent-vector and coefficient pairs in parameter order followed by $t$.

Run test_hankel.py with assertions enabled. It compares 90 explicit finite Hankel blocks, 25 nilpotent energy examples, cancellation at an invisible pole, a genuine boundary pole, zero series and the priced example. Verification reruns the exact construction. The transfer matrix has $n^2$ indices and symbolic determinants and real sign charts can be expensive.

## hankel.py

```python
"""Minimal state dimension and square summability of real weighted automata."""
from functools import lru_cache
from itertools import product
import real_charts as r
import arrangement as arr
import engine

need = r.need


def parse(p):
    need(type(p) is dict and set(p)=={"kind","free","legal","questions","budget",
         "initial","final","letters","scales"} and p["kind"]=="hankel")
    u,v,T = p["initial"],p["final"],p["letters"]
    need(type(u) is list and u and type(v) is list and len(v)==len(u) and type(T) is list)
    n = len(u)
    entries = u+v
    for A in T:
        need(type(A) is list and len(A)==n)
        for row in A:
            need(type(row) is list and len(row)==n)
            entries += row
    need(type(p["scales"]) is list)
    for row in p["scales"]:
        need(type(row) is list and len(row)==2)
        entries += row
    q = p["questions"]
    need(type(q) is dict and type(p["budget"]) is int and p["budget"]>=0)
    for x,w in q.items():
        need(type(x) is str and x and type(w) is list and len(w)==2 and type(w[1]) is int and w[1]>0)
    names = sorted(q)
    tests = [p["legal"]]+[q[x][0] for x in names]
    r.parse(p["free"],[],tests+[["=",x,0] for x in entries])
    return n,names,[q[x][1] for x in names],tests


def recognizes(p):
    try:
        parse(p)
        return True
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    return dict(law="Hankel and energy",states=len(p["initial"]),alphabet=len(p["letters"]))


def total(seq):
    return r.pack(t for x in seq for t in x)


def sub(x,y):
    return r.add(x,r.scale(y,-1))


def det(A,one):
    n = len(A)
    @lru_cache(None)
    def go(columns):
        if not columns:
            return one
        i = n-len(columns)
        return total(r.scale(r.mul(A[i][j],go(columns[:k]+columns[k+1:])),(-1)**k)
                     for k,j in enumerate(columns) if A[i][j])
    return go(tuple(range(n)))


def power(x,k,one):
    v = one
    while k:
        if k%2:
            v = r.mul(v,x)
        k //= 2
        if k:
            x = r.mul(x,x)
    return v


def build(p):
    n,names,costs,tests = parse(p)
    t = "@"
    while t in p["free"]:
        t += "_"
    variables = p["free"]+[t]
    one = (((0,)*len(variables),1),)
    def poly(x):
        if type(x) is int:
            return r.scale(one,x)
        if type(x) is str:
            return ((tuple(int(a==x) for a in variables),1),)
        if x[0]=="pow":
            return power(poly(x[1]),x[2],one)
        if x[0]=="-":
            return sub(poly(x[1]),poly(x[2]))
        a = poly(x[1])
        for y in x[2:]:
            a = (r.add if x[0]=="+" else r.mul)(a,poly(y))
        return a
    def rel(op,x):
        return [op,["+",0,*[["*",v,*[["pow",a,k] for a,k in zip(variables,e) if k]]
                             for e,v in x]],0]
    def at(x,s):
        return total(r.mul(((e[:-1]+(0,),v),),power(s,e[-1],one)) for e,v in x)
    def derivative(x):
        return r.pack((e[:-1]+(e[-1]-1,),v*e[-1]) for e,v in x if e[-1])
    def strip(x):
        return [r.pack((e[:-1]+(0,),v) for e,v in x if e[-1]==j) for j in range(n+1)]
    u,v = [list(map(poly,p[k])) for k in ("initial","final")]
    A = [[list(map(poly,row)) for row in B] for B in p["letters"]]
    pairs = list(product(range(n),repeat=2))
    K = [[total(r.mul(B[i][a],B[j][b]) for B in A) for a,b in pairs] for i,j in pairs]
    alpha = [r.mul(u[i],u[j]) for i,j in pairs]
    beta = [r.mul(v[i],v[j]) for i,j in pairs]
    N = n*n
    left,right = alpha,beta
    P,Q = [()]*N,[()]*N
    for k in range(n):
        tests.append(rel("!=",total(r.mul(a,b) for a,b in zip(left,beta))))
        P,Q = [r.add(a,b) for a,b in zip(P,left)],[r.add(a,b) for a,b in zip(Q,right)]
        left = [total(r.mul(x,y) for x,y in zip(left,col)) for col in zip(*K)]
        right = [total(r.mul(x,y) for x,y in zip(row,right)) for row in K]
    x = poly(t)
    PQ = [[total(r.mul(P[i*n+h],Q[h*n+j]) for h in range(n)) for j in range(n)]
          for i in range(n)]
    H = [[r.add(one if i==j else (),r.mul(x,z)) for j,z in enumerate(row)]
         for i,row in enumerate(PQ)]
    tests += [rel("!=",z) for z in strip(det(H,one))]
    models = {}
    if p["scales"]:
        L = [[sub(one if i==j else (),r.mul(x,z)) for j,z in enumerate(row)]
             for i,row in enumerate(K)]
        J = [[r.add(z,r.mul(beta[i],alpha[j])) for j,z in enumerate(row)]
             for i,row in enumerate(L)]
        D = det(L,one)
        R = sub(det(J,one),D)
        models = dict(numerator=r.encode([R])[0],denominator=r.encode([D])[0])
        derivatives = []
        for _ in range(N+1):
            derivatives.append((D,R))
            D,R = derivative(D),derivative(R)
        regular = ["and"]
        prior = []
        for d,f in derivatives:
            prior.append(rel("!=",d))
            regular.append(["or",*prior,rel("=",f)])
        for radius,target in p["scales"]:
            s = power(poly(radius),2,one)
            tests.append(["or",rel("<=",x),rel(">",sub(x,s)),regular])
            earlier = []
            below,equal = ["or"],["or"]
            for d,f in derivatives:
                y = at(d,s)
                diff = sub(at(f,s),r.mul(poly(target),y))
                below.append(["and",*earlier,rel("<",r.mul(diff,y))])
                equal.append(["and",*earlier,rel("!=",y),rel("=",diff)])
                earlier.append(rel("=",y))
            tests.extend([below,equal])
    chart = r.eliminate(p["free"],[["forall",t]],tests)
    rows = []
    for j,w in enumerate(chart["values"]):
        if not w[0]:
            continue
        i = 1+len(names)
        first = next((k for k,z in enumerate(w[i:i+n]) if z),None)
        i += n
        rank = max(k for k,z in enumerate(w[i:i+n+1]) if z)
        i += n+1
        labels = []
        for a,b,c in zip(w[i::3],w[i+1::3],w[i+2::3]):
            labels.append("diverges" if not a else "<" if b else "=" if c else ">")
        rows.append(dict(row=j,bits=w[1:1+len(names)],answer=dict(first=first,rank=rank,energy=labels)))
    return dict(chart=chart,rows=rows,model=models,**arr.plan(names,costs,rows,p["budget"]))


def solve(p):
    return build(p) if recognizes(p) else None


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["hankel"] = sys.modules[__name__]
```

## test_hankel.py

```python
from itertools import product
from random import Random
import engine
import quivers
import hankel as h


def task(u,A,v,scales=None):
    return dict(kind="hankel",free=[],legal=True,questions={},budget=0,initial=u,letters=A,
                final=v,scales=scales or [])


def examples():
    t = task([1,0],[[[0,0],[0,1]]],[1,0],[[1,1],[2,1]])
    assert h.solve(t)["values"][0]==dict(first=0,rank=1,energy=["=","="])
    t = task([1,0],[[[1,1],[0,1]]],[0,1],[[0,0],[1,0],[2,5]])
    assert h.solve(t)["values"][0]==dict(first=1,rank=2,energy=["=","diverges","diverges"])
    t = task([1],[[[1]],[[1]]],[1],[[1,1]])
    assert h.solve(t)["values"][0]["energy"]==["diverges"]
    t = task([0],[[[2]]],[1],[[1,1],[0,0],[2,-1]])
    assert h.solve(t)["values"][0]==dict(first=None,rank=0,energy=["<","=",">"])
    t = task([1],[[["a"]]],[1],[[1,2]])
    t["free"] = ["a"]
    assert "conflict" in h.solve(t)
    v = ["pow","a",2]
    w = ["*",2,v]
    t.update(questions={"outside":[[">=",v,1],2],"small":[["<=",w,1],1],
                        "edge":[["=",w,1],3]},budget=4)
    h.install()
    z = engine.solve(t)
    assert z["answer"] and z["evidence"]["test"]["price"]==4 and engine.verify(t,z)
    z["evidence"]["test"]["price"] = 3
    assert not engine.verify(t,z)


def brute():
    rng = Random(814)
    for i in range(90):
        n = rng.randrange(1,5)
        vec = lambda:[rng.randrange(-2,3) for j in range(n)]
        u,v = vec(),vec()
        A = [[vec() for j in range(n)] for k in range(2)]
        def value(w):
            z = u
            for x in w:
                z = [sum(a*b for a,b in zip(z,col)) for col in zip(*A[x])]
            return sum(a*b for a,b in zip(z,v))
        words = [w for j in range(n) for w in product(range(2),repeat=j)]
        first = next((len(w) for w in words if value(w)),None)
        matrix = [{j:c for j,y in enumerate(words) if (c:=value(x+y))} for x in words]
        rank = len(matrix)-len(quivers.Field().null(matrix))
        assert h.solve(task(u,A,v))["values"][0]==dict(first=first,rank=rank,energy=[])
    return 90


def nilpotent():
    for x,y in product(range(-2,3),repeat=2):
        matrices = [[[0,x],[0,0]],[[0,y],[0,0]]]
        s = 1+4*(x*x+y*y)
        p = task([1,0],matrices,[1,1],[[2,s],[2,s-1],[2,s+1]])
        assert h.solve(p)["values"][0]["energy"]==["=",">","<"]


if __name__=="__main__":
    examples()
    nilpotent()
    print("Cancellation, boundary, 25 nilpotent energies and prices passed")
    print(brute(),"direct Hankel comparisons")
```
