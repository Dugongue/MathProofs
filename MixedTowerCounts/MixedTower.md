# Additive and multiplicative counting over the same moving field tower

**Result.** Fix $p$ prime and $L>0$. Put $q=p^n$ and $K=\mathbb F_{q^L}$. Consider two sorts, the additive group of $K$ and the multiplicative group $K^\times$. On the additive side allow the linearized equations of Tower. On the multiplicative side allow equations
$$\prod_i x_i^{e_i(q)}=a,\qquad e_i\in\mathbb Z[X],\quad a\in\mathbb F_p^\times.$$
Thus exponents may be negative and include relative norm exponents. Allow both sorts in one sentence, one tuple count or one signed comparison, with arbitrary quantifier nesting. The set of base extension degrees $n\ge1$ for which the sentence holds is effectively ultimately periodic.

The sorts share the degree parameter and interact through logic and cardinalities. There is no identification predicate between the two sorts and no field multiplication of variables inside additive equations. This restriction is used in the proof. The proof is informal.

## 1. The multiplicative kernel

The nonzero elements of a finite field form a cyclic group. For completeness, in a finite abelian group the least common multiple of all element orders is attained by combining elements of maximum prime-power order for distinct primes. In a field the resulting exponent cannot be smaller than the group size, by the root bound for $X^e-1$. This proves cyclicity.

Let $M$ have $a$ rows and $b$ columns of integer polynomials in $u$. Regard it as an exponent matrix acting on copies of $K^\times$ by substituting $q$ for $u$. Write $H=q^L-1$. We compute a monic integer polynomial $\chi$ and a periodic sequence of positive integers $\tau$ such that
$$|\ker M(q)|=H^{b-a}\chi(q)\tau(n).$$

Take $A=\mathbb Z[u]/(u^L-1)$ and $N$ the cokernel of $M:A^b\to A^a$. The action $S$ of $u$ satisfies $S^L=1$. Expanding each entry in the cyclic-shift basis gives an integer matrix with $aL$ rows and $bL$ columns. Euclidean row and column elimination gives diagonal entries, so $N$ is a direct sum of a free abelian group and finite torsion $B$. The product of the absolute nonzero diagonal entries is $|B|$.

On the free quotient $N/B$, let $\chi$ be the characteristic polynomial of $S$. It is monic with integer coefficients and all roots are roots of unity. Hence $\chi(q)>0$ for $q>1$, by pairing complex conjugates. The map $S-q$ is injective on the free quotient and its cokernel has order $\chi(q)$ by integer diagonalization. As in Tower, injectivity implies $(S-q)N\cap B=(S-q)B$. Consequently
$$|N/(S-q)N|=\chi(q)|B/(S-q)B|.$$
Adding $u=q$ to the presentation identifies this quotient with the cokernel of $M(q)$ over $\mathbb Z/H$. The ratio of kernel size to cokernel size is $H^{b-a}$, giving the displayed formula.

The $p$-primary part of $B$ contributes one to the torsion factor since multiplication by $q$ is nilpotent there and $S$ commutes with it and is invertible. On the other part, $q$ acts periodically with an effective period given by the order of $p$ modulo the prime-to-$p$ part of $|B|$, using period one for modulus one. To compute $\tau$ evaluate one positive degree per residue. For that evaluation the ordinary integer diagonal entries $d_i$ of $M(q)$ give kernel size $H^{b-k}\prod_{i=1}^k\gcd(d_i,H)$, where $k$ is the number of nonzero entries.

The implementation computes $\chi$ over the rationals. It selects independent image columns of the expanded matrix and completes them by standard vectors. Row reduction in this basis gives coordinates in the quotient, so applying the cyclic shift to the complementary vectors produces the quotient matrix $C$. The coefficients of $\det(I-zC)$ are recovered by the recursion $j c_j=-\sum_{i=1}^j c_{j-i}\operatorname{tr}(C^i)$ with $c_0=1$, obtained by taking a logarithmic derivative of the product over eigenvalues. Reversing these coefficients gives $\chi$ in ascending power order.

## 2. Projected predicates in both sorts

