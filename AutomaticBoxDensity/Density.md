# Natural box density and exact identities across parameters

Let $R(x,y)$ be a relation in the coefficient digit logic, with natural parameter tuple $x$ and hidden tuple $y$ of length $h$. Define
$$D(x)=\lim_{\min_i N_i\to\infty}
\frac{\#\{y:R(x,y),\ 0\le y_i<N_i\}}{\prod_i N_i}.$$
All side lengths may vary independently. A one-dimensional fiber gives ordinary natural density. For the empty hidden tuple use the truth indicator.

**Result.** The algorithm decides if the density exists for every legal $x$. If it fails, the solver returns explicit parameters and two families of aligned cubes with different limiting frequencies. If it holds, the density function has an effectively computed rational linear representation. Consequently the solver finds all rational identities on any supplied polynomial list mixing such densities with ordinary finite fiber counts. It also inherits minimum-price linear reconstruction from the fiber solver. These results have informal proofs.

## 1. Stochastic transitions

Compile the relation intersected with the legal domain to a deterministic automaton reading base-$p$ digits from least significant to most significant. Denote its initial row by $e$, accepting column by $f$, and deterministic transition matrices by $T_{d,r}$ for parameter and hidden digit vectors $d,r$. Write
$$M_d=p^{-h}\sum_r T_{d,r},\qquad P=M_0.$$
For a length-$s$ parameter word representing $x$, put $v=e M_{d_1}\cdots M_{d_s}$. For a nonnegative integer vector $a$, write $f_a$ for the result of multiplying $f$ on the left by the sequence of transition matrices for the digits of $a$ with parameter digits zero. The product in reading order has the least significant digit's matrix on the left. Appending high zeros preserves acceptance, so $f_0=f$.

The proportion of accepted points in the cube
$$\prod_i[a_i p^{s+t},(a_i+1)p^{s+t})$$
is exactly $v P^t f_a$. Indeed the low $s+t$ digits are independent uniform vectors, with the fixed high digits of $a$ remaining. Only finitely many columns $f_a$ exist since each entry is a bit.

## 2. One rational projection for all offsets

Follow the deterministic transition $T_{0,0}$ on the state set. Collect the distinct cycle lengths $r$, let $L$ be their least common multiple, and define
$$U=\prod_r(P^r-I).$$
The limit $G=\lim_{j\to\infty}P^{jL}$ exists and is the projection onto $\ker U$ along $\operatorname{im}U$.

Here is a proof. Powers of a stochastic matrix are bounded in the maximum row-sum norm, so the eigenvalues have modulus at most one. For an eigenvector $w$ of eigenvalue $\lambda$ on the unit circle choose an entry of largest absolute value. Every successor with positive probability has value $\lambda$ times that entry by equality in the triangle inequality. This remains true along the whole all-zero path. Encountering its cycle gives $\lambda^r=1$ for the cycle length $r$. No generalized Jordan chain of length two can occur there, since $Pu=\lambda u+w$ would give $P^m u=\lambda^m u+m\lambda^{m-1}w$, contradicting boundedness. All blocks of smaller modulus tend to zero because their powers are bounded by polynomial factors times geometrically decaying powers, or are eventually zero. On the first space $U$ vanishes and on the second it is invertible. This proves the projection formula, including for reducible chains.

The implementation multiplies scaled integer matrices to form a nonzero scalar multiple of $U$. Choose a column basis $B$ of its image. Since $U$ is invertible there, the unique solution of $UBC=U$ gives $G=I-BC$. This avoids numerical eigenvalues and avoids taking a power of magnitude $L$.

## 3. A test for arbitrary rectangles

For fixed $x$ the required criterion is
$$vGf_a=vGf\quad\text{for every }a.$$

Necessity follows by inclusion-exclusion. If all initial rectangles have limiting density $d$, each cube at fixed offset $a$ and growing side $R$ has limiting frequency $d$. Subtract the prefix counts at the corners, omitting empty rectangles. Each nonempty prefix has volume a fixed multiple of $R^h$, so its error is $o(R^h)$. Taking sides $R=p^{s+jL}$ proves the criterion and identifies $d=vGf$.

For sufficiency, $P^r f_a$ is an average of columns obtained by prepending $r$ hidden digit vectors to $a$. Thus $vGP^r f_a=vGf$ for every $r\ge0$. Separate $t$ into residue classes modulo $L$ to obtain $vP^t f_a\to vGf$ for all offsets. This is uniform in $a$ because the possible bit columns are finite. For any tolerance, choose one sufficiently large side $p^{s+t}$ so every aligned cube of that side has frequency within tolerance. Tile the interior of each growing prefix rectangle by such cubes. The leftover proportion is at most $\sum_i p^{s+t}/N_i$, tending to zero. This proves the claimed full limit.

## 4. Simultaneous decision

Generate reachable parameter rows $v$ by retaining only rows extending a rational basis and expanding those by all possible parameter digits. The resulting span is closed under every $M_d$. For offsets, start with $(f,1)$ and prepend digits to build a basis of augmented columns $(f_a,1)$. The trailing coordinate allows the subtraction of $f$ in the criterion. Each prepending operation is linear on these augmented columns. Testing all pairs of basis elements suffices by bilinearity. Every retained row and column has an actual word, so a failure gives a concrete parameter and offset. The output fields initial_digits and period specify $s$ and $L$, and limits gives the two rational frequencies along sides $p^{s+jL}$ for offsets zero and the reported offset.

If the test succeeds, $(e,(M_d)_d,Gf)$ computes the exact density from any encoding of $x$. Multiply and combine these representations using the tensor and span procedure of the fiber solver. The solver returns an integer-scaled basis of rational identities, a refuting parameter tuple for a failed identity, and rational linear decoding when available.

## Examples

* Let $A(n)$ count odd entries of row $n$ of Pascal's triangle and $D(n)$ be the density of $y$ with $\binom{n+y}n$ odd. The program proves $A(n)D(n)=1$ for all $n$ by the finite span test. Indeed binary expansion of $(1+X)^m$ gives $A(n)=2^{\mathrm{popcount}(n)}$ and oddness requires $y$ to avoid the set bits of $n$. Each such constraint halves the frequency.
* The relation $y_1\le y_2$ approaches density $1/2$ on origin squares but lacks the full box density. An aligned square strictly on one side of the diagonal has limiting frequency zero or one. This explains the offset test.
* A one-dimensional example uses $I=X+I^4$ over $\mathbb F_2$, whose support is $4^j$. The union of the intervals $[4^j,2\cdot4^j)$ gives two distinct prefix limits. Restricting this example to parameters at least ten tests whether the solver locates bad parameter values.

## Interface and checks

Install cartier_logic.py, implicit_logic.py and fiber_basis.py from Cartier, Algebraic and Fibers. Call `box_identities.register()`. Use the fiber_basis fields with kind box_identities and a list modes containing one entry per fiber, either count or density. The Boolean decision requires that all specified counts be finite, all specified densities exist and the proposed identity hold everywhere on the domain. Sample values and decoder entries are rational numerator-denominator pairs. Verification replays the computation.

After extraction run `python test_box_identities.py`. Tests passed the Pascal product identity, a two-variable zero-density relation, both density obstructions and 60 periodic-set comparisons in bases 2, 3 and 5. Matrix elimination is exact and can be costly. The procedure concerns limits for each fixed legal parameter, with no uniform convergence rate claimed across different parameters.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Density.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Density.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## box_identities.py

~~~python
"""Uniform box densities and mixed cardinality identities."""
from collections import Counter,deque
from fractions import Fraction as F
from math import lcm
import engine
import cartier_logic as cl
import fiber_basis as fb


def encode(v):
    return [v.numerator,v.denominator]


def inner(u,v):
    return sum(a*b for a,b in zip(u,v))


def times(A,B):
    cols = list(zip(*B))
    return [[inner(x,y) for y in cols] for x in A]


def mv(A,v):
    return [inner(x,v) for x in A]


def eye(n):
    return [[int(i==j) for j in range(n)] for i in range(n)]


def diff(A,B):
    return [[x-y for x,y in zip(a,b)] for a,b in zip(A,B)]


def cycles(next_zero):
    periods = set()
    for i in range(len(next_zero)):
        seen = {}
        while i not in seen:
            seen[i] = len(seen)
            i = next_zero[i]
        periods.add(len(seen)-seen[i])
    return sorted(periods)


def projection(S,H,periods):
    n = len(S)
    # U is a scalar times the product of P^r-I with P=S/H.
    U = eye(n)
    for r in periods:
        V = U
        for _ in range(r):
            V = times(S,V)
        U = diff(V,[[H**r*x for x in row] for row in U])
    J,_ = fb.coordinates(U,range(n))
    k = len(J)
    if k==0:
        return eye(n)
    B = [[row[j] for j in J] for row in U]
    pivots,R = fb.coordinates([a+b for a,b in zip(times(U,B),U)],range(k))
    if len(pivots)!=k:
        raise ArithmeticError("projection rank mismatch")
    return diff(eye(n),times(B,[r[k:] for r in R[:k]]))


def row_span(M,n,p):
    start = [1]+[0]*(len(M[0])-1)
    todo,basis = deque([(start,(0,)*n,1,0)]),{}
    while todo:
        row,x,scale,length = todo.popleft()
        if not fb.insert(basis,dict(enumerate(row))):
            continue
        yield row,list(x),length
        for d,A in enumerate(M):
            y = tuple(a+scale*b for a,b in zip(x,fb.digits(d,n,p)))
            nxt = fb.move(dict(enumerate(row)),A)
            todo.append(([nxt.get(j,0) for j in range(len(row))],y,scale*p,length+1))


def column_span(T,f,h,p):
    todo,basis = deque([(f,(0,)*h)]),{}
    while todo:
        col,a = todo.popleft()
        if not fb.insert(basis,dict(enumerate(col+[1]))):
            continue
        yield col,list(a)
        for d in range(p**h):
            b = tuple(i+p*j for i,j in zip(fb.digits(d,h,p),a))
            todo.append(([col[row[d]] for row in T],b))


def density(A,p,n,h):
    T,Y = A
    H,N = p**h,len(T)
    f = list(map(int,Y))
    periods = cycles([row[0] for row in T])
    S = [[row[:H].count(j) for j in range(N)] for row in T]
    G = projection(S,H,periods)
    M = [[{j:F(c,H) for j,c in Counter(row[H*d:H*(d+1)]).items()}
          for row in T] for d in range(p**n)]
    out = mv(G,f)
    cols = [(mv(G,col),a) for col,a in column_span(T,f,h,p)]
    for row,x,length in row_span(M,n,p):
        z = inner(row,out)
        for col,a in cols:
            t = inner(row,col)
            if z!=t:
                return None,dict(parameters=x,offset=a,initial_digits=length,
                                 period=lcm(*periods),limits=[encode(z),encode(t)])
    return (M,out),None


def parse(P):
    cl.require(type(P) is dict and P.get("kind")=="box_identities" and "modes" in P)
    Q = dict(P,kind="fiber_basis")
    modes = Q.pop("modes")
    data = fb.parse(Q)
    cl.require(type(modes) is list and len(modes)==len(Q["fibers"])
               and all(x in ("count","density") for x in modes))
    return data


def solve(P):
    compiler,envs,formulas = parse(P)
    p,n = P["prime"],len(envs[0])
    modules = []
    domain = compiler.formula(formulas[0],envs[0])
    modules.append(fb.linear(domain,p,n,0)[0])
    for i,mode in enumerate(P["modes"]):
        env = envs[i+1]
        h = len(env)-n
        T,Y = domain
        lifted = [tuple(j for j in row for _ in range(p**h)) for row in T],Y
        B = compiler.formula(formulas[i+1],env)
        A = cl.combine([lifted,B],n+h,p,all)
        if mode=="density":
            mod,w = density(A,p,n,h)
            if w is not None:
                return dict(answer=False,fiber=i,no_density=w)
        else:
            mod,w = fb.linear(A,p,n,h)
            if w is not None:
                return dict(answer=False,fiber=i,infinite=w)
        modules.append(mod)
    terms = [[j+1 for j in t] if t else [0] for t in P["terms"]]
    rank,samples = fb.span(modules,terms,p,n)
    identities,plan = fb.summarize(samples,P)
    bad = next((x for x,row in samples if inner(row,P["claim"])),None)
    return dict(answer=bad is None,rank=rank,counterexample=bad,identities=identities,
                reconstruction=plan,samples=[[x,list(map(encode,row))] for x,row in samples])


def recognizes(P):
    try:
        parse(P)
        return True
    except (KeyError,ValueError,TypeError,IndexError):
        return False


def bounds(P):
    return dict(law="box density projection",fibers=len(P["fibers"]))


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (KeyError,ValueError,TypeError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["box_identities"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_box_identities.py

~~~python
from fractions import Fraction as F
from random import Random
import box_identities as bi
import engine


def task(mode,f,variables,claim,series=None):
    return dict(kind="box_identities",prime=2,precision=1,parameters=["n"],domain=True,
                series=series or {},fibers=[[variables,f]],modes=[mode],
                terms=[[],[0]],claim=claim,prices=[0,1])


def check(P):
    r = bi.solve(P)
    assert bi.verify(P,r) and not bi.verify(P,dict(r,answer=not r["answer"]))
    return r


if __name__=="__main__":
    bi.register()
    B = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])
    P = task("density",["coef","B",["n","y"],[1]],["y"],[-1,1],{"B":B})
    P["fibers"].append([["i","j"],["and",["eq",{"i":1,"j":1,"n":-1},0],
                           ["coef","B",["i","j"],[1]]]])
    P["modes"].append("count")
    P["terms"][1] = [0,1]
    assert check(P)["answer"] and engine.verify(P,engine.solve(P))
    assert check(task("density",["coef","B",["y","z"],[1]],["y","z"],[0,1],{"B":B}))["answer"]
    relation = ["le",{"y":1,"z":-1},0]
    r = check(task("density",relation,["y","z"],[0,1]))
    assert "no_density" in r
    x,y = r["no_density"]["offset"]
    assert x!=y
    a,b = r["no_density"]["limits"]
    assert F(*a)==F(1,2) and F(*b)==int(x<y)
    I = dict(arity=1,equations=[[[1,0,1],[-1,1,0],[-1,0,4]]],
             num=[[1,0,1]],den=[[1,0,0]])
    band = ["exists","s",["and",["coef","I",["s"],[1]],["le",{"s":1,"y":-1},0],
                                   ["le",{"y":1,"s":-2},-1]]]
    r = check(task("density",["and",["le",{"n":-1},-10],band],["y"],[0,1],{"I":I}))
    assert r["no_density"]["parameters"][0]>=10
    assert r["no_density"]["limits"][0]!=r["no_density"]["limits"][1]
    rng = Random(998)
    for _ in range(60):
        m = rng.randrange(1,13)
        subset = [i for i in range(m) if rng.randrange(2)]
        f = ["exists","q",["or",False]+[["eq",{"y":1,"q":-m},i] for i in subset]]
        P = task("density",f,["y"],[-len(subset),m])
        P["prime"] = rng.choice([2,3,5])
        assert bi.solve(P)["answer"]
    print("Pascal density product, zero density, two obstructions and 60 periodic cases passed.")
~~~
