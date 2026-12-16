# Reproducible checks for the four counting arguments

Save each Python block under its heading in a common directory. Use Python 3.11 or later with assertions enabled. The mask check uses SymPy 1.14. The first four scripts run independently. They test examples and identities, and do not prove the general results.

The last script also requires the Universal Engine modules on the Python import path. Use the published source listings in *EngineArithmetic*, *Universal Engine extensions for tensor determinants* and *Two integrations with the Universal Engine*. The base arithmetic and graph solvers handle the finite cases here. The tensor and hidden-square adapters are loaded to check compatibility. The script compares the line-crossing counts, counts orthogonal sign arrays, tests the separation equations for the two identity masks, and checks the packing word formula for all graphs on four labels. It changes each final answer and requires the verifier to reject it.

## atlas344.py

~~~text
Level sweeps and cuts 300 7800
Sign recovery trials 64
~~~

~~~python
from fractions import Fraction as Q
from itertools import combinations
from random import Random
rng = Random(344)
sweeps = cuts = 0
for n in range(2,11):
    for trial in range(12):
        a = rng.sample(range(-100000,100000),n)
        b = rng.sample(range(-100000,100000),n)
        pairs = list(combinations(range(n),2))
        events = sorted(Q(b[j]-b[i],a[i]-a[j]) for i,j in pairs)
        assert len(events)==len(set(events))
        obs = [events[0]-1]+[(x+y)/2 for x,y in zip(events,events[1:])]+[events[-1]+1]
        order = [sorted(range(n),key=lambda i: -(t*a[i]+b[i])) for t in obs]
        pos = []
        for i,j in pairs:
            pos.append(sum(((a[j]-a[i])*(b[h]-b[i])-(a[h]-a[i])*(b[j]-b[i]))*
                           (a[j]-a[i]) > 0 for h in range(n)))
        for k in range(1,n//2+1):
            up = [frozenset(row[:k]) for row in order]
            down = [frozenset(row[-k:]) for row in order]
            assert len(set(up))==1+pos.count(k-1)
            assert len(set(up+down))==pos.count(k-1)+pos.count(n-1-k)
            assert len(set.union(set(),*up)&set.union(set(),*down))<=4*k-2
            for j,row in enumerate(order):
                both = set.union(set(),*up[:j+1]) & set.union(set(),*up[j:])
                assert both <= set(row[:2*k-1])
                cuts += 1
            sweeps += 1
print('Level sweeps and cuts',sweeps,cuts)

# Synthetic signature data with multiplicities, hashed over F16.
def mul(a,b):
    r = 0
    while b:
        if b&1:
            r ^= a
        a <<= 1
        if a&16:
            a ^= 19
        b >>= 1
    return r
def chi(a,b):
    return (-1)**((a&b).bit_count())
def recover(rows):
    F = range(16)
    answers = set()
    signs = [sum(chi(m,r) for r in rows) for m in F]
    for a in F:
        pw = [1,a,mul(a,a),mul(mul(a,a),a)]
        masks = [sum(1<<i for i,p in enumerate(pw) if chi(p,w)<0) for w in F]
        for y in F:
            total,*s = [sum(chi(w,y)*signs[masks[w]^j] for w in F)//16
                        for j in [0,1,2,4,8]]
            if total>0 and all(abs(v)==total for v in s):
                answers.add(sum(1<<i for i,v in enumerate(s) if v<0))
    return answers
for j in range(64):
    rows = [rng.randrange(16) for _ in range(5)]
    assert recover(rows)==set(rows)
print('Sign recovery trials',64)
~~~

## atlas379.py

~~~text
Lifts 7936
1 1 2
2 2 8
3 4 192
4 16 768
5 48 61440
6 160 14745600
~~~

~~~python
"""Finite checks of the digit measurements and determinant traversal."""

from itertools import product, combinations
from math import factorial


def dot(x, y):
    return sum(a * b for a, b in zip(x, y, strict=True))


def digits(value, base, length):
    sign = 1 if value >= 0 else -1
    z = abs(value)
    out = []
    for _ in range(length - 1):
        z, digit = divmod(z, base)
        out.append(sign * digit)
    out.append(sign * z)
    return tuple(out)


def check_lifts():
    n = 5
    rows = list(product((-1, 1), repeat=n))
    anchors = (rows[0], rows[7], rows[10], rows[18])
    checks = 0
    for length in (1, 2, 3, 4):
        for base in (2, 3, 4, 7):
            v = tuple(base**i for i in range(length))
            zero = (0,) * length
            normals = [x + zero * i + v + zero * (len(anchors) - i)
                       for i, x in enumerate(anchors)]
            candidates = []
            for x in rows:
                z = x + sum((digits(-dot(x, a), base, length) for a in anchors), ()) + zero
                c = x + zero * len(anchors) + v
                assert all(dot(z, ci) == 0 for ci in normals)
                energy = sum(dot(x, a)**2 for a in anchors)
                assert dot(z, z) <= n + len(anchors) * length * base**2 + energy / base**(2*length - 2)
                candidates.append((x, z, c))
            for (x, z, c), (y, w, d) in combinations(candidates, 2):
                dz = tuple(i-j for i, j in zip(z, w, strict=True))
                dc = tuple(i-j for i, j in zip(c, d, strict=True))
                assert dot(dz, dc) == sum((i-j)**2 for i, j in zip(x, y, strict=True)) > 0
                checks += 1
    return checks


def gram_determinant(rows):
    g = [[dot(x, y) for y in rows] for x in rows]
    prev = 1
    for i in range(len(g) - 1):
        pivot = g[i][i]
        if not pivot:
            return 0
        for j in range(i + 1, len(g)):
            for k in range(i + 1, len(g)):
                g[j][k], rem = divmod(pivot * g[j][k] - g[j][i] * g[i][k], prev)
                assert not rem
        prev = pivot
    return g[-1][-1]


def solve(n):
    # Fix row one and column one by signs. Sort the remaining distinct rows.
    choices = [(1,) + tail for tail in product((-1, 1), repeat=n-1)]
    unit = choices.pop()
    def traverse(prefix, start, m):
        if len(prefix) == n:
            yield gram_determinant(prefix)
            return
        for i in range(start, len(choices) - n + len(prefix) + 1):
            p = prefix + (choices[i],)
            if 2**m * gram_determinant(p) >= n**len(p):
                yield from traverse(p, i+1, m)
    m = 0
    while True:
        best = count = 0
        for value in traverse((unit,), 0, m):
            if value > best:
                best, count = value, 1
            elif value == best:
                count += 1
        if best:
            return best, count * factorial(n-1) * 2**(2*n-1)
        m = max(1, 2*m)


if __name__ == "__main__":
    print("Lifts", check_lifts())
    for n, det in enumerate([1, 2, 4, 16, 48, 160], 1):
        value, count = solve(n)
        assert value == det**2
        print(n, det, count)
~~~

## atlas399.py

~~~text
Word 121. Algebra dimension 2, radical zero, projector rank 6.
At identity the degree-zero column survives and degree one vanishes.
All 27 triangular test lifts have layer dimensions 1, 0, 1.
~~~

~~~python
"""Exact check of the position equations for the reduced word 121 in S3."""
from collections import defaultdict
from itertools import product
from math import comb
from sympy import Matrix, SparseMatrix, eye, zeros

letters = (0, 1, 0)
n = 1 << len(letters)

def slide(u, a):
    out = defaultdict(int)
    stack = [(j, 1) for j, b in enumerate(letters) if a == b]
    while stack:
        j, weight = stack.pop()
        if u & (1 << j):
            out[u, int(letters[j] == 0), int(letters[j] == 1)] += weight
            for i in range(j):
                stack.append((i, weight * (-2 if letters[j] == letters[i] else 1)))
        else:
            out[u | (1 << j), 0, 0] += weight
    return out

rows = defaultdict(lambda: defaultdict(int))
keys = []
for u, v in product(range(n), repeat=2):
    d = v.bit_count() - u.bit_count()
    for x in range(d + 1):
        y = d - x
        k = len(keys)
        keys.append((u,v,d))
        for a in (0,1):
            for (i,l,r),w in slide(u,a).items():
                rows[a,i,v,x+l,y+r][k] += w
            for j in range(n):
                for (i,l,r),w in slide(j,a).items():
                    if i == v:
                        rows[a,u,j,x+l,y+r][k] -= w

system = SparseMatrix(len(rows),len(keys),{
    (i,j): c for i,row in enumerate(rows.values()) for j,c in row.items() if c})
const = []
for sol in system.nullspace():
    F = zeros(n)
    for k,(u,v,d) in enumerate(keys):
        if d == 0:
            F[u,v] = sol[k]
    const.append(F.reshape(n*n,1))
A = [b.reshape(n,n) for b in Matrix.hstack(*const).columnspace()]
h = len(A)
assert h == 2
pairing = Matrix([[(a*b).trace() for b in A] for a in A])
assert pairing.rank() == h
eta = Matrix([[a[0,0] for a in A]])
I = Matrix.hstack(*eta.nullspace())
coeff = eta.col_join(I.T*pairing).inv()*Matrix([1,0])
c = sum((q*b for q,b in zip(coeff,A)),zeros(n))
p = sum((comb(2*h-1,j)*c**j*(eye(n)-c)**(2*h-1-j)
         for j in range(h,2*h)),zeros(n))
assert p*p == p and p.rank() == 6 and p[0,0] == 1

# At the identity the two rows are 000 and 101. Their degree-one
# difference divided by the first root has values 1, 0, -1.
line = zeros(1,n)
line[0,1],line[0,4] = 1,-1
assert line*p == zeros(1,n)
projected_unit,projected_line = p[0,0],(line*p)[0,1]
print('Word 121. Algebra dimension 2, radical zero, projector rank 6.')
print('At identity the degree-zero column survives and degree one vanishes.')

# A nonsemisimple test of the lift and layers, independent of the word.
diag = Matrix.diag(1,0,0,1)
J = [eye(4)[:,i]*eye(4)[j,:] for i,j in [(0,1),(1,2),(0,2)]]
for a,b,d in product(range(3), repeat=3):
    c = diag + a*J[0]+b*J[1]+d*J[2]
    p = sum((comb(11,j)*c**j*(eye(4)-c)**(11-j)
             for j in range(6,12)),zeros(4))
    assert p*p == p
    assert [p.rank(),Matrix.hstack(*(p*z for z in J)).rank(),
            (p*J[0]*J[1]).rank()] == [2,1,1]
print('All 27 triangular test lifts have layer dimensions 1, 0, 1.')
~~~

## atlas493.py

~~~text
Uncovered fraction strictly above 0.000000128
Word counting passed for every labelled graph on 2 through 5 vertices
~~~

~~~python
"""Exact scalar checks for adaptive edge radii. Run with assertions enabled."""
from fractions import Fraction as Q
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def atan_bounds(n):
    low = sum(Q((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(12))
    return low, low+Q(1, 25*n**25)


l5, u5 = atan_bounds(5)
l239, u239 = atan_bounds(239)
pi0, pi1 = 16*l5-4*u239, 16*u5-4*l239
rt2 = Q("1.4142135")
assert rt2**2 < 2 < Q("1.414214")**2
assert Q("1.414214")/12 < Q(".117852")
x = Q(".19591")*2*pi1
term, total = Q(1), Q(1)
for i in range(1, 12):
    term *= -x*x/((2*i)*(2*i-1))
    total += term
assert 0 < x < pi0 and total > Q(1, 3)
assert 12*Q(".28868")**2 > 1
assert rt2/(6*pi1) > Q(".075")


def g(t):
    return Q(".19591")-Q(".28868")*t+Q(".075")*t*t


a = Q(".47125")
assert 3*a < rt2
assert (Q("3.8")**2)*Q(2, 3) > Q("3.1")**2
assert Q(6, 97) < Q(".062")
t = Q(".6")/Q("2.1")
assert Q(".19591")-Q(".075")*t*t >= Q(".18978")
assert (Q(".28868")-Q(".15")*t)/Q("2.1") <= Q(".11706")
assert (Q(".18978")**2-Q(".11706")**2)*Q("13.4")**2 > 4
assert Q("1.25")-Q("1.5")*Q(".19591") < Q(".9562")
assert 12*Q("3.8")+4*Q("13.4")*Q(".9562") < 97
u, v, w = map(Q, (".08", ".1344", ".32"))
assert Q(".19591")+4*g(u)+g(w) > 1
for sigma, bound in ((u, 5), (v, 6), (w, 10)):
    z = 3*sigma*a/(rt2*(1-sigma*a))
    assert z < Q(".4") and g(z)*(bound+1) > 1
assert 1-(w*a)**2 > Q(".988")**2
r = Q(".044")/Q(".70")
assert Q(".0264")/r == Q(".42") and r < Q(".80")*u
assert Q(".346")/(Q(".009")*u*u) <= 1/(Q(".010")*r*r)
costs = [
    5/(Q(".074")*Q(".0264")**2),
    5/(Q(".010")*r**2),
    5*Q(".654")/(Q(".009")*u**2),
    (6*Q(".485")+10*Q(".515"))/(Q(".0015")*w**2),
    6/(Q(".010")*Q(".192")**2)]
caps = [96947, 126550, 56771, 52474, 16277]
assert all(b < cap for b, cap in zip(costs, caps)) and sum(caps) < 349020
ratio = 2*a*a*Q(6,97)**2*Q(".988")*pi0/(349020*Q(".117852"))
assert ratio/(1+ratio) > Q(".000000128")
print("Uncovered fraction strictly above 0.000000128")

# Check integer-root recovery by counting words via their exact supports.
for m in range(2, 6):
    edges = list(combinations(range(m), 2))
    onto = [0]
    from math import comb
    for k in range(1, m+1):
        onto.append(k**(m*m)-sum(comb(k, j)*onto[j] for j in range(k)))
    for choices in product((0, 1), repeat=len(edges)):
        forbidden = {e for bit, e in zip(choices, edges) if bit}
        sizes = [k for k in range(1,m+1) for support in combinations(range(m),k)
                 if forbidden.isdisjoint(combinations(support,2))]
        count = sum(onto[k] for k in sizes)
        assert max(sizes)**(m*m) <= count < (max(sizes)+1)**(m*m)
print("Word counting passed for every labelled graph on 2 through 5 vertices")
~~~

## atlas_engine.py

~~~text
Open sweep counts [3, 3, 3, 3, 3]
Order four maximizers 768
Word 121. Algebra dimension 2, radical zero, projector rank 6.
At identity the degree-zero column survives and degree one vanishes.
All 27 triangular test lifts have layer dimensions 1, 0, 1.
Verified Engine decisions and rejected altered answers 82
~~~

~~~python
"""Independent finite checks using the Universal Engine."""
from itertools import combinations, product
from copy import deepcopy
import engine, tensor_engine, hidden_squares

calls = 0
def checked(p):
    global calls
    assert engine.rate(p)['rating']=='guaranteed'
    proof = engine.solve(p)
    assert engine.verify(p,proof)
    forged = deepcopy(proof)
    forged['answer'] = not proof['answer']
    assert not engine.verify(p,forged)
    calls += 1
    return proof['evidence']['test']

def graph(domains,rules,costs):
    problem = dict(kind='graphs',domains=domains,costs=costs,
                   constraints=[dict(scope=s,allowed=rows) for s,rows in rules])
    return checked(problem)['certificate']

# Count lines above a crossing by forcing each binary comparison.
from fractions import Fraction
points = [(1,3),(2,9),(4,13),(7,-2),(10,0),(15,23)]
events = {}
counts = [0]*(len(points)-1)
for i,j in combinations(range(len(points)),2):
    a,b = points[i]
    c,d = points[j]
    x = Fraction(b-d,c-a)
    assert x not in events
    events[x] = (i,j)
    signs = [int((c-a)*(v-b)>(u-a)*(d-b)) for u,v in points]
    result = graph([2]*6,[([h],[[s]]) for h,s in enumerate(signs)],[[0,1]]*6)
    scores = [u*x+v for u,v in points]
    above = sum(z>scores[i] for z in scores)
    assert result['optimum']==above and result['count']==1
    counts[above] += 1
print('Open sweep counts',counts)

# Pairwise orthogonality constraints for normalized sign rows.
rows = [(1,)+v for v in product([-1,1],repeat=3)]
pairs = [[i,j] for i,x in enumerate(rows) for j,y in enumerate(rows)
         if sum(a*b for a,b in zip(x,y))==0]
test = graph([8]*4,[(list(s),pairs) for s in combinations(range(4),2)],
             [[0]*8]*4)
assert test['count']*16==768
print('Order four maximizers',test['count']*16)

# The word test leaves the identity columns with values one and zero.
# Check integral separating functionals on the reduced one-dimensional rows.
from atlas399 import projected_unit, projected_line
for value,expect in [(projected_unit,True),(projected_line,False)]:
    p = dict(kind='arithmetic',prefix=[['exists','x']],formula=['=',{'x':int(value)},1])
    assert checked(p)['answer']==expect

# For every graph on four labels, minimize the number of omitted labels.
# Compare to a count of all compatible length-16 words via exact supports.
from math import comb
ways = [0]
for j in range(1,5):
    ways.append(j**16-sum(comb(j,i)*ways[i] for i in range(j)))
edges = list(combinations(range(4),2))
for mask in range(64):
    banned = [e for i,e in enumerate(edges) if mask>>i&1]
    rules = [(list(e),[[0,0],[0,1],[1,0]]) for e in banned]
    result = graph([2]*4,rules,[[1,0]]*4)
    size = 4-result['optimum']
    valid = [sum(w) for w in product(range(2),repeat=4)
             if all(not(w[i] and w[j]) for i,j in banned)]
    words = sum(ways[j] for j in valid)
    assert size**16 <= words < (size+1)**16
    assert result['count']==valid.count(size)
print('Verified Engine decisions and rejected altered answers',calls)
~~~

[Overview and companion proofs](README.md)
