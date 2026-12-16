# Counting with Frobenius over every finite extension

**Result.** Fix a prime $p$. Interpret a sentence over each field $\mathbb F_{p^n}$ for $n\ge1$. The language permits addition, prime-field constants, arbitrary fixed iterates of Frobenius, Boolean operations, element quantifiers and nested signed comparisons between tuple counts. The set of extension degrees making the sentence true is effectively ultimately periodic. The program computes the entire profile and sends any requested universal or existential degree decision to the Engine arithmetic solver.

The proof is informal. Multiplication of two arbitrary field variables is outside this language. The algorithm uses neither a bound on the extension degree nor a normal basis construction.

## 1. Matrix kernels

Let $T$ act as Frobenius $z\mapsto z^p$. A homogeneous linearized system is a matrix over $\mathbb F_p[T]$. Diagonalize it with invertible polynomial row and column operations. Move a nonzero entry of least degree to the pivot position. Divide other entries in its column by it and subtract the quotient times the pivot row. A nonzero remainder supplies a pivot of smaller degree. Once the column is cleared, perform the corresponding column operations to clear the row. Recurse on the remaining block. No divisibility chain among diagonal entries is needed. Operations stay invertible after substitution of the Frobenius operator.

A nonzero diagonal entry $d$ contributes nullity
$$\deg\gcd(d,T^n-1).$$
Indeed the greatest common divisor $g$ has the same kernel on this field as $d$, by the polynomial Bézout identity and $T^n=1$. Its constant term is nonzero. The additive polynomial attached to $g$ has degree $p^{\deg g}$ and derivative the constant coefficient of $g$, so in an algebraic closure it has exactly that many distinct roots. Since $g$ divides $T^n-1$, all these roots solve $z^{p^n}=z$ and hence belong to the field. This proves the dimension formula.

Remove factors $T$ from $d$ without changing the gcd degree. For the remaining nonconstant factor, multiplication by $T$ in its finite quotient ring is invertible. Iterate $1,T,T^2,\ldots$ until returning to one. The residues determine all gcd degrees with a finite period. Each free column contributes $n$. Every kernel size is therefore $p^{rn+h(n)}$ with constant integer $r$ and explicitly periodic $h$.

## 2. Counting and projection

Temporarily homogenize constants using a distinguished coordinate $w$. At the outermost level ask for a nonzero $w$ satisfying $Tw=w$. Every such $w$ is a nonzero prime-field scalar. Scaling every element by it preserves every homogeneous equation and gives bijections of all counted tuples. Consequently the original evaluation at $w=1$ is recovered by existentially closing this coordinate. If the result already depends only on $n$, this step is unnecessary.

Maintain Boolean combinations of predicates of two kinds.

1. An existentially projected homogeneous matrix system in the current free coordinates.
2. An ultimately periodic constraint on $n$.

To count fresh tuples $z$ satisfying a formula, expand its Boolean indicator as an integer linear combination of conjunctions of positive predicates. Use multiplication for conjunction, $1-a$ for negation and idempotence for repeated atoms. For one conjunction stack the matrix systems, giving each its own hidden witness coordinates. Write the result as
$$A x+B z+C y=0.$$
Here $x$ are the previously bound coordinates and $y$ are all hidden witnesses. The guard for nonemptiness is itself a projected homogeneous system on $x$. If it holds then the number of possible $z$ is exactly
$$\frac{|\ker[B\ C]|}{|\ker C|}.$$
The full solution set in $(z,y)$ is an affine translate of the first kernel, and every feasible $z$ has the same number of witnesses, namely the size of the second kernel. Multiply by the indicators of the degree constraints. This also works with zero fresh coordinates.

For a signed comparison split on the truth of the finitely many projected guards. For each branch the expression is a sum of terms
$$c_i p^{r_i n+h_i(n)}$$
with ultimately periodic Boolean guards. After their finite prefixes, fix a residue modulo a common period. Combine equal slopes, absorbing the offsets into rational coefficients. If no terms remain the sum is zero. Otherwise let $a$ be the coefficient of the greatest slope and $B$ the sum of absolute values of the other coefficients. Whenever $p^n>B/|a|$, that leading term determines the sign because slopes differ by integers. Check the finite initial segment exactly. Hence a comparison produces another Boolean combination of the two stated kinds.