The algorithm of Frobenius expands Boolean indicators into signed sums of conjunctions of projected homogeneous systems and degree conditions. For one conjunction, separate systems of different sorts. Within each sort stack the equations and give distinct projections independent witness variables. As before, existence of a solution in all fresh coordinates is a projected-system guard. On that guard the number of fresh tuples equals the full kernel size divided by the hidden-witness kernel size. Multiply the two sorts' numbers since their constraints are independent inside this conjunction.

Prime-field constants can be homogenized. In the additive sort use a nonzero fixed vector of absolute Frobenius. In the multiplicative sort choose a generator of the prime-field group, write constants as powers of it, and replace it by an extra variable of order $p-1$. Every such choice is equivalent. Indeed two generators of the unique subgroup of order $p-1$ differ by raising to a power coprime to $p-1$. Choose a congruent exponent avoiding every additional prime dividing $H$ by the Chinese remainder identity. Raising to this power is an automorphism of $K^\times$ and carries all homogeneous monomial equations and tuple counts along with the generator.

On each common period class the additive ratio is a positive rational coefficient times a power of $q$. The multiplicative ratio for $k$ new multiplicative coordinates is $H^k$ times a ratio of two characteristic polynomials and a positive rational coefficient. All denominators are positive for $q>1$. Clearing them in any signed count comparison gives an ordinary polynomial in $q$. If nonzero, its sign is that of its leading coefficient once $q$ exceeds the sum of the absolute lower coefficients divided by the absolute leading coefficient. The program checks the finite initial segment exactly. This proves closure under nested comparisons and quantifiers and yields the full extension profile.

## 3. Checks and usage

For $L=2$ the norm kernel has $q+1$ elements and the trace kernel has $q$ elements. The program checks the difference is one at every base degree in three characteristics. It also checks that the image of $y\mapsto y^{q-1}$ equals the norm kernel, counts the product of the norm kernel and the nonzero fixed field, and detects the even-degree spectrum of $x^2=2$ in characteristics 3 and 5.

Install frobenius_logic.py from Frobenius, frobenius_tower.py from Tower, fiber_basis.py from Fibers and cartier_logic.py from Cartier. Register with `mixed_tower.register()`. The kind is mixed_tower, with the same prime, height, degree and profile convention as Tower. Use ["exists", sort, body] and ["forall", sort, body], where sorts are "+" and "*". For count terms use [weight, list of sorts, body] as the entries after the comparison sign. In a lin atom include rows for the additive variables only, in binding order, using Tower triples. In a mon atom include just the multiplicative variables' rows. The list $[e_0,\ldots,e_s]$ contributes the exponent $\sum_j e_j q^j$ for that variable. The final argument of mon is the nonzero prime-field right-hand side.

