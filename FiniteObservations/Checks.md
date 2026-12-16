# Finite examples and reproducible checks

Each section is a standalone program for Python 3.10 or later using the standard library. Save the block under the indicated name and run it with assertions enabled. The checks concern specific finite examples and algebraic identities. They do not prove the general theorems.

## transfer.py

~~~python
"""Finite checks for two path transfers, graph codes and reporting matrices."""
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

def path_counts(s, minus):
    n = 4*s+2
    cut = 2*s+1-minus
    counts = Counter()
    for k in range(1, 2*s+2):
        for sample in combinations(range(n), k):
            lengths = []
            last = -2
            for v in sample:
                if v==cut or v!=last+1:
                    lengths.append(0)
                lengths[-1] += 1
                last = v
            counts[tuple(sorted(lengths))] += 1
    return counts

for s in range(1, 4):
    assert path_counts(s, 0) == path_counts(s, 1)
print("Path decks agree through the stated orders for s = 1, 2, 3.")

def determinant(x,y,z):
    # Multiply rows by 12, using eta = 1/12.
    v = (4,4,4)
    w = (4+x,4-x+z,4-z)
    u = (5,3+y,4-y)
    assert min(v+w+u)>0 and sum(v)==sum(w)==sum(u)==12
    return sum(v[i]*(w[(i+1)%3]*u[(i+2)%3]-w[(i+2)%3]*u[(i+1)%3])
               for i in range(3))

for x,y,z in product([Q(i,8) for i in range(9)],repeat=3):
    assert determinant(x,y,z)==12*(x*y-z)
    if max(x*(1-x),y*(1-y),z*(1-z),abs(x*y-z))<Q(1,16):
        assert round(x)*round(y)==round(z)
print("Determinants and the rounding implication hold on a rational grid.")

def codes(n):
    words = list(product(range(5), repeat=n))
    forbidden = [(i,j) for i,j in combinations(range(len(words)),2)
                 if all((a-b)%5 in (0,1,4) for a,b in zip(words[i],words[j]))]
    count = 0
    for subset in combinations(range(len(words)), 2**n+1):
        x = set(subset)
        feasible = not any(i in x and j in x for i,j in forbidden)
        # Restricting to fixed weight enforces the count gate.
        bad = all(determinant(int(i in x),int(j in x),0)==0 for i,j in forbidden)
        assert bad==feasible
        count += feasible
    return count

assert (codes(1),codes(2))==(0,10)
print("C5 has zero gain witnesses at length one and ten at length two.")

v = [x for x in range(1,128) if x.bit_count()%2==0]
assert len(v)==63
rows = [{y for y in v if (x&y).bit_count()%2} for x in v]
assert all(len(r)==32 for r in rows)
assert all(len(i&j)==16 for i,j in combinations(rows,2))
assert 63*8==64*Q(63,8)==504
for d in range(2,14):
    c=7**d//63+1
    if c%7==0:
        c+=1
    assert 7**d<63*c<9**d and c%7
    weights=[(d-1,63*c),(-1,(d-1)*c*63)]
    assert sum(step*weight for step,weight in weights)==0
a,b=8,1
for _ in range(12):
    j=b
    assert a*a-63*b*b==1
    floor=isqrt(252*j*j)
    assert floor**2 < 252*j*j < (floor+1)**2
    a,b=8*a+63*b,a+8*b
print("Complementary graph counts and algebraic price checks passed.")
~~~

## rank.py

~~~python
"""Finite checks for the quantitative product obstruction. Python 3.10+."""
from collections import Counter
from itertools import product
from math import isqrt

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def add(*vectors):
    ans = Counter()
    for v in vectors:
        ans.update(v)
    return {k: x for k, x in ans.items() if x}


def scale(v, t):
    return {k: x*t for k,x in v.items() if x*t}


def outer(u,v):
    return {(i,j): x*y for i,x in u.items() for j,y in v.items() if x*y}


def ones(xs):
    return {x:1 for x in xs}


def unit(i,j):
    return {(i,j):1}