Existence is nonzero count and universality is zero count of violations. Induction eliminates all quantifiers and comparisons. With no free coordinates, homogeneous existential systems always have the zero witness. The remaining degree conditions have the claimed finite profile.

## 3. Examples

* $x^p-x=1$ has a solution exactly when $p$ divides $n$. A root in the algebraic closure satisfies $x^{p^n}=x+n$ by iteration.
* An element fixed by $T^2$ but not by $T$ exists exactly for even $n$.
* The formula $p\,\#\{x\mid\exists y,\ y^p-y=x\}=p^n$ holds for all $n$. Counting distinct $x$ requires eliminating the multiplicity of the witnesses.
* The inequality $\#\{x\mid\mathrm{true}\}\ge p^7$ holds from degree seven onward and illustrates a nonempty finite prefix.

## Interface and checks

Call `frobenius_logic.register()` to register the frobenius_logic atom. Supply prime, degree and formula. The degree is a positive integer, all, or some. A profile's prefix describes degrees starting at one. For $n$ larger than the prefix length, use tail at index $n$ modulo the length of tail. This convention is independent of the prefix length. The arithmetic certificate is verified against the recomputed profile reduction.

A linear equation has form ["lin", rows, constant]. There is one row for each bound variable in outer-to-inner order. The list $[a_0,\ldots,a_d]$ contributes $\sum_j a_j x^{p^j}$ for that variable. The total must equal the integer constant reduced in the prime field. An empty row contributes zero. Use Booleans, and, or, not, ["exists", body] and ["forall", body]. For counts use ["count", comparison, [weight, arity, body], ...]. A term appends arity fresh field variables and multiplies the number of satisfying tuples by the signed integer weight. Compare the sum with zero using = or >=.

Run `python test_frobenius_logic.py` after extraction. The checks passed twelve full degree profiles in characteristics 2, 3 and 5 and 675 comparisons against explicit binary fields of degrees one through five, including nested counts and several separately projected witnesses. Periods, Boolean expansions and guard partitions can grow rapidly.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Frobenius.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Frobenius.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## frobenius_logic.py

~~~python
"""Counting logic of addition and Frobenius on every finite extension."""
from math import gcd,isqrt,lcm
from fractions import Fraction as F
from functools import lru_cache
import arithmetic
import engine


def need(b):
    if not b:
        raise ValueError("invalid Frobenius sentence")


def trim(v,p):
    w = [x%p for x in v]
    while w and w[-1]==0:
        w.pop()
    return tuple(w)


def submul(a,b,q,p):
    v = list(a)+[0]*max(0,len(b)+len(q)-1-len(a))
    for i,x in enumerate(b):
        for j,y in enumerate(q):
            v[i+j] -= x*y
    return trim(v,p)


def divide(a,b,p):
    q = [0]*max(0,len(a)-len(b)+1)
    while a and len(a)>=len(b):
        i = len(a)-len(b)
        q[i] = a[-1]*pow(b[-1],-1,p)%p
        a = submul(a,b,(0,)*i+(q[i],),p)
    return tuple(q),a


def gcd_degree(a,b,p):
    while b:
        a,b = b,divide(a,b,p)[1]
    return len(a)-1


def diagonal(A,p):
    A = [list(row) for row in A]
    while A:
        pick = min(((len(c),i,j) for i,row in enumerate(A) for j,c in enumerate(row)
                    if c),default=None)
        if pick is None:
            return
        _,i,j = pick
        A[0],A[i] = A[i],A[0]
        for row in A:
            row[0],row[j] = row[j],row[0]
        a = A[0][0]
        for i in range(1,len(A)):
            q,_ = divide(A[i][0],a,p)
            A[i] = [submul(x,y,q,p) for x,y in zip(A[i],A[0])]
        if any(row[0] for row in A[1:]):
            continue
        for j in range(1,len(A[0])):
            q,_ = divide(A[0][j],a,p)
            for row in A:
                row[j] = submul(row[j],row[0],q,p)
        if any(A[0][1:]):
            continue
        yield a
        A = [row[1:] for row in A[1:]]


def period(d,p):
    while d[0]==0:
        d = d[1:]
    if len(d)==1:
        return (0,)
    values,x = [],(1,)
    while True:
        values.append(gcd_degree(d,submul(x,(1,),(1,),p),p))
        x = divide((0,)+x,d,p)[1]
        if x==(1,):
            return tuple(values)


