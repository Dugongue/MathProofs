# Counting in powers of finite additive structures

**Result.** Fix a prime $p$. Start from finitely many blocks. Each block gives a finite abelian $p$-group for each sort and a list of additive relations between sorts. Take $n_i$ copies of each block $i$, where the nonnegative multiplicities are independently quantified. The groups in a sort form their direct product and a relation holds when it holds in every copy.

The solver decides formulas with sort quantifiers, linear tests on the multiplicities and signed comparisons between numbers of satisfying tuples. These counts may have different lengths and sorts. They may be nested inside formulas being counted. Available relations include graphs of homomorphisms, simultaneous kernels of linear congruences and graphs of actions of specified operators. A common application is a finite module with several named additive operators, replicated in unknown multiplicities.

The implementation reduces to the original Engine's power-sum and linear arithmetic routines. Its proofs below are informal. The finite blocks must be given. No recognition of arbitrary module decomposition problems is required.

## 1. A finite description of a growing tuple

Work in one block with $n$ copies. Keep the previously assigned elements in the first $m$ copies, with zero in the remaining copies. The occupied columns need not be linearly independent. When adjoining an element of a sort with group $A$, choose its first $m$ entries explicitly. Its remaining entries form a tuple in $A^{n-m}$. Record the subgroup $H$ they generate inside $A$.

Fix a minimal list of generators $h_1,\ldots,h_d$ of each subgroup. One may normalize the tail to $(h_1,\ldots,h_d,0,\ldots,0)$ while leaving every previous assignment unchanged. To prove this, take $E$ large enough that $p^E$ kills every group of the block. Invertible matrices over $\mathbb Z/p^E$ act by mixing tail columns with the same matrix on every sort. Each named homogeneous additive relation is preserved in both directions. The previous tails are zero.

A list generates $H$ exactly when its images span $H/pH$. Indeed if its span $B$ satisfies $H=B+pH$, iterating gives $H=B+p^jH$ and eventually $H=B$. In particular $d=\dim_{\mathbb F_p}H/pH$. For a generating list of length $r=n-m$, regard it as a map from $(\mathbb Z/p^E)^r$ onto $H$. Modulo $p$, choose a basis mapping to the images of the fixed generators followed by zeros. Lift that basis arbitrarily. Each desired image differs from its current image by an element of $pH$, so adjust each lift by $p$ times a preimage of the discrepancy divided in $H$ by $p$. The adjusted lifts still form a basis because their determinant is a unit. They realize the required normalization. This argument works for noncyclic $H$ and simultaneously preserves relations between different sorts.

## 2. Counting the normalization cases

If $|pH|=p^e$, the number of tails with generated subgroup exactly $H$ is
$$p^{er}\prod_{j=0}^{d-1}(p^r-p^j).$$
In the quotient, the $d$ rows of the coordinate matrix must be independent. Successively avoid their previous span, then lift each of the $r$ columns through $p^e$ choices. This multiplicity is positive exactly when $r\ge d$, including the trivial subgroup case. The implementation enumerates all subgroups by adjoining one element at a time breadth first. A shortest path provides a minimal generating list. Every extension appends at most $\log_p |A|$ occupied columns, independently of $n$.

Now return to all blocks. Multiply the local extension counts. For each fixed state they are polynomials with rational coefficients in the variables $p^{n_i}$, since the previous occupied lengths are known. Existential and universal quantifiers use the guards $n_i\ge m_i+d_i$. Counting a tuple multiplies its successive extension counts. On any impossible path the first impossible extension already has multiplicity zero, so spurious later calculations cannot contribute.

## 3. Dimension elimination

For a comparison of counts, group paths with the same translated truth predicate. Each group contributes its polynomial when that predicate holds and contributes zero otherwise. Split on the resulting finite family of predicates. This also handles nested comparisons by induction.

Clear denominators. Equalities of sums of integer multiples of $p^{L_i(n)}$ use the Engine's single-base power-sum reduction. For nonnegativity, select maximum exponents on the positive and negative sides by linear constraints. An exponent dominated coordinatewise by one on the same side can be omitted as a candidate because $n_i\ge0$. If the maxima differ by at least $K$ with $p^K$ larger than the sum of absolute coefficients, the larger side wins. Otherwise branch on the exact gap and combine the selected two terms into one term at the smaller exponent. This decreases the number of terms. The result has only linear dimension tests and passes to integer elimination with the multiplicity quantifiers guarded by nonnegativity.

