# Reproducible checks

Use Python 3.11 or newer with assertions enabled. Run the listings under the indicated names, or use the extracted code directory. The base checks run without the optional flag. For the two additional replays put the engineatlas subdirectory on the Python module search path. The walk computation uses large integers and can take several hundred megabytes of memory. Matching.py prints integer interval endpoints for the matched fraction followed by the four tracked strata.

## Kronecker.py

~~~text
python -B Kronecker.py --engine
First changing size verified in 1906 cases
Prescribed jump verified in 974 cases
Trace quotient verified in 168 cases
Finite-domain counts verified in 101 shared-column cases
~~~

~~~python
"""Independent checks via symmetric group characters and weight enumeration."""
from collections import Counter
from functools import lru_cache as cache0
from itertools import combinations_with_replacement
from math import factorial, prod

cache = cache0(None)


@cache
def parts(n, b=None):
    if not n:
        return ((),)
    return tuple((a,) + p for a in range(1, min(n, b or n) + 1)
                 for p in parts(n-a, a))


def pad(p, h):
    return p + (0,) * max(0, h-len(p))


@cache
def char(p, q):
    # Alternant evaluation of the power sum product. Subtract one cycle
    # from a shifted row, re-sort the exponents, and discard collisions.
    if not q:
        return int(not p)
    u = [x+len(p)-i-1 for i,x in enumerate(p)]
    z = 0
    for i,v in enumerate(u):
        if v < q[0] or v-q[0] in u:
            continue
        a = u.copy()
        a[i] -= q[0]
        sign = (-1)**sum(x > a[i] for x in a[i+1:])
        a.sort(reverse=True)
        new = tuple(x-len(a)+j+1 for j,x in enumerate(a))
        z += sign * char(tuple(x for x in new if x), q[1:])
    return z


@cache
def classes(n):
    return tuple((p, factorial(n)//prod(i**j*factorial(j)
                                        for i,j in Counter(p).items()))
                 for p in parts(n))


@cache
def g(x, y, z):
    n = sum(x)
    assert n == sum(y) == sum(z)
    total = sum(c*char(x,p)*char(y,p)*char(z,p) for p,c in classes(n))
    assert total >= 0 and total % factorial(n) == 0
    return total // factorial(n)


def grow(x,r):
    return tuple(y+1 for y in pad(x,r)[:r]) + x[r:]


def step(x,y,r,t):
    n = sum(x)
    j = n-sum(t)
    return (g((j+r,)+t,grow(x,r),grow(y,r))-g((j,)+t,x,y))


def threshold():
    checks = 0
    for n in range(1,9):
        k = n//2
        for x,y in combinations_with_replacement(parts(n),2):
            b = n-sum(map(min,zip(x,y)))
            for r in range(1, min(max(len(x),len(y))+1,4)+1):
                a,c = pad(x,r+1),pad(y,r+1)
                d = min(a[r-1],c[r-1])-max(a[r],c[r])
                expect = b+max(0,d+1)
                active = [j for j in range(k+1) for t in parts(j)
                          if step(x,y,r,t)]
                assert min(active, default=k+1) == min(expect,k+1)
                checks += 1
    print("First changing size verified in", checks, "cases")


def jumps():
    checks = 0
    for k in range(2,7):
        for a in parts(k):
            for b in parts(k):
                for d in range(1,min(k,a[0])):
                    if min(a[0]-pad(a,2)[1],b[0]-pad(b,2)[1]) < d:
                        continue
                    r,s = len(b),len(a)
                    # Choose a smaller common translation for direct checks.
                    for l in range(2*k+1):
                        u = l+a[0]-d-1
                        tau = tuple(u+b[0]-j for j in reversed(b))
                        x = tau[:-1]+(u+d,l+a[0]-d)+tuple(l+j for j in a[1:])
                        y = (u+b[0],)*r + (l,)*s
                        if sum(x) >= 2*k:
                            break
                    if sum(x)+r>18:
                        continue
                    y = tuple(i for i in y if i)
                    for t in parts(k):
                        assert step(x,y,r,t) == g(a,b,t)
                        checks += 1
    print("Prescribed jump verified in", checks, "cases")


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))


