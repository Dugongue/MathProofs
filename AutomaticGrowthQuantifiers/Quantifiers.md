# Quantifying growth, sparsity and modular counts

**Result.** In the digit logic of multivariate rational coefficients modulo a prime power, allow the following extra predicates on tuples $y$ satisfying any inner formula $R(x,y)$. The tuple $x$ remains free. The operators can be nested in any order among ordinary Boolean operations and quantifiers.

* **infinite** asks if the fiber has infinitely many tuples.
* **countmod** requires a finite fiber whose size lies in a supplied set of residues modulo an arbitrary positive integer. That modulus need not be a power of the digit base.
* **summable** tests convergence of $\sum_{y:R(x,y)}(1+\|y\|_\infty)^{-a/b}$ for any positive integers $a,b$, including the exact boundary of convergence.
* **sparse** tests whether the fiber has zero natural density over boxes with independently growing side lengths. For this language the condition also gives vanishing upper density uniformly over all translations of those boxes.

Each operator compiles to a deterministic digit automaton. Any resulting predicate on a nonempty free tuple can in turn be exported as a polynomial equation system over the prime field for use by the implicit-series compiler. The proofs here are informal.

## 1. Synchronous digits and the hidden prefix

Suppose the inner deterministic machine reads digits in base $p$, from least to most significant, and accepts every encoding of a satisfying tuple, including arbitrary high zero padding. For an input word representing $x$, run the machine over all choices of the corresponding low digits of $y$. Keep the set of reachable states, including multiplicities modulo $m$ when a modular count is requested. These data take only finitely many values. A reachable state is retained even when its multiplicity becomes zero modulo $m$.

After this prefix the parameter digits are all zero. Let $S_{ij}$ count hidden digit vectors sending state $i$ to state $j$ with zero parameter digit. Write $f$ for the accepting bit column, $h$ for the number of hidden coordinates and $N$ for the number of machine states. For fixed low hidden digits ending in state $i$, the number of completions with $t$ more digits is $c_i(t)=(S^t f)_i$. This is nondecreasing since high zero padding preserves acceptance. All machine states are reachable by construction.

For infinitude, flag states admitting $N$ further digit vectors and then one **nonzero** digit vector reaching acceptance. A repeated state within the first $N$ steps gives a cycle that can be pumped to place that nonzero digit arbitrarily far out. To see the converse from a given state, take an accepted completion ending in a nonzero digit beyond position $N$. Its path before that final digit is at least $N$ steps long. The last $N$ steps before the final digit start at a possibly different state. Equivalently, arbitrarily long such paths suffice.

One subtlety is that a fixed starting state need not admit every large path length. For the fixed-prefix test we therefore use reachability of the flagged states by **any** number of zero-parameter steps. If none is reachable, all completions fit into $N$ more digits. In that case the dot product of the modular prefix multiplicities with $S^N f$ gives the desired count modulo $m$. An infinite fiber fails the finite-count predicate independently of this residue.

## 2. Exact convergence tests

For a fixed low prefix and hidden dimension $h>0$, the reciprocal-power series converges exactly when
$$\sum_{t\ge0} p^{-at/b}c_i(t)<\infty.$$
Indeed a hidden suffix $z$ contributes in every box $[0,p^t)^h$ containing it. Its accumulated geometric tail is within positive constant factors of $(1+\|z\|_\infty)^{-a/b}$. Restoring a fixed low prefix multiplies norms up to constants and does not affect convergence. By monotonicity of $c_i$ it suffices to sum the terms with $t$ divisible by $b$. Set $B=S^b$ and $s=p^a$. The question is now finiteness of component $i$ of $\sum_{j\ge0}(B/s)^j f$.

Restrict to states reachable from $i$ by positive entries of $B$ that can in turn reach an accepting state. Unproductive states contribute zero. If the restriction is empty, convergence holds. Otherwise solve
$$(sI-B)v=f$$
on the restriction by rational elimination. Convergence is equivalent to nonsingularity and a nonnegative solution.

