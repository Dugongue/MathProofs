# Prime spectra of field towers with variable characteristic

Let $p$ vary over **all primes**, $n\ge1$ and $L\ge3$ over the integers in the indicated ranges, and $q=p^n$. Consider the base groups of $\mathbb F_q$ and the exact-degree-$L$ elements of $\mathbb F_{q^L}$ with their joint trace and norm. Use the VariableTower language with two restrictions on base equations.

* Additive equations have fixed integer coefficients, including their target, with no Frobenius powers.
* Monomial equations have fixed integer exponents and target $1$ or $-1$.

Keep arbitrary alternation, signed comparisons of counts of base tuples, fixed orbit capacity tests and directed distances within conjugacy cycles. Integer guards may now use $p$ itself in addition to $n,L$ and local integer variables.

**Theorem.** The truth set on prime inputs is the restriction of an effectively computable Presburger set in $(p,n,L)$ and any additional integer parameters. After quantifying the other parameters, the prime spectrum is a finite table followed by a list of reduced residue classes. Validity for all primes, existence for some prime, infinitude and cofiniteness are decidable.

For example, at every height and every base degree, every pair of trace and nonzero norm labels at least two different full-degree conjugacy classes precisely for primes $p\ge11$. The test is universal over both degrees. For an example involving $p$ in an integer guard, a square root of $-1$ at base degree $n=p$ exists precisely at $p=2$ or $p\equiv1\bmod4$.

The following argument is informal. It uses the finite counting results of LowTower and the partition construction of VariableTower. The key additional step is uniformity in the characteristic of the base structure.

## 1. A generic base computation

Run the orbit reduction of VariableTower, keeping $p$ as an integer parameter. In this reduction a fresh orbit requires fixed capacity tests. A single bound on $p$ makes all these tests true for every $n,L$. Indeed LowTower gives a height above which the requisite capacity holds everywhere. Below that height there are only finitely many heights to consider, each with a computable sufficient lower bound on $q$. Use $q\ge p$.

We show that every remaining base sentence has, for all primes above a computable bound, a truth table depending only on $q$ modulo a fixed positive integer. We compute the table and the bound together. All generic calculations assume odd characteristic.

Homogenize the additive target by a distinguished nonzero additive coordinate $u$, so the target $c$ is represented by $cu$. Any choice of $u$ is equivalent under additive automorphisms because there are only integer coefficients. In the multiplicative group distinguish the unique element $v$ of order two by $v^2=1$ and $v\ne1$. Move a target of $-1$ to the left as $v^{-1}$. At the end existentially quantify the distinguished coordinates under these restrictions. Any joint relation between the two base sorts has already been reduced to Boolean combinations, counts and projections after the abundant capacity step.

Maintain Boolean combinations of two kinds of predicates. One kind is a homogeneous integer matrix equation in one group with some auxiliary columns existentially projected out. The other is a table indexed by the residue of $q$ and independent of group variables. Boolean combinations of such tables use a common multiple of the moduli.

For a matrix $A$ with $c$ columns and nonzero diagonal entries $d_1,\ldots,d_r$ after integer elementary row and column operations, the kernel sizes are
$$q^{c-r}\qquad\text{and}\qquad(q-1)^{c-r}\prod_{i=1}^r\gcd(d_i,q-1)$$
in the additive and multiplicative groups respectively, provided $p$ exceeds the absolute values of all nonzero entries on the diagonal. The operations are invertible in either group. Diagonalization uses Euclidean division in the pivot row and column, restarting with a smaller nonzero absolute value whenever elimination leaves a remainder. Once a pivot is cleared recurse on the smaller matrix. In the additive group multiplication by each retained diagonal entry is invertible. In the cyclic multiplicative group its kernel has size the indicated greatest common divisor. Record all absolute pivot sizes in the bound. The multiplicative factors are periodic in $q$ with period dividing the least common multiple of the diagonal sizes.

