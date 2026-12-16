# Joint trace and norm logic for full-degree elements

Let $q=p^n$ with $p$ fixed and $n$ variable. Fix $L\ge5$. A new sort consists of elements of $\mathbb F_{q^L}$ of **exact** degree $L$ over $\mathbb F_q$. Their relative traces and norms refer to the same element. Two such elements may be compared for conjugacy or for equality after a specified relative Frobenius shift.

**Result.** In this language the set of base degrees satisfying a sentence is effectively ultimately periodic. Both universal and existential quantifiers over full-degree elements are allowed. Base variables of the additive and multiplicative groups of $\mathbb F_q$ have the linearized and monomial equations of MixedTower at height one. Each full-degree element contributes its trace to additive equations and its norm to multiplicative equations. Nested signed comparisons may count tuples of base variables, with quantifiers over the new sort inside their bodies. One can also test any fixed lower bound on the number of distinct monic irreducible polynomials with prescribed trace and norm.

The result does not permit arbitrary products of additive variables or formal counts of arbitrary tuples of roots. The proof below is informal and includes the quantitative bound and an exact method for the exceptional degrees.

## 1. Counting by the first and last coefficients

For $a\in\mathbb F_q$, $b\in\mathbb F_q^\times$, let $I_m(a,b)$ count monic irreducible polynomials of degree $m$ with the negative of the next-to-leading coefficient equal to $a$ and constant term $(-1)^m b$. These specify trace and norm for each root. The two labels compose by addition and multiplication respectively when polynomials are multiplied. Write convolution on this label group as $*$.

Let $P_m$ count all monic polynomials of degree $m$ with those labels. Then $P_0$ is the unit mass at $(0,1)$, $P_1(a,b)$ is the indicator of $a=b$, and $P_m(a,b)=q^{m-2}$ for $m\ge2$. Let $B_m$ count nonzero elements of $\mathbb F_{q^m}$ with given trace and norm to $\mathbb F_q$. A minimal polynomial of degree $d\mid m$ contributes its $d$ distinct roots, with labels raised to the $m/d$ power in the label group. Thus
$$B_m=\sum_{d\mid m}d\,[m/d]_*I_d,$$
where the bracket sends $(a,b)$ to $(ka,b^k)$ for multiplier $k$ and the star denotes collecting masses with the same image.

The generating series $P(z)=\sum_m P_m z^m$ factors as an Euler product over monic irreducibles other than the polynomial $X$, by unique factorization. Each irreducible of degree $d$ and label $g$ contributes the geometric series in $g z^d$ in the group ring. Its logarithmic derivative multiplied by $z$ has coefficient $d g^{m/d}$ at each positive multiple $m$ of $d$. Hence
$$mP_m=\sum_{j=1}^{m} B_j*P_{m-j}.$$
This determines every $B_m$ successively. For $j\le m-2$ the convolution with the constant table contributes $(q^j-1)q^{m-j-2}$ to each label. For $j=m-1$ use the diagonal table $P_1$. Subtract proper divisor contributions and divide by $m$ to recover $I_m$. Computing $I_L$ this way uses only the base field.

## 2. A uniform supply of full-degree orbits

Here is an elementary bound for avoiding exceptional-degree computations at large $q$. For any nontrivial complex character $\chi$ of the label group, summing against $\chi$ kills all constant tables. Applying it to the generating series gives $1+Gz$, where
$$G=\sum_{x\ne0}\psi(x)\eta(x)$$
for an additive character $\psi$ and a multiplicative character $\eta$. They cannot both be trivial. Taking the logarithmic derivative gives the transformed $B_L$ as $(-1)^{L-1}G^L$.

If $\psi$ is trivial then $G=0$ by summing a nontrivial multiplicative character. Otherwise expanding $|G|^2$ and writing the two variables as $ty,y$ gives
$$|G|^2=\sum_{t\ne0}\eta(t)\sum_{y\ne0}\psi((t-1)y).$$
The inner sum is $q-1$ for $t=1$ and $-1$ otherwise. Thus the square is either $1$ or $q$. The nontrivial character sums vanish by translating by an element on which the character differs from one. Fourier inversion here follows directly by summing all characters on the additive coordinates in any prime-field basis and all powers of a character on the cyclic multiplicative group. Each finite geometric sum vanishes away from the identity.

The trivial transform is $q^L-1$. Averaging the other transforms bounds the absolute error from the mean by $q^{L/2}$. The mean $(q^L-1)/(q(q-1))$ is at least $q^{L-2}$. At most $\sum_{d=1}^{\lfloor L/2\rfloor}q^d\le2q^{L/2}$ elements lie in proper subfields over $\mathbb F_q$. Removing these gives
$$L I_L(a,b)\ \ge\ q^{L-2}-3q^{L/2}.$$
To ensure at least $k$ irreducibles for every label the program tests $v=q^{L-2}-kL\ge0$ and $v^2\ge9q^L$. The test eventually holds and remains true because $q^{L/2-2}-kL/q^{L/2}$ increases for $L\ge5$.