def sequence(a,b,sgn=1):
    return tuple(a[j%len(a)]+sgn*b[j%len(b)] for j in range(lcm(len(a),len(b))))


def clock(pre,tail):
    """Prefix for n=1,...,len(pre). Thereafter tail[n mod length]."""
    pre = list(pre)
    for k in range(1,len(tail)+1):
        if len(tail)%k==0 and all(x==tail[i%k] for i,x in enumerate(tail)):
            tail = tail[:k]
            break
    while pre and pre[-1]==tail[len(pre)%len(tail)]:
        pre.pop()
    if not pre and len(tail)==1:
        return tail[0]
    return ("time",tuple(pre),tuple(tail))


def at(C,n):
    if type(C) is bool:
        return C
    return C[1][n-1] if n<=len(C[1]) else C[2][n%len(C[2])]


def negate(C):
    if type(C) is bool:
        return not C
    if C[0]=="time":
        return clock(tuple(not v for v in C[1]),tuple(not v for v in C[2]))
    return C[1] if C[0]=="not" else ("not",C)


def conj(args):
    parts = []
    for a in args:
        if a is False or negate(a) in parts:
            return False
        if a is not True and a not in parts:
            parts.append(a)
    if not parts:
        return True
    if len(parts)==1:
        return parts[0]
    if all(c[0]=="time" for c in parts):
        h = max(len(c[1]) for c in parts)
        m = lcm(*(len(c[2]) for c in parts))
        return clock(tuple(all(at(c,i+1) for c in parts) for i in range(h)),
                     tuple(all(c[2][i%len(c[2])] for c in parts) for i in range(m)))
    return ("and",*parts)


def disj(args):
    return negate(conj(negate(a) for a in args))


def indicator(a):
    """Map finite sets of atoms to coefficients of a multilinear polynomial."""
    one = frozenset()
    if type(a) is bool:
        return {one:1} if a else {}
    if a[0]=="not":
        B = {t:-v for t,v in indicator(a[1]).items()}
        B[one] = B.get(one,0)+1
        return {t:v for t,v in B.items() if v}
    if a[0]=="and":
        B = {one:1}
        for b in a[1:]:
            R = {}
            for s,c in B.items():
                for t,d in indicator(b).items():
                    R[s|t] = R.get(s|t,0)+c*d
            B = {t:v for t,v in R.items() if v}
        return B
    return {frozenset([a]):1}


def polynomial_clock(p,op,terms):
    if not terms:
        return op in ("=",">=")
    length = lcm(*(len(seq) for c,r,seq,guard in terms),
                 *(len(g[2]) for c,r,seq,g in terms if type(g) is not bool))
    h = max((len(g[1]) for c,r,seq,g in terms if type(g) is not bool),default=0)
    tail = []
    for i in range(length):
        A = {}
        for c,r,seq,g in terms:
            if g is True or (g is not False and g[2][i%len(g[2])]):
                A[r] = A.get(r,0)+c*F(p)**seq[i%len(seq)]
        A = {r:c for r,c in A.items() if c}
        if not A:
            tail.append(True)
            continue
        leading = A.pop(max(A))
        tail.append(op==">=" and leading>0)
        bound = sum(map(abs,A.values()))/abs(leading)
        while p**(h+1)<=bound:
            h += 1
    pre = []
    for n in range(1,h+1):
        v = sum(c*F(p)**(r*n+seq[n%len(seq)]) for c,r,seq,g in terms if at(g,n))
        pre.append(v==0 if op=="=" else v>=0)
    return clock(tuple(pre),tuple(tail))


def pp(rows,aux,n):
    rows = tuple(sorted(set(row for row in rows if any(row))))
    if not any(any(row[:n]) for row in rows):
        return True
    return ("project",rows,aux)