A nonnegative solution bounds every partial sum by $sv$, by iterating $sv=f+(B/s)sv$. Conversely, convergence from $i$ forces convergence at each reachable state by following any path of positive weight. Every retained destination has a fixed positive-weight path to acceptance. Appending that path bounds the series of each individual transition entry by a constant times an accepting series. Thus the entire matrix series converges, giving an inverse for $I-B/s$ by telescoping. This proves the test without approximating spectral radii. A fiber is summable precisely when every reached prefix state passes.

## 3. Why sparsity gives uniform control

Set $a=h,b=1$. Then $P=S/p^h$ is stochastic. If natural box density is zero, in particular the proportions on the expanding origin cubes of side $p^t$ tend to zero. For fixed parameter digits every reached prefix state therefore has $(P^t f)_i\to0$ by nonnegativity. The same holds at all states accessible by zero-parameter steps.

Call a state productive when it can reach acceptance by such steps. For each productive destination append a fixed path to acceptance. The probability of being at that destination after $t$ steps is bounded by a constant times an acceptance probability a fixed number of steps later. Thus from every accessible state the probability of still being productive tends to zero. Finiteness gives a common block length after which this probability is at most one half. Once unproductive a state stays unproductive. Iterating the estimate yields geometric decay and hence convergence at exponent $h$.

Conversely convergence gives vanishing acceptance probabilities. The same productivity argument gives geometric decay. In an aligned cube of side $p^t$ with arbitrary fixed high digits, only productive states after the low digits can contribute to acceptance. Thus the bound is uniform over all aligned cubes, for each fixed parameter tuple. Tiling an arbitrarily translated box by aligned cubes of one sufficiently large side and discarding boundary strips proves uniform vanishing as the shortest side grows. In particular the sparse test is exactly the summability test at $h$.

## 4. Returning to polynomial systems

For a predicate on $n>0$ variables, let $A_i$ be the formal series over $\mathbb F_p$ whose coefficient at a tuple is its acceptance bit from state $i$. Write $\delta(i,r)$ for the digit transition. Then
$$A_i=\sum_r X^r A_{\delta(i,r)}^p$$
by splitting the index into low digit vector $r$ and remaining index, and using Frobenius. The constant term is $f_i$. Translate each unknown by this constant to get a system with zero constant solution and identity Jacobian, since derivatives of $p$th powers vanish. The function implicit exports precisely this system and the initial state's observable. It describes the Boolean predicate in the prime field even if the original coefficient predicates used higher precision.

## 5. Examples and interface

The set of pairs $(i,j)$ with $\binom{i+j}i$ odd has exactly $3^t$ members in $[0,2^t)^2$ because the binary supports are disjoint. The tests reject convergence at $3/2$ and accept it at $8/5$, reflecting $2^3<3^2$ and $2^8>3^5$. The set is sparse but every fixed first-coordinate section has positive density. Another test counts the odd entries in row $n$ modulo 3. The count is $2^{\mathrm{popcount}(n)}$, so residue one gives the even-weight predicate. The implementation exports this predicate to an implicit system and verifies its behavior at odd indices by a separate quantified calculation.

Install cartier_logic.py and fiber_basis.py from Cartier and Fibers, plus implicit_logic.py from Algebraic for the export test. Call `automatic_quantifiers.register()`. Use the cartier_logic fields with kind automatic_quantifiers. Each new operator binds a nonempty list of fresh names. The forms are ["infinite", names, formula], ["sparse", names, formula], ["countmod", names, modulus, residues, formula] and ["summable", names, numerator, denominator, formula]. The verifier replays the computation. After extraction run `python test_automatic_quantifiers.py`. The tests passed the growth thresholds, nested examples, implicit export and 160 finite checks. Large exponents or moduli can produce large matrices or state spaces.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Quantifiers.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Quantifiers.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## automatic_quantifiers.py

~~~python
"""Counting, sparsity and reciprocal-power summability quantifiers."""
from itertools import product
import cartier_logic as cl
import fiber_basis as fb
import engine


def matmul(A,B):
    cols = list(zip(*B))
    return [[sum(x*y for x,y in zip(r,c)) for c in cols] for r in A]


