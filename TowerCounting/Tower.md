# Counting over finite-field towers with two Frobenius operators

**Result.** Fix a prime $p$ and a positive integer $L$. In $\mathbb F_{p^{Ln}}$ one can use both absolute Frobenius $T(x)=x^p$ and the moving relative Frobenius $U(x)=x^{p^n}$. For first-order addition, prime-field constants, arbitrary fixed compositions of $T,U$ and nested signed comparisons of tuple counts, the set of positive $n$ satisfying a sentence is effectively ultimately periodic.

This includes quantification restricted to the moving subfields $\mathbb F_{p^{dn}}$ for $d\mid L$, by testing $U^d x=x$, and relative traces by summing powers of $U$. The argument works even when $p$ divides $L$. The proof is informal.

## 1. The central calculation

Let $M$ have $a$ rows and $b$ columns of polynomials in $T,U$ over $\mathbb F_p$. There are an effectively computed integer $s\ge0$ and periodic function $c$ such that
$$\dim_{\mathbb F_p}\ker M(T,U)=sn+c(n)$$
for every $n\ge1$. The exponent of $T$ in a substituted term $T^i U^j$ is $i+nj$. Applying a period argument to each fixed substituted polynomial separately would not give a period uniform in $n$.

Write $R=\mathbb F_p[t]$ and $A=R[u]/(u^L-1)$. View $M$ as a fixed matrix over $A$ and its cokernel $N$ as an $R$-module. Multiplication by $u$ induces an automorphism $S$ of $N$ with $S^L=1$. Expand the matrix in the basis $1,u,\dots,u^{L-1}$ to obtain an ordinary polynomial matrix with $aL$ rows and $bL$ columns. Row and column operations over $R$ diagonalize it. Its nonzero diagonal entries $d_1,\ldots,d_k$ give
$$N\simeq R^{aL-k}\oplus\bigoplus_i R/(d_i)$$
as $R$-modules. The torsion summand $B$ is intrinsic and invariant under $S$. No invariance of a chosen complementary summand is assumed.

### Why specialization computes the desired cokernel

Put $m=Ln$. On $\mathbb F_{p^m}$ the minimum polynomial of absolute Frobenius is $t^m-1$. This polynomial annihilates it, and any nonzero polynomial in Frobenius of degree below $m$ gives a nonzero additive polynomial of degree below $p^m$, which cannot vanish everywhere.

For clarity, the field with this operator is the cyclic $R$-module $R/(t^m-1)$. To see this, present it by $tI-T$ in any vector-space basis. The relations reduce every polynomial vector to a constant vector and preserve its evaluation, so this is an exact presentation. Diagonalize over $R$. The sum of the degrees of the nonzero diagonal entries is the dimension $m$, and their monic least common multiple is the minimum polynomial, also of degree $m$. Thus the nonconstant entries are pairwise coprime and the Chinese remainder identity gives the cyclic module.

Under this description relative Frobenius acts by $t^n$. Since $A/(u-t^n)=R/(t^m-1)$, adding the relations $u=t^n$ in the cokernel presentation identifies the specialized cokernel with $N/(S-t^n)N$.

### Free part and torsion

On $N/B$ the characteristic polynomial of $S$ has coefficients in $\mathbb F_p$. Indeed its roots over an algebraic closure of the fraction field satisfy $z^L=1$, so they are algebraic over $\mathbb F_p$. Their symmetric functions lie in $\mathbb F_p[t]$ and are algebraic over the constants, hence constant. It follows that $S-t^n$ on this free quotient has nonzero determinant of degree $n(aL-k)$. It is injective and its cokernel has that dimension over $\mathbb F_p$ by polynomial diagonalization.

Injectivity on the free quotient implies $(S-t^n)N\cap B=(S-t^n)B$. Thus the specialized cokernel dimension is the sum of the free contribution and $\dim B/(S-t^n)B$. On the $t$-primary part of $B$, the operator $S-t^n$ is invertible since $S$ commutes with the nilpotent $t$. On the remainder, $t$ acts invertibly on a finite set. An effective period for its powers is the least common multiple of the orders of $t$ modulo the $d_i$ after removing all $t$ factors and ignoring units. The primary split is preserved by $S$ since it commutes with $t$. This gives a period for the torsion contribution.

Passing from cokernel to kernel adds $(b-a)Ln$. Hence $s=bL-k$. The program computes the correction on each residue by direct substitution at one positive degree in that residue. It diagonalizes the specialized matrix and uses the gcd-degree kernel formula from Frobenius. The free and torsion argument proves the resulting sequence for all positive $n$.

## 2. From kernels to sentences