def schur(shape, alphabet, zero):
    # Weight multiplicities from semistandard tableaux.
    counts = Counter()

    def visit(i,j,rows,wt):
        if i == len(shape):
            counts[wt] += 1
            return
        if j == shape[i]:
            visit(i+1,0,rows,wt)
            return
        start = max(rows[i][-1] if j else 0, rows[i-1][j]+1 if i else 0)
        for x in range(start,len(alphabet)):
            rows[i].append(x)
            visit(i,j+1,rows,add(wt,alphabet[x]))
            rows[i].pop()
    visit(0,0,[[] for _ in shape],zero)
    return counts


def block(x,y,t,cuts):
    p = max(len(x),len(y))
    x,y = pad(x,p),pad(y,p)
    h = cuts[0]
    m = 2*p-h
    zero = (0,)*m
    unit = [tuple(int(i == j) for j in range(m)) for i in range(m)]
    left = unit[:p]
    right = [sub(zero,u) for u in unit[:h]] + unit[p:]
    alphabet = [add(u,v) for u in left for v in right]
    alphabet.remove(zero)
    # Character of S_tail Z times the first-block factor.
    z = schur(t,alphabet,zero)
    head = schur(y[:h],unit[:h],zero)
    data = Counter()
    for w,a in z.items():
        for v,b in head.items():
            data[add(w,v)] += a*b
    # Ordinary block inner diagrams, summed by Cauchy's identity.
    indices = [range(h)]
    target = x+y[h:]
    for lo,hi in zip(cuts,cuts[1:]+[p]):
        if lo==hi:
            continue
        indices += [range(lo,hi),range(lo+p-h,hi+p-h)]
        for i in range(lo,hi):
            for j in range(lo,hi):
                w = add(left[i],right[j])
                nxt = Counter()
                for v,c in data.items():
                    # Only the total degree in a block is prescribed.
                    need = sum(x[lo:hi])-sum(v[lo:hi])
                    for _ in range(need+1):
                        nxt[v] += c
                        v = add(v,w)
                data = nxt
    # Weyl alternation separately for each factor.
    for ids in indices:
        for i in ids:
            for j in ids:
                if i<j:
                    w = sub(unit[j],unit[i])
                    nxt = data.copy()
                    for v,c in data.items():
                        if c:
                            nxt[add(v,w)] -= c
                    data = nxt
    return data[target]


def blocks():
    checks = Counter()
    for n in range(2,9):
        for x,y in combinations_with_replacement(parts(n),2):
            p = max(len(x),len(y))
            if p>4:
                continue
            a,b = pad(x,p+1),pad(y,p+1)
            for z in parts(n):
                k = n-z[0]
                d = sum(map(min,zip(x,y)))-z[0]
                if not (0 <= d and 0 < k <= 3):
                    continue
                cuts = [i for i in range(1,p+1)
                        if min(a[i-1],b[i-1])-max(a[i],b[i])>=d]
                if not cuts or cuts[0]>2:
                    continue
                h = cuts[0]
                key = (h,p-h)
                if checks[key] >= 24:
                    continue
                assert block(x,y,z[1:],cuts)==g(x,y,z), (x,y,z)
                checks[key] += 1
    print("Trace quotient verified in", sum(checks.values()), "cases")