class Elimination:
    def __init__(self,p):
        self.p = p
        self.period = lru_cache(None)(lambda d:period(d,p))
        self.kernel = lru_cache(None)(self.kernel)

    def kernel(self,rows,cols):
        slope,seq = cols,(0,)
        for d in diagonal(rows,self.p):
            slope -= 1
            seq = sequence(seq,self.period(d))
        return slope,seq

    def count(self,n,op,terms):
        # n free coordinates precede each term's fresh variables.
        pieces = []
        for weight,k,child in terms:
            for atoms,c in indicator(child).items():
                guard = conj(a for a in sorted(atoms) if a[0]=="time")
                if guard is False:
                    continue
                groups = [a for a in sorted(atoms) if a[0]=="project"]
                m = sum(a[2] for a in groups)
                rows,left = [],0
                for _,matrix,r in groups:
                    for row in matrix:
                        rows.append(row[:n+k]+((),)*left+row[n+k:]+((),)*(m-left-r))
                    left += r
                R,S = self.kernel(tuple(row[n:] for row in rows),k+m)
                U,V = self.kernel(tuple(row[n+k:] for row in rows),m)
                projected = pp(rows,k+m,n)
                pieces.append((projected,(weight*c,R-U,sequence(S,V,-1),guard)))
        tests = sorted(set(t for t,v in pieces if t is not True))

        def branch(i,chosen):
            if i==len(tests):
                return polynomial_clock(self.p,op,[v for g,v in pieces if g is True or g in chosen])
            t = tests[i]
            y,z = branch(i+1,chosen|{t}),branch(i+1,chosen)
            if y==z:
                return y
            return disj([conj([t,y]),conj([negate(t),z])])

        return branch(0,set())

    def compile(self,f,n):
        if type(f) is bool:
            return f
        op,*a = f
        if op=="lin":
            row = [trim([-a[1]],self.p)]+[trim(x,self.p) for x in a[0]]
            return pp([tuple(row)],0,n)
        if op=="not":
            return negate(self.compile(a[0],n))
        if op in ("and","or"):
            return (conj if op=="and" else disj)([self.compile(g,n) for g in a])
        if op in ("exists","forall"):
            g = self.compile(a[0],n+1)
            if op=="forall":
                return self.count(n,"=",[(1,1,negate(g))])
            return negate(self.count(n,"=",[(1,1,g)]))
        return self.count(n,a[0],[(c,k,self.compile(g,n+k)) for c,k,g in a[1:]])

    def sentence(self,f):
        # The distinguished coordinate may be any nonzero Frobenius-fixed vector.
        g = self.compile(f,1)
        if type(g) is bool or g[0]=="time":
            return g
        fixed = pp([(trim([-1,1],self.p),)],0,1)
        zero = pp([((1,),)],0,1)
        return negate(self.count(0,"=",[(1,1,conj([fixed,negate(zero),g]))]))


def valid(f,n):
    if type(f) is bool:
        return
    need(type(f) is list and f)
    op,*a = f
    if op=="lin":
        need(len(a)==2 and type(a[1]) is int and type(a[0]) is list and len(a[0])==n
             and all(type(x) is list and all(type(c) is int for c in x) for x in a[0]))
    elif op in ("and","or","not"):
        need(a and (op!="not" or len(a)==1))
        for child in a:
            valid(child,n)
    elif op in ("exists","forall"):
        need(len(a)==1)
        valid(a[0],n+1)
    elif op=="count":
        need(a and a[0] in ("=",">="))
        for term in a[1:]:
            need(type(term) is list and len(term)==3 and type(term[0]) is int
                 and type(term[1]) is int and term[1]>=0)
            valid(term[2],n+term[1])
    else:
        raise ValueError("unknown connective")


def recognizes(P):
    try:
        need(type(P) is dict and set(P)=={"kind","prime","degree","formula"} and
             P["kind"]=="frobenius_logic")
        p,n = P["prime"],P["degree"]
        need(type(p) is int and p>=2 and all(p%i for i in range(2,isqrt(p)+1)))
        need(n in ("all","some") or type(n) is int and n>0)
        valid(P["formula"],0)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def degree_formula(C,x):
    if type(C) is bool:
        return C
    h,m = len(C[1]),len(C[2])
    bits = [["=",{x:1},i+1] for i,b in enumerate(C[1]) if b]
    residues = [["mod",{x:1},i,m] for i,b in enumerate(C[2]) if b]
    return ["or",*bits,["and",[">",{x:1},h],["or",*residues]]]


def compile_problem(P):
    need(recognizes(P))
    C = Elimination(P["prime"]).sentence(P["formula"])
    shown = dict(prefix=[],tail=[C]) if type(C) is bool else dict(prefix=list(C[1]),tail=list(C[2]))
    n = P["degree"]
    if type(n) is int:
        return shown,dict(kind="arithmetic",prefix=[],formula=at(C,n))
    f = degree_formula(C,"n")
    if n=="all":
        g = ["or",["<",{"n":1},1],f]
    else:
        g = ["and",[">=",{"n":1},1],f]
    return shown,dict(kind="arithmetic",prefix=[["forall" if n=="all" else "exists","n"]],formula=g)


