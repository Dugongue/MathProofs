# Reproducible checks

Use Python 3.11 or newer with assertions enabled. Save the listings under the indicated names or run the files in the extracted code directory. The base checks use only the standard library. Put the engineatlas directory on the Python module search path to include the optional engine tests shown below. The colouring, matroid and multiplier programs check finite counts by elimination. The root program also verifies how many evaluation sites suffice for the polynomial identities in its interpolation tests.

## Colouring.py

~~~text
python -B Colouring.py --engine
Constant inequalities passed. Floor of gain times 10^9 204368085
Singleton families 32768 engine counts 128
Exchange tests 1023
~~~

~~~python
"""Exact constant checks and finite tests for the two-vertex argument."""
from fractions import Fraction as Q
from math import factorial, isqrt
from itertools import combinations, product
import sys

A=[9254,8504,7695,6834]
K=[45146,43642,41734,39348]

def constants():
    a=[Q(x,10000) for x in A]
    k=[Q(y,100000) for y in K]
    for x,y in zip(a,k):
        assert x>y and (x-y)*(4-x-3*y)>4*y*y
    d=Q(162,1000)
    # Enclose exp(-d) with consecutive partial sums.
    hi=sum((-d)**i/factorial(i) for i in range(11))
    lo=hi-d**11/factorial(11)
    assert 0<lo<hi<1
    qlo,qhi=1-hi**4,1-lo**4
    glo=(1-hi)*sum(y*lo**i for i,y in enumerate(k))
    ghi=(1-lo)*sum(y*hi**i for i,y in enumerate(k))
    assert qhi+d*sum(a)<1 and 2*ghi<qlo and 4*ghi<1
    assert 2*Q(7927,10000)**2*(1-glo)<1
    print('Constant inequalities passed. Floor of gain times 10^9',int(glo*10**9))

def singleton(engine):
    if engine:
        import graphs
    rows=[tuple((s&x)==s for x in range(16)) for s in range(1,16)]
    count=0
    for mask in range(1<<15):
        sums=[sum(r[x] for j,r in enumerate(rows) if mask>>j&1) for x in range(16)]
        zero=sums.count(0)
        one=sums.count(1)
        many=16-zero-one
        assert one**2<=zero**2+4*zero*many
        for a,k in zip(A,K):
            assert 100000*zero+10*a*many>=16*k
        if engine and mask%257==1 and one:
            good=[]
            for bits in product(range(2),repeat=4):
                active={j for j,b in enumerate(bits) if b}
                if sum(all(j in active for j in range(4) if (s>>j)&1)
                       for s in range(1,16) if mask>>(s-1)&1)==1:
                    good.append(list(bits))
            model=dict(kind='graphs',domains=[2]*4,
                       constraints=[dict(scope=[0,1,2,3],allowed=good)])
            result=graphs.solve(model)
            assert graphs.verify(model,result) and result['certificate']['count']==one
            count+=1
    print('Singleton families',1<<15,'engine counts',count)

def exchanges():
    n=3
    universe=range(5)
    edges=list(map(frozenset,combinations(universe,n)))
    for mask in range(1,1<<len(edges)):
        family={e for j,e in enumerate(edges) if mask>>j&1}
        m=len(family)
        degree={x:sum(x in e for e in family) for x in universe}
        eligible=heavy=0
        swaps=set()
        for a,b in product(family,repeat=2):
            if len(a&b)!=1:continue
            eligible+=1
            v,=a&b
            outside={y for y in universe if y not in a|b
                     and any((a-{x})|{y} in family for x in a-{v})}
            heavy+=len(outside)**2>=n
            for w in b-{v}:
                if (a-{v})|{w} in family:
                    swaps.add((a,b,v,w))
        assert all(((a-{v})|{w},b,w,v) in swaps for a,b,v,w in swaps)
        cost=sum(degree[v]+degree[w] for a,b,v,w in swaps)
        assert cost<=2*m*sum(t*t for t in degree.values())
        assert m*len(swaps)<=m*(m*m-eligible+heavy)*(n-1)+cost+m**3*isqrt(n-1)
    print('Exchange tests',(1<<len(edges))-1)

if __name__=='__main__':
    constants()
    singleton('--engine' in sys.argv)
    exchanges()
~~~

## Roots.py

~~~text
python -B Roots.py --engine
Coefficients 21 240
Row splits 2046
Confluent alternants 218
Vandermonde quotient tests 91 engine True
~~~

~~~python
"""Exact checks for the mixed Wronskian estimate."""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial as fac, prod
import sys

def fall(x,r):return prod(x-i for i in range(r))

def vand(xs):return prod(b-a for a,b in combinations(xs,2))

def det(M):
    if not M:return 1
    return sum((-1)**j*x*det([row[:j]+row[j+1:] for row in M[1:]])
               for j,x in enumerate(M[0]) if x)