## 4. An application covering every bounded-exponent abelian p-group

For exponent dividing $p^e$, take one cyclic block for each order $p,\ldots,p^e$. Every finite abelian group of this exponent type occurs. For completeness, choose an element $x$ of maximum order $p^a$ in a nontrivial such group. A homomorphism to $\mathbb Z/p^a$ sending $x$ to one on its cyclic subgroup can be extended one element at a time. If a new $y$ has order $p^t$ modulo the current subgroup, its multiple $p^t y$ already has an image annihilated by $p^{a-t}$. That image is divisible by $p^t$ in the target. Choose any corresponding preimage for $y$. This is consistent because every relation on the new generator uses a multiple of $p^t$. The resulting homomorphism splits off the cyclic subgroup of $x$. Induct on the smaller kernel.

For $G=(\mathbb Z/p)^a\times(\mathbb Z/p^2)^b$, put $K=\{x:px=0\}$. The solver establishes $|K|^2\ge |G|$, with equality precisely when $a=0$, and checks $K=pG$ precisely in that same case. A two-sort test uses the map
$$(\mathbb Z/4\times\mathbb Z/2)^n\to(\mathbb Z/2)^n,\qquad (x,y)\mapsto x+y\bmod 2.$$
It proves that every target has as many lifts as there are ordered pairs in the target group.

## Interface and checks

Call `additive_powers.register()` to add the additive_powers atom. The field prime gives $p$. The dictionary blocks has one key per dimension variable and one common set of sort names inside every block. A list $[e_1,\ldots,e_j]$ means the product of cyclic groups of orders $p^{e_i}$. The empty list is the trivial group. The prefix contains one quantifier for each block multiplicity, in the desired order.

Each entry of relations is a pair consisting of an ordered sort list and a dictionary mapping blocks to lists of equations. Each equation is a pair of a positive exponent $b$ and a flattened coefficient row, giving a zero test modulo $p^b$. Flatten components in argument order, then coordinate order. A coefficient $c$ on a component of order $p^a$ must satisfy $p^b\mid cp^a$. An omitted block imposes no equation for that relation.

| Formula | Interpretation |
|---|---|
| ["rel", name, indices] | Evaluate a relation at zero-based bound-variable indices in binding order |
| ["dim", formula] | A quantifier-free arithmetic formula on multiplicities |
| ["exists", sort, body] or ["forall", sort, body] | Append one variable of that sort |
| ["count", comparison, [weight, sorts, body], ...] | Compare a weighted sum of satisfying tuple counts with zero using = or >= |

Each count term appends its own list of sorts. An empty list with true body contributes its weight. Use Booleans, and, or and not to combine tests. The verifier checks the arithmetic certificate against the recomputed translation.

Run `python test_additive_powers.py` after extraction. Tests passed nine universal statements and 60 direct two-sort counting comparisons. The cost may be high even with few quantifiers because the implementation enumerates subgroups inside the finite blocks, then cases for their occupied columns. No ambient multiplicity bound is used.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Modules.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Modules.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## additive_powers.py

~~~python
"""Counting in variable powers of finite multi-sorted additive structures."""
from collections import deque
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, lcm, prod
import arithmetic
import rational
import engine


def need(x):
    if not x:
        raise ValueError("invalid additive power problem")


def name(x):
    return type(x) is str and bool(x)


def neg(f):
    if type(f) is bool:
        return not f
    return f[1] if f[0]=="not" else ["not",f]


def logic(op,args):
    unit = op=="and"
    seen = {}
    for f in args:
        if f is unit:
            continue
        if f is (not unit):
            return not unit
        if engine.canonical(neg(f)) in seen:
            return not unit
        seen[engine.canonical(f)] = f
    if not seen:
        return unit
    if len(seen)==1:
        return next(iter(seen.values()))
    return [op,*seen.values()]


def both(*args):
    return logic("and",args)


def either(*args):
    return logic("or",args)


