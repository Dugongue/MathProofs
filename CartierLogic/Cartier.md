# Quantified logic of rational series modulo prime powers

**Result.** Fix a prime $p$ and $k\ge1$. Over the natural numbers including zero, allow arbitrary first-order quantifiers, signed integer linear equations and inequalities, Boolean operations, and predicates asking whether a coefficient of a multivariate rational series belongs to a specified set of residues modulo $p^k$. Different atoms can use different rational functions and arities. A coefficient index may reuse variables, so arbitrary diagonals are included. Require only that each denominator have constant term prime to $p$. The following construction decides every closed sentence of this language by finite computation. No bound on quantified integers is supplied or imposed.

The Engine atom is called cartier_logic. The construction below is an informal proof. The example sentences are decided by exact finite automata with replay, without a Lean formalization. There is no claim of a practical bound for large formulas or of priority for results about specific sequences.

## Keeping denominators small

Work in $(\mathbb Z/p^k)[[X_1,\dots,X_d]]$. Write the input series as $P/Q$. Use
$$e=\max(1,\lceil p(k-1)/(p-1)\rceil),\qquad a=\lceil e/p\rceil.$$
Then $a+k-1\le e$. Indeed $e/p\le e-k+1$ and the right side is an integer. A state is a polynomial $B$ representing $B/Q^e$, initially $B=P Q^{e-1}$. Put $Z=Q(X_1^p,\ldots,X_d^p)$ and $D=Z-Q^p$. Every coefficient of $D$ is divisible by $p$, by the binomial theorem and the identity $x^p=x$ in the prime field. Hence $D^k=0$. Compute once
$$A=Q^{pa-e}\sum_{j=0}^{k-1}\binom{a+j-1}{j}D^j Z^{e-a-j}.$$
All exponents are nonnegative. Expanding the product of $a$ geometric series in $D/Z$ gives $A/Z^e=Q^{pa-e}/(Z-D)^a=1/Q^e$. This uses only a linear denominator exponent in the precision $k$.

For a digit tuple $r$ with coordinates in $[0,p)$ define $\Lambda_r$ by retaining coefficients of indices $p i+r$ and sending them to indices $i$. Since a series in $X^p$ has only exponents divisible by $p$, taking the section of $BA/Z^e$ gives $(\Lambda_r(BA))/Q^e$. Thus the transition sends $B$ to $\Lambda_r(BA)$. The output at a state is $B(0)/Q(0)^e$. Reading the index least significant digit first computes the desired coefficient, unchanged by appending zero digits.

If the degree of $Q$ in a coordinate is $q$, the degree of $A$ there is at most $(p-1)e q$ by the formula. Let $L$ be the greater of $e q$ and the initial numerator degree in this coordinate, using zero for a zero polynomial. Every transition preserves the bound because $\lfloor(L+(p-1)e q)/p\rfloor\le L$. With one bound $L_i$ per coordinate there are at most $(p^k)^{\prod_i(L_i+1)}$ states. The solver generates just reachable states.

## Logical operations and unbounded quantifiers

Encode a tuple by equal-length strings of base-$p$ digits, allowing any high zero padding and the empty string for all zeros. For a linear inequality $c\cdot x\le b$, consuming a digit tuple $r$ leaves threshold $\lfloor(b-c\cdot r)/p\rfloor$. For equality also reject a nonintegral quotient. The absolute thresholds stay bounded by $\max(|b|,1+\sum_i|c_i|)$ for the original $b$, so these automata are finite. At the end test zero against the residual threshold. For coefficient atoms project the digit tuple onto the listed variables in order, repeating coordinates when needed.