For a count term expand its predicate as an integer linear combination of indicators of conjunctions by replacing negation with one minus the indicator and conjunction with multiplication. In each conjunction combine projected systems within each sort with disjoint auxiliary columns. Fix the old variables. Feasibility is itself projection in that sort. When feasible the solution set on new and auxiliary variables is a coset of the kernel on those columns. Each point in its projection to the new variables has multiplicity the kernel size on auxiliary columns alone. Divide the two kernel sizes. The exponent of the group size in the quotient is nonnegative because the increase in rank cannot exceed the number of added columns.

Consequently on each joint feasibility pattern a signed comparison tests a sum of terms
$$c_r q^a(q-1)^b,\qquad a,b\ge0,$$
with rational coefficients $c_r$ indexed by $r=q\bmod m$. Handle each residue separately. If the polynomial is zero its sign is fixed. Otherwise write $C$ for its leading coefficient and $S$ for the sum of absolute values of all lower coefficients. At $q>S/|C|$ the leading term determines its sign, so include $\lfloor S/|C|\rfloor$ in the characteristic bound. Combine the answers by Boolean cases on feasibility. Existential quantifiers test a nonzero count, universal quantifiers test zero count of the complement. This proves the maintained form by induction. When no group variables remain, homogeneous projections contain zero and are true. The sign tables give the claimed residue computation.

## 2. Turning field sizes into integer guards

Let $B$ be the maximum of two, the capacity bound, all pivot bounds and the polynomial sign bounds across the computation. Every prime factor of any computed period is at most $B$, since the periods arise from least common multiples of the diagonal sizes and divisors thereof.

For $p>B$ and a table of period $m$, enumerate the units $r$ modulo $m$. Under the guard $p\equiv r\bmod m$, the sequence $p^n\bmod m$ is exactly periodic in $n$ by multiplication in the unit group. Compose with the truth table to obtain a Presburger predicate. This includes modulus one with its single residue. Combining with the original integer guards gives the result for all large primes simultaneously. For each prime $p\le B$ apply VariableTower at that fixed characteristic with the additional equality fixing the integer parameter $p$. The finite union completes the proof of the Presburger assertion.

## 3. Prime quantification