## 3. Eliminating the new sort

Let $k$ be at least the maximum number of simultaneously bound full-degree variables and every requested capacity. At degrees satisfying the bound, a new root can be taken from any previously used orbit at any of its $L$ phases. Alternatively choose an entirely fresh orbit at arbitrary trace and nonzero norm. Even when all previous roots have those same labels there is a fresh orbit, since at most $k-1$ are occupied.

For a fresh orbit set its phase to zero. This loses no information because the formulas compare only relative shifts within each orbit. Replace the fresh choice by two base variables, one per label. For an old orbit reuse the previously chosen label variables. Disjoin these cases for an existential root, conjoin them for a universal root, using corresponding base quantifiers in the fresh case. Each capacity test now succeeds. Induction on the formula gives a MixedTower sentence on the base field. In particular a count of base tuples is preserved exactly because its membership test is preserved separately for every tuple.

For smaller degrees compute the actual $I_L$ table from Section 1. Evaluate the original sentence using the same orbit choices, permitting a fresh orbit only when the number used at that label is smaller than the table entry. Check capacities directly and enumerate finite base tuples for counts. Replace the corresponding initial degrees in the eventual base profile by these exact answers. This proves the result. Explicit base-field enumeration and nested case expansions can be expensive.

## Examples and interface

At $p=2,L=5$ all trace and nonzero norm pairs are attained by full-degree elements at every base degree. Requiring four different irreducibles at each label fails at degree one and holds at every larger degree. At $p=3,L=5$ the existence of a full-degree element with trace $t$ and norm 2 satisfying $t^3-t=1$ holds exactly at base degrees divisible by three. These spectra are checked by the program.

Install the modules of Frobenius, Tower and MixedTower with the dependencies listed there. Register with `trace_norm_logic.register()`. The kind is trace_norm_logic. Use prime, height, degree and formula. The degree profile convention is that of Frobenius. The small field lists the directly checked degrees, their minimum orbit counts across labels, and their truth values.

* Use ["exists", sort, body] and ["forall", sort, body] with sorts "+", "*" and "root". Count terms use the MixedTower syntax with base sorts only.
* In ["lin", rows, constant] include additive variables and traces in binding order. A row $[c_0,c_1,\ldots]$ contributes $\sum_i c_i x^{p^i}$.
* In ["mon", exponents, constant] include multiplicative variables and norms in binding order. There is one integer exponent per variable and the target is nonzero in the prime field.
* ["orbit", i, j] compares two root variables for conjugacy. ["shift", i, j, d] says that the first is the $d$th relative Frobenius iterate of the second, with the integer offset reduced modulo $L$. Use zero-based indices within the root variables.
* ["capacity", k, i, j] requires at least $k$ distinct degree-$L$ monic irreducibles at the trace indexed by $i$ in the additive list and the norm indexed by $j$ in the multiplicative list.