The projection algorithm from Frobenius applies unchanged once every kernel has such an exponent. Conjunctions of projected linear systems use independent hidden witnesses. Counting an admissible tuple divides the full kernel size by the hidden-witness kernel size, guarded by solvability of the projected system. Inclusion-exclusion treats Boolean operations. On each common period class the sign of a sum of fixed multiples of $p^{sn+c(n)}$ is eventually that of the highest surviving slope, with an explicit finite initial check. The distinguished coordinate used for constants is fixed under **absolute** Frobenius and required to be nonzero. This keeps the constants in the prime field.

## 3. Examples and interface

The equation $U x-x=1$ has a solution precisely if $p$ divides $L$. Iterating $L$ times proves necessity. For sufficiency, a root in the algebraic closure is fixed by $U^L$ when $L=0\bmod p$, placing it in the desired extension. The kernel of $TU-1$ has dimension $\gcd(n+1,L)$ since $\gcd(n+1,Ln)=\gcd(n+1,L)$. The tests also check the equality of the image of $U-1$ with the relative trace kernel and a multiplicity-sensitive identity for the kernel of $(U-1)(T-1)$.

Install frobenius_logic.py from Frobenius. Call `frobenius_tower.register()` with the standard Engine modules. The kind is frobenius_tower. Use the Frobenius fields prime, degree and formula and add the positive integer height for $L$. The degree field concerns the base extension index $n$. In each lin equation, a variable's coefficient row is now a list of triples $[c,i,j]$ contributing $c T^i U^j$ applied to that variable, with nonnegative $i,j$. The profile and degree certificate use the same convention as Frobenius.

Run `python test_frobenius_tower.py` after extraction. The implementation passed 20 degree spectra and 150 direct matrix-kernel comparisons over binary fields through degree six. Polynomial matrices have dimensions multiplied by the height, and the computed periods may be large.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Tower.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Tower.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## frobenius_tower.py

~~~python
"""Additive towers with absolute and relative Frobenius."""
from math import lcm
import engine
import arithmetic
import frobenius_logic as fl


def encode(row,L,p):
    fl.need(type(row) is list)
    data = {}
    for term in row:
        fl.need(type(term) is list and len(term)==3 and all(type(c) is int for c in term)
                and min(term[1:])>=0)
        c,i,j = term
        e = L*i+j%L
        data[e] = data.get(e,0)+c
    return list(fl.trim([data.get(i,0) for i in range(max(data,default=-1)+1)],p))


def convert(f,L,p):
    if type(f) is bool:
        return f
    fl.need(type(f) is list and f)
    op,*a = f
    if op=="lin":
        fl.need(len(a)==2 and type(a[0]) is list)
        return [op,[encode(row,L,p) for row in a[0]],a[1]]
    if op=="count":
        fl.need(a and all(type(t) is list and len(t)==3 for t in a[1:]))
        return [op,a[0]]+[[c,k,convert(g,L,p)] for c,k,g in a[1:]]
    fl.need(op in ("not","and","or","exists","forall"))
    return [op]+[convert(g,L,p) for g in a]


def lift_matrix(rows,L,p):
    # Multiplication on the free module with basis 1,U,...,U^(L-1).
    return [tuple(fl.trim(a[(i-j)%L::L],p) for a in row for j in range(L))
            for row in rows for i in range(L)]


def specialize(a,L,n,p):
    coeff = {}
    for j,c in enumerate(a):
        if c:
            t = j//L+n*(j%L)
            coeff[t] = coeff.get(t,0)+c
    return fl.trim([coeff.get(i,0) for i in range(max(coeff,default=-1)+1)],p)


def at_degree(rows,cols,L,n,p):
    mod = fl.trim([-1]+[0]*(L*n-1)+[1],p)
    A = [tuple(specialize(a,L,n,p) for a in row) for row in rows]
    return L*n*cols+sum(fl.gcd_degree(d,mod,p)-L*n for d in fl.diagonal(A,p))


class Tower(fl.Elimination):
    def __init__(self,p,L):
        self.L = L
        super().__init__(p)

    def kernel(self,rows,cols):
        L,p = self.L,self.p
        diag = list(fl.diagonal(lift_matrix(rows,L,p),p))
        slope = cols*L-len(diag)
        cycle = lcm(*(len(self.period(d)) for d in diag))
        corrections = [0]*cycle
        for n in range(1,cycle+1):
            corrections[n%cycle] = at_degree(rows,cols,L,n,p)-slope*n
        return slope,tuple(corrections)

    def sentence(self,f):
        g = self.compile(f,1)
        if type(g) is bool or g[0]=="time":
            return g
        scalar = fl.trim([-1]+[0]*(self.L-1)+[1],self.p)
        fixed = fl.pp([(scalar,)],0,1)
        zero = fl.pp([((1,),)],0,1)
        return fl.negate(self.count(0,"=",[(1,1,fl.conj([fixed,fl.negate(zero),g]))]))


