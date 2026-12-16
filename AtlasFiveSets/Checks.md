# Reproducible checks

Save the Python blocks under their headings. Use Python 3.11 or newer with assertions enabled. The determinant, path and packing checks use the standard library. The optional Universal Engine checks use the source listings in *EngineArithmetic*, *Universal Engine extensions for tensor determinants* and *Two integrations with the Universal Engine* on the import path. The last script also loads second344.py and five.json from the [five-set certificate](FiveChecks.md).

The outputs below include Engine checks. Pass the flag --engine to second399.py for those additional tests. The determinant script uses the Engine automatically when available. The last script checks the arithmetic of all 18 residue classes and the finite case split of the local packing inequalities. The arithmetic and graph solvers do this work, with the tensor and hidden-square modules loaded for compatibility. These tests do not establish the general results on their own.

## second379.py

~~~text
Bounds, 64 single and 2016 double reversals, and matching example passed
Certified opposite-corner choices 896
~~~

~~~python
"""Exact finite checks for the four possible upper determinant levels."""

from fractions import Fraction as F
from itertools import combinations, product
from math import comb


def determinant(a):
    a = [row[:] for row in a]
    previous = 1
    sign = 1
    for i in range(len(a) - 1):
        if not a[i][i]:
            j = next((j for j in range(i + 1, len(a)) if a[j][i]), None)
            if j is None:
                return 0
            a[i], a[j] = a[j], a[i]
            sign *= -1
        p = a[i][i]
        for j in range(i+1, len(a)):
            for k in range(i+1, len(a)):
                a[j][k], residue = divmod(p*a[j][k]-a[j][i]*a[i][k], previous)
                assert not residue
        previous = p
    return sign*a[-1][-1]


def test_bounds():
    n = 65536
    y = F(17, 1000)
    assert y*y > (16+F(8,n))*(1+y)/n
    assert (16+F(8,n))*(1+y) < F(163,10)
    assert 32*(F(1,12)-F(3,960)) > 2
    assert F(167,10)-F(2560,167)+F(16,250) < F(3,2)
    assert F(160*n,167) > 250**2
    assert F(31,400-31) < F(85,1000)
    assert 18*F(2085,1000)**2*F(85,1000) < 8


