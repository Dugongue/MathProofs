# Finite calculations and scope

Save each Python block under the indicated filename. Run with Python 3.11 or later and assertions enabled. The polynomial calculation requires SymPy. All other scripts use only the standard library in their default modes. For the additional graph test run `python channel.py --engine` alongside the Universal Engine module `graphs.py`.

These checks concern finite examples. The proofs of the infinite series and optimizer uniqueness are mathematical arguments.

## Edit smoothing and certified terms

For rational survival $p=a/q$, all exponents in a pass of the direct formula have denominator $D=q^n$. Store lower and upper bounds for every $u_j(x)$ scaled by $S=2^{72}$. For a lower update, start with the scaled lower weight, use the upper bounds in every $r_j$ and replace each ratio by $eS$ divided by the scaled upper sum. Raise the whole expression to $D$, take the floor of the rational result and then its integer $D$th root rounded down. This gives the same integer as flooring the root directly. For an upper bound swap both roles and add one unit. The root routine checks its own defining inequalities. Taking integer powers of the two total weights and using their binary lengths then encloses the log to a rational mesh. The run stops if a lower weight rounds to zero. For larger examples the precision must be increased. At $p=1/2$, it gives $5353/4096\le L_4\le2677/2048$. This is a check on a term of the series, not on the limiting capacity to that accuracy.

Separate tests check the edit envelope mass and neighbor inequalities for every input through five bits at two penalties and survival one half.

`envelope.py`

~~~python
"""Small exact enclosures for rational survival and the edit envelope."""
from fractions import Fraction as F
from math import prod
from itertools import product
from collections import Counter
from functools import lru_cache

def words(n):
    return [''.join(x) for x in product('01',repeat=n)]

@lru_cache(None)
def row(x):
    out=Counter({'':1})
    for c in x:
        out.update({y+c:b for y,b in out.items()})
    return out