Boolean operations use reachable products and complementation. To existentially remove the last coordinate, replace each transition by the union over that coordinate's digit and determinize by subsets. A subset accepts if some member can reach a former accepting state by any number of further steps that have zeros on all retained coordinates and arbitrary hidden digits. A backward graph search computes precisely these states. This step allows a witness longer than every visible integer. Conversely a successful path gives an actual finite witness by concatenating its hidden digits. Universal quantification uses negation on both sides. These constructions preserve the truth of a tuple for every padded encoding. A closed sentence is therefore decided at the initial state. After each operation the solver merges states with equal output and the same successor classes, refining until stable. Every merged pair has equal output on all continuations by induction on word length. Quantifier alternation can be expensive.

## A calculation for all Catalan numbers

The test series are
$$C=\frac{1-Y}{1-X(1+Y)^2},\qquad B=\frac1{1-X-Y}.$$
The coefficient of $X^nY^n$ in $C$ is $\binom{2n}n-\binom{2n}{n-1}$, the Catalan number $C_n$. The coefficient of $X^iY^j$ in $B$ is $\binom{i+j}i$.

The first universal check says $C_n$ is odd exactly when every coefficient of $(1+X)^n$ is odd. Over the binary field that polynomial is the product of $1+X^{2^i}$ over the set bits of $n$. Thus all coefficients through degree $n$ are odd precisely when $n+1$ is a power of two, including $n=0$. This gives a convenient predicate for powers of two inside the language.

The tests decide the following complete table by quantifying over all $n$. The column on the left describes $n+1$.

| Binary pattern | $C_n\bmod 8$ |
|---|---:|
| A single bit, value 1 or 2 | 1 |
| A single bit, value at least 4 | 5 |
| Two adjacent set bits | 2 |
| Two separated set bits | 6 |
| Three set bits | 4 |
| At least four set bits | 0 |

For example, the adjacent case is $\exists i,\ C_i\text{ odd}\land n=3i+2$. The separated case asks for $C_i,C_j$ odd with $2(i+1)<j+1$ and $n+1=(i+1)+(j+1)$. The other cases use three distinct powers, or the complement of all preceding cases. The tests also refute eventual periodicity of Catalan parity by evaluating the sentence asserting a positive period and a threshold after which the parity always agrees. The mod 8 table checks used at most five states per minimized intermediate automaton. This count excludes intermediate work before minimization.

## Interface and checks

Call `cartier_logic.register()` before composing with other Engine atoms. Use fields kind, prime, precision, series and formula. Each named series specifies a positive arity and numerator and denominator named num and den. Polynomial rows consist of an integer coefficient followed by one nonnegative exponent per coordinate. Duplicate rows add. An empty numerator denotes zero. A formula is a Boolean or one of the following lists.

* ["eq" or "le", coefficient dictionary, integer threshold] compares the signed linear form with the threshold.
* ["coef", series name, list of variable names, list of allowed residues] tests the coefficient.
* ["exists" or "forall", fresh variable name, formula] binds one natural number.
* ["not", formula], ["iff", formula, formula] and nonempty conjunctions or disjunctions beginning with "and" or "or" give Boolean operations.

The verifier replays the decision and compares the state counts and answer. After extraction run `python test_cartier_logic.py`. The tests passed 5,070 coefficient comparisons with direct recurrences, eight closed sentences including a witness equal to $2^{40}$ and all infinite-family checks above, plus malformed-input checks. The code uses explicit digit alphabets and sparse polynomials. A finite state bound does not rule out exhausting time or memory.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Cartier.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Cartier.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## cartier_logic.py

~~~python
"""Quantified digit logic for multivariate series modulo prime powers."""
from collections import deque
from itertools import product
from math import comb, isqrt
import engine


def require(ok):
    if not ok:
        raise ValueError("invalid digit formula or series")


def nat(x):
    return type(x) is int and x>=0


def name(x):
    return type(x) is str and bool(x)


def mul(A,B,M):
    out = {}
    for i,a in A.items():
        for j,b in B.items():
            k = tuple(x+y for x,y in zip(i,j))
            out[k] = (out.get(k,0)+a*b)%M
    return {k:v for k,v in out.items() if v}


