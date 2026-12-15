# Reproducing the finite checks

Use Python 3.11 or later with assertions enabled. Save each code block separately using the filename above it. All five run with the standard library. For the two additional graph checks run `python channel.py --engine` and `python transfer.py --engine` with the Universal Engine module `graphs.py` beside them. These tests check the local elimination tables and multiplicities.

## Deletion masks and copy counts

For a fixed input and trace, a path records how many output letters have been produced. Each mask either skips an input or emits the next matching symbol. Each admissible mask gives exactly one path. With the graph solver, 650 counts through input length four are compared with direct enumeration. The generating-function check is exact. The 54 recurrence tests use floating point.

`channel.py`

~~~python
"""Finite checks of the random-copy identity and the information recurrence."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, log2, isclose


def copies():
    # Compare each three-site frequency from all copy strings through eight
    # input sites with the factorization in Section 6, truncated in INPUT span.
    z1, z2 = F(1, 2), F(2, 3)
    phi = lambda z: (1 + z + z*z) / 3
    B = lambda x, y: (1 + x + y) / 3
    weight = B(1, z1)*B(z1, z2)*B(z2, 1)
    source = '00101'
    span = 8
    lhs = {w: F(0) for w in product('01', repeat=3)}
    rhs = dict(lhs)
    powers = [[z**k for k in range(2*span)] for z in (z1, z2)]
    for phase in range(len(source)):
        x = (source*3)[phase:phase+span]
        for i, j in combinations(range(1, span), 2):
            rhs[x[0], x[i], x[j]] += weight*phi(z1)**(i-1)*phi(z2)**(j-i-1)
    counts = {}
    for ds in product(range(3), repeat=span):
        ids = [i for i, d in enumerate(ds) for _ in range(d)]
        for a in range(ds[0]):
            for b, c in combinations(range(ds[0], len(ids)), 2):
                i, j = ids[b], ids[c]
                if i < j:
                    key = (i, j, b-a-1, c-b-1)
                    counts[key] = counts.get(key, 0)+1
    for (i, j, u, v), multiplicity in counts.items():
        for phase in range(len(source)):
            x = (source*3)[phase:phase+span]
            lhs[x[0], x[i], x[j]] += F(multiplicity, 3**span)*powers[0][u]*powers[1][v]
    assert lhs == rhs
    print('8 exact triple-frequency identities passed')


def recurrence(n, p, price):
    words = [''.join(w) for w in product('01', repeat=n)]
    W = {}
    for x in words:
        row = W[x] = {}
        for k in range(n+1):
            for pos in combinations(range(n), k):
                y = ''.join(x[i] for i in pos)
                row[y] = row.get(y, 0) + p**k*(1-p)**(n-k)
        assert isclose(sum(row.values()), 1)
    P = dict.fromkeys(words, 2**(-n))
    lower, upper, logs = -1000, 1000, 0
    for _ in range(n):
        Q = {}
        for x in words:
            for y, w in W[x].items():
                Q[y] = Q.get(y, 0) + P[x]*w
        a = {x: sum(w*log2(w/Q[y]) for y, w in W[x].items()) -
             price*x.count('1') for x in words}
        Z = sum(P[x]*2**a[x] for x in words)
        logs += log2(Z)
        lower = max(lower, sum(P[x]*a[x] for x in words))
        upper = min(upper, max(a.values()))
        P = {x: P[x]*2**a[x]/Z for x in words}
        assert isclose(sum(P.values()), 1)
    assert lower <= upper+1e-11
    assert logs/n <= upper+1e-11 and lower <= logs/n + 1+1e-11
    if n == 1:
        assert isclose(logs, p+log2((1+2**(-price))/2), abs_tol=1e-12)
    return logs/n**2


if __name__ == '__main__':
    copies()
    for n, p, t in product(range(1, 7), (.125, .5, .85), (-.5, 0., .75)):
        v = recurrence(n, p, t)
        assert isclose(v+t, recurrence(n, p, -t), abs_tol=1e-11)
    print('54 numerical recurrence and complement checks passed')

def embeddings(x,y):
    import graphs
    # A state is the length of the trace prefix already emitted.
    k = len(y)
    domains = [k+1]
    rules = [dict(scope=[0],allowed=[[0]])]
    for i,bit in enumerate(x):
        rows = [[j,0,j] for j in range(k+1)]
        rows.extend([j,1,j+1] for j,t in enumerate(y) if t==bit)
        domains.extend([2,k+1])
        rules.append(dict(scope=[2*i,2*i+1,2*i+2],allowed=rows))
    rules.append(dict(scope=[2*len(x)],allowed=[[k]]))
    p = dict(kind='graphs', domains=domains, constraints=rules,
             order=list(range(len(domains))))
    result = graphs.solve(p)
    assert graphs.verify(p,result)
    return result['certificate']['count']


if __name__ == '__main__':
    import sys
    if '--engine' in sys.argv:
        number = 0
        for n in range(1,5):
            for x in product('01',repeat=n):
                for k in range(n+1):
                    for y in product('01',repeat=k):
                        expected=sum(tuple(x[i] for i in s)==y
                                     for s in combinations(range(n),k))
                        assert embeddings(x,y)==expected
                        number+=1
        print(number,'certified embedding counts passed')
~~~

## Finite Gaussian alphabets

Rational arithmetic bounds the dimension factors and checks fourth moments. For example an alphabet of size $65^{128}$ gives relative deficit below one percent in the finite-matrix inequality.

`check_alphabet.py`

~~~python
"""Exact finite bounds for the common Gaussian alphabet transfer."""
from fractions import Fraction as Q
from math import factorial, comb, prod
from itertools import product


def atan_partial(denominator, terms):
    return sum(Q((-1)**k, (2*k+1)*denominator**(2*k+1))
               for k in range(terms))


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    # Machin's formula and the alternating series bound.
    pi_lo = 16*atan_partial(5,10) - 4*atan_partial(239,5)
    assert pi_lo > Q(31415926,10**7)
    for d,m in [(4,8),(64,20),(128,32)]:
        k = d//2
        ratio = Q(factorial(2*k),4**k*factorial(k)*factorial(k-1))
        B = 2*pi_lo*ratio**2/d*(1-Q(1,2*m*m))**2
        N = (1+2*m)**d
        assert B > Q(1,2)
        gap = 2*(1-B)
        print("N =",N,"relative deficit at most", int(gap*10**6)+1,"ppm")
    assert gap < Q(1,100)
    # Independent standard Gaussian squared fluctuations.
    moments = [prod(range(1,2*j,2)) for j in range(5)]
    central = [sum(comb(k,j)*(-1)**(k-j)*moments[j] for j in range(k+1))
               for k in range(5)]
    assert central == [1,0,2,8,60]
    for x,y,z in product(range(1,10),repeat=3):
        v = x*x+y*y+z*z
        fourth = 60*(x**4+y**4+z**4)+24*((x*y)**2+(y*z)**2+(z*x)**2)
        assert fourth <= 60*v*v
    print("Central moments and 729 fourth moment bounds verified.")


if __name__ == "__main__":
    main()
~~~

## Crossing levels

Compare the row recurrence with exhaustive search on two boards and with independently enumerated moments for three columns and seven rows. The optional graph test checks total counts and central weights in both directions on the two smaller boards.

`transfer.py`

~~~python
from fractions import Fraction as Q
from math import comb
import sys

def crossing(m,w,h,long,star):
    live = {divmod(i,w) for i in range(w*h) if m>>i&1}
    j = 0 if long else 1
    seen = {x for x in live if x[j]==0}
    todo = list(seen)
    while todo:
        a,b = todo.pop()
        for x in live-seen:
            u,v = abs(x[0]-a),abs(x[1]-b)
            if (max(u,v) if star else u+v)==1:
                seen.add(x)
                todo.append(x)
    return any(x[j]==(h if long else w)-1 for x in seen)

from collections import defaultdict
from functools import lru_cache

@lru_cache(None)
def advance(state, mask, w, long):
    labels, hit = state
    nxt = [i+w+3 if mask >> i & 1 else 0 for i in range(w)]
    for i in range(w):
        if not nxt[i]:
            continue
        for j in range(4):
            old = (labels[i], nxt[i-1] if i else 0, 1 if not long and i==0 else 0,
                   2 if not long and i==w-1 else 0)[j]
            if old:
                a,b = sorted((old,nxt[i]))
                if (a,b)==(1,2):
                    hit=True
                labels = tuple(a if t==b else t for t in labels)
                nxt = [a if t==b else t for t in nxt]
    if not long:
        hit = hit or nxt[-1]==1
    names = {0:0,1:1,2:2}
    return tuple(names.setdefault(t,len(names)) for t in nxt),hit

def counts(w,h,long,engine):
    dp = {(((int(long),)*w,False),0):1}
    if engine:
        import graphs
        dom,rules = [1],[]
    for y in range(h):
        layer = defaultdict(int)
        if engine:
            target,edges = {},[]
        for j,(s,k) in enumerate(dp):
            for mask in range(1<<w):
                t = advance(s,mask,w,long), k+mask.bit_count()
                layer[t] += dp[s,k]
                if engine:
                    edges.append([j,mask,target.setdefault(t,len(target))])
        dp = layer
        if engine:
            dom.extend([1<<w,len(dp)])
            rules.append(dict(scope=[2*y,2*y+1,2*y+2],allowed=edges))
    out = [0]*(w*h+1)
    final = []
    for j,((labels,hit),k) in enumerate(dp):
        if (1 in labels if long else hit):
            out[k] += dp[(labels,hit),k]
            final.append([j,k])
    if engine:
        dom.append(len(out))
        rules.append(dict(scope=[2*h,2*h+1],allowed=final))
        for k in (None,w*h//2):
            p = dict(kind='graphs',domains=dom,order=list(range(len(dom))),
                     constraints=rules+([] if k is None else [dict(scope=[2*h+1],allowed=[[k]])]))
            r = graphs.solve(p)
            assert graphs.verify(p,r)
            assert r['certificate']['count']==(sum(out) if k is None else out[k])
    return out

def moments(w,h,engine):
    N=w*h
    c=[Q(0)]*(N+1)
    for t in (False,True):
        v=counts(w,h,t,engine)
        if N<=12:
            check=[0]*(N+1)
            for m in range(1<<N):
                hit=crossing(m,w,h,t,False)
                assert hit!=crossing((1<<N)-1-m,w,h,not t,True)
                check[m.bit_count()]+=int(hit)
            assert v==check
        c=[x+Q(y,2) for x,y in zip(c,v)]
    u=sum(x/comb(N,i) for i,x in enumerate(c))/(N+1)
    v=sum(x*y/comb(2*N,i+j) for i,x in enumerate(c) for j,y in enumerate(c))/(2*N+1)
    mean,D = 1-u,2*(u-v)
    assert 0<D<=Q(1,2)
    if (w,h)==(3,7):
        assert (mean,D)==(Q(20058403,35814240),Q(2170842115177577,9661116060310176))
    print(w,h,mean,D)

if __name__=='__main__':
    assert __debug__
    for w,h in [(2,4),(3,4),(3,7),(5,13)]:
        moments(w,h,'--engine' in sys.argv and w*h<=12)
~~~

## Auxiliary signs in voting

These tests concern the exact perturbation identity on a finite model. They do not compare plurality with the globally optimal rule.

`posterior_voting.py`

~~~python
"""Exact finite examples for the voting perturbation, using rho=1/2.