def matrix_power(A,k):
    out = [[int(i==j) for j in range(len(A))] for i in range(len(A))]
    while k:
        if k&1:
            out = matmul(out,A)
        k >>= 1
        if k:
            A = matmul(A,A)
    return out


def finite_test(B,scale,f,i):
    # Restrict to reachable states with a path to some nonzero terminal.
    def closure(T,seeds):
        S = set(seeds)
        todo = list(S)
        while todo:
            j = todo.pop()
            for k,c in enumerate(T[j]):
                if c and k not in S:
                    S.add(k)
                    todo.append(k)
        return S

    states = sorted(closure(B,[i]) & closure(list(zip(*B)),[j for j,c in enumerate(f) if c]))
    if not states:
        return True
    M = [[scale*int(j==k)-B[j][k] for k in states]+[int(f[j])] for j in states]
    pivots,R = fb.coordinates(M,range(len(states)))
    return len(pivots)==len(states) and all(r[-1]>=0 for r in R)


def property_states(A,p,h,op,data):
    T,Y = A
    H,N = p**h,len(T)
    if op in ("sparse","summable"):
        a,b = (h,1) if op=="sparse" else data
        S = [[row[:H].count(j) for j in range(N)] for row in T]
        B = matrix_power(S,b)
        return [not finite_test(B,p**a,Y,i) for i in range(N)],None
    bad = [any(Y[j] for j in row[1:H]) for row in T]
    terminal = list(map(int,Y))
    for _ in T:
        bad = [any(bad[j] for j in row[:H]) for row in T]
        terminal = [sum(terminal[j] for j in row[:H]) for row in T]
    for _ in T:
        larger = [flag or any(bad[j] for j in row[:H]) for flag,row in zip(bad,T)]
        if larger==bad:
            break
        bad = larger
    return bad,terminal