def build():
    # v=1, h=x*x, h+x+v=0. Use the two slack-gate variables z,w.
    var = ('x','h','v','z','w')
    ordinary = ('u',) + var
    forms = [{(i,'u'):1, ('u',i):-1} for i in var]
    forms += [
        {('x','x'):1, ('h','u'):-1},
        {('u','h'):1, ('x','u'):1, ('u','v'):1},
        {('v','u'):1, ('u','u'):-1, ('z','w'):1},
        {('w','u'):1}]
    slack = [(a,b) for a in range(len(forms)) for b in (1,-1)]
    nz = ordinary+tuple(slack)
    D = {(0,0):1, ('u',0):1, (0,'u'):1}
    basis = [(unit(i,0),(i,0)) for i in var]+[(unit(0,i),(0,i)) for i in var]
    # Elimination order from the proof.
    def residual(M):
        p = M.get((0,0),0)
        err = [M.get((0,'u'),0)-p, M.get(('u',0),0)-p]
        for s in slack:
            err.extend((M.get((0,s),0),M.get((s,0),0)))
        for a,B in enumerate(forms):
            i,j=(a,1),(a,-1)
            err.append(M.get((i,i),0)-M.get((j,j),0)
                       -sum(c*M.get(k,0) for k,c in B.items()))
        return err

    for i,j in product(ordinary,repeat=2):
        S = [(a,B[i,j]) for a,B in enumerate(forms) if (i,j) in B]
        assert len(S)<=3
        basis.append((outer(ones([i]+S),ones([j]+S)),(i,j)))
    for a in range(len(forms)):
        i,j=(a,1),(a,-1)
        basis.append((outer(ones([i,j]),ones([i,j])),(i,i)))
    for i,j in product(nz,repeat=2):
        if i!=j and (i in slack or j in slack):
            basis.append((unit(i,j),(i,j)))

    def eliminate(M):
        for g,k in basis:
            if k in M:
                M=add(M,scale(g,-M[k]))
        return M

    m = len(nz)+1
    r = 1+2*len(var)+(m-1)**2-len(forms)
    assert len(basis)+1==r
    assert not any(residual(D))
    for idx,(g,k) in enumerate(basis):
        assert len(g)<=16 and set(g.values())=={1}
        assert g==outer(ones(i for i,j in g),ones(j for i,j in g))
        assert not any(residual(g)) and g[k]==1
        assert all(previous not in g for _,previous in basis[:idx])
    # Laurent certificate, coefficient by coefficient.
    X=[ones(['z']),ones([0,'u']),ones(['w'])]
    H=[add(*(outer(x,y) for i,x in enumerate(X) for j,y in enumerate(X)
             if i+j==d)) for d in range(5)]
    for U in (H[0],H[1],add(H[2],scale(D,-1))):
        assert not any(residual(U)) and not eliminate(U)
    for p in (2,3,5,7):
        count=0
        for xx in product(range(p),repeat=len(var)):
            v={0:1,'u':1,**dict(zip(var,xx))}
            M=outer(v,v)
            actual=all(e%p==0 for e in residual(M))
            expected=(v['h']==v['x']**2%p and v['w']==0 and v['v']==1
                      and (v['x']**2+v['x']+1)%p==0)
            assert actual==expected
            if actual:
                assert all(e%p==0 for e in eliminate(add(M,scale(D,-1))).values())
                count+=1
        assert count==p*sum((x*x+x+1)%p==0 for x in range(p))
        print(f"F_{p}: {count} normalized matrices, including free z.")
    print(f"Checked {m} x {m} x {r} binary tensor and integral degeneration.")


def rank(xs):
    pivots={}
    for x in xs:
        while x:
            k=x.bit_length()
            if k not in pivots:
                pivots[k]=x
                break
            x^=pivots[k]
    return len(pivots)