Uses a single ternary voter and three auxiliary binary signs of correlation
1/3, the same joint sign law as paired normals of correlation 1/2.
Checks the gain identity and lower bound only, not the global optimum.
"""
from fractions import Fraction as F
from itertools import permutations, product


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def perturb(f, h, z):
    m = [(a+b)/2 for a, b in zip(f, h)]
    g = tuple(v + (a*(s-dot(h,z))+b*(s-dot(f,z)))/4
              for a,b,s,v in zip(f,h,z,m))
    assert min(g) >= 0 and sum(g) == 1
    return g


def laplacian(f, h):
    return tuple((i == j)*(f[i]+h[i])-f[i]*h[j]-h[i]*f[j]
                 for i,j in product(range(3), repeat=2))


def test():
    indices = range(3)
    signs = list(product((-1,1), repeat=3))
    corners = [tuple(F(i == j) for j in indices) for i in indices]
    c = F(1,3)
    count = 0
    for perm, alpha in product(permutations(corners), (F(0), F(1,3), F(1))):
        f = corners
        h = [tuple(alpha*a+(1-alpha)/3 for a in pt) for pt in perm]
        L = [laplacian(f[i],h[i]) for i in indices]
        m = [tuple((a+b)/2 for a,b in zip(f[i],h[i])) for i in indices]
        D = 1-sum(dot(x,y) for x,y in zip(f,h))/3
        g = {(i,z):perturb(f[i],h[i],z) for i,z in product(indices,signs)}
        assert all(sum(g[i,z][j] for z in signs)/8 == m[i][j]
                   for i,j in product(indices,repeat=2))
        gain = predicted = 0
        for i,j in product(indices,repeat=2):
            p = F(1,18) + F(i == j,6)
            predicted += p*c*dot(L[i],L[j])/16
            gain -= p*dot(m[i],m[j])
            for z,w in product(signs,repeat=2):
                prob = F(1,8)
                for a,b in zip(z,w):
                    prob *= (1+c*a*b)/2
                gain += p*prob*dot(g[i,z],g[j,w])
        assert gain == predicted and gain >= c*D**2/8
        count += 1
    print(count, "exact gain checks passed")


if __name__ == "__main__":
    test()
~~~

## Packing discrepancy

These tests check geometric inequalities on finite regions. They do not compute an optimal packing.

`check_tetrahedra.py`

~~~python
"""Small exact tests for the boundary accounting and grid estimates."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from random import Random