After extraction run `python test_mixed_tower.py`. Tests passed 24 tower profiles and 550 comparisons with direct enumeration of exponent-group matrix kernels. The verifier recomputes the degree reduction and checks the arithmetic certificate. Periods from torsion groups and mixed projection expansions may be large.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as MixedTower.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("MixedTower.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## mixed_tower.py

~~~python
"""Simultaneous additive and multiplicative tower counts."""
from functools import lru_cache
from fractions import Fraction as F
from math import gcd,lcm,prod
import arithmetic
import engine
import fiber_basis as fb
import frobenius_logic as fl
import frobenius_tower as ft
from frobenius_logic import need,negate,conj,disj


def int_diag(rows):
    A = [list(row) for row in rows]
    while A:
        pos = min(((abs(x),i,j) for i,row in enumerate(A) for j,x in enumerate(row) if x),
                  default=None)
        if pos is None:
            return
        _,i,j = pos
        A[0],A[i] = A[i],A[0]
        for row in A:
            row[0],row[j] = row[j],row[0]
        a = A[0][0]
        for i in range(1,len(A)):
            c = A[i][0]//a
            A[i] = [x-c*y for x,y in zip(A[i],A[0])]
        if any(row[0] for row in A[1:]):
            continue
        for j in range(1,len(A[0])):
            c = A[0][j]//a
            for row in A:
                row[j] -= c*row[0]
        if any(A[0][1:]):
            continue
        yield abs(a)
        A = [row[1:] for row in A[1:]]


def characteristic(M,L,cols):
    # A complement to the image, chosen from the coordinate vectors.
    a,b = len(M),cols*L
    full = [list(row)+[int(i==j) for j in range(a)] for i,row in enumerate(M)]
    pivots,R = fb.coordinates(full,range(a+b))
    indices = [j-b for j in pivots if j>=b]
    n = len(indices)
    if n==0:
        return [1]
    def shift(j):
        return j-j%L+(j+1)%L
    A = [[r[b+shift(j)] for j in indices] for r in R[a-n:]]
    power = [[int(i==j) for j in range(n)] for i in range(n)]
    c,tr = [F(1)],[0]
    for k in range(1,n+1):
        power = [[sum(x*y for x,y in zip(row,col)) for col in zip(*A)] for row in power]
        tr.append(sum(power[i][i] for i in range(n)))
        c.append(-sum(c[k-j]*tr[j] for j in range(1,k+1))/k)
    need(all(x.denominator==1 for x in c))
    return [int(x) for x in reversed(c)]


def evaluate(A,q):
    v = 0
    for x in reversed(A):
        v = v*q+x
    return v


def times(A,B):
    c = [0]*(len(A)+len(B)-1)
    for i,x in enumerate(A):
        for j,y in enumerate(B):
            c[i+j] += x*y
    return c


def plus(A,B):
    return [x+y for x,y in zip(A+[0]*max(0,len(B)-len(A)),
                                 B+[0]*max(0,len(A)-len(B)))]


def monomial_kernel(rows,cols,L,p):
    def entry(x,j):
        return x[j%L] if j%L<len(x) else 0
    expanded = [[entry(x,i-j) for x in row for j in range(L)] for row in rows for i in range(L)]
    chi = characteristic(expanded,L,cols)
    modulus = prod(int_diag(expanded))
    while modulus%p==0:
        modulus //= p
    period,r = 1,p%modulus
    while r!=1%modulus:
        r = r*p%modulus
        period += 1
    data = [0]*period
    for n in range(1,period+1):
        q = p**n
        H = q**L-1
        D = list(int_diag([[evaluate(x,q) for x in row] for row in rows]))
        K = H**(cols-len(D))*prod(gcd(t,H) for t in D)
        tor = F(K*H**len(rows),H**cols*evaluate(chi,q))
        need(tor.denominator==1)
        data[n%period] = int(tor)
    return chi,tuple(data)


def sign_clock(p,op,items):
    period = lcm(*(len(s) for c,A,B,s,g in items),
                 *(len(g[2]) for c,A,B,s,g in items if type(g) is not bool))
    h = max((len(g[1]) for c,A,B,s,g in items if type(g) is not bool),default=0)
    tail = []
    for i in range(period):
        top,bot = [0],[1]
        for c,A,B,s,g in items:
            if g is True or (g is not False and g[2][i%len(g[2])]):
                top = plus(times(top,B),times(bot,[c*s[i%len(s)]*x for x in A]))
                bot = times(bot,B)
        while top and not top[-1]:
            top.pop()
        if not top:
            tail.append(True)
            continue
        leading = top.pop()
        tail.append(op==">=" and leading>0)
        bound = F(sum(map(abs,top)),abs(leading))
        while p**(h+1)<=bound:
            h += 1
    pre = []
    for n in range(1,h+1):
        q = p**n
        v = sum(c*s[n%len(s)]*F(evaluate(A,q),evaluate(B,q))
                for c,A,B,s,g in items if fl.at(g,n))
        pre.append(v==0 if op=="=" else v>=0)
    return fl.clock(tuple(pre),tuple(tail))


def projected(sort,rows,k,n):
    R = tuple(sorted(set(row for row in rows if any(row))))
    if not any(any(row[:n]) for row in R):
        return True
    return ("project",sort,R,k)


def trim_int(x):
    y = list(x)
    while y and not y[-1]:
        y.pop()
    return tuple(y)


def expo(row,L):
    a = [0]*L
    for j,c in enumerate(row):
        a[j%L] += c
    return trim_int(a)


def logs(p):
    for g in range(1,p):
        table = {pow(g,i,p):i for i in range(p-1)}
        if len(table)==p-1:
            return table
    raise ArithmeticError("no prime-field generator")


class Mixed:
    def __init__(self,p,L):
        self.p,self.L = p,L
        self.add = ft.Tower(p,L)
        self.kernel = lru_cache(None)(lambda r,c:monomial_kernel(r,c,L,p))
        self.log = logs(p)

    def count(self,env,op,terms):
        pieces = []
        for weight,new,child in terms:
            for atoms,c in fl.indicator(child).items():
                guard = conj(a for a in sorted(atoms) if a[0]=="time")
                if guard is False:
                    continue
                conditions = []
                for sort in ("+","*"):
                    n,k = env.count(sort),new.count(sort)
                    groups = [a for a in sorted(atoms) if a[0]=="project" and a[1]==sort]
                    m = sum(a[3] for a in groups)
                    rows,left = [],0
                    for _,_,matrix,r in groups:
                        rows.extend(row[:n+k]+((),)*left+row[n+k:]+((),)*(m-left-r)
                                    for row in matrix)
                        left += r
                    whole = tuple(row[n:] for row in rows)
                    aux = tuple(row[n+k:] for row in rows)
                    if sort=="+":
                        r,a = self.add.kernel(whole,k+m)
                        t,b = self.add.kernel(aux,m)
                        need(r>=t)
                        exps = fl.sequence(a,b,-1)
                        power = r-t
                    else:
                        A,u = self.kernel(whole,k+m)
                        B,v = self.kernel(aux,m)
                        for _ in range(k):
                            A = times(A,[-1]+[0]*(self.L-1)+[1])
                    conditions.append(projected(sort,rows,k+m,n))
                period = lcm(len(exps),len(u),len(v))
                s = tuple(F(self.p)**exps[j%len(exps)]*F(u[j%len(u)],v[j%len(v)])
                          for j in range(period))
                pieces.append((conj(conditions),(weight*c,[0]*power+A,B,s,guard)))
        tests = sorted(set(t for t,v in pieces if t is not True))

        def branch(i,chosen):
            if i==len(tests):
                return sign_clock(self.p,op,[v for g,v in pieces if g is True or g in chosen])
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
        if op=="lin":
            row = [fl.trim([-a[1]],self.p)]+[tuple(ft.encode(x,self.L,self.p)) for x in a[0]]
            return projected("+",[tuple(row)],0,env.count("+"))
        if op=="mon":
            row = [trim_int([-self.log[a[1]%self.p]])]+[expo(x,self.L) for x in a[0]]
            return projected("*",[tuple(row)],0,env.count("*"))
        if op=="not":
            return negate(self.compile(a[0],env))
        if op in ("and","or"):
            return (conj if op=="and" else disj)([self.compile(g,env) for g in a])
        if op in ("exists","forall"):
            g = self.compile(a[1],env+[a[0]])
            if op=="forall":
                return self.count(env,"=",[(1,[a[0]],negate(g))])
            return negate(self.count(env,"=",[(1,[a[0]],g)]))
        return self.count(env,a[0],[(c,k,self.compile(g,env+k)) for c,k,g in a[1:]])

    def sentence(self,f):
        g = self.compile(f,["+","*"])
        if type(g) is bool or g[0]=="time":
            return g
        scalar = fl.trim([-1]+[0]*(self.L-1)+[1],self.p)
        fixed = projected("+",[(scalar,)],0,1)
        zero = projected("+",[((1,),)],0,1)
        order = self.p-1
        generator = conj([projected("*",[((order,),)],0,1)]+[
            negate(projected("*",[((i,),)],0,1)) for i in range(1,order) if order%i==0])
        return negate(self.count([],"=",[(1,["+","*"],conj([fixed,negate(zero),generator,g]))]))


def valid(f,env,p):
    if type(f) is bool:
        return
    need(type(f) is list and f)
    op,*a = f
    if op in ("lin","mon"):
        need(len(a)==2 and type(a[0]) is list and type(a[1]) is int)
        if op=="lin":
            need(len(a[0])==env.count("+"))
            for row in a[0]:
                ft.encode(row,1,p)
        else:
            need(len(a[0])==env.count("*") and a[1]%p!=0
                 and all(type(x) is list and all(type(c) is int for c in x) for x in a[0]))
    elif op in ("and","or","not"):
        need(a and (op!="not" or len(a)==1))
        for child in a:
            valid(child,env,p)
    elif op in ("exists","forall"):
        need(len(a)==2 and a[0] in ("+","*"))
        valid(a[1],env+[a[0]],p)
    elif op=="count":
        need(a and a[0] in ("=",">="))
        for term in a[1:]:
            need(type(term) is list and len(term)==3 and type(term[0]) is int
                 and type(term[1]) is list and all(s in ("+","*") for s in term[1]))
            valid(term[2],env+term[1],p)
    else:
        raise ValueError("invalid mixed operator")


def recognizes(P):
    try:
        need(type(P) is dict and set(P)=={"kind","prime","degree","height","formula"}
             and P["kind"]=="mixed_tower" and type(P["height"]) is int and P["height"]>0
             and fl.recognizes(dict(kind="frobenius_logic",prime=P["prime"],
                                    degree=P["degree"],formula=True)))
        valid(P["formula"],[],P["prime"])
        return True
    except (TypeError,IndexError,KeyError,ValueError):
        return False


def compile_problem(P):
    need(recognizes(P))
    C = Mixed(P["prime"],P["height"]).sentence(P["formula"])
    data = dict(prefix=[],tail=[C]) if type(C) is bool else dict(prefix=list(C[1]),tail=list(C[2]))
    return data,ft.degree_problem(C,P["degree"])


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
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="two tower groups",height=P["height"])