def product_obstruction():
    # W consists of the F2 matrices [[a,b],[0,a]].
    # Z of dimensions 1 x 3 x 3 is the single-row multiplier.
    # Test every possible one-dimensional extension of W tensor Z.
    rows=2
    copies=3
    cols=2*copies
    e=lambda i,j: 1<<(i*cols+j)
    W=[e(0,2*i)^e(1,2*i+1) for i in range(copies)]
    W+=[e(0,2*i+1) for i in range(copies)]
    simple=[(y if x&1 else 0) ^ ((y<<cols) if x&2 else 0)
            for y in range(1,1<<cols) for x in range(1,1<<rows)]
    assert len(set(simple))==189 and rank(W)==6
    def span(vectors):
        S={0}
        for u in vectors:
            S|={u^v for v in S}
        return S
    base=span(W)
    assert rank(v for v in simple if v in base)==3
    universe=set(range(1<<(rows*cols)))-base
    count=0
    while universe:
        v=min(universe)
        coset={v^u for u in base}
        assert rank(x for x in simple if x in base or x in coset)<7
        universe-=coset
        count+=1
    assert count==63
    print("All 63 one-dimensional extensions over F_2 rejected, verifying excess >= 2.")


def local():
    c=(13,17,221)
    assert all(isqrt(x)**2!=x for x in c)
    for n in range(2,1001):
        assert any(any((x*x-d)%n==0 for d in c) or
                   (x*x-13)*(x*x-17)*(x*x-221)%n==0 for x in range(n))
    print("Local polynomial has a root modulo every modulus 2 through 1000.")


if __name__=="__main__":
    build()
    product_obstruction()
    local()



def det_unimodular(rows):
    # Fraction-free elimination on the given integer matrix.
    a = [list(x) for x in rows]
    n = len(a)
    assert n and all(len(x) == n for x in a)
    previous = 1
    for j in range(n - 1):
        k = next(k for k in range(j,n) if a[k][j])
        a[k], a[j] = a[j], a[k]
        pivot = a[j][j]
        for k in range(j+1,n):
            for h in range(j+1,n):
                v = pivot*a[k][h] - a[k][j]*a[j][h]
                assert v % previous == 0
                a[k][h] = v // previous
        previous = pivot
    assert abs(a[-1][-1]) == 1


def selectors():
    # Validate every type of local elimination and every diagonal pair.
    D = range(5)
    H = range(1,5)
    sites = list(product(D,repeat=2))
    tree = {}
    # Indicator 3 is d. Indicator 4 means omitted e.
    def point(i):
        return [int(i == j) for j in range(4)]

    def matrix_row(A, B):
        return ([1]+[int(A==i) for i in H]+[int(B==j) for j in H]
                +[int((A,B)==(i,j)) for i,j in product(H,repeat=2)])
    det_unimodular([matrix_row(A,B) for A,B in sites])
    for a,b in sites:
        dep = {('p',a or 1,3), ('q',b or 1,0)}
        slots = [('x',0,i) for i in range(4)]
        slots += [k for k in product(('p','q'),H,range(4)) if k not in dep]
        choices = []
        # Three changes e_i-e_d at B=b.
        choices += [(int(a==0), b, i, 3) for i in range(3)]
        for i in range(4):
            edges = [(A,B) for A,B in sites
                     if B != b and (i != 3 or A != a)]
            edges.sort(key=lambda z:z[0]!=z[1])
            component = list(range(10))
            selected = set()
            for A,B in edges:
                r,s = component[A],component[B+5]
                if r == s:
                    continue
                component = [s if c==r else c for c in component]
                selected.add((A,B))
                choices.append((A,B,i,4))
            assert len(selected) == (7 if i==3 else 8)
            tree[a,b,i] = selected
        rows = []
        for A,B,i,j in choices:
            x = [v-w for v,w in zip(point(i),point(j))]
            assert not (A==a and x[3])
            assert B!=b or sum(x)==0
            rows.append([x[h]*int(k=='x' or
                         (k=='p' and A==r) or (k=='q' and B==r))
                         for k,r,h in slots])
        det_unimodular(rows)

        # Verify binary lifts onto every free site parameter.
        def complete(v, c=0, ub=0):
            w = Counter(v)
            w['p',a or 1,3] = (0 if a else
                w['x',0,3]-sum(w['p',t,3] for t in H))
            if b:
                q = int(ub==b)-sum(w['q',b,i] for i in range(4))
            else:
                q = (sum(w['x',0,i] for i in range(4))-c+int(ub!=0)
                     -sum(w['q',t,i] for t,i in product(H,range(4))))
            w['q',b or 1,0] = q
            assert all(z in (0,1) for z in w.values())
            return [w[h] for h in slots]
        complete({('x',0,0):1} if b==0 else {}, c=1)
        for ub in H:
            complete({}, ub=ub)
        rows = []
        for k,r,i in slots:
            ub = 0
            v = {(k,r,i):1}
            if k=='p' and a==0 and i==3:
                v['x',0,3] = 1
            if k=='q' and (b==0 or r==b):
                if b:
                    ub = b
                else:
                    v['x',0,0] = 1
            rows.append(complete(v,ub=ub))
        det_unimodular(rows)
    count = 0
    for (a,b),(c,d),i,j in product(sites,sites,range(4),range(4)):
        t = min(set(D)-{a,b,c,d})
        assert (t,t) in tree[a,b,i] and (t,t) in tree[c,d,j]
        count += 1
    print(f"Checked 25 selector types, binary and simple determinants, {count} pairs.")