def add(A,B,b,M):
    out = A.copy()
    for i,u in B.items():
        out[i] = (out.get(i,0)+b*u)%M
    return {i:v for i,v in out.items() if v}


def power(A,n,M,one):
    y = one
    while n:
        if n&1:
            y = mul(y,A,M)
        n >>= 1
        if n:
            A = mul(A,A,M)
    return y


def polynomial(rows,n,M):
    require(type(rows) is list)
    out = {}
    for row in rows:
        require(type(row) is list and len(row)==n+1 and type(row[0]) is int
                and all(map(nat,row[1:])))
        i = tuple(row[1:])
        out[i] = (out.get(i,0)+row[0])%M
    return {i:v for i,v in out.items() if v}


def library(p,k,series):
    require(nat(p) and p>=2 and all(p%d for d in range(2,isqrt(p)+1))
            and nat(k) and k>0 and type(series) is dict)
    M = p**k
    data = {}
    for key,S in series.items():
        require(name(key) and type(S) is dict and set(S)=={"arity","num","den"})
        n = S["arity"]
        require(nat(n) and n>0)
        P,Q = polynomial(S["num"],n,M),polynomial(S["den"],n,M)
        require(Q.get((0,)*n,0)%p)
        data[key] = n,P,Q
    return data


def rational(p,k,data):
    n,P,Q = data
    M,zero = p**k,(0,)*n
    one = {zero:1}
    e = max(1,(p*(k-1)+p-2)//(p-1))
    a = (e+p-1)//p
    Z = {tuple(p*i for i in idx):v for idx,v in Q.items()}
    D = add(Z,power(Q,p,M,one),-1,M)
    A = {}
    for j in range(k):
        term = mul(power(D,j,M,one),power(Z,e-a-j,M,one),M)
        A = add(A,term,comb(a+j-1,j),M)
    A = mul(A,power(Q,p*a-e,M,one),M)
    start = mul(P,power(Q,e-1,M,one),M)
    inv = pow(Q[zero],-e,M)

    def step(state,d):
        row = {}
        for idx,v in mul(dict(state),A,M).items():
            if tuple(i%p for i in idx)==d:
                row[tuple(i//p for i in idx)] = v
        return tuple(sorted(row.items()))

    return tuple(sorted(start.items())),step,lambda x:dict(x).get(zero,0)*inv%M


def minimize(T,out):
    def classes(seq):
        table = {}
        return [table.setdefault(x,len(table)) for x in seq]

    part = classes(out)
    while True:
        new = classes((part[i],tuple(part[j] for j in row)) for i,row in enumerate(T))
        if new==part:
            break
        part = new
    R,Y = [None]*(1+max(part)),[None]*(1+max(part))
    for i,row in enumerate(T):
        R[part[i]] = tuple(part[j] for j in row)
        Y[part[i]] = out[i]
    return R,Y


def build(start,alphabet,step,output):
    states = [start]
    ids = {start:0}
    T,Y = [],[]
    for x in states:
        Y.append(output(x))
        row = []
        for d in alphabet:
            y = step(x,d)
            if y not in ids:
                ids[y] = len(states)
                states.append(y)
            row.append(ids[y])
        T.append(tuple(row))
    return minimize(T,Y)


def negate(aut):
    T,Y = aut
    return T,[not y for y in Y]


def project(aut,p):
    T,Y = aut
    # Pad visible coordinates by zero and allow any further hidden digits.
    final = {i for i,v in enumerate(Y) if v}
    pred = [[] for _ in Y]
    for i,row in enumerate(T):
        for j in row[:p]:
            pred[j].append(i)
    queue = deque(final)
    while queue:
        for i in pred[queue.popleft()]:
            if i not in final:
                final.add(i)
                queue.append(i)
    return build(frozenset([0]),range(len(T[0])//p),
                 lambda s,d:frozenset(j for i in s for j in T[i][p*d:p*d+p]),
                 lambda s:not s.isdisjoint(final))


def combine(autos,arity,p,op):
    def step(state,d):
        return tuple(T[i][d] for (T,_),i in zip(autos,state))

    def output(state):
        return op(tuple(Y[i] for (_,Y),i in zip(autos,state)))

    return build((0,)*len(autos),range(p**arity),step,output)


class Compiler:
    def __init__(self,p,k,series):
        self.data = library(p,k,series)
        self.p,self.k,self.sizes,self.cache = p,k,[],{}

    def formula(self,f,env=(),check=False):
        p,k = self.p,self.k
        if type(f) is bool:
            return None if check else ([(0,)*(p**len(env))],[f])
        require(type(f) is list and f and name(f[0]))
        op,*args = f
        digits = lambda:product(range(p),repeat=len(env))
        if op in ("exists","forall"):
            require(len(args)==2 and name(args[0]) and args[0] not in env)
            A = self.formula(args[1],env+(args[0],),check)
            if check:
                return
            R = project(A,p) if op=="exists" else negate(project(negate(A),p))
        elif op in ("and","or","not","iff"):
            require((op in ("and","or") and len(args)>0) or (op=="not" and len(args)==1)
                    or (op=="iff" and len(args)==2))
            autos = [self.formula(g,env,check) for g in args]
            if check:
                return
            fn = {"and":all,"or":any,"not":lambda x:not x[0],"iff":lambda x:x[0]==x[1]}
            R = combine(autos,len(env),p,fn[op])
        elif op in ("eq","le"):
            require(len(args)==2 and type(args[0]) is dict and type(args[1]) is int
                    and all(v in env and type(c) is int for v,c in args[0].items()))
            if check:
                return
            coeff = [args[0].get(x,0) for x in env]

            def step(b,d):
                if b is None:
                    return None
                u = b-sum(c*t for c,t in zip(coeff,d))
                return None if op=="eq" and u%p else u//p

            test = (lambda b:b==0) if op=="eq" else (lambda b:b>=0)
            R = build(args[1],list(digits()),step,test)
        elif op=="coef":
            require(len(args)==3 and name(args[0]) and args[0] in self.data)
            key,indices,residues = args
            require(type(indices) is list and len(indices)==self.data[key][0]
                    and all(v in env for v in indices) and type(residues) is list
                    and all(nat(v) and v<p**k for v in residues))
            if check:
                return
            if key not in self.cache:
                self.cache[key] = rational(p,k,self.data[key])
            start,step,value = self.cache[key]
            pos = [env.index(v) for v in indices]
            alphabet = [tuple(d[i] for i in pos) for d in digits()]
            R = build(start,alphabet,step,lambda x:value(x) in residues)
        else:
            raise ValueError("unknown operation")
        self.sizes.append([op,len(R[0])])
        return R


def parse(P):
    require(type(P) is dict and set(P)=={"kind","prime","precision","series","formula"}
            and P["kind"]=="cartier_logic")
    compiler = Compiler(P["prime"],P["precision"],P["series"])
    compiler.formula(P["formula"],check=True)
    return compiler


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="digit sections modulo a prime power", prime=P["prime"],
                precision=P["precision"],series=len(P["series"]))


def solve(P):
    compiler = parse(P)
    T,Y = compiler.formula(P["formula"])
    return dict(answer=Y[0],states=compiler.sizes)


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["cartier_logic"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_cartier_logic.py

~~~python
"""Coefficient recurrences, quantifier checks and infinite-family examples."""
from random import Random
import engine
import cartier_logic as cl


def problem(f,p=2,k=1):
    C = dict(arity=2,num=[[1,0,0],[-1,0,1]],
             den=[[1,0,0],[-1,1,0],[-2,1,1],[-1,1,2]])
    B = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])
    return dict(kind="cartier_logic",prime=p,precision=k,series={"C":C,"B":B},formula=f)


def recurrence(p,k,S):
    M = p**k
    data = cl.library(p,k,{"S":S})["S"]
    start,step,value = cl.rational(p,k,data)
    _,P,Q = data
    inv = pow(Q[0,0],-1,M)
    coeff = {}
    for i in range(13):
        for j in range(13):
            t = sum(c*coeff.get((i-a,j-b),0) for (a,b),c in Q.items() if a or b)
            coeff[i,j] = (P.get((i,j),0)-t)*inv%M
            x,y,state = i,j,start
            while x or y:
                state = step(state,(x%p,y%p))
                x,y = x//p,y//p
            assert value(state)==coeff[i,j]


def cat(v,r):
    return ["coef","C",[v,v],r]


def check(f,answer,k=1):
    P = problem(f,k=k)
    r = cl.solve(P)
    assert r["answer"]==answer,(f,r)
    assert cl.verify(P,r) and not cl.verify(P,dict(r,answer=not answer))
    assert engine.verify(P,engine.solve(P))
    print(answer,max(v for name,v in r["states"]))


if __name__=="__main__":
    cl.register()
    rng = Random(88)
    for p,k in [(2,1),(2,2),(2,3),(2,4),(3,2),(5,1)]:
        for _ in range(5):
            S = dict(arity=2,num=[[rng.randrange(-4,5),rng.randrange(3),rng.randrange(3)]
                                for _ in range(3)],den=[[-1,0,0],[3,1,0],[-2,0,1],
                                                       [rng.randrange(7),1,1]])
            recurrence(p,k,S)
    n = "n"
    check(["exists",n,["eq",{n:1},2**40]],True)
    check(["forall",n,["exists","m",["eq",{n:-3,"m":1},7]]],True)
    check(["exists",n,["forall","m",["le",{"m":1,n:-1},0]]],False)
    odd = ["forall","i",["forall","j",["or",["not",["eq",{"i":1,"j":1,n:-1},0]],
                                      ["coef","B",["i","j"],[1]]]]]
    check(["forall",n,["iff",cat(n,[1]),odd]],True)
    # Two distinct binary powers sum to n+1.
    two = ["exists","i",["exists","j",["and",["le",{"i":1,"j":-1},-1],
           ["eq",{"i":1,"j":1,n:-1},-1],cat("i",[1,3]),cat("j",[1,3])]]]
    check(["forall",n,["and",["iff",cat(n,[1]),cat(n,[1,3])],
                               ["iff",cat(n,[2]),two]]],True,k=2)
    check(["forall",n,["iff",cat(n,[5]),["and",cat(n,[1,3,5,7]),["le",{n:-1},-2]]]],
          True,k=3)
    check(["exists","h",["exists","b",["and",["le",{"h":-1},-1],["forall",n,
          ["forall","m",["or",["le",{n:1,"b":-1},-1],["not",["eq",{n:1,"h":1,"m":-1},0]],
                          ["iff",cat(n,[1]),cat("m",[1])]]]]]]],False)
    odd8 = lambda t:cat(t,[1,3,5,7])
    adj = ["exists","i",["and",odd8("i"),["eq",{n:1,"i":-3},2]]]
    gap = ["exists","i",["exists","j",["and",odd8("i"),odd8("j"),
           ["le",{"i":2,"j":-1},-2],["eq",{"i":1,"j":1,n:-1},-1]]]]
    triple = ["exists","i",["exists","j",["exists","t",["and",odd8("i"),odd8("j"),
              odd8("t"),["le",{"i":1,"j":-1},-1],["le",{"j":1,"t":-1},-1],
              ["eq",{"i":1,"j":1,"t":1,n:-1},-2]]]]]
    check(["forall",n,["and",["iff",cat(n,[1]),["le",{n:1},1]],
                        ["iff",cat(n,[2]),adj],["iff",cat(n,[6]),gap],
                        ["iff",cat(n,[4]),triple]]],True,k=3)
    assert not cl.recognizes(problem(cat(n,[0])))
    assert not cl.recognizes(problem(True,p=6))
    print("5070 coefficient comparisons passed.")
~~~