def series():
    c=[Q(1)]
    d=[Q(1)]
    for j in range(1,21):
        c.append(-sum(c[j-i]*Q(2**(2*i+1),fac(2*i+2)) for i in range(1,j+1)))
        d.append(Q(1,fac(2*j))-sum(d[j-i]/fac(2*i+1) for i in range(1,j+1)))
        assert c[j]==(1-2*j)*d[j] and 0<(-1)**j*c[j]<abs(c[j-1])
    for r in range(10):
        for k in range(1,25):
            coeff=sum(1 for i in range(k) for j in range(k) if i+j==k-1)
            assert 4*coeff*(-2*k)**r==4*(-2)**r*k**(r+1)
    print('Coefficients',len(c),240)

def minors():
    total=0
    for m in range(1,11):
        for a in range(m+1):
            for rows in combinations(range(m),a):
                other=[m-1-r for r in reversed(range(m)) if r not in rows]
                assert sum(r-i for i,r in enumerate(rows))==sum(r-i for i,r in enumerate(other))
                total+=1
    print('Row splits',total)
    count=0
    for a in range(1,6):
        for js in combinations(range(8),a):
            x=[2*j-2 for j in js]
            assert det([[fall(y,r) for y in x] for r in range(a)])==vand(x)
            L=sum(j-i for i,j in enumerate(js))
            at_one=det([[Q(fall(j,r),fac(r)) for j in js] for r in range(a)])
            assert at_one==Q(vand(js),vand(range(a)))<=a**L
            count+=1
    print('Confluent alternants',count)

def interp(use_engine):
    if use_engine:import jets
    count=0
    for a in range(2,5):
        for J in combinations(range(7),a):
            fixed=list(range(1,a))
            def val(t):
                return det([[x**k for k in J] for x in fixed+[t]])
            d=max(J)-(a-1)
            grid=list(range(a,a+d+1))
            if use_engine:
                p={'kind':'jets','degree':max(J),'batches':[
                    {'depths':[int(j==i) for j in range(max(J)+1)],'cost':1}
                    for i in range(max(J)+1)]}
                z=jets.solve(p)
                assert jets.verify(p,z) and z['minimum_worst_cost']==max(J)+1
            def quotient(t):
                return sum(Q(val(x),vand(fixed+[x]))*
                           prod(Q(t-y,x-y) for y in grid if x!=y) for x in grid)
            for t in fixed+grid+[-4,15]:
                assert quotient(t)*vand(fixed+[t])==val(t)
            for t in fixed:
                deriv=det([[x**k for k in J] for x in fixed]+[
                    [k*t**(k-1) if k else 0 for k in J]])
                assert deriv==quotient(t)*vand(fixed)*prod(t-y for y in fixed if y!=t)
            count+=1
    print('Vandermonde quotient tests',count,'engine',use_engine)

if __name__=='__main__':
    series()
    minors()
    interp('--engine' in sys.argv)
~~~

## Matroids.py

~~~text
python -B Matroids.py --engine
Constructed pure families 232
Nonpaving examples with multiple residue classes 181
Optional elimination checks 5
~~~

~~~python
from itertools import combinations, combinations_with_replacement as words
from math import comb
import sys

def B(v, i):
    return comb(v+i-1,i)

def lower(w):
    return {w[:i]+w[i+1:] for i in range(len(w))}

def check(r, blocks, use_engine, outside=0):
    n=sum(s for s,u in blocks)
    N=n-r
    d=r-1
    parts=[j for j,(s,u) in enumerate(blocks) for _ in range(s)]
    def independent(S):
        return (not outside or sum(i<n-outside for i in S)<r) and all(sum(parts[i]==j for i in S)<=u for j,(s,u) in enumerate(blocks))
    f=[sum(map(independent,combinations(range(n),i))) for i in range(r+1)]
    assert f[r]>0 and f[r-2]==comb(n,r-2)
    h=[sum((-1)**(i-j)*comb(r-j,i-j)*f[j] for j in range(i+1)) for i in range(r+1)]
    a=comb(n,d)-f[d]
    b=comb(n,r)-f[r]
    k=max(i for i in range(N+1) if a<=B(N-i,d))
    if k==0:return (0,0,0)
    t=(B(N,r)-B(N-k,r))//k-a
    L=sorted(words(range(N),d),key=lambda w:w[::-1])
    kept=set(L[a:])
    assert len(kept)==h[d]
    allowed=[w for w in words(range(N),r) if lower(w)<=kept]
    assert B(N,r)-len(allowed)<=b-a
    classes=[[] for _ in range(k)]
    for w in allowed:
        if w[-1]>=N-k:
            classes[sum(i-(N-k) for i in w if i>=N-k)%k].append(w)
    for group in classes:
        assert set().union(*(lower(w) for w in group))==kept
    assert sum(map(len,classes))==B(N,r)-B(N-k,r)-k*a
    top=set(min(classes,key=len))
    assert len(top)<=t
    if t>h[r]:return (0,0,0)
    for w in allowed:
        if len(top)==h[r]:break
        top.add(w)
    for i in range(r,-1,-1):
        assert len(top)==h[i]
        top={v for w in top for v in lower(w)}
    if use_engine:
        import graphs
        constraints=[dict(scope=[j for j in range(r) if j!=i],
                          allowed=list(map(list,sorted(kept)))) for i in range(r)]
        problem=dict(kind='graphs',domains=[N]*r,constraints=constraints)
        ans=graphs.solve(problem)
        assert graphs.verify(problem,ans)
        assert ans['certificate']['count']==len(allowed)
    return (1,int(a>0 and k>=2),int(use_engine))