def register():
    import sys
    engine.MODULES["mixed_tower"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_mixed_tower.py

~~~python
from random import Random
import mixed_tower as mt
import engine


def check(p,L,f,pred):
    P = dict(kind="mixed_tower",prime=p,height=L,degree="all",formula=f)
    r = mt.solve(P)
    assert mt.verify(P,r)
    pre,tail = r["profile"]["prefix"],r["profile"]["tail"]
    for n in range(1,70):
        assert (pre[n-1] if n<=len(pre) else tail[n%len(tail)])==pred(n),(p,L,f,r,n)
    assert r["answer"]==all(map(pred,range(1,70)))
    return P


if __name__=="__main__":
    mt.register()
    for p,L in [(2,1),(2,2),(2,3),(3,2),(3,3),(5,2)]:
        norm = ["mon",[[1]*L],1]
        exists = ["exists","*",["mon",[[-1],[-1,1]],1]]
        check(p,L,["forall","*",["and",["or",norm,["not",exists]],["or",exists,["not",norm]]]],
              lambda n:True)
        fix = ["mon",[[],[-1,1]],1]
        check(p,L,["count","=",[1,["*","*"],["and",["mon",[[1]*L,[]],1],fix]],
                   [-1,["*"],True]],lambda n:True)
        check(p,L,["count","=",[1,["+"],True],[-1,["*"],True],[-1,[],True]],lambda n:True)
        if L==2:
            trace = ["lin",[[[1,0,0],[1,0,1]]],0]
            check(p,L,["count","=",[1,["*"],norm],[-1,["+"],trace],[-1,[],True]],lambda n:True)
    for p in [3,5]:
        check(p,1,["exists","*",["mon",[[2]],2]],lambda n:n%2==0)
    P = check(3,1,["count",">=",[1,["*"],True],[-100,[],True]],lambda n:n>=5)
    assert engine.verify(P,engine.solve(P))
    rng = Random(27)
    for L in [1,2,3]:
        for _ in range(50):
            rows = tuple(tuple(mt.trim_int([rng.randint(-1,1) for j in range(L)])
                               for i in range(2)) for _ in range(2))
            chi,cycle = mt.monomial_kernel(rows,2,L,2)
            for n in range(1,6//L+1):
                q = 2**n
                H = q**L-1
                coeff = [(mt.evaluate(a,q),mt.evaluate(b,q)) for a,b in rows]
                actual = sum(all((a*x+b*y)%H==0 for a,b in coeff)
                             for x in range(H) for y in range(H))
                assert mt.evaluate(chi,q)*cycle[n%len(cycle)]==actual,(L,n,rows)
    print("24 tower profiles and 550 direct exponent-matrix comparisons passed.")
~~~