def plus(A,B,c=1):
    R = A.copy()
    for i,v in B.items():
        R[i] = R.get(i,0)+c*v
    return {i:v for i,v in R.items() if v}


def times(A,B):
    R = {}
    for u,x in A.items():
        for v,y in B.items():
            t = tuple(a+b for a,b in zip(u,v))
            R[t] = R.get(t,0)+x*y
    return {i:v for i,v in R.items() if v}


def sign(A,p,dims,op):
    scale = lcm(*(v.denominator for v in A.values()))
    B = {i:int(c*scale) for i,c in A.items() if c}
    if op=="=":
        return rational.compile_power_sum(p,1,[[c,[0,dict(zip(dims,i))]] for i,c in B.items()])

    def gap(i,j,eq,b):
        d = {x:a-c for x,a,c in zip(dims,i,j) if a!=c}
        if not d:
            return b==0 if eq else b<=0
        if eq and b%gcd(*d.values()):
            return False
        if not eq and b<=0 and all(a>=0 for a in d.values()):
            return True
        if not eq and b>0 and all(a<=0 for a in d.values()):
            return False
        return ["=" if eq else ">=",d,b]

    def maximal(S):
        return [i for i in S if not any(i!=j and all(a<=b for a,b in zip(i,j)) for j in S)]

    def go(C):
        pos = maximal([i for i,v in C.items() if v>0])
        minus = maximal([i for i,v in C.items() if v<0])
        if not minus or not pos:
            return not minus
        K,c = 1,sum(map(abs,C.values()))
        while p**K<=c:
            K += 1
        out = []
        for i,j in product(pos,minus):
            test = both(*(gap(i,x,False,0) for x in pos),*(gap(j,x,False,0) for x in minus))
            cases = [gap(i,j,False,K)]
            for k in range(1-K,K):
                eq = gap(i,j,True,k)
                if eq is False:
                    continue
                rest = {t:x for t,x in C.items() if t not in (i,j)}
                val = C[i]*p**max(k,0)+C[j]*p**max(-k,0)
                if val:
                    rest[j if k>=0 else i] = val
                cases.append(both(eq,go(rest)))
            out.append(both(test,either(*cases)))
        return either(*out)
    return go(B)


def subgroups(D,p):
    A = list(product(*(range(m) for m in D)))
    start = frozenset([A[0]])
    seen,todo,types = {start},deque([(start,())]),[]
    while todo:
        H,gens = todo.popleft()
        k = len(H)
        v = 0
        while k>1:
            k //= p
            v += 1
        types.append((gens,v-len(gens)))
        for x in A:
            if x in H:
                continue
            S,t = set(H),x
            while t not in H:
                S.update(tuple((a+b)%d for a,b,d in zip(h,t,D)) for h in H)
                t = tuple((a+b)%d for a,b,d in zip(x,t,D))
            K = frozenset(S)
            if K not in seen:
                seen.add(K)
                todo.append((K,gens+(x,)))
    return A,types


