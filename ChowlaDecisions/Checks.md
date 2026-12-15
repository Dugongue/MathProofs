# Finite checks

These Python 3.11 examples use only the standard library. Run with assertions enabled. They test finite identities used in the proofs. They do not establish asymptotic bounds, verify the arithmetic hypothesis or solve the continuous control problem.

## Renewal sampling

Checks the positive transition weights, stationarity, adjacent correlation and all binary trace words through length eight with exact fractions.

~~~python
"""Exact finite checks for the binary renewal example in Deletion.md."""
from fractions import Fraction as Q
from itertools import product

a, b = Q(-1, 4), Q(-3, 4)
epsilon = Q(1, 16)
v = (epsilon * a, epsilon * b)
states = list(product([-1, 1], repeat=2))


def u(x, y):
    return epsilon * (a - b) * (x - y)


def transition(x, y, s, i, j):
    return ((1 + a*x*i)*(1 + b*y*j) + s*(u(x, y) + v[0]*i + v[1]*j)) / 8


for x, y in states:
    for s in (-1, 1):
        row = [transition(x, y, s, *z) for z in states]
        assert all(w > 0 and 512 % w.denominator == 0 for w in row)
        assert sum(row) == (1 + s*u(x, y)) / 2
        barycenter = [sum(w*z[k] for w, z in zip(row, states)) for k in (0, 1)]
        assert barycenter == [(a*x + s*v[0])/2, (b*y + s*v[1])/2]

assert (a + a*a)/2 == (b + b*b)/2 == Q(-3, 32)
assert u(*v) == Q(1, 1024)


def step(weights, sign=None):
    signs = [-1, 1] if sign is None else [sign]
    return [sum(w * transition(*z, s, *target)
                for w, z in zip(weights, states) for s in signs)
            for target in states]


# Uniform vertex weights are stationary for this explicit realization.
initial = [Q(1, 4)]*4
assert step(initial) == initial
assert sum(s*t*sum(step(step(initial, s), t)) for s, t in states) == Q(1, 1024)


def test_trace(prefix, weights, depth):
    if prefix:
        assert sum(weights) == Q(1, 2**len(prefix))
    if len(prefix) == depth:
        return
    if prefix:
        weights = [(x + y)/2 for x, y in zip(weights, step(weights))]
    for sign in (-1, 1):
        test_trace(prefix + (sign,), step(weights, sign), depth)


test_trace((), initial, 8)
print("All 32 transition weights verified. Input correlation 1/1024. Fair trace through length 8.")
~~~

~~~text
All 32 transition weights verified. Input correlation 1/1024. Fair trace through length 8.
~~~

## Tensor extraction

Checks the weight-one extraction indices and enumerates small nonnegative pivot boxes. It does not enumerate linear maps over fields.

~~~python
from itertools import product,combinations
for d in (3,4,5,6,7):
    k=d-1
    for u in (2,3,5):
        n=k*u**k
        rows=set()
        for digits in product(range(u),repeat=k):
            I=[k*u**j*x+int(j==0) for j,x in enumerate(digits)]
            b=sum(u**j*x for j,x in enumerate(digits))
            assert all(0<=i<n for i in I)
            assert sum(I)-k*b==1 and sum(I)-k*(b+1)<0
            rows.add(b)
        assert len(rows)==u**k
print('15 explicit extraction grids passed')
count=0
for d,n in ((3,6),(4,5),(5,4)):
    for t in range(1,n+1):
        choices=list(combinations(range(n),t))
        for picks in product(choices,repeat=d):
            least=sum(x[0] for x in picks[:-1])-(d-1)*picks[-1][-1]
            if least<0: continue
            count+=1
            W=[sum(i[:-1])-(d-1)*i[-1] for i in product(*picks)]
            assert min(W)>=0
            assert W.count(0)<=t**(d-1)
            assert W.count(1)<=t**(d-1)
print(count,'nonnegative pivot boxes passed')
~~~

~~~text
15 explicit extraction grids passed
2499 nonnegative pivot boxes passed
~~~

## Cycle samples

Checks equality of the entire small-card distributions by convolving path counts within disjoint cycles.

~~~python
from itertools import combinations
from collections import Counter
from math import comb

def card(vertices,L):
    # When fewer than L vertices survive there are only paths.
    runs=[]
    for v in vertices:
        if v//L*L + (v-1)%L in vertices:
            continue
        k=1
        while v//L*L+(v+k)%L in vertices:
            k+=1
        runs.append(k)
    assert sum(runs)==len(vertices)
    return tuple(sorted(runs))

for l in (5,7):
    B=l*(l+1)
    for size in range(l):
        # Form a block law by convolving single-cycle card counts.
        def deck(L):
            single=Counter(card(set(v),L) for j in range(size+1)
                           for v in combinations(range(L),j))
            counts=Counter({():1})
            for _ in range(B//L):
                nxt=Counter()
                for x,a in counts.items():
                    for y,b in single.items():
                        if sum(x)+sum(y)<=size:
                            nxt[tuple(sorted(x+y))]+=a*b
                counts=nxt
            return {k:v for k,v in counts.items() if sum(k)==size}
        a,b=deck(l),deck(l+1)
        assert a==b and sum(a.values())==comb(B,size)
print("All smaller card laws match for cycle lengths 5 and 6, and 7 and 8")
~~~

~~~text
All smaller card laws match for cycle lengths 5 and 6, and 7 and 8
~~~

## The symplectic graph pair

Checks the common-neighbor counts and the two clique witnesses. The last loop tests the binomial bounds using the mixed-power formula from the proof. It does not solve large independent-set instances.

~~~python
from itertools import product
from math import comb
V = [x for x in range(1,128) if x.bit_count()%2 == 0]
assert len(V) == 63
def dot(x,y):
    return (x & y).bit_count()%2
neigh = {x:{y for y in V if dot(x,y)} for x in V}
assert all(len(row)==32 for row in neigh.values())
assert all(len(neigh[x] & neigh[y])==16+16*(x==y)
           for x,y in product(V, repeat=2))
for clique,bit in [([127^(1<<i) for i in range(7)],1),
                   ([3*a+12*b+48*c for a,b,c in product(range(2),repeat=3)
                     if a+b+c],0)]:
    assert len(set(clique))==7 and set(clique)<=set(V)
    assert all(dot(x,y)==bit for x in clique for y in clique if x!=y)
for k in range(1,51):
    total = sum(comb(k,i)*63**min(i,k-i)*7**abs(2*i-k) for i in range(k+1))
    assert total**2 <= 4**k*63**k
    if k%2==0:
        assert total >= comb(k,k//2)*63**(k//2)
print("63 vertices, two cliques and 50 mixed powers checked")
~~~

~~~text
63 vertices, two cliques and 50 mixed powers checked
~~~