if __name__=='__main__':
    results=[]
    for r in range(4,9):
        for n in range(r+3,16):
            for p in range(r-1,n-1):
                blocks=[(p,r-2),(n-p,min(r-2,n-p))]
                results.append(check(r,blocks,'--engine' in sys.argv and
                                    n-r<=4 and r<=5))
    for r in range(4,9):
        for n in range(r+5,16):
            for outside in range(2,5):
                results.append(check(r,[(r-1,r-2),(n-r+1,r)],False,outside))
    total,falling,verified=map(sum,zip(*results))
    assert total>=200
    print('Constructed pure families',total)
    print('Nonpaving examples with multiple residue classes',falling)
    print('Optional elimination checks',verified)
~~~

## Multipliers.py

~~~text
python -B Multipliers.py --engine
Angle and fixed-size bounds passed
Polynomial grid checks 64
Residue tuples retained 4 violations 0
Both finite constraint counts verified
~~~

~~~python
from fractions import Fraction as Q
from itertools import product
import sys

def angles():
    bound=Q(3140,5199)
    def est(*args):
        return sum(Q(1,2*x+1) for x in args)
    assert est(2,3,4,16)<bound
    assert est(4,7,10,13,169)<bound/2
    assert (sum(Q(1,j) for j in range(1,7))/5+Q(1,441))/2<bound/2
    assert 4*(Q(3,18)+Q(1,162))<1
    assert Q(1,2)+(Q(5,8)-Q(2,9))/4+Q(1,512)<bound
    assert Q(3,7)+est(9,16,22,29,81)<bound
    assert est(4,9,11,121)<Q(1,3)
    assert est(4,9,11,121)+2*(Q(1,5)-Q(1,125)+Q(9,15625))<bound
    assert Q(21,13)**3<9 and 21>9*Q(21,13)
    print('Angle and fixed-size bounds passed')

def multiply(p,q):
    x,y=p
    z,t=q
    return x*z-y*t,x*t+y*z-y*t

def identities():
    # Equalities of polynomials of individual degrees at most three.
    for a,e,c in product(range(4),repeat=3):
        lhs=multiply(multiply((a,-1),(e,-1)),(c+1,1))
        assert lhs==(a*e*(c+1)+a+e-c,a*e-1-c*(a+e+1))
        T=a+e+1
        err=a*e-c*T+2
        assert (a-1)*(e-1)-(c-1)*T==err
        n3=a*e*(c+1)+a+e-c
        assert n3-3*(a+e+c-2)-(c-1)*((c+2)*T-6)==(c+1)*err
    print('Polynomial grid checks',4**3)

def parity():
    # Variables in order a,e,c,n, with the original formulas modulo four.
    rows=[list(t) for t in product(range(4),repeat=4)]
    def relation(f):
        return dict(scope=[0,1,2,3],allowed=[t for t in rows if f(*t)])
    rules=[relation(lambda a,e,c,n:(a*e-c*(a+e+1)+2)%4==0),
           relation(lambda a,e,c,n:(a*e*(c+1)+a+e-c-3*n)%4==0)]
    for j in range(4):
        rules.append(dict(scope=[j],allowed=[[1],[3]]+([[0]] if j<3 else [])))
    def check(rules):
        def valid(v):
            return all([v[j] for j in rule['scope']] in rule['allowed'] for rule in rules)
        allowed=list(filter(valid,rows))
        if '--engine' in sys.argv:
            import graphs
            p=dict(kind='graphs',domains=[4]*4,constraints=rules)
            r=graphs.solve(p)
            assert graphs.verify(p,r)
            assert r['certificate']['count']==len(allowed)
        return allowed
    good=check(rules)
    assert good and all(a%2 and e%2 and c==1 for a,e,c,n in good)
    bad=check(rules+[relation(lambda a,e,c,n:not (a%2 and e%2 and c==1))])
    assert not bad
    print('Residue tuples retained',len(good),'violations',len(bad))
    if '--engine' in sys.argv: print('Both finite constraint counts verified')

if __name__=='__main__':
    angles()
    identities()
    parity()
~~~

[Back to overview](README.md)