def engine():
    import graphs
    from fractions import Fraction
    checks = 0
    for k in range(2,9):
        for a in parts(k):
            if len(a)>4:
                continue
            # Number of tableaux on four letters by Weyl dimension.
            v = pad(a,4)
            target = prod(Fraction(v[i]-v[j]+j-i, j-i)
                          for i in range(4) for j in range(i+1,4))
            for d in range(1,min(k,v[0]-v[1]+1)):
                # Upper row consists of the first d variables. The
                # disconnected lower shape uses the next k-d variables.
                lower = (a[0]-d,)+a[1:]
                def count(overlap):
                    edges = []
                    def edge(i,j,strict):
                        edges.append(dict(scope=[i,j],allowed=[
                            [x,y] for x in range(4)
                            for y in range(x+int(strict),4)]))
                    for i in range(d-1):
                        edge(i,i+1,False)
                    for i,length in enumerate(lower):
                        start = d+sum(lower[:i])
                        for j in range(length):
                            if j:
                                edge(start+j-1,start+j,False)
                            if i:
                                edge(start+j-lower[i-1],start+j,True)
                    if overlap:
                        edge(0,d+lower[0]-1,True)
                    p = dict(kind="graphs",domains=[4]*k,constraints=edges)
                    z = graphs.solve(p)
                    assert graphs.verify(p,z)
                    return z["certificate"]["count"]
                assert count(False)-count(True)==target
                checks += 1
    print("Finite-domain counts verified in",checks,"shared-column cases")


if __name__ == "__main__":
    threshold()
    jumps()
    blocks()
    import sys
    if "--engine" in sys.argv:
        engine()
~~~

## Walks.py

~~~text
python -B Walks.py --engine
length 1 exact count 4
length 2 exact count 12
length 3 exact count 36
length 4 exact count 100
length 5 exact count 284
length 6 exact count 780
length 7 exact count 2172
length 8 exact count 5916
All 16384 unrestricted seven-step decompositions passed
Small bridge tests 14 largest mass 101/729
Elimination certificates verified at lengths 2 through 5
~~~

~~~python
"""Two independent walk counts, spatial decomposition and bridge tests."""
from itertools import product
from collections import Counter
from fractions import Fraction
import sys


def geom(b, n):
    return (b**n - 1)//(b - 1)


def linear(b, n):
    return ((n-1)*b**(n+1) - n*b**n + b)//(b-1)**2