def bounds(P):
    return dict(law="Frobenius kernel counts",prime=P["prime"])


def solve(P):
    profile,Q = compile_problem(P)
    r = arithmetic.solve(Q)
    return dict(answer=r["answer"],profile=profile,proof=r)


def verify(P,R):
    try:
        profile,Q = compile_problem(P)
        return (type(R) is dict and set(R)=={"answer","profile","proof"}
                and engine.canonical(profile)==engine.canonical(R["profile"])
                and R["answer"] is R["proof"]["answer"] and arithmetic.verify(Q,R["proof"]))
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["frobenius_logic"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_frobenius_logic.py

~~~python
from itertools import product
from random import Random
import engine
import frobenius_logic as fl


def problem(f,p=2,n="all"):
    return dict(kind="frobenius_logic",prime=p,degree=n,formula=f)


def check(f,p,pred):
    P = problem(f,p)
    r = fl.solve(P)
    assert fl.verify(P,r) and not fl.verify(P,dict(r,answer=not r["answer"]))
    pre,tail = r["profile"]["prefix"],r["profile"]["tail"]
    for n in range(1,100):
        assert (pre[n-1] if n<=len(pre) else tail[n%len(tail)])==pred(n),(P,r,n)
    assert r["answer"]==all(pred(n) for n in range(1,100))
    assert fl.solve(problem(f,p,"some"))["answer"]==any(pred(n) for n in range(1,100))
    return P


def brute(f,n):
    # Reduction polynomials of degrees one through five over the binary field.
    mod = [0,3,7,11,19,37][n]
    X = range(1<<n)

    def square(a):
        b = sum(((a>>i)&1)<<(2*i) for i in range(n))
        while b.bit_length()>n:
            b ^= mod<<(b.bit_length()-1-n)
        return b

    def go(g,xs):
        if type(g) is bool:
            return g
        op,*a = g
        if op=="lin":
            z = a[1]%2
            for x,poly in zip(xs,a[0]):
                for c in poly:
                    if c%2:
                        z ^= x
                    x = square(x)
            return z==0
        if op in ("and","or"):
            return (all if op=="and" else any)(go(h,xs) for h in a)
        if op=="not":
            return not go(a[0],xs)
        if op in ("exists","forall"):
            return (any if op=="exists" else all)(go(a[0],xs+(v,)) for v in X)
        t = sum(c*sum(go(h,xs+v) for v in product(X,repeat=k)) for c,k,h in a[1:])
        return t==0 if a[0]=="=" else t>=0

    return go(f,())


if __name__=="__main__":
    fl.register()
    for p in (2,3,5):
        artin = ["exists",["lin",[[-1,1]],1]]
        P = check(artin,p,lambda n:n%p==0)
        assert engine.verify(P,engine.solve(P))
        check(["exists",["and",["lin",[[-1,0,1]],0],
                         ["not",["lin",[[-1,1]],0]]]],p,lambda n:n%2==0)
        image = ["exists",["lin",[[-1],[-1,1]],0]]
        check(["count","=",[p,1,image],[-1,1,True]],p,lambda n:True)
        check(["count",">=",[1,1,True],[-p**7,0,True]],p,lambda n:n>=7)
    rng = Random(94)
    for _ in range(100):
        def atom():
            return ["lin",[[rng.randrange(2) for i in range(4)] for _ in range(2)],rng.randrange(2)]
        block = [rng.choice(["and","or"]),atom(),["not",atom()]]
        inner = [rng.choice(["exists","forall"]),block]
        f = ["count",rng.choice(["=",">="]),[1,1,inner],[-rng.randrange(5),0,True]]
        C = fl.Elimination(2).sentence(f)
        for n in range(1,6):
            assert fl.at(C,n)==brute(f,n),(f,n,C)
    for _ in range(35):
        left = ["exists",atom()]
        right = ["exists",atom()]
        g = ["count",">=",[1,1,atom()],[-rng.randrange(5),0,True]]
        f = ["forall",["or",["not",left],["and",right,g]]]
        C = fl.Elimination(2).sentence(f)
        for n in range(1,6):
            assert fl.at(C,n)==brute(f,n),(f,n,C)
    print("12 extension spectra and 675 binary finite-field comparisons passed.")
~~~