def quantify(A,p,h,op,data):
    T,Y = A
    H = p**h
    bad,terminal = property_states(A,p,h,op,data)
    alphabet = range(len(T[0])//H)

    def step(s,d):
        nxt = {}
        for i,c in s:
            for j in T[i][d*H:d*H+H]:
                nxt[j] = (nxt.get(j,0)+c)%data[0] if op=="countmod" else 1
        # Retain reachable states even when the multiplicity is zero modulo m.
        return tuple(sorted(nxt.items()))

    def output(s):
        fail = any(bad[i] for i,_ in s)
        if op=="infinite":
            return fail
        if op=="countmod":
            return not fail and sum(terminal[i]*c for i,c in s)%data[0] in data[1]
        return not fail

    return cl.build(((0,1),),alphabet,step,output)


class Compiler(cl.Compiler):
    def formula(self,f,env=(),check=False):
        if type(f) is not list or not f or f[0] not in (
                "countmod","infinite","sparse","summable"):
            return super().formula(f,env,check)
        op = f[0]
        cl.require(len(f)==(5 if op in ("summable","countmod") else 3))
        names,data = f[1],f[2:-1]
        cl.require(type(names) is list and names and all(map(cl.name,names))
                   and len(set(names))==len(names) and not set(names)&set(env))
        if op=="summable":
            cl.require(all(cl.nat(u) and u>0 for u in data))
        if op=="countmod":
            cl.require(cl.nat(data[0]) and data[0]>0 and type(data[1]) is list
                       and all(cl.nat(u) and u<data[0] for u in data[1]))
        A = self.formula(f[-1],env+tuple(names),check)
        if not check:
            R = quantify(A,self.p,len(names),op,data)
            self.sizes.append([op,len(R[0])])
            return R


def implicit(A,p,n):
    """Export a predicate on n coordinates as an algebraic series over F_p."""
    T,Y = A
    d = len(T)
    cl.require(n>0 and all(len(row)==p**n for row in T))
    z = [0]*(n+d)
    eqs = []
    for i,row in enumerate(T):
        lin = z.copy()
        lin[n+i] = 1
        poly = [[1]+lin,[int(Y[i])]+z]
        for r,j in zip(product(range(p),repeat=n),row):
            v = list(r)+[0]*d
            if Y[j]:
                poly.append([-1]+v)
            v[n+j] = p
            poly.append([-1]+v)
        eqs.append(poly)
    return dict(arity=n,equations=eqs,num=[[int(Y[0])]+z,[1]+[0]*n+[1]+[0]*(d-1)],
                den=[[1]+z])


def parse(P):
    cl.require(type(P) is dict and set(P)=={"kind","prime","precision","series","formula"}
               and P["kind"]=="automatic_quantifiers")
    C = Compiler(P["prime"],P["precision"],P["series"])
    C.formula(P["formula"],check=True)
    return C


def solve(P):
    C = parse(P)
    T,Y = C.formula(P["formula"])
    return dict(answer=Y[0],states=C.sizes)


def recognizes(P):
    try:
        parse(P)
        return True
    except (KeyError,TypeError,ValueError,IndexError):
        return False


def bounds(P):
    return dict(law="automatic fiber quantifiers",prime=P["prime"])


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (KeyError,TypeError,ValueError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["automatic_quantifiers"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_automatic_quantifiers.py

~~~python
from random import Random
import automatic_quantifiers as aq
import implicit_logic as il
import engine


B = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])


def check(f,expected,p=2):
    P = dict(kind="automatic_quantifiers",prime=p,precision=1,series={"B":B},formula=f)
    r = aq.solve(P)
    assert r["answer"]==expected and aq.verify(P,r)
    return P


def mod3(n):
    return ["countmod",["i","j"],3,[1],["and",["eq",{"i":1,"j":1,n:-1},0],
                                             ["coef","B",["i","j"],[1]]]]


if __name__=="__main__":
    aq.register()
    A = ["coef","B",["i","j"],[1]]
    check(["summable",["i","j"],3,2,A],False)
    P = check(["summable",["i","j"],8,5,A],True)
    assert engine.verify(P,engine.solve(P))
    check(["sparse",["i","j"],A],True)
    check(["forall","i",["not",["sparse",["j"],A]]],True)
    check(["infinite",["i"],["summable",["j"],1,1,A]],False)
    check(["infinite",["i"],["summable",["j"],2,1,A]],True)
    check(["countmod",["i"],1,[0],True],False)
    power = ["exists","u",["and",["eq",{"y":1,"u":-1},1],["forall","a",["forall","b",
            ["or",["not",["eq",{"u":1,"a":-1,"b":-1},0]],["coef","B",["a","b"],[1]]]]]]]
    for r in (1,2):
        stride = ["and",power,["exists","z",["eq",{"y":1,"z":-3},r]]]
        check(["infinite",["y"],stride],True)
        check(["countmod",["y"],1,[0],stride],False)
    for bit in [0,1]:
        check(["forall","n",["forall","m",["or",["not",["eq",{"n":2,"m":-1},-bit]],
              ["iff",mod3("m"),mod3("n") if not bit else ["not",mod3("n")]]]]],True)
    # Export the count predicate to an implicit equation system and test again.
    C = aq.Compiler(2,1,{"B":B})
    machine = C.formula(mod3("n"),("n",))
    exported = aq.implicit(machine,2,1)
    P = dict(kind="implicit_logic",prime=2,precision=1,series={"T":exported},
             formula=["forall","n",["forall","m",["or",["not",["eq",{"n":2,"m":-1},-1]],
                       ["iff",["coef","T",["m"],[1]],["coef","T",["n"],[0]]]]]])
    assert il.Implicit.solve(P)["answer"]
    rng = Random(47)
    for _ in range(80):
        n,m = rng.randrange(26),rng.randrange(1,7)
        d = rng.randrange(m)
        p = rng.choice([2,3,5])
        check(["countmod",["i"],m,[d],["le",{"i":1},n-1]],n%m==d,p)
        check(["summable",["i"],1,2,["le",{"i":1},n-1]],True,p)
    print("Pascal growth thresholds, nested quantifiers, implicit export and 160 comparisons passed.")
~~~