Project integer quantifiers other than the outer prime parameter first, respecting the lower bounds for $n,L$. In the resulting unary formula all comparison literals have stable truth for $p$ greater than the absolute values of their right sides, since a nonzero integer coefficient has absolute value at least one. Congruences use a common modulus $M$. Increase the cutoff $N$ if necessary beyond every individual modulus, so each prime above $N$ is coprime to $M$. Evaluate the resulting table on its unit classes and check all primes through $N$ directly. Each retained unit class contains infinitely many primes by [Dirichlet's theorem on arithmetic progressions](https://ocw.mit.edu/courses/18-785-number-theory-i-fall-2021/mit18_785f21_lec18.pdf#page=1). Thus some retained class is equivalent to infinitude and all unit classes being retained is equivalent to cofiniteness. The finite table resolves existence and universality as well.

## Interface

Install variable_tower.py and its dependencies from VariableTower. Use kind prime_towers, a primes field equal to all, some, infinite or cofinite, and the prefix and formula of VariableTower under the restrictions above. The prefix binds n and L and can include other ordinary integer variables. The name p is reserved for the outer prime.

For primes through the returned cutoff through, membership is listed in finite. For larger primes use residues modulo modulus. The generic_formula is valid on primes greater than generic_after. Verification replays the symbolic computation and checks arithmetic certificates at the exceptional characteristics. Periods, sign bounds and finite tables can be large. Quantifying several independent prime variables and allowing arbitrary nonzero monomial targets are outside the result.

Run python test_prime_towers.py after extraction. The checks include twelve quantified prime spectra, rejection of modified residues and 333 direct finite-field comparisons of nested counts in both sorts.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as PrimeTowers.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("PrimeTowers.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## prime_towers.py

~~~python
"""Arithmetic on prime characteristics and two moving field degrees."""
from fractions import Fraction as F
from math import gcd,isqrt,lcm,prod
import arithmetic
import engine
import frobenius_logic as fl
import mixed_tower as mt
import variable_tower as vt
import low_tower as lt
from frobenius_logic import need,conj,disj,negate


class Generic(mt.Mixed):
    def __init__(self):
        self.bound = 2

    def kernel(self,A,k,add):
        d = list(mt.int_diag(A))
        self.bound = max([self.bound]+d)
        if add:
            return k-len(d),(1,)
        return k-len(d),tuple(prod(gcd(i-1,t) for t in d) for i in range(lcm(*d)))

    def signs(self,op,terms):
        period = lcm(*(len(s) for c,A,s,g in terms),
                     *(len(g[2]) for c,A,s,g in terms if type(g) is not bool))
        tail = []
        for i in range(period):
            B = []
            for c,A,s,g in terms:
                if g is True or (g is not False and g[2][i%len(g[2])]):
                    B = mt.plus(B,[c*s[i%len(s)]*x for x in A])
            while B and not B[-1]:
                B.pop()
            if not B:
                tail.append(True)
                continue
            leading = B.pop()
            tail.append(op==">=" and leading>0)
            self.bound = max(self.bound,int(sum(map(abs,B))/abs(leading)))
        return fl.clock((),tuple(tail))

    def count(self,env,op,terms):
        pieces = []
        for weight,new,child in terms:
            for atoms,c in fl.indicator(child).items():
                guard = conj(a for a in sorted(atoms) if a[0]=="time")
                if guard is False:
                    continue
                conditions = []
                A = [1]
                for sort in ("+","*"):
                    n,k = env.count(sort),new.count(sort)
                    groups = [a for a in sorted(atoms) if a[0]=="project" and a[1]==sort]
                    m = sum(a[3] for a in groups)
                    rows,left = [],0
                    for _,_,matrix,r in groups:
                        rows.extend(row[:n+k]+(0,)*left+row[n+k:]+(0,)*(m-left-r)
                                    for row in matrix)
                        left += r
                    whole = tuple(row[n:] for row in rows)
                    aux = tuple(row[n+k:] for row in rows)
                    a,u = self.kernel(whole,k+m,sort=="+")
                    b,v = self.kernel(aux,m,sort=="+")
                    need(a>=b)
                    for _ in range(a-b):
                        A = mt.times(A,[0,1] if sort=="+" else [-1,1])
                    conditions.append(mt.projected(sort,rows,k+m,n))
                s = tuple(F(u[i%len(u)],v[i%len(v)]) for i in range(lcm(len(u),len(v))))
                pieces.append((conj(conditions),(weight*c,A,s,guard)))
        tests = sorted(set(t for t,v in pieces if t is not True))

        def branch(i,chosen):
            if i==len(tests):
                return self.signs(op,[v for g,v in pieces if g is True or g in chosen])
            test = tests[i]
            yes,no = branch(i+1,chosen|{test}),branch(i+1,chosen)
            if yes==no:
                return yes
            return disj([conj([test,yes]),conj([negate(test),no])])
        return branch(0,set())

    def compile(self,f,env):
        if type(f) is bool:
            return f
        op,*a = f
        if op=="capacity":
            return True
        if op=="lin":
            row = (-a[1],)+tuple(x[0] if x else 0 for x in a[0])
            return mt.projected("+",[row],0,env.count("+"))
        if op=="mon":
            row = (-int(a[1]==-1),)+tuple(a[0])
            return mt.projected("*",[row],0,env.count("*"))
        return super().compile(f,env)

    def sentence(self,f):
        g = self.compile(f,["+","*"])
        if type(g) is bool or g[0]=="time":
            return g
        nonzero = negate(mt.projected("+",[(1,)],0,1))
        sign = conj([mt.projected("*",[(2,)],0,1),negate(mt.projected("*",[(1,)],0,1))])
        return negate(self.count([],"=",[(1,["+","*"],conj([nonzero,sign,g]))]))


def restricted(f):
    if type(f) is bool:
        return
    op,*a = f
    if op=="lin":
        need(all(len(row)<=1 for row in a[0]))
    if op=="mon":
        need(a[1] in (1,-1))
    if op in ("and","or","not","iff"):
        for g in a:
            restricted(g)
    if op in ("exists","forall","integer_exists","integer_forall"):
        restricted(a[1])
    if op=="count":
        for term in a[1:]:
            restricted(term[2])


def variable(P,p):
    return dict(kind="variable_tower",prime=p,prefix=[["exists","p"]]+P["prefix"],formula=P["formula"])


def parse(P):
    need(type(P) is dict and set(P)=={"kind","primes","prefix","formula"}
         and P["kind"]=="prime_towers" and P["primes"] in ("all","some","infinite","cofinite")
         and type(P["prefix"]) is list)
    R = vt.Reduction(variable(P,3))
    restricted(P["formula"])
    return R


def power_clock(C):
    if type(C) is bool:
        return C
    m = len(C[2])
    rows = []
    for r in range(m):
        if gcd(r,m)!=1:
            continue
        i,cycle = r,[]
        while True:
            cycle.append(C[2][i])
            if i==1%m:
                break
            i = i*r%m
        T = fl.clock((),tuple(cycle[-1:]+cycle[:-1]))
        rows.append(vt.both(["mod",{"p":1},r,m],fl.degree_formula(T,"n")))
    return vt.either(*rows)


def generic(P):
    R = parse(P)
    G = Generic()
    for L in range(3,lt.first_height(R.k)):
        while not lt.sufficient(G.bound+1,L,R.k):
            G.bound += 1
    f = vt.either(*(vt.both(g,power_clock(G.sentence(b))) for g,b in R.pieces))
    prefix = R.prefix.copy()
    while len(prefix)>1:
        quant,x = prefix[-1]
        h = f if quant=="exists" else vt.neg(f)
        if x in ("n","L"):
            h = vt.both([">=",{x:1},1 if x=="n" else 3],h)
        value = vt.project(prefix,h,x)
        f = value if quant=="exists" else vt.neg(value)
        prefix.pop()
    return G.bound,f


def prime(p):
    return p>=2 and all(p%i for i in range(2,isqrt(p)+1))


def univariate(f,p):
    if type(f) is bool:
        return f
    op,*a = f
    if op=="not":
        return not univariate(a[0],p)
    if op in ("and","or"):
        return (all if op=="and" else any)(univariate(g,p) for g in a)
    x = a[0].get("p",0)*p-a[1]
    if op in ("mod","nmod"):
        return (x%a[2]==0)==(op=="mod")
    return {"=":x==0,"!=":x!=0,"<":x<0,">":x>0,"<=":x<=0,">=":x>=0}[op]


def exceptional(P,p):
    Q = vt.compile_problem(variable(P,p))
    Q["formula"] = vt.both(["=",{"p":1},p],Q["formula"])
    return Q


def profile(P,saved=None):
    B,g = generic(P)
    _,code = arithmetic._parse(dict(kind="arithmetic",prefix=[["exists","p"]],formula=g))
    N,M = B,1
    for row in code:
        if len(row)==4:
            op,a,b,m = row
            if m:
                M = lcm(M,m)
                N = max(N,m)
            else:
                N = max(N,abs(b))
    finite,checks = [],[]
    for p in range(2,N+1):
        if not prime(p):
            continue
        if p<=B:
            Q = exceptional(P,p)
            if saved is None:
                proof = arithmetic.solve(Q)
            else:
                proof = saved[len(checks)]
                need(arithmetic.verify(Q,proof))
            checks.append(proof)
            value = proof["answer"]
        else:
            value = univariate(g,p)
        if value:
            finite.append(p)
    if saved is not None:
        need(type(saved) is list and len(saved)==len(checks))
    units = [r for r in range(M) if gcd(r,M)==1]
    residues = [r for r in units if univariate(g,N+1+(r-N-1)%M)]
    all_tail = len(residues)==len(units)
    answers = dict(all=all_tail and all(p in finite for p in range(2,N+1) if prime(p)),
                   some=bool(residues or finite),infinite=bool(residues),cofinite=all_tail)
    return dict(answer=answers[P["primes"]],through=N,finite=finite,modulus=M,
                residues=residues,generic_after=B,generic_formula=g,checks=checks)


def recognizes(P):
    try:
        parse(P)
        return True
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="prime residue classes and degree arithmetic")


def solve(P):
    return profile(P)


def verify(P,R):
    try:
        return type(R) is dict and engine.canonical(profile(P,R["checks"]))==engine.canonical(R)
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["prime_towers"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_prime_towers.py

~~~python
from random import Random
import prime_towers as pt
import variable_tower as vt
import trace_norm_logic as tn
import frobenius_logic as fl
import engine


def check(f,truth,mode="all",n="forall",L="forall"):
    P = dict(kind="prime_towers",primes=mode,prefix=[[n,"n"],[L,"L"]],formula=f)
    R = pt.solve(P)
    print(R["answer"],R["through"],R["finite"],R["modulus"],R["residues"],flush=True)
    assert pt.verify(P,R)
    for p in range(2,150):
        if pt.prime(p):
            v = p in R["finite"] if p<=R["through"] else p%R["modulus"] in R["residues"]
            assert v==truth(p),(P,p,R)
    sample = [truth(p) for p in range(2,150) if pt.prime(p)]
    tail = [truth(p) for p in range(50,150) if pt.prime(p)]
    assert R["answer"]==dict(all=all(sample),some=any(sample),infinite=any(tail),cofinite=all(tail))[mode]
    R["residues"].append(-1)
    assert not pt.verify(P,R)
    return P


def random_checks():
    rng = Random(173)
    fields = {p:tn.Field(p,1) for p in (5,7,11,13,17,19,23)}
    checked = 0
    for i in range(50):
        rows = [[rng.randrange(-3,4)] for _ in range(2)]
        exps = [rng.randrange(-4,5) for _ in range(2)]
        a = ["lin",rows,rng.randrange(-2,3)]
        b = ["mon",exps,rng.choice([1,-1])]
        body = [rng.choice(["and","or"]),a,b]
        term = ["count",rng.choice(["=",">="]),[1,["+","*"],body],
                [-rng.randrange(1,5),[rng.choice(["+","*"])],True]]
        f = [rng.choice(["exists","forall"]),"+",[rng.choice(["exists","forall"]),"*",term]]
        G = pt.Generic()
        C = G.sentence(f)
        for p,K in fields.items():
            if p>G.bound:
                assert fl.at(C,p)==tn.direct(f,K,3,{}),(f,p,C)
                checked += 1
    return checked


if __name__=="__main__":
    pt.register()
    one = ["integer",["=",{"n":1},1]]
    square = ["exists","*",["mon",[2],-1]]
    P = check(square,lambda p:p==2 or p%4==1,"infinite")
    assert engine.verify(P,engine.solve(P))
    check(square,lambda p:True,n="exists")
    check(["exists","+",["lin",[[5]],1]],lambda p:p!=5,"cofinite")
    check(["forall","+",["lin",[[7]],0]],lambda p:p==7,"some")
    check(["count","=",[1,["+"],True],[-1,["*"],True],[-1,[],True]],lambda p:True)
    fourth = ["count","=",[1,["*"],["mon",[4],1]],[-4,[],True]]
    check(["and",one,fourth],lambda p:p%4==1,"all",n="exists")
    check(["and",one,["count",">=",[1,["+"],True],[-7,[],True]]],lambda p:p>=7,"cofinite",n="exists")
    check(["and",["integer",["=",{"n":1,"p":-1},0]],square],
          lambda p:p==2 or p%4==1,"cofinite",n="exists")
    check(["integer",["mod",{"p":1},2,5]],lambda p:p%5==2,"infinite")
    pair = ["and",["lin",[[1],[-1]],0],["mon",[1,-1],1]]
    check(["forall","+",["forall","*",["exists","root",pair]]],lambda p:True)
    cap = ["forall","+",["forall","*",["capacity",2,0,0]]]
    check(cap,lambda p:p>=11,"cofinite")
    check(["exists","root",["exists","root",["arc",1,0,["=",{"d":1,"p":-1},0]]]],
          lambda p:True,L="exists")
    print("12 prime spectra and",random_checks(),"direct finite checks passed.")
~~~