def check(P):
    need(type(P) is dict and set(P)=={"kind","prime","blocks","relations","prefix","formula"}
         and P["kind"]=="additive_powers")
    p,B,R = P["prime"],P["blocks"],P["relations"]
    need(type(p) is int and p>=2 and all(p%i for i in range(2,isqrt(p)+1)))
    need(type(B) is dict and B and all(map(name,B)) and type(R) is dict and all(map(name,R)))
    prefix = P["prefix"]
    need(arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=True))
         and sorted(x[1] for x in prefix)==sorted(B))
    sorts = None
    for block in B.values():
        need(type(block) is dict and block and all(map(name,block)))
        if sorts is None:
            sorts = set(block)
        need(set(block)==sorts)
        for exps in block.values():
            need(type(exps) is list and all(type(a) is int and a>0 for a in exps))
    for r in R.values():
        need(type(r) is list and len(r)==2 and type(r[0]) is list and type(r[1]) is dict
             and all(s in sorts for s in r[0]) and set(r[1])<=set(B))
        for label,eqs in r[1].items():
            e = [a for s in r[0] for a in B[label][s]]
            need(type(eqs) is list)
            for t in eqs:
                need(type(t) is list and len(t)==2 and type(t[0]) is int and t[0]>0
                     and type(t[1]) is list and len(t[1])==len(e)
                     and all(type(c) is int and (c*p**a)%p**t[0]==0 for a,c in zip(e,t[1])))

    def valid(f,env):
        if type(f) is bool:
            return
        need(type(f) is list and f and name(f[0]))
        op,*a = f
        if op=="rel":
            need(len(a)==2 and a[0] in R and type(a[1]) is list
                 and all(type(i) is int and 0<=i<len(env) for i in a[1])
                 and [env[i] for i in a[1]]==R[a[0]][0])
        elif op=="dim":
            need(len(a)==1 and arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=a[0])))
        elif op in ("and","or","not"):
            need(a and (op!="not" or len(a)==1))
            for child in a:
                valid(child,env)
        elif op in ("exists","forall"):
            need(len(a)==2 and a[0] in sorts)
            valid(a[1],env+[a[0]])
        elif op=="count":
            need(a and a[0] in ("=",">="))
            for term in a[1:]:
                need(type(term) is list and len(term)==3 and type(term[0]) is int
                     and type(term[1]) is list and all(s in sorts for s in term[1]))
                valid(term[2],env+term[1])
        else:
            raise ValueError("unknown operation")
    valid(P["formula"],[])


class Reduction:
    def __init__(self,P):
        check(P)
        self.P,self.p,self.dims = P,P["prime"],sorted(P["blocks"])
        self.zero = (0,)*len(self.dims)
        self.one = {self.zero:1}
        self.cache = lru_cache(None)(subgroups)

    def local(self,i,rows,env,sort):
        p,d = self.p,self.dims[i]
        D = tuple(p**a for a in self.P["blocks"][d][sort])
        A,types = self.cache(D,p)
        m = len(rows[0]) if rows else 0

        def var(k):
            return tuple(k if j==i else 0 for j in range(len(self.dims)))

        for gens,r in types:
            k = len(gens)
            w = {var(r):F(1,p**(m*r))}
            for j in range(k):
                w = times(w,{var(1):F(1,p**m),self.zero:-p**j})
            padded = tuple(row+((0,)*len(self.P["blocks"][d][s]),)*k
                           for row,s in zip(rows,env))
            guard = [">=",{d:1},m+k] if k else True
            for vals in product(A,repeat=m):
                yield padded+(vals+gens,),w,guard

    def expand(self,state,env,sort):
        options = [list(self.local(i,rows,env,sort)) for i,rows in enumerate(state)]
        for choices in product(*options):
            w = self.one
            for _,v,_ in choices:
                w = times(w,v)
            yield tuple(x[0] for x in choices),w,both(*(x[2] for x in choices))

    def descend(self,state,env,sorts):
        if not sorts:
            yield state,self.one
            return
        for nxt,w,_ in self.expand(state,env,sorts[0]):
            for final,u in self.descend(nxt,env+[sorts[0]],sorts[1:]):
                yield final,times(w,u)

    def relation(self,key,indices,state):
        blocks = self.P["relations"][key][1]
        for d,rows in zip(self.dims,state):
            for column in zip(*(rows[j] for j in indices)):
                values = [x for part in column for x in part]
                for b,coeff in blocks.get(d,[]):
                    if sum(a*x for a,x in zip(coeff,values))%self.p**b:
                        return False
        return True

    def translate(self,f,state,env):
        if type(f) is bool:
            return f
        op,*a = f
        if op=="dim":
            return a[0]
        if op=="rel":
            return self.relation(a[0],a[1],state)
        if op=="not":
            return neg(self.translate(a[0],state,env))
        if op in ("and","or"):
            return logic(op,(self.translate(g,state,env) for g in a))
        if op in ("exists","forall"):
            ex = op=="exists"
            new = env+[a[0]]
            return logic("or" if ex else "and",
                (both(cond,self.translate(a[1],s,new)) if ex else
                 either(neg(cond),self.translate(a[1],s,new))
                 for s,_,cond in self.expand(state,env,a[0])))
        groups = {}
        for c,sorts,g in a[1:]:
            for s,w in self.descend(state,env,sorts):
                test = self.translate(g,s,env+sorts)
                key = engine.canonical(test)
                groups[key] = test,plus(groups.get(key,(None,{}))[1],w,c)
        tests,base = [],{}
        for f,w in groups.values():
            if f is True:
                base = plus(base,w)
            elif f is not False and w:
                tests.append((f,w))

        def branch(j,A):
            if j==len(tests):
                return sign(A,self.p,self.dims,a[0])
            g,w = tests[j]
            y,n = branch(j+1,plus(A,w)),branch(j+1,A)
            return y if y==n else either(both(g,y),both(neg(g),n))

        return branch(0,base)