def count(n):
    m, l, f = n+1, n+2, 4**n
    B = 2**(2*n+5)
    H = B**(l*l+1)
    R, X = geom(H, f), linear(H, f)
    G = geom(B, m)
    J = linear(B, m)
    A = G * geom(B**l, m)
    def copy(p):
        return (p * geom(B**(l-1), m)) & ((B-1)*geom(B**l, m)*R)
    def zero(p):
        u = p * geom(B**l, m)
        v = copy(p) * G
        d = (B//2)*A*R
        return (((d+u-v) & (d+v-u) & d)//(B//2))
    def same(s):
        x = (X//2**s) & ((2**n-1)*R)
        y = (x * geom(B//2, n)) & (geom(B, n)*R)
        w = (B*y*G) & ((B-1)*G*R)
        return zero(2*w+(n*G-J)*R)
    hits = same(0) & same(n)
    sums = ((hits * geom(B,l*l)) // B**(l*l-1)) & ((B-1)*R)
    return f - (((sums+(B//2-m-1)*R) & ((B//2)*R))//(B//2)) % (H-1)


moves = [(1,0),(-1,0),(0,1),(0,-1)]


def extend(P, n):
    if len(P) > n:
        yield P
        return
    x,y = P[-1]
    for a,b in moves:
        q = x+a,y+b
        if q not in P:
            yield from extend(P+[q], n)


def spans(p):
    return [max(q)-min(q) for q in zip(*p)]


def exposed(p, j):
    return any(q[j] in (min(q),max(q)) for q in zip(*p))


def split(p,m):
    s=spans(p)
    d=max(s)
    if d < 4*m:
        return [p]
    x=[q[s.index(d)] for q in p]
    if x.index(min(x))>x.index(max(x)):
        x=[-u for u in x]
    a,b=x.index(min(x)),x.index(max(x))
    r=x.index(min(x)+d//2,a,b+1)
    v=x.index(min(x[r:b+1]),r,b+1)
    u=x.index(max(x[a:v+1]),a,v+1)
    assert a < u <= v < b
    cuts=[0,a,u,v,b,len(p)-1]
    parts=[p[i:j+1] for i,j in zip(cuts,cuts[1:]) if j>i]
    assert sum(max(spans(q))>=2*m for q in parts)>=2
    return [s for q in parts for s in split(q,m)]


def check(p,m):
    a=split(p,m)
    k=sum(max(spans(q))>=2*m for q in a)
    assert len(a)==1 or len(a)<=4*k-3
    assert p==[p[0]]+[v for q in a for v in q[1:]]
    for i,q in enumerate(a):
        assert max(spans(q))<4*m
        assert i==0 or exposed(q,0)
        assert i==len(a)-1 or exposed(q,-1)


def test_engine():
    from pathlib import Path
    sys.path.insert(0,str(Path(__file__).resolve().parent/'engineatlas'))
    import engine
    # Each binary digit records one rotated step coordinate.
    for n in (2,3,4,5):
        rules=[]
        for a in range(n):
            for b in range(a+2,n+1,2):
                j=b-a
                rows=[list(v) for v in product(range(2),repeat=2*j)
                      if sum(v[:j])*2!=j or sum(v[j:])*2!=j]
                rules.append(dict(scope=list(range(a,b))+list(range(a+n,b+n)),allowed=rows))
        p=dict(kind='graphs',domains=[2]*(2*n),costs=[[0,0]]*(2*n),constraints=rules)
        r=engine.solve(p)
        assert engine.verify(p,r) and r['evidence']['test']['certificate']['count']==count(n)
    print('Elimination certificates verified at lengths 2 through 5')


def main():
    for n in range(1,9):
        total=0
        for p in extend([(0,0)],n):
            check(p,1)
            total+=1
        assert total==count(n)
        print('length',n,'exact count',total)
    for word in product(range(4),repeat=7):
        p=[(0,0)]
        for j in word:
            a,b=moves[j]
            x,y=p[-1]
            p.append((x+a,y+b))
        check(p,1)
    print('All 16384 unrestricted seven-step decompositions passed')
    # Unit-scale critical bridge test in the plane, fixed starting point.
    # Direct counts on a smaller box are used to test the joining argument.
    z=Fraction(1,3)
    sums=Counter()
    for n in range(1,9):
        for p in extend([(0,0)],n):
            if max(spans(p))>=3:
                continue
            if all(0<=x<=p[-1][0] for x,y in p):
                sums[p[-1]]+=z**(n+1)
                x,y=p[-1]
                q=p+[(2*x+1-u,v) for u,v in reversed(p)]
                assert len(set(q))==len(q) and q[-1]==(2*x+1,0)
    assert max(sums.values())<=1
    print('Small bridge tests',len(sums),'largest mass',max(sums.values()))
    if '--engine' in sys.argv:
        test_engine()


if __name__=='__main__':
    main()
~~~

## Triangles.py

~~~text
python -B Triangles.py
Vandermonde, degrees, 7626 label pairs, 500 determinants and exponents verified.
~~~

~~~python
"""Exact checks of the Heilbronn column, the two controls and scale arithmetic."""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import gcd
from random import Random

H = 189
# One auxiliary modulus in the stated size interval for r = 5.
# The tests here require only coprimality with r.
r = 5
k = H+1
M = 4800*k*k*r**3
b = 600*k*k*r*r*M + 1
assert gcd(r,b)==1 and b <= 1200*k*k*r*r*M
B = r*b
assert M*M >= 4*B and r*M < b and 300*k*k*r**3*M < B-1

# Each pair gives an exponent and the coefficient at the selected position.
options = [
    {0:(2,1), 1:(0,-1), 2:(1,-1)},
    {0:(2,1), 1:(0,1), 3:(0,1), 4:(1,-1)},
    {0:(2,1), 1:(0,1), 3:(0,-1), 4:(1,1)}
]
def sign(p):
    return (-1)**sum(i > j for i,j in combinations(p,2))
perms = list(permutations(range(3)))
V = {}
for a,b1,c in product(*options):
    if a+b1+c != 5:
        continue
    (i,x),(j,y),(l,z) = [o[u] for o,u in zip(options,(a,b1,c))]
    V[i,j,l] = V.get((i,j,l),0) + x*y*z
assert {p:x for p,x in V.items() if x} == {p:sign(p) for p in perms}
degrees = [2*7+72,4*7+144+10,4*7+72]
assert degrees == [86,182,100]
assert degrees[0]+degrees[2]+2 < H
for a,d,i,l,s in product(range(11),range(11),range(3),range(3),range(5)):
    assert (a+6*d+10+36*(i+l+4-s)==H) == (a==d==5 and i+l==s)

# F_125 in base 5 with theta^3 = -theta - 1.
assert all((i**3+i+1)%5 for i in range(5))
def vec(a):
    return [a//r**j % r for j in range(3)]
def mul(a,b):
    p = [0]*5
    for i,x in enumerate(vec(a)):
        for j,y in enumerate(vec(b)):
            p[i+j] += x*y
    for i in (4,3):
        p[i-2] -= p[i]
        p[i-3] -= p[i]
    return sum(p[j]%5 * 5**j for j in range(3))
table = [[mul(x,y) for y in range(125)] for x in range(125)]
def power(x,n):
    a = 1
    while n:
        if n%2:
            a = table[a][x]
        x = table[x][x]
        n //= 2
    return a
def trace(x):
    return sum(power(x,e) for e in (1,5,25))%5
def diff(x,y):
    return sum((u-v)%5 * 5**j for j,(u,v) in enumerate(zip(vec(x),vec(y))))
def norm(x):
    a = power(x,31)
    assert a < 5
    return a

def source(x):
    rows = []
    for j,choices in enumerate(options):
        v = [0]*(H+1)
        for d,e in product(choices,repeat=2):
            (a,u),(c,w) = choices[d],choices[e]
            z = table[power(x,a+5*c+25*(2-j))][pow(norm(x),-2,5)]
            start = d+6*e+(10 if j==1 else 0)
            if j==1:
                seq = [trace(table[power(5,4-i)][z]) for i in range(5)]
            else:
                seq = vec(z)
            for i,f in enumerate(seq):
                v[start+36*i] += u*w*f
        rows.append([z%5 for z in v])
    assert rows[0][0] == 1
    a = sum(rows[0][j]*B**j for j in range(3))
    f = 0
    for j in range(3):
        assert (x*a-f)%5**j == 0
        rows[1][j] = ((x*a-f)//5**j * pow(b,-j,5))%5
        f += rows[1][j]*B**j
    assert (f-x*a)%125 == 0
    return [[(j,c) for j,c in enumerate(v) if c] for v in rows],a,f

labels = range(1,125)
cols = {x:source(x) for x in labels}
for x,z in combinations(labels,2):
    _,a,f = cols[x]
    _,u,v = cols[z]
    minor = a*v-u*f
    assert B**2 % gcd(minor,B**3) == 0

rng = Random(437)
for _ in range(500):
    xs = rng.choices(labels,k=3)
    det = 0
    for p in perms:
        v,w,y = [cols[xs[h]][0][j] for j,h in enumerate(p)]
        y = dict(y)
        det += sign(p)*sum(a*b1*y.get(H-i-j,0) for i,a in v for j,b1 in w)
    x,y,z = xs
    value = table[table[diff(y,x)][diff(z,x)]][diff(z,y)]
    assert (det*(norm(x)*norm(y)*norm(z))**2 + 3*norm(value))%5 == 0
    assert bool(det%5) == (len(set(xs)) == 3)

# Exponents as powers of the prime r.
h = 6*H+1
tau = h-1
T = 1+6*6
P = Q(1,2)+Q(3,2)*h
q = P+4*T
X = h+q
alpha = (3*X-tau)/2
s = 2*q-2*T
assert (h,tau,T,P,q,X,s,alpha) == (1135,1134,37,1703,1851,2986,3628,3912)
assert alpha-s-3*H == -283
assert 2*alpha+h-3*X-3 == -2
assert P+4*T-q == 0 and P+2*T-q <= 0 and P+4*T-2*q <= 0
assert 2/(alpha+1) == Q(2,3913) > Q(1,1957) > Q(1,5618)
print("Vandermonde, degrees, 7626 label pairs, 500 determinants and exponents verified.")
~~~

## Matching.py

~~~text
python -B Matching.py
Stationary boxes checked 901
Endpoint enclosures in units of 10000000000000000000000 [(8165229521886477938074, 8165229633193927445045), (5834122394431121167421, 5834123438108235358660), (5164230782209969027092, 5164231785642885907298), (4655109796732906125421, 4655110901057424676088), (4184493780849439530577, 4184494920779604592022)]
~~~

~~~python
"""Rigorous interval checks for nested random-order matching."""
from fractions import Fraction

S = 10**22
B = 10**8
A = [89637263,4822820,3535460,1599437]
P = [{2:43992377,3:19646385,4:813005,6:15733827},
     {15:11309063}, {42:5774209}, {140:2199470}]
K = len(A)
L = [sum(A[:i+1]) for i in range(K)]
P0 = B-sum(sum(f.values()) for f in P)
assert min(A+[P0,B-L[-1]])>0
from math import factorial
assert factorial(23)>S
rho=sum(Fraction(p,32**(k-2)*l) for f,l in zip(P,L) for k,p in f.items())
assert rho<Fraction(1,2)

class I:
    def __init__(self,l,h=None):
        self.l,self.h=l,l if h is None else h
    def __add__(x,y):
        return I(x.l+y.l,x.h+y.h)
    def __sub__(x,y):
        return I(x.l-y.h,x.h-y.l)
    def __mul__(x,y):
        a,b,c,d=x.l,x.h,y.l,y.h
        v=(a*c,a*d,b*c,b*d)
        return I(min(v)//S,-(-max(v)//S))
    def scale(x,n,d=1):
        assert n>=0 and d>0
        return I(x.l*n//d,-(-x.h*n//d))
    def inv(x):
        assert x.l>0
        return I(S*S//x.h,-(-S*S//x.l))
    def __pow__(x,k):
        if k==0:return one
        if k==1:return x
        y=x*x
        return (y**(k//2))*x if k%2 else y**(k//2)
    def expneg(x):
        assert 0<=x.l<=x.h<=100*S
        if x.l!=x.h:
            return I(I(x.h).expneg().l,I(x.l).expneg().h)
        w=x.scale(1,128)
        assert w.h<=S
        acc=term=one
        for j in range(1,23):
            term=(term*w).scale(1,j)
            if j%2:acc=acc-term
            else:acc=acc+term
        acc=I(acc.l-1,acc.h)
        return acc**128

zero,one=I(0),I(S)
def isum(v):
    return sum(v,zero)
def stationary(X):
    T=zero
    D=[]
    f=zero
    for i,x in enumerate(X):
        T=T+x.scale(A[i])
        m=T.scale(1,L[i])
        D.append(isum((m**(k-1)).scale(k*p,L[i]) for k,p in P[i].items()))
        f=f-isum((m**k).scale((k-1)*p,B) for k,p in P[i].items())
    Y=[None]*K
    h=zero
    for i in reversed(range(K)):
        h=h+D[i]
        Y[i]=one-h.expneg()
        f=f+(h-Y[i]).scale(A[i],B)
    if f.h<=0:return Y,f.h
    if min(x.h-x.l for x in X)<S//5:
        T=zero
        D=[]
        g=zero
        for i,x in enumerate(X):
            T=T+x.scale(A[i])
            m=T.scale(1,L[i])
            c=I((m.l+m.h)//2)
            d=I(m.h-c.l)
            D.append(isum((c**(k-1)).scale(k*p,L[i]) for k,p in P[i].items()))
            g=g-isum((c**k).scale((k-1)*p,B) for k,p in P[i].items())
            g=g+(d*d)*isum((I(m.h)**(k-2)).scale(k*(k-1)*p,2*B)
                            for k,p in P[i].items())
        h=zero
        for i in reversed(range(K)):
            h=h+D[i]
            g=g+(h-one+h.expneg()).scale(A[i],B)
        return Y,min(g.h,f.h)
    return Y,f.h

def offline():
    stack=[[I(0,S)]*K]
    nodes=0
    while stack:
        x=stack.pop()
        nodes+=1
        for _ in range(4):
            y,u=stationary(x)
            if u<=0 or max(t.h for t in x)<=S//32:break
            x=[I(max(a.l,b.l),min(a.h,b.h)) for a,b in zip(x,y)]
            if any(a.l>a.h for a in x):break
        else:
            j=max(range(K),key=lambda i:x[i].h-x[i].l)
            l,h=x[j].l,x[j].h
            assert h-l>10**8,[(a.l/S,a.h/S) for a in x]
            m=(l+h)//2
            for t in (I(l,m),I(m,h)):
                stack.append(x[:j]+[t]+x[j+1:])
    print("Stationary boxes checked",nodes,flush=True)
offline()

rates=[one.scale(sum(k*p for k,p in f.items()),l) for f,l in zip(P,L)]
class Jet:
    def __init__(x,a):
        x.a=a
    def __add__(x,y):
        return Jet([u+v for u,v in zip(x.a,y.a)])
    def __sub__(x,y):
        return Jet([u-v for u,v in zip(x.a,y.a)])
    def scale(x,n,d=1):
        return Jet([u.scale(n,d) for u in x.a])
    def __mul__(x,y):
        return Jet([isum(x.a[i]*y.a[j-i] for i in range(j+1))
                    for j in range(len(x.a))])
    def inv(x):
        z=[x.a[0].inv()]
        for i in range(1,len(x.a)):
            z.append(z[0]*(zero-isum(z[j]*x.a[i-j] for j in range(i))))
        return Jet(z)
    def __pow__(x,k):
        if k==1:return x
        z=(x*x)**(k//2)
        return z*x if k%2 else z

def rhs(q,E):
    O=Jet([one]+[zero]*(len(q[0].a)-1))
    M=[O.scale(A[0],B)]
    for i in range(1,K):
        M.append(O.scale(A[i],B)+M[-1]*E[i-1])
    def val(i,x):
        return sum(((x**k).scale(p,B) for k,p in P[i].items()),O.scale(0))
    out=[None]*K+[ (O.scale(B-L[-1],B)+M[-1]*E[-1]).inv().scale(P0,B) ]
    for i in reversed(range(1,K)):
        r=M[i]*(O-q[i])
        s=O.scale(0)
        g=O.scale(0)
        for k in range(i,K):
            if k>i:
                r=r+(O-q[k]).scale(A[k],B)
                if k==i+1:s=M[k]*(O-q[k])
                else:s=s+(O-q[k]).scale(A[k],B)
            g=g+val(k,O-s.scale(B,L[k]))-val(k,O-r.scale(B,L[k]))
        out[i]=out[i+1]*E[i]+g*M[i].inv()
    r=q[0]-q[K].scale(B-L[-1],B)
    o=O
    for i in reversed(range(K)):
        o=o-val(i,r.scale(B,L[i]))
        r=r-q[i].scale(A[i],B)
    out[0]=o
    return out

def series(n,r,Q,order,box):
    C=[[x] for x in Q]
    E=[[(u*I(S*r//n,-(-S*(r+box)//n))).expneg()] for u in rates]
    for j in range(1,order+1):
        v=rhs(list(map(Jet,C)),list(map(Jet,E)))
        for u,w in zip(C,v):
            u.append(w.a[-1].scale(1,j*n))
        for u,w in zip(E,rates):
            u.append((zero-u[-1]*w).scale(1,j*n))
    return C
def online(n,order):
    x=[zero]*(K+1)
    rad=4*S//n
    for r in range(n):
        u=series(n,r,x,order-1,0)
        b=[t+I(-rad,rad) for t in x]
        v=series(n,r,b,order,1)
        for w in v:
            assert -rad<w[1].l<=w[1].h<rad,(r,w[1].l/S,w[1].h/S)
            assert w[0].h<9*S//10
        x=[isum(g)+w[-1] for g,w in zip(u,v)]
    print("Endpoint enclosures in units of",S,[(t.l,t.h) for t in x],flush=True)
    assert x[0].h*10**9<816522970*S

online(128,5)
~~~

[Back to overview](README.md)