def root_floor(x,d):
    if x<2:
        return x
    a=1<<((x.bit_length()+d-1)//d)
    while True:
        b=((d-1)*a+x//(a**(d-1)))//d
        if b>=a:
            assert a**d<=x<(a+1)**d
            return a
        a=b

def total_bounds(n,a,q,bits=72):
    # p=a/q. Each update uses exact powers and directed integer roots.
    assert 0<a<q
    D=q**n
    S=1<<bits
    tables=[row(x) for x in words(n)]
    b=[a**k*(q-a)**(n-k) for k in range(n+1)]
    def sums(v):
        out=Counter()
        for t,r in zip(v,tables):
            out.update({y:t*c for y,c in r.items()})
        return out
    def step(v,den,up):
        ret=[]
        for t,r in zip(v,tables):
            num=t**D
            div=1
            for y,c in r.items():
                k=c*b[len(y)]
                num*=(c*S)**k
                div*=den[y]**k
            z=root_floor(num//div,D)
            assert z>0
            ret.append(z+int(up))
        return ret
    lo=hi=[S]*len(tables)
    for j in range(n):
        lo,hi=step(lo,sums(hi),False),step(hi,sums(lo),True)
        assert all(0<u<=v for u,v in zip(lo,hi))
    return sum(lo),sum(hi),bits

def log_bounds(n,a,q,res=4096):
    l,h,b=total_bounds(n,a,q)
    def dy(t):
        return F((t**res).bit_length()-1,res)-b
    return dy(l),dy(h)+F(1,res)

@lru_cache(None)
def dist(x,y):
    if not x or not y:
        return len(x)+len(y)
    if x[0]==y[0]:
        return dist(x[1:],y[1:])
    return 1+min(dist(x[1:],y),dist(x,y[1:]))

def edit(n):
    strings=[y for j in range(n+1) for y in words(j)]
    neighbors=[(y,z) for y in strings for z in strings if dist(y,z)==1]
    checks=0
    for lam in (1,3):
        K=2**lam
        for x in words(n):
            r=row(x)
            # W at p=1/2, multiplied by 2^n.
            u={y:max(F(c,K**dist(y,z)) for z,c in r.items()) for y in strings}
            assert all(u[y]>=r[y] for y in strings)
            assert sum(u.values())<=2**n*((1+F(1,K))*(1+F(2,K)))**n
            assert all(u[y]<=K*u[z] for y,z in neighbors)
            checks+=1
    return checks

if __name__=='__main__':
    assert __debug__
    print(sum(edit(n) for n in range(1,6)),'edit envelopes')
    for n,a,q in [(1,1,3),(2,1,2),(3,1,3),(4,2,3),(4,1,2),(6,1,2)]:
        l,h=log_bounds(n,a,q)
        assert h-l<=F(1,2048)
        if n==1:
            assert l<=F(a,q)<=h
        print('n',n,'p',F(a,q),'L in',l,h)
~~~

## Nested polynomials

Construct the first rational polynomial by exact integration. Test the kernel moments for dyadic scales through 32. The derivative grid is a check on the example. Monotonicity in general follows from the reflection proof.

`spherical.py`

~~~python
from fractions import Fraction as Q
from collections import Counter
from math import comb
from itertools import product, combinations
import sympy as sp

def floorlog(a,b):
    h = a.bit_length()-b.bit_length()
    if a<<max(-h,0) < b<<max(h,0):
        h -= 1
    assert Q(2)**h <= Q(a,b) < Q(2)**(h+1)
    return h

def sample(n,i,M):
    rows=[]
    for x in product(range(2),repeat=n):
        c=Counter(tuple(x[r] for r in s) for k in range(n+1)
                  for s in combinations(range(n),k))
        row={y:a*i**len(y)*(M-i)**(n-len(y)) for y,a in c.items()}
        assert sum(row.values())==M**n
        rows.append(row)
    u=[0]*len(rows)
    for step in range(n):
        B=Counter()
        S=sum(2**h for h in u)
        for row,h in zip(rows,u):
            B.update({y:a<<h for y,a in row.items()})
        for j,row in enumerate(rows):
            b=sum(a*floorlog(S*a,B[y]) for y,a in row.items())
            u[j]+=max(0,-(-b//(M**n)))
        assert max(u)<=n*(step+1)
    return Q(floorlog(sum(2**h for h in u),1)-n,n*n)

def kernel(m):
    u=sp.Symbol('u')
    H=sp.cancel((1-sp.chebyshevt(m,u))/(1-u))**4
    H=sp.Poly(H,u)
    F=H.integrate()
    K=F-F.eval(-1)
    assert K.degree()==4*m-3 and K.eval(-1)==0
    def integral(P):
        Q=P.integrate()
        return Q.eval(1)-Q.eval(-1)
    assert integral(K)==integral(H*(1-u))
    assert integral(H*(1-u))>=sp.Rational(8,45)*m**4
    assert integral(H*(1-u)**2)<=sp.Rational(32,3)*m**2
    return K,integral(K)

if __name__=='__main__':
    assert __debug__
    for m in (2,4,8,16,32):
        kernel(m)
    K,total=kernel(2)
    vals=[Q(0)]+[sample(4,i,4) for i in (1,2,3)]+[Q(1)]
    vals=[max(vals[:i+1]) for i in range(5)]
    t,z,p=sp.symbols('t z p')
    S=0
    for (h,),coef in K.terms():
        for b in range(h//2+1):
            S+=coef*comb(h,2*b)*(t*z)**(h-2*b)*((1-t*t)*(1-z*z))**b*sp.Rational(comb(2*b,b),4**b)
    A=sum(vals[i]*sp.integrate(S,(z,1-sp.Rational(i+1,2),1-sp.Rational(i,2))) for i in range(4))/total
    assert sp.simplify(sp.integrate(S,(z,-1,1))-total)==0
    A=sp.expand(A.subs(t,1-2*p))
    assert all(A.diff(p).subs(p,sp.Rational(i,128))>=0 for i in range(129))
    assert vals==[Q(0),Q(1,4),Q(1,4),Q(1,2),Q(1)]
    assert sp.expand(8192*A-365-3690*p+630*p**2+720*p**3-1710*p**4+684*p**5)==0
    print('m=2 samples',vals)
    print('A2(p) =',A)
    print('Powers of two 2 through 32 passed moment bounds')
~~~

## Three switches

Use seven input bits, three independent lengths in one or two bits and a compensating final segment. Alternating Bernoulli sources have distinct symbol laws. For each survival probability there are 84,160 positive atoms of the joint law of lengths, input and separated outputs. All mass and Markov identities use integers. The entropy slack uses floating point.

`switch.py`

~~~python
"""Enumerate a compensated three-switch experiment including the latent cuts."""
from collections import Counter
from itertools import product
from math import prod, log2, fsum, isclose
from functools import lru_cache

@lru_cache(None)
def experiment(length,zeros,a,q):
    # Source bits are independent. The probability of zero is zeros/4.
    table=Counter()
    for word in product('01',repeat=length):
        mass=prod(zeros if x=='0' else 4-zeros for x in word)
        for mask in product((0,1),repeat=length):
            k=sum(mask)
            out=''.join(x for x,b in zip(word,mask) if b)
            table[''.join(word),out]+=mass*a**k*(q-a)**(length-k)
    return table

def run(a,q):
    # Length choices share the same denominator (4q)^7.
    total=8*(4*q)**7
    names=('L','X','Y','K','Z','LX','LY','XY','KY','LK','LZ','LXY','LXZ')
    counts={key:Counter() for key in names}
    for first in product((1,2),repeat=3):
        L=first+(7-sum(first),)
        tabs=[experiment(k,b,a,q) for k,b in zip(L,(3,1,3,1))]
        for pairs in product(*(tab.items() for tab in tabs)):
            mass=prod(b for _,b in pairs)
            X=''.join(pair[0] for pair,_ in pairs)
            Z=tuple(pair[1] for pair,_ in pairs)
            K=tuple(map(len,Z))
            Y=''.join(Z)
            w=dict(L=L,X=X,Y=Y,K=K,Z=Z)
            for key in names:
                counts[key][tuple(w[i] for i in key)]+=mass
    H={}
    for name,tab in counts.items():
        assert sum(tab.values())==total
        H[name]=log2(total)-fsum(t*log2(t) for t in tab.values())/total
    # Verify the Markov identity on every atom with integer counts.
    for (L,X,Y),v in counts['LXY'].items():
        assert v*counts['X'][X,]==counts['LX'][L,X]*counts['XY'][X,Y]
    # The entire joint distribution of Z has the same masses as (K,Y).
    for (Z,),v in counts['Z'].items():
        assert v==counts['KY'][tuple(map(len,Z)),''.join(Z)]
    info=H['X']+H['Y']-H['XY']
    gain=H['L']+H['K']-H['LK']
    cost=H['KY']-H['Y']
    pieces=H['LX']+H['LZ']-H['L']-H['LXZ']
    slack=info-gain-pieces+cost
    # I(L;Z|K) + H(K|L,X,Y)
    residual=H['LK']-H['K']-H['LZ']+H['Z']+H['LXZ']-H['LXY']
    assert slack>=-1e-10 and isclose(slack,residual,abs_tol=1e-10)
    print(a,q,'joint atoms',len(counts['LXZ']),'slack',round(slack,8))

if __name__=='__main__':
    assert __debug__
    for a,q in [(1,3),(1,2),(3,4)]:
        run(a,q)
~~~

## Stable inverse

The composition tests include signed parameters for the algebraic inverse. Periodic examples have a uniform random phase. The tail, composition and grid estimates use fractions.

`inverse_check.py`

~~~python
"""Rational checks for the inverse formula and switching estimates."""
from fractions import Fraction as F
from math import comb
from itertools import product


def gap(q, j):
    return [F(0)] + [comb(j-1,i-1)*q**i*(1-q)**(j-i) for i in range(1,j+1)]


def triangular():
    total = 0
    for q,r in product((F(1,4),F(2,3),F(4,5),F(1)), (F(1,2), F(4,3), F(5,4))):
        for j in range(1,13):
            intermediate = gap(q,j)
            final = gap(r*q,j)
            for i in range(1,j+1):
                assert sum(intermediate[h]*gap(r,h)[i] for h in range(i,j+1))==final[i]
                total += 1
    print(total,'finite gap-composition checks')


def periodic(word,q,D):
    # Stationary source with a uniformly chosen phase.
    m = len(word)
    a = [q*(1-q)**(j-1)/(1-(1-q)**m) for j in range(1,m+1)]
    powers = [[a[(i-1)%m] for i in range(m)]]
    for _ in range(D):
        powers.append([sum(powers[-1][j]*powers[0][(i-j)%m]
                           for j in range(m)) for i in range(m)])
    assert all(sum(row)==1 for row in powers)
    truth = [F(0)]*8
    for i in range(m):
        truth[int((word*3)[i:i+3],2)] += F(1,m)
    estimate = [F(0)]*8
    for d in range(D+1):
        weight = q**(-2)*(1-1/q)**d/m
        for j,k in product(range(m),repeat=2):
            term = sum(powers[t][j]*powers[d-t][k] for t in range(d+1))*weight
            for i in range(m):
                a,b,c = word[i],word[(i+j)%m],word[(i+j+k)%m]
                estimate[int(a+b+c,2)]+=term
        error = sum(abs(x-y) for x,y in zip(truth,estimate))
        assert error <= F(1,2**(d+1))*(3*q-2)**(-2)
    return error


def cuts():
    total = 0
    for n,p in product((5,13), (F(1,3),F(3,4),F(1))):
        for step in (2,4):
            grid = list(range(4*n,5*n+1,step))
            for l in grid:
                err = sum(comb(l,k)*p**k*(1-p)**(l-k) for k in range(l+1)
                          if min(grid,key=lambda z:abs(k-p*z))!=l)
                assert err<=4*l*p*(1-p)/(p*step)**2
                total += 1
    print(total,'binomial rounding checks')


if __name__=='__main__':
    assert __debug__
    triangular()
    errors = [periodic(w,q,12) for w,q in product(
        ('01','00101','001011'),(F(4,5),F(7,8),F(1)))]
    assert max(errors) < F(1,100000)
    print('117 inverse truncation checks')
    cuts()
~~~

## Finite-scale selection

Enumerate selected finite survivor spacings, all block offsets through length 40 and maximal estimates for all length-eight ternary lists at the stated scales. The calculations are exact.

`uniform_check.py`

~~~python
"""Exact finite checks for the quantitative switching proof."""
from itertools import product, combinations
from fractions import Fraction as Q
from math import comb

def maximal():
    count=0
    for xx in product((-1,0,1),repeat=8):
        center=Q(sum(xx),8)
        for h in (1,2,4):
            avg=[Q(sum(xx[i:i+h]),h) for i in range(0,8,h)]
            d=[(x-center)**2 for x in avg]
            assert sum(d)==sum(x*x for x in avg)-len(avg)*center**2
            # Test forward maximal estimates after clearing denominators.
            z=[int(64*y) for y in d for _ in range(h)]
            for threshold in (8,30):
                bad=sum(any(sum(z[i:j])>(j-i)*threshold for j in range(i+1,9))
                        for i in range(8))
                assert bad*threshold<=sum(z)
                count+=1
    print(count,"maximal estimates passed")

def gaps():
    p=Q(2,5)
    q=1-p
    count=0
    for j in product(range(1,5),repeat=3):
        # Count all masks after a retained site at zero, through three
        # required further retained sites, grouped by the three survivor gaps.
        ends=[sum(j[:i]) for i in (1,2,3)]
        tally={}
        for mask in product((0,1),repeat=sum(j)):
            if not all(mask[i-1] for i in ends):
                continue
            h=tuple(sum(mask[i-b:i]) for i,b in zip(ends,j))
            tally[h]=tally.get(h,0)+1
        assert len(tally)==j[0]*j[1]*j[2]
        for w in (Q(1,9),Q(-1,7)):
            z=0
            for h,num in tally.items():
                k=sum(h)-3
                coefficient=comb(sum(j)-3,k)*q**(sum(j)-3-k)
                prob=num*p**sum(h)*q**(sum(j)-sum(h))
                z+=p**(-3)*prob*(w/p)**k
                assert num*q**(sum(j)-sum(h))<=coefficient
            assert z==(q+w)**(sum(j)-3)
            count+=1
    print(count,"geometric-gap transform checks passed")

def offsets():
    count=0
    for n in range(2,41):
        for k in range(1,n+1):
            x=[]
            for i in range(k):
                row=list(range(i,n-k+1,k))
                x.extend(row)
                assert n-len(row)*k<=2*k
            assert sorted(x)==list(range(n-k+1))
            count+=1
    print(count,"offset partitions passed")

if __name__=='__main__':
    assert __debug__
    gaps()
    offsets()
    maximal()
~~~

## Random copies and channel tables

The ordered copy identity uses rational arithmetic. The Blahut–Arimoto comparison and complement tests use floating point. In the optional graph test an input symbol is skipped or emits the next matching output symbol. The state records the emitted prefix length. Each admissible mask gives one path in the constraints, so counting paths counts embeddings. The 650 graph counts are checked against direct enumeration.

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