def scale(point):
    n = max(max(x + 1, -x) for x in point)
    return 1 << (n - 1).bit_length()


def step(point, i, delta):
    return tuple(x + delta * (k == i) for k, x in enumerate(point))


def check(A):
    border = inner = cuts = miss = full = 0
    weight = Counter(map(scale, A))
    mass = sum((F(c, q) for q, c in weight.items()), F(0))
    for x in A:
        q = scale(x)
        for i, sign in product(range(3), (-1, 1)):
            y = step(x, i, sign)
            if y not in A:
                border += 1
                inner += 1
            elif scale(y) != q:
                inner += 1
                if scale(y) > q:
                    cuts += 1
                    assert scale(y) == 2*q
                    col = [step(x, i, -sign*j) for j in range(max(1,q//2))]
                    assert all(scale(t) == q for t in col)
                    if all(t in A for t in col):
                        full += 1
                    else:
                        miss += 1
    assert inner == border + 2*cuts
    assert 4*mass**2 <= 3*border**2
    assert miss <= 6*border and full <= 12*mass
    assert cuts == miss + full
    return cuts, miss, full


def cases():
    # One dimensional traces across the origin and several dyadic boundaries.
    for bits in range(2**11):
        yield {(i-5,0,0) for i in range(11) if bits >> i & 1}
    for q in [1,2,4,8,16]:
        box = set(product(range(-q,q), repeat=3))
        yield box
        yield {t for t in box if scale(t) == q}
        yield {t for t in box if t[0] in (q//2-1, q//2)}
        yield {t for t in box if max(map(abs,t)) in (q//2-1, q//2)}
    rng = Random(493)
    for _ in range(15):
        yield {t for t in product(range(-7,8), repeat=3) if rng.randrange(3)}


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    totals = [0,0,0]
    for n,A in enumerate(cases(),1):
        totals = [a+b for a,b in zip(totals,check(A))]
    assert min(totals) > 0
    assert 17**2 * 3 < 32**2
    for k in range(5,73):
        q = 2**k
        assert 1 - F(q-20,q+64)**3 <= F(252,q)
        assert F(16*(q+2),q+18) >= 10
    print(n,"regions. Cut faces, interrupted and full columns",*totals)
    print("Clearance and 68 dyadic bounds verified.")


if __name__ == "__main__":
    main()
~~~