def parse(P):
    fl.need(type(P) is dict and P.get("kind")=="frobenius_tower")
    Q = dict(P,kind="frobenius_logic")
    L = Q.pop("height")
    fl.need(type(L) is int and L>0 and fl.recognizes(dict(Q,formula=True))
            and "formula" in Q)
    Q["formula"] = convert(Q["formula"],L,Q["prime"])
    fl.valid(Q["formula"],0)
    return Q["formula"]


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,IndexError,KeyError,ValueError):
        return False


def bounds(P):
    return dict(law="free rank and periodic torsion",prime=P["prime"],height=P["height"])


def degree_problem(C,n):
    if type(n) is int:
        return dict(kind="arithmetic",prefix=[],formula=fl.at(C,n))
    f = fl.degree_formula(C,"n")
    g = ["or",["<",{"n":1},1],f] if n=="all" else ["and",[">=",{"n":1},1],f]
    return dict(kind="arithmetic",prefix=[["forall" if n=="all" else "exists","n"]],formula=g)


def compile_problem(P):
    f = parse(P)
    C = Tower(P["prime"],P["height"]).sentence(f)
    data = dict(prefix=[],tail=[C]) if type(C) is bool else dict(prefix=list(C[1]),tail=list(C[2]))
    return data,degree_problem(C,P["degree"])


def solve(P):
    profile,Q = compile_problem(P)
    r = arithmetic.solve(Q)
    return dict(answer=r["answer"],profile=profile,proof=r)


def verify(P,R):
    try:
        profile,Q = compile_problem(P)
        return (type(R) is dict and set(R)=={"answer","profile","proof"}
                and engine.canonical(R["profile"])==engine.canonical(profile)
                and R["answer"] is R["proof"]["answer"] and arithmetic.verify(Q,R["proof"]))
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["frobenius_tower"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_frobenius_tower.py

~~~python
from math import gcd
from random import Random
import engine
import frobenius_tower as ft
import frobenius_logic as fl


def check(p,L,f,pred):
    P = dict(kind="frobenius_tower",prime=p,height=L,degree="all",formula=f)
    r = ft.solve(P)
    assert ft.verify(P,r)
    pre,tail = r["profile"]["prefix"],r["profile"]["tail"]
    for n in range(1,80):
        assert (pre[n-1] if n<=len(pre) else tail[n%len(tail)])==pred(n),(P,r,n)
    assert r["answer"]==all(map(pred,range(1,80)))
    return P


def brute(rows,L,n):
    m = L*n
    mod = [0,3,7,11,19,37,67][m]
    def square(x):
        y = sum(((x>>i)&1)<<(2*i) for i in range(m))
        while y.bit_length()>m:
            y ^= mod<<(y.bit_length()-1-m)
        return y

    powers = []
    for x in range(1<<m):
        v = [x]
        for _ in range(m-1):
            v.append(square(v[-1]))
        powers.append(v)

    def apply(a,x):
        y = 0
        for j,c in enumerate(a):
            if c:
                y ^= powers[x][(j//L+n*(j%L))%m]
        return y

    return sum(all(apply(a,x)==apply(b,y) for a,b in rows)
               for x in range(1<<m) for y in range(1<<m))


if __name__=="__main__":
    ft.register()
    rel = [[-1,0,0],[1,0,1]]
    mixed = [[-1,0,0],[1,1,1]]
    fixed = ["lin",[rel],0]
    for p,L in [(2,2),(2,3),(2,4),(3,3),(3,2)]:
        check(p,L,["exists",["lin",[rel],1]],lambda n:L%p==0)
        check(p,L,["count",">=",[1,1,["lin",[mixed],0]],[-p**2,0,True]],
              lambda n:gcd(n+1,L)>1)
        trace = [[1,0,j] for j in range(L)]
        image = ["exists",["lin",[[[-1,0,0]],rel],0]]
        zero = ["lin",[trace],0]
        P = check(p,L,["forall",["and",["or",["not",zero],image],["or",zero,["not",image]]]],
                  lambda n:True)
        kernel = [[1,1,1],[-1,1,0],[-1,0,1],[1,0,0]]
        check(p,L,["count","=",[1,1,["lin",[kernel],0]],
                    [-p if L%p==0 else -1,1,fixed]],lambda n:True)
    assert engine.verify(P,engine.solve(P))
    rng = Random(24)
    for L in [2,3]:
        solver = ft.Tower(2,L)
        for _ in range(30):
            rows = tuple(tuple(fl.trim([rng.randrange(2) for i in range(2*L)],2)
                               for _ in range(2)) for _ in range(2))
            slope,cycle = solver.kernel(rows,2)
            for n in range(1,6//L+1):
                assert 2**(slope*n+cycle[n%len(cycle)])==brute(rows,L,n)
    print("20 full tower spectra and 150 direct binary-field matrix comparisons passed.")
~~~