def compile_problem(P):
    solver = Reduction(P)
    f = solver.translate(P["formula"],tuple(() for _ in solver.dims),[])
    for q,x in reversed(P["prefix"]):
        f = either(["<",{x:1},0],f) if q=="forall" else both([">=",{x:1},0],f)
    return dict(kind="arithmetic",prefix=P["prefix"],formula=f)


def recognizes(P):
    try:
        check(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="tail subgroup counts",blocks=len(P["blocks"]))


def solve(P):
    return arithmetic.solve(compile_problem(P))


def verify(P,R):
    try:
        return arithmetic.verify(compile_problem(P),R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["additive_powers"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_additive_powers.py

~~~python
from itertools import product
from random import Random
import engine
import additive_powers as ap


def task(p,f):
    return dict(kind="additive_powers",prime=p,prefix=[["forall","a"],["forall","b"]],
                blocks={"a":{"X":[1]},"b":{"X":[2]}},
                relations={"k":[["X"],{"b":[[2,[p]]]}],
                           "mult":[["X","X"],{"a":[[1,[0,-1]]],"b":[[2,[p,-1]]]}]},formula=f)


def iff(x,y):
    return ["and",["or",["not",x],y],["or",x,["not",y]]]


def check(P,answer=True):
    r = ap.solve(P)
    assert r["answer"]==answer and ap.verify(P,r),(P,r)
    assert not ap.verify(P,dict(r,answer=not answer))


if __name__=="__main__":
    ap.register()
    K = ["rel","k",[0]]
    kk = ["and",K,["rel","k",[1]]]
    for p in (2,3):
        equality = ["count","=",[1,["X","X"],kk],[-1,["X"],True]]
        P = task(p,iff(equality,["dim",["=",{"a":1},0]]))
        check(P)
        check(task(p,["count",">=",[1,["X","X"],kk],[-1,["X"],True]]))
        image = ["exists","X",["rel","mult",[1,0]]]
        check(task(p,["forall","X",["or",["not",image],K]]))
        check(task(p,iff(["forall","X",["or",["not",K],image]],["dim",["=",{"a":1},0]])))
    p = 2
    # Every B-valued tuple has 4^n lifts from (Z/4 x Z/2)^n.
    proj = ["rel","map",[0,1]]
    P = dict(kind="additive_powers",prime=p,prefix=[["forall","n"]],
             blocks={"n":{"A":[2,1],"B":[1]}},
             relations={"map":[["B","A"],{"n":[[1,[-1,1,1]]]}]},
             formula=["forall","B",["count","=",[1,["A"],proj],[-1,["B","B"],True]]])
    check(P)
    assert engine.verify(P,engine.solve(P))
    rng = Random(302)
    for _ in range(60):
        n = rng.randrange(3)
        row = [rng.randrange(2) for _ in range(3)]
        P["relations"]["map"][1]["n"][0][1] = row
        X = list(product(product(range(4),range(2)),repeat=n))
        Y = list(product(range(2),repeat=n))
        true_count = sum(all((a*row[0]+b*row[1]+c*row[2])%2==0
                             for a,(b,c) in zip(y,x)) for y in Y for x in X)
        threshold = true_count+rng.choice([-1,0,1])
        P["formula"] = ["or",["not",["dim",["=",{"n":1},n]]],
                        ["count",">=",[1,["B","A"],proj],[-threshold,[],True]]]
        check(P,true_count>=threshold)
    P["relations"]["map"][1]["n"] = [[2,[1,0,0]]]
    assert not ap.recognizes(P)
    print("9 universal statements and 60 enumerated two-sort counts passed.")
~~~