Run `python test_trace_norm_logic.py` after extraction. Tests passed 18 full irreducible tables against direct trial factorization in three prime fields through degree six and six extension-degree spectra. Verification recomputes the reduction and checks the final arithmetic certificate.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as TraceNorm.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("TraceNorm.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## trace_norm_logic.py

~~~python
"""Full-degree relative elements with jointly prescribed trace and norm."""
from itertools import product
from math import prod
import engine
import arithmetic
import frobenius_logic as fl
import frobenius_tower as ft
import mixed_tower as mt
from frobenius_logic import need


def modulus(p,n):
    for coeff in product(range(p),repeat=n):
        f = coeff+(1,)
        if all(fl.divide(f,d+(1,),p)[1] for k in range(1,1+n//2)
               for d in product(range(p),repeat=k)):
            return f
    raise ValueError("no modulus")


class Field:
    def __init__(self,p,n):
        self.p,self.n,self.q = p,n,p**n
        self.X,self.Y = range(self.q),range(1,self.q)
        self.f = modulus(p,n)
        self.v = [tuple((x//p**j)%p for j in range(n)) for x in self.X]
        self.plus = [[self.encode((a+b)%p for a,b in zip(u,v)) for v in self.v] for u in self.v]
        self.minus = [self.encode((-a)%p for a in u) for u in self.v]
        self.mul = [[self.multiply(u,v) for v in self.v] for u in self.v]
        self.inv = [0]+[self.power(x,self.q-2) for x in self.Y]

    def encode(self,u):
        return sum(x*self.p**i for i,x in enumerate(u))

    def multiply(self,u,v):
        row = [0]*(2*self.n-1)
        for i,x in enumerate(u):
            for j,y in enumerate(v):
                row[i+j] += x*y
        return self.encode(fl.divide(fl.trim(row,self.p),self.f,self.p)[1])

    def power(self,x,k):
        a = 1
        while k:
            if k&1:
                a = self.mul[a][x]
            k >>= 1
            x = self.mul[x][x]
        return a

    def histogram(self,L):
        q = self.q
        irred,roots = {},{}
        for m in range(1,L+1):
            if m==1:
                roots = {(a,b):int(a==b) for a in self.X for b in self.Y}
            else:
                c = m*q**(m-2)-sum((q**j-1)*q**(m-j-2) for j in range(1,m-1))
                roots = {(a,b):c-sum(roots[self.plus[a][self.minus[x]],self.mul[b][self.inv[x]]]
                                      for x in self.Y) for a in self.X for b in self.Y}
            if L%m:
                continue
            counts = roots.copy()
            for j,H in irred.items():
                if m%j==0:
                    k = m//j
                    for (a,b),v in H.items():
                        counts[self.mul[k%self.p][a],self.power(b,k)] -= j*v
            need(all(v>=0 and v%m==0 for v in counts.values()))
            irred[m] = {a:v//m for a,v in counts.items()}
        return irred[L]


def sufficient(q,L,k):
    v = q**(L-2)-k*L
    return v>=0 and v*v>=9*q**L


def andor(op,args):
    unit = op=="and"
    if (not unit) in args:
        return not unit
    items = [x for x in args if x is not unit]
    return unit if not items else items[0] if len(items)==1 else [op,*items]


def append(env,s):
    a = sum(e[0]=="+" or e[0]=="new" for e in env)
    b = sum(e[0]=="*" or e[0]=="new" for e in env)
    return env+[(s,a if s!="*" else None,b if s!="+" else None,0)]


class Compiler:
    def __init__(self,p,L):
        self.p,self.L,self.k = p,L,0

    def compile(self,f,env):
        if type(f) is bool:
            return f
        need(type(f) is list and f)
        op,*a = f
        X = [e[1] for e in env if e[1] is not None]
        Y = [e[2] for e in env if e[2] is not None]
        Z = [e for e in env if e[0] in ("new","alias")]
        self.k = max(self.k,len(Z))
        if op=="lin":
            need(len(a)==2 and type(a[1]) is int and type(a[0]) is list and len(a[0])==len(X))
            rows = [[] for _ in set(X)]
            for row,j in zip(a[0],X):
                need(type(row) is list and all(type(x) is int for x in row))
                rows[j].extend([x,i,0] for i,x in enumerate(row) if x)
            return ["lin",rows,a[1]]
        if op=="mon":
            need(len(a)==2 and type(a[1]) is int and a[1]%self.p and type(a[0]) is list
                 and len(a[0])==len(Y) and all(type(x) is int for x in a[0]))
            rows = [[0] for _ in set(Y)]
            for c,j in zip(a[0],Y):
                rows[j][0] += c
            return ["mon",rows,a[1]]
        if op=="capacity":
            need(len(a)==3 and all(type(x) is int and x>=0 for x in a)
                 and a[1]<len(X) and a[2]<len(Y))
            self.k = max(self.k,a[0])
            return True
        if op in ("orbit","shift"):
            need(len(a)==(2 if op=="orbit" else 3) and all(type(x) is int for x in a)
                 and all(0<=i<len(Z) for i in a[:2]))
            i,j = Z[a[0]],Z[a[1]]
            return i[1]==j[1] and (op=="orbit" or (i[3]-j[3]-a[2])%self.L==0)
        if op=="not":
            need(len(a)==1)
            g = self.compile(a[0],env)
            return not g if type(g) is bool else ["not",g]
        if op in ("and","or"):
            need(a)
            return andor(op,[self.compile(g,env) for g in a])
        if op in ("exists","forall"):
            need(len(a)==2 and a[0] in ("+","*","root"))
            if a[0]!="root":
                return [op,a[0],self.compile(a[1],append(env,a[0]))]
            body = self.compile(a[1],append(env,"new"))
            parts = [[op,"+",[op,"*",body]]]
            for s,i,j,t in Z:
                if s=="new":
                    for d in range(self.L):
                        parts.append(self.compile(a[1],env+[("alias",i,j,d)]))
            return andor("or" if op=="exists" else "and",parts)
        need(op=="count" and a and a[0] in ("=",">="))
        terms = []
        for term in a[1:]:
            need(type(term) is list and len(term)==3 and type(term[0]) is int
                 and type(term[1]) is list and all(s in ("+","*") for s in term[1]))
            ctx = env
            for s in term[1]:
                ctx = append(ctx,s)
            terms.append([term[0],term[1],self.compile(term[2],ctx)])
        return ["count",a[0],*terms]


def direct(f,K,L,H):
    def go(g,X,Y,Z):
        if type(g) is bool:
            return g
        op,*a = g
        if op=="lin":
            r = 0
            for x,row in zip(X,a[0]):
                for c in row:
                    r = K.plus[r][K.mul[c%K.p][x]]
                    x = K.power(x,K.p)
            return r==a[1]%K.p
        if op=="mon":
            r = 1
            for x,c in zip(Y,a[0]):
                r = K.mul[r][K.power(x,c%(K.q-1))]
            return r==a[1]%K.p
        if op=="capacity":
            return H[X[a[1]],Y[a[2]]]>=a[0]
        if op in ("orbit","shift"):
            u,v = Z[a[0]],Z[a[1]]
            return u[:3]==v[:3] and (op=="orbit" or (u[3]-v[3]-a[2])%L==0)
        if op=="not":
            return not go(a[0],X,Y,Z)
        if op in ("and","or"):
            return (any if op=="or" else all)(go(h,X,Y,Z) for h in a)
        if op in ("exists","forall"):
            q = any if op=="exists" else all
            if a[0]=="+":
                return q(go(a[1],X+[x],Y,Z) for x in K.X)
            if a[0]=="*":
                return q(go(a[1],X,Y+[x],Z) for x in K.Y)

            def roots():
                used = {z[:3] for z in Z}
                for t,b,j in sorted(used):
                    for d in range(L):
                        yield go(a[1],X+[t],Y+[b],Z+[(t,b,j,d)])
                for (t,b),count in H.items():
                    j = sum((v,w)==(t,b) for v,w,_ in used)
                    if j<count:
                        yield go(a[1],X+[t],Y+[b],Z+[(t,b,j,0)])
            return q(roots())

        total = 0
        for c,sorts,h in a[1:]:
            for vals in product(*(K.X if s=="+" else K.Y for s in sorts)):
                x = X+[v for s,v in zip(sorts,vals) if s=="+"]
                y = Y+[v for s,v in zip(sorts,vals) if s=="*"]
                total += c*go(h,x,y,Z)
        return total==0 if a[0]=="=" else total>=0

    return go(f,[],[],[])


def parse(P):
    need(type(P) is dict and set(P)=={"kind","prime","height","degree","formula"}
         and P["kind"]=="trace_norm_logic" and type(P["height"]) is int and P["height"]>=5
         and fl.recognizes(dict(kind="frobenius_logic",degree=P["degree"],prime=P["prime"],formula=True)))
    C = Compiler(P["prime"],P["height"])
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
        K = Field(p,n)
        H = K.histogram(L)
        v = direct(P["formula"],K,L,H)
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
    engine.MODULES["trace_norm_logic"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_trace_norm_logic.py

~~~python
from itertools import product
import trace_norm_logic as tn
import frobenius_logic as fl
import engine


def check(p,L,f,expected):
    P = dict(kind="trace_norm_logic",prime=p,height=L,degree="all",formula=f)
    R = tn.solve(P)
    assert tn.verify(P,R)
    pre,tail = R["profile"]["prefix"],R["profile"]["tail"]
    for n in range(1,20):
        got = pre[n-1] if n<=len(pre) else tail[n%len(tail)]
        assert got==expected(n),(P,R,n)
    return P


if __name__=="__main__":
    tn.register()
    for p in (2,3,5):
        K = tn.Field(p,1)
        for L in range(1,7):
            H = K.histogram(L)
            for c in product(range(p),repeat=L):
                if not c[0]:
                    continue
                if all(fl.divide(c+(1,),d+(1,),p)[1] for k in range(1,1+L//2)
                       for d in product(range(p),repeat=k)):
                    H[-c[-1]%p,(-1)**L*c[0]%p] -= 1
            assert not any(H.values())
    target = ["and",["lin",[[1],[-1]],0],["mon",[1,-1],1]]
    surj = ["forall","+",["forall","*",["exists","root",target]]]
    check(2,5,surj,lambda n:True)
    P = check(2,5,["forall","+",["forall","*",["capacity",4,0,0]]],lambda n:n>1)
    assert engine.verify(P,engine.solve(P))
    shift = ["forall","root",["exists","root",["and",["shift",1,0,2],
                                  ["not",["shift",1,0,1]],target]]]
    check(2,5,shift,lambda n:True)
    check(2,5,["exists","root",["shift",0,0,3]],lambda n:False)
    check(3,5,["exists","root",["and",["lin",[[-1,1]],1],["mon",[1],2]]],lambda n:n%3==0)
    check(2,6,["count","=",[1,["+","*"],["exists","root",target]],[-1,["+","*"],True]],
          lambda n:True)
    print("18 complete irreducible tables and 6 tower spectra passed.")
~~~