def reversal_checks(n=8):
    h = [[(-1)**((i & j).bit_count()) for j in range(n)] for i in range(n)]
    top = abs(determinant(h))
    assert top == n**(n//2)
    positions = list(product(range(n), repeat=2))
    for i,j in positions:
        h[i][j] *= -1
        assert abs(determinant(h))*n == top*(n-2)
        h[i][j] *= -1
    winners = 0
    for (i,j),(k,l) in combinations(positions,2):
        win = h[i][j]*h[k][l] != h[i][l]*h[k][j]
        winners += int(win)
        h[i][j] *= -1
        h[k][l] *= -1
        assert abs(determinant(h))*n**2 == top*(n**2-4*n+8*win)
        h[i][j] *= -1
        h[k][l] *= -1
    assert winners == comb(n,2)*n*n//2
    return h


def engine_counts(h):
    import engine
    n = len(h)
    allowed = [[i,k,j,l] for i,k in combinations(range(n),2)
               for j,l in product(range(n),repeat=2)
               if h[i][j]*h[k][l] != h[i][l]*h[k][j]]
    p = dict(kind="graphs",task="csp",domains=[n]*4,
             constraints=[dict(scope=[0,1,2,3],allowed=allowed)])
    r = engine.solve(p)
    assert engine.verify(p,r)
    count = r["evidence"]["test"]["certificate"]["count"]
    assert count == comb(n,2)*n*n//2
    print("Certified opposite-corner choices",count)


def matching_check():
    p = [[0,1,1,1],[1,0,1,-1],[1,-1,0,1],[1,1,-1,0]]
    def val(i,j):
        return p[i//2][j//2] + (1 if i%2==j%2 else -1)*(i//2==j//2)
    a = [[val(i,j) for j in range(8)] for i in range(8)]
    for i,j in product(range(8),repeat=2):
        assert sum(x*y for x,y in zip(a[i],a[j])) == 8*(i==j)+4*(i==(j^1))
    assert abs(determinant(a)) == (64-16)**2


if __name__ == "__main__":
    test_bounds()
    h = reversal_checks()
    matching_check()
    print("Bounds, 64 single and 2016 double reversals, and matching example passed")
    try:
        engine_counts(h)
    except ModuleNotFoundError as exc:
        if exc.name != "engine":
            raise
        print("Optional graph engine unavailable")
~~~

## second399.py

~~~text
S 3 intervals 19 balances 13 brute rows 13 nonempty marked paths 13 even identities 5 degree caps 14 engine replays 0
3412 extensions Counter({(1, 3, 2, 4): 2, (1, 2, 4, 3): 1, (1, 4, 3, 2): 1, (2, 1, 3, 4): 1, (3, 2, 1, 4): 1})
S 4 intervals 213 balances 196 brute rows 189 nonempty marked paths 195 even identities 158 degree caps 264 engine replays 14
S 5 intervals 3781 balances 4663 brute rows 3516 nonempty marked paths 4103 even identities 5212 degree caps 7102 engine replays 0
~~~

~~~python
"""Finite checks for suffix-closed Bruhat paths. Use Python 3.11+ with assertions."""
from collections import Counter
from functools import cache
from itertools import permutations, combinations, product
from math import comb
import sys
from fractions import Fraction
from math import prod

def run(n, use_engine=False):
    vertices = list(permutations(range(1,n+1)))
    pairs = list(combinations(range(n),2))
    length = {x:sum(x[i]>x[j] for i,j in pairs) for x in vertices}
    order = sorted(vertices,key=length.get,reverse=True)
    def swap(x,i,j):
        z = list(x)
        z[i],z[j] = z[j],z[i]
        return tuple(z)
    arcs = {x:[swap(x,i,j) for i,j in pairs if x[i]<x[j]] for x in vertices}
    def rising(labels):
        out = {x:Counter({(x,0):1}) for x in vertices}
        for i,j in labels:
            for x in vertices:
                if x[i]<x[j]:
                    y = swap(x,i,j)
                    for (w,k),m in out[y].items():
                        out[x][w,k+1] += m
        return out
    paths = rising(pairs[::-1])
    assert paths == rising(pairs)

    # Independent check by the ordinary right-descent recursion for R.
    @cache
    def R(x,y):
        if x==y:
            return {0:1}
        if length[x]>=length[y]:
            return {}
        i = next(j for j in range(n-1) if y[j]>y[j+1])
        a,b = swap(x,i,i+1),swap(y,i,i+1)
        if x[i]>x[i+1]:
            return R(a,b)
        s = Counter()
        for d,m in R(x,b).items():
            s[d+1] += m
            s[d] -= m
        for d,m in R(a,b).items():
            s[d+1] += m
        return {d:m for d,m in s.items() if m}
    @cache
    def P(x,v):
        if x==v:
            return {0:1}
        h = length[v]-length[x]
        total = Counter()
        for y in vertices:
            if y!=x and R(x,y) and R(y,v):
                for i,a in R(x,y).items():
                    for j,b in P(y,v).items():
                        total[i+j] += a*b
        return {h-i:m for i,m in total.items() if m and 2*i>h}

    intervals,tests,brute = 0,0,0
    truncated,evens,engine_checks = 0,0,0
    marked_total = 0
    for v in vertices:
        selected = {v:{(v,):0}}
        for x in order:
            row = R(x,v)
            if not row:
                continue
            intervals += 1
            h = length[v]-length[x]
            for r in range(h+1):
                a = sum(m*comb(i,r) for i,m in row.items())
                b = sum(paths[x][v,k]*comb((h-k)//2,r-k)
                        for k in range(r+1) if (h-k)%2==0)
                assert a==b
            if x==v:
                continue
            for k in range(2,h+1,2):
                assert sum((-1)**i * m * paths[y][v,k-i]
                           for (y,i),m in paths[x].items() if i<=k)==0
                evens += 1
            D = (h-1)//2
            candidates = sorted((x,)+suffix for y in arcs[x] if y in selected
                                for suffix in selected[y])
            rows = {}
            for r in [1]+list(range(3,2*D,2)):
                rhs = sum(m*comb(d+(length[y]-length[x]-k)//2,r-k)
                    for (y,k),m in paths[x].items() if y in selected and 1<=k<=r
                    for d in selected[y].values())
                rows[r] = rhs
                assert r!=1 or rhs==len(candidates)
                tests += 1
            def passes(counts):
                return all(sum((comb(h-d,r)-comb(d,r))*m for d,m in enumerate(counts))==b
                           for r,b in rows.items())
            poly = P(x,v)
            counts = tuple(poly.get(d,0) for d in range(D+1))
            assert counts[0]==1 and min(counts)>=0 and passes(counts)
            if D<=2:
                sizes = [range((len(candidates)-h)//(h-2*d)+1) for d in range(1,D+1)]
                assert [(1,)+z for z in product(*sizes) if passes((1,)+z)]==[counts]
                brute += 1
            selected[x] = {}
            start = 0
            for d,m in enumerate(counts):
                for _ in range(m):
                    selected[x][candidates[start]] = d
                    start += h-2*d
            assert start==len(candidates)
            assert Counter(selected[x].values())==poly
            assert all(p[1:] in selected[p[1]] for p in selected[x])
            marked_total += len(selected[x])
            # Test the short certificates both in positive and negative cases.
            for cap in range(D+1):
                lower = True
                kept = [r for r in rows if r<=2*cap+1]
                for y in vertices:
                    if x!=y and R(x,y) and R(y,v) and max(P(y,v))>cap:
                        lower=False
                        break
                if lower:
                    # Interpolate on the first cap nodes from the first cap tests.
                    # The final test when D > cap is deliberately held back.
                    moments = []
                    for j in range(cap):
                        r = 2*j+1
                        # From the falling factorials normalized by w.
                        coeff = [Fraction(1)]
                        for i in range(r):
                            coeff = [Fraction(h-2*i,2*(i+1))*a + Fraction(1,2*(i+1))*b
                                     for a,b in zip(coeff+[0],[0]+coeff)]
                        polyF = [2*c for c in coeff[1::2]]
                        moments.append((rows[r]-comb(h,r)-sum(a*b for a,b in
                                       zip(polyF,moments)))/polyF[-1])
                    nodes = [h-2*i for i in range(1,cap+1)]
                    proposed = [1]
                    for w in nodes:
                        coeff = [Fraction(1,w)]
                        for z in nodes:
                            if z!=w:
                                coeff = [(b-z*z*a)/(w*w-z*z)
                                         for a,b in zip(coeff+[0],[0]+coeff)]
                        proposed.append(sum(a*b for a,b in zip(coeff,moments)))
                    lower = (all(a>=0 and int(a)==a for a in proposed) and
                             all(sum((comb(h-d,r)-comb(d,r))*a
                                     for d,a in enumerate(proposed))==rows[r] for r in kept))
                assert lower == (max(poly)<=cap)
                truncated += 1
            if n==4 and x==(1,2,3,4) and v==(3,4,1,2):
                print('3412 extensions',Counter(p[1] for p in candidates))
                assert counts==(1,1) and len(candidates)==6
            if use_engine and n==4 and D==2:
                from engine import rate, solve, verify
                constraints = [['>=',{z:1},0] for z in ('a','b')]
                for r,b in rows.items():
                    coeff = {z:comb(h-d,r)-comb(d,r) for d,z in enumerate(('a','b'),1)}
                    constraints.append(['=',{k:v for k,v in coeff.items() if v},b-comb(h,r)])
                alt = ['or',['not',['=',{'a':1},counts[1]]],['not',['=',{'b':1},counts[2]]]]
                for extra,expected in (([],True),([alt],False)):
                    problem = {'kind':'arithmetic','prefix':[['exists','a'],['exists','b']],
                               'formula':['and',*constraints,*extra]}
                    cost = rate(problem)['minimum_worst_cost']
                    result = solve(problem,cost)
                    assert verify(problem,result,cost) and result['answer']==expected
                    engine_checks += 1
    print('S',n,'intervals',intervals,'balances',tests,'brute rows',brute,
          'nonempty marked paths',marked_total,'even identities',evens,
          'degree caps',truncated,'engine replays',engine_checks)

if __name__=='__main__':
    for n in (3,4,5):
        run(n,'--engine' in sys.argv)
~~~

## second493.py

~~~text
Passed. The uncovered fraction exceeds 0.000000206.
~~~

~~~python
"""Exact scalar certificate for the competing edge tests.

Run under Python 3 with assertions enabled. The cited disk lemma is an input.
"""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def atan_bounds(n):
    low = sum(Q((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(12))
    return low, low+Q(1, 25*n**25)


def root(x):
    """Lower rational square root bound."""
    return Q(isqrt(int(10**24 * x)), 10**12)


l5, u5 = atan_bounds(5)
l239, u239 = atan_bounds(239)
pi0, pi1 = 16*l5-4*u239, 16*u5-4*l239
rt2 = root(Q(2))
beta = root(Q(2,3))
radius = Q(".074")
x = Q(".19591")*2*pi1
term, total = Q(1), Q(1)
for i in range(1, 12):
    term *= -x*x/((2*i)*(2*i-1))
    total += term
assert 0 < x < pi0 and total > Q(1, 3)
assert 12*Q(".28868")**2 > 1 and 3*Q(".578")**2 > 1
assert rt2/(6*pi1) > Q(".075") and 1/(3*pi0) < Q(".11")


def g(t):
    return Q(".19591")-Q(".28868")*t+Q(".075")*t*t


T = Q("2.4")
assert beta/2-radius*Q(".578") > T*radius
assert Q("1.8")*beta > Q(".578")
t = Q(".55")/T
assert Q(".19591")-Q(".075")*t*t >= Q(".19197")
assert (Q(".28868")-Q(".15")*t)/T <= Q(".10597")
assert Q(".19197")**2-Q(".10597")**2 > (2/Q("12.5"))**2
assert Q(".19591")-Q(".5")+beta*Q("1.8")/(2*T) > 0
assert beta/(4*T) > Q(".11")/T**2 and beta/(2*T) > 1/Q("12.5")
assert Q("1.25")-Q("1.5")*Q(".19591") < Q(".9562")
B = Q("81.5")
assert 12*Q("2.8")+4*Q("12.5")*Q(".9562") < B
assert 6/B < radius

a = Q(".47125")
s1,s2,s3,s4,s5,s6,s7 = map(Q,(".0264",".044",".08",".096",".112",".1344",".32"))
assert 3*a < rt2 and radius*a < Q(".1")
assert Q(".19591")+4*g(s3)+g(s7) > 1
r = s2/Q(".70")
assert r < Q(".8")*s3 and s1/r == Q(".42")
assert s1/s3 <= Q(".336") and s3/s7 == Q(".25")
assert s3/Q(".192") < Q(".42")
assert 1-(s7*a)**2 > Q(".988")**2
for s, R, n in [(s6,Q(".725"),5),(s7,Q(".594"),7)]:
    assert beta*root(1-2*s*a)-s*a*Q(".578") > R
    assert g(s*a/R)*(n+1) > 1

c = {s1: 1/(Q(".074")*s1*s1), s2: 1/(Q(".010")*r*r),
     s3: Q(".654")/(Q(".009")*s3*s3), s6: 1/(Q(".010")*Q(".192")**2)}
for s,w in [(s4,".103"),(s5,".382"),(s7,".515")]:
    c[s] = Q(w)/(Q(".0015")*s7*s7)
assert 5*sum(c.values())+2*c[s7] < 333100
assert c[s2] > 1/(Q(".009")*s3*s3)
assert c[s3] > sum(c[t] for t in c if t>s3)
assert c[s1] > 5300
u2,u3 = Q(".95")*a*s2,Q(".95")*a*s3
assert u3+s1*a < Q(".05")
discount = 2/(Q("1.05")*pi1*a)*(
    root(u2**2-(s1*a)**2)*c[s3]/s3 +
    root(u3**2-(s1*a)**2)*sum(c[t]/t for t in c if t>s3))
assert discount > 5300
assert Q(".117852")**2*144>2
void = 2*a*a*(6/B)**2*pi0/(333100/Q(".988")-5*5300)
assert void/(void+Q(".117852")) > Q(".000000206")
print("Passed. The uncovered fraction exceeds 0.000000206.")
~~~

## second_engine.py

~~~text
Periodic arithmetic replays 18
Local alternatives checked 180
~~~

~~~python
"""Universal Engine replays of the periodic formula and the packing choices."""
from copy import deepcopy
from itertools import combinations_with_replacement
from second344 import target
import engine
import tensor_engine
import hidden_squares

def replay(p,expected):
    r=engine.solve(p)
    assert engine.verify(p,r) and r['answer'] is expected
    altered=deepcopy(r)
    altered['answer']=not expected
    assert not engine.verify(p,altered)
    return r['evidence']['test']

# For every nonnegative number of extra blocks, check the exact rounding
# and the loss at nonzero multiples of three modulo eighteen.
for q in range(14,32):
    n=q+54
    a=target(n)
    loss=int(n%3==0 and n%18!=0)
    # n+18t and a+42t
    mod3=['mod',{'t':18},-n,3]
    mod18=['mod',{'t':18},-n,18]
    deficit=['and',mod3,['not',mod18]]
    rem=7*n-3*(a+loss)
    check=['and',deficit if loss else ['not',deficit],
           ['<=',{'t':3*42-7*18},rem],['>',{'t':3*42-7*18},rem-3]]
    replay(dict(kind='arithmetic',prefix=[['forall','t']],
                formula=['or',['<',{'t':1},0],check]),True)
print('Periodic arithmetic replays',18)

# Exhaust the piece counts at increasing radii and two cap flags.
# At four or five pieces the applicable flag selects one of the two tests.
items=[]
for i,j,k in combinations_with_replacement(range(1,7),3):
    if j>=5 and k>=6:
        continue
    for f in range(2):
        for g in range(2):
            active=[i<=3, i>=4 and j<=4 and f, i>=4 and j<=4 and not f,
                    j>=5 and k==5 and not g, j>=5 and k==5 and g]
            items.append([i,j,k,f,g]+list(map(int,active)))
p=dict(kind='graphs',domains=[7,7,7]+[2]*7,
       constraints=[dict(scope=list(range(10)),allowed=items)],
       costs=[[0]*7]*3+[[0,0]]*2+[[0,1]]*5)
proof=replay(p,True)
assert proof['certificate']['optimum']==1
replay(dict(p,budget=0),False)
print('Local alternatives checked',len(items))
~~~

[Overview and companion proofs](README.md)