def arithmetic():
    # Test the ternary representation and the forbidden leading residue.
    squares = {i*i for i in range(301)}
    for x in range(101):
        n = 1+6*x*x
        assert any(n-3*d*d-b*b in squares
                   for d in range(isqrt(n//3)+1)
                   for b in range(isqrt(n-3*d*d)+1))
    for exponent in range(1,5):
        m = 3**(2*exponent)
        # For denominator 3^exponent, the cleared RHS is 6 times
        # a unit square modulo 9. Check the mod 9 obstruction.
        assert all((b*b+c*c+3*d*d-m-6*x*x)%9
                   for b,c,d,x in product(range(9),repeat=4) if x%3)
    for n in range(1,6):
        for s in range(n,4*n+1):
            p = 8*10*n*(s+n)
            for a,u in product(range(1,11),range(n+1)):
                scale_factor = a*p**(a-1)
                upper = (p+s+u)**a-(p+s)**a
                assert upper//scale_factor == u
    print("Ternary form, denominator obstruction, and interval checks passed.")


def support_lemma():
    # Full F2 test of the dimension increment in Lemma 7 for four
    # one-dimensional blocks. P lies in col(P) tensor row(P).
    n = 4
    tested = 0
    for x,y in product(range(1,1<<n), repeat=2):
        if x==y and x.bit_count()==1:
            continue
        for K in range(1,1<<n):
            left = [(x if y>>j&1 else 0) ^ (K & (1<<j)) for j in range(n)]
            right = [(y if x>>j&1 else 0) ^ (K & (1<<j)) for j in range(n)]
            for J in range(1<<n):
                gain = sum(rank(u&~J for u in space)
                           - rank(u&~(J|K) for u in space)
                           for space in (left,right))
                assert gain >= (K&~J).bit_count()
                tested += 1
    print(f"Checked {tested} support increments over F_2.")


if __name__=="__main__":
    selectors()
    arithmetic()
    support_lemma()
~~~

## incidence.py

~~~python
"""Finite checks for the binary chart and the compressed incidence. Python 3.10+."""
from collections import Counter
from itertools import product


if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def add(*vectors):
    ans = Counter()
    for v in vectors:
        ans.update(v)
    return {k: x for k, x in ans.items() if x}


def scale(v, t):
    return {k: x*t for k,x in v.items() if x*t}


def outer(u,v):
    return {(i,j): x*y for i,x in u.items() for j,y in v.items() if x*y}


def ones(xs):
    return {x:1 for x in xs}


def unit(i,j):
    return {(i,j):1}


def build():
    # v=1, t=x, x*t=0. Add r for the guard variable.
    var = ('x','t','v','z','w','r')
    ordinary = ('u',) + var
    forms = [{(i,'u'):1, ('u',i):-1} for i in var]
    forms += [
        {('x','t'):1},
        {('x','u'):1, ('t','u'):-1},
        {('v','u'):1, ('u','u'):-1, ('z','w'):1},
        {('w','u'):1}, {('z','v'):1}, {('r','u'):1}]
    forms += [{(i,'r'):1} for i in var]
    forms += [{('r',i):1} for i in var if i!='r']
    slack = [(a,b) for a in range(len(forms)) for b in (1,-1)]
    nz = ordinary+tuple(slack)
    D = {(0,0):1, ('u',0):1, (0,'u'):1}
    basis = [(unit(i,0),(i,0)) for i in var]+[(unit(0,i),(0,i)) for i in var]
    # Elimination order from the proof.
    def residual(M):
        p = M.get((0,0),0)
        err = [M.get((0,'u'),0)-p, M.get(('u',0),0)-p]
        for s in slack:
            err.extend((M.get((0,s),0),M.get((s,0),0)))
        for a,B in enumerate(forms):
            i,j=(a,1),(a,-1)
            err.append(M.get((i,i),0)-M.get((j,j),0)
                       -sum(c*M.get(k,0) for k,c in B.items()))
        return err

    for i,j in product(ordinary,repeat=2):
        S = [(a,B[i,j]) for a,B in enumerate(forms) if (i,j) in B]
        assert len(S)<=3
        basis.append((outer(ones([i]+S),ones([j]+S)),(i,j)))
    for a in range(len(forms)):
        i,j=(a,1),(a,-1)
        basis.append((outer(ones([i,j]),ones([i,j])),(i,i)))
    for i,j in product(nz,repeat=2):
        if i!=j and (i in slack or j in slack):
            basis.append((unit(i,j),(i,j)))

    def eliminate(M):
        for g,k in basis:
            if k in M:
                M=add(M,scale(g,-M[k]))
        return M

    m = len(nz)+1
    r = 1+2*len(var)+(m-1)**2-len(forms)
    assert len(basis)+1==r
    assert not any(residual(D))
    for idx,(g,k) in enumerate(basis):
        assert len(g)<=16 and set(g.values())=={1}
        assert g==outer(ones(i for i,j in g),ones(j for i,j in g))
        assert not any(residual(g)) and g[k]==1
        assert all(previous not in g for _,previous in basis[:idx])
    # Laurent certificate, coefficient by coefficient.
    X=[ones(['z']),ones([0,'u']),ones(['w'])]
    H=[add(*(outer(x,y) for i,x in enumerate(X) for j,y in enumerate(X)
             if i+j==d)) for d in range(5)]
    for U in (H[0],H[1],add(H[2],scale(D,-1))):
        assert not any(residual(U)) and not eliminate(U)
    print(f"Verified {m} x {m} x {r} binary tensor and integral degeneration.")

    for p in (2,3,5):
        # Exhaust the common ordinary factor after the ties, then every
        # infinitesimal lift of every solution over F_p[e]/(e^2).
        roots=[]
        for vals in product(range(p), repeat=len(var)):
            x={0:1,'u':1,**dict(zip(var,vals))}
            M=outer(x,x)
            ok=all(t%p==0 for t in residual(M))
            assert ok == (vals==(0,0,1,0,0,0))
            if ok:
                assert all(t%p==0 for t in eliminate(add(M,scale(D,-1))).values())
                roots.append(x)
        assert len(roots)==1
        x=roots[0]
        lifts=[]
        for vals in product(range(p), repeat=len(var)):
            dx=dict(zip(var,vals))
            dM=add(outer(dx,x),outer(x,dx))
            ok=all(t%p==0 for t in residual(dM))
            assert ok == (vals==(vals[0],vals[0],0,0,0,0))
            if ok:
                lifts.append(dx)
                # The quadratic gate has no linear term at the root.
                # Its obstruction to a second lift is dx_x * dx_t.
                assert (residual(outer(dx,dx))[2+2*len(slack)+len(var)]%p==0)==(vals[0]==0)
        assert len(lifts)==p
        print(f"F_{p} has one point and {p} lifts to dual numbers.")

        # All first-order grouped two-slot lifts. In each slot, rows and
        # columns of the perturbation are tested in the full W equations.
        for dx,dy in product(lifts,repeat=2):
            M=outer(x,x)
            dA=add(outer(dx,x),outer(x,dx))
            dB=add(outer(dy,x),outer(x,dy))
            f=outer(x,x)
            df=add(outer(dx,x),outer(x,dy))
            grouped=add(outer(df,f),outer(f,df))
            reshaped={((i,j),(k,l)):t for ((i,k),(j,l)),t in grouped.items()}
            assert reshaped==add(outer(dA,M),outer(M,dB))
            for slot in (0,1):
                sections={}
                for pair,t in reshaped.items():
                    sections.setdefault(pair[slot],{})[pair[1-slot]]=t
                assert all(t%p==0 for v in sections.values() for t in residual(v))


def compressed():
    # Two forms on F_2^2 x F_2^2. Exhaust their middle-vertex subspaces
    # by computing the maximal small and minimal large spaces explicitly.
    V=list(product(range(2),repeat=2))
    M=list(product(range(2),repeat=6))
    zero=(0,0)
    matrices=[(1,0,0,1),(0,1,0,0)]

    def dot(a,b):
        return sum(x*y for x,y in zip(a,b))%2

    def fun(A,x):
        return (dot(A[::2],x),dot(A[1::2],x))

    def span(gens):
        out={(0,)*6}
        for g in gens:
            out=out|{tuple(x^y for x,y in zip(v,g)) for v in out}
        return out

    for x,y in product(V[1:],repeat=2):
        small={v for v in M if v[:2] in (zero,x) and not any(v[2:])}
        graph=[u+fun(matrices[0],u)+fun(matrices[1],u) for u in V]
        hyper=[v for v in V if not dot(v,y)]
        large=span(graph+[zero+v+zero for v in hyper]+[zero+zero+v for v in hyper])
        assert len(small)==2 and len(large)==16
        assert (small<=large)==all(not dot(fun(A,x),y) for A in matrices)
    print("Verified two simultaneous forms in a six-dimensional middle vertex.")


if __name__=="__main__":
    build()
    compressed()
~~~

## control.py

~~~python
"""Finite rational checks for the clock and control theorem. Python 3.10+.

Checks the inversion, quotient moments, hidden-chain lift, and the conditional
density recursion on small cases. These do not certify the analytic bounds,
the large-M root argument, or the asymptotic coding theorem.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import cache
from itertools import product
from math import prod


def check(r):
    d = r*(r+1) - 1
    M = 4**d
    H = M + 3
    theta = Q(1, 64)
    eta = Q(1, 4)
    gaps = (1, r, r+1, d)
    masses = (1, 1, 1, M)
    raw = (0, 1, 2, 0)
    labels = range(3)

    def channel(b, c):
        return (1-eta)/3 + eta*(b == c)

    def weight(b, c):
        return ((b == c)-(1-eta)/3)/eta

    for b, h in product(labels, repeat=2):
        assert sum(weight(b, c)*channel(h, c) for c in labels) == (b == h)
    assert d == r + (r-1)*(r+1)
    # A signed linear combination of endpoint laws at one and r gaps.
    coeff = defaultdict(Q)
    for k, b, t in zip(gaps, raw, masses):
        coeff[k] += sum(t*channel(b, c)*weight(0, c) for c in labels)
    coeff[r + (r-1)*(r+1)] -= M
    assert coeff[1] == 1 and all(coeff[k] == 0 for k in gaps[1:])

    @cache
    def ell(k):
        if k < d:
            return Q(int(k == 1))
        return -sum(ell(k-d+i) for i in gaps[:-1])/M

    for length in range(1, r):
        for j in range(length+1):
            assert ell(length*r+j) == 0
    assert ell(d) == -Q(1, M)
    for k in range(d*2):
        assert sum(t*ell(k+i) for i, t in zip(gaps, masses)) == 0

    def basis(i):
        return tuple(Q(int(i == j)) for j in range(d))

    def mul(v):
        return tuple((v[j-1]/4 if j else Q(0)) -
                     (v[-1]*Q(4**(d-1), M*4**j) if j in gaps[:-1] else Q(0))
                     for j in range(d))

    v = basis(1)
    for k in range(1, d*2):
        assert v[1] == ell(k)
        v = mul(v)

    # Recover all lifted columns M_s(1,w_i) and verify stochasticity.
    for i, sig in product(range(d), (-1, 1)):
        w = tuple(sig*t for t in basis(i))
        x = mul(w)
        assert sum(map(abs, x)) <= Q(1, 2)
        total = Q(0)
        for sign in (-1, 1):
            t = (1+sign*8*theta*w[1])/2
            y = tuple((x[j]+sign*basis(1)[j]/8)/2 for j in range(d))
            residual = (t-sum(map(abs, y)))/(2*d)
            probabilities = [max(s*a, 0)+residual for a in y for s in (1, -1)]
            assert min(probabilities) >= Q(1, 16*d)
            assert sum(probabilities) == t
            assert tuple(probabilities[2*j]-probabilities[2*j+1] for j in range(d)) == y
            total += t
        assert total == 1

    if r > 3:
        return

    joint = {c: {k: Q(t, H)*channel(b, c)
                 for k, b, t in zip(gaps, raw, masses)} for c in labels}
    marginal = {c: sum(joint[c].values()) for c in labels}

    @cache
    def endpoint(cs):
        dist = {0: Q(1)}
        for c in cs:
            nxt = defaultdict(Q)
            for k, t in dist.items():
                for gap, mass in joint[c].items():
                    nxt[k+gap] += t*mass/marginal[c]
            dist = nxt
        return theta*sum(t*ell(k) for k, t in dist.items())

    def recursive_density(cs, signs):
        prev = [Q(1), Q(1)]  # indices correspond to lengths zero and one
        for j in range(1, len(signs)):
            value = prev[-1] + sum(signs[i]*signs[j]*endpoint(cs[i:j])*prev[i]
                                   for i in range(j))
            assert Q(3, 4) <= value/prev[-1] <= Q(5, 4)
            prev.append(value)
        return prev[-1]

    def direct_density(cs, signs):
        total = Q(0)
        for mask in range(1 << len(signs)):
            indices = [i for i in range(len(signs)) if mask >> i & 1]
            if len(indices) % 2 == 0:
                total += prod(signs[i] for i in indices)*prod(
                    endpoint(cs[i:j]) for i, j in zip(indices[::2], indices[1::2]))
        return total

    a = [(channel(1, c) - channel(0, c))/(H*marginal[c]) for c in labels]
    b = [(channel(2, c) - channel(0, c))/(H*marginal[c]) for c in labels]
    aa = sum(marginal[c]*a[c]**2 for c in labels)
    ab = sum(marginal[c]*a[c]*b[c] for c in labels)
    bb = sum(marginal[c]*b[c]**2 for c in labels)
    fisher = Q(0)
    expectation = Q(0)
    for cs in product(labels, repeat=r):
        prob = prod(marginal[c] for c in cs)
        fisher += prob*(endpoint(cs)/theta)**2
        total = Q(0)
        for signs in product((-1, 1), repeat=r+1):
            likelihood = recursive_density(cs, signs)
            assert likelihood == direct_density(cs, signs)
            density = likelihood/(2**(r+1))
            total += density
            statistic = (H*signs[0]*signs[1]*weight(0, cs[0])
                         - M*H**r*signs[0]*signs[-1]*weight(1, cs[0])
                         * prod(weight(2, c) for c in cs[1:]))
            expectation += prob*density*statistic
        assert total == 1
    assert expectation == theta
    assert fisher == Q(r, M**2)*(aa*bb**(r-1)+(r-1)*ab**2*bb**(r-2)) > 0


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    for order in range(2, 7):
        check(order)
    print("Passed rational clock and hidden-chain tests for r = 2 through 6.")
    print("Passed trace enumeration and weighted estimation tests for r = 2, 3.")
~~~
