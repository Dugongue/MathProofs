# An explicit matrix test with tied optima

Use the zero-component quotient, reduced costs and local tests of
[Blocks](Blocks.md). Let $g$ be its positive minimum cycle cost.
For $0\le t<3g$ the algorithm below counts **extendible external sets**
of reduced cost $t$. Multiple completions inside a block count once.
For singleton blocks these numbers are exact matching counts. We
give a direct implementation avoiding the general diagram automaton.

Write $A_{uv}=\sum_{e:u\to v}z^{w_e}$ on quotient blocks. All power
series below are truncated through degree $t$. Let $C$ be the generating
polynomial of simple directed cycles of cost below $2g$, counting
arc identities. It is the part below $2g$ of
$\sum_{j\ge1}\operatorname{tr}(A^j)/j$, since a nonsimple closed walk
splits into at least two nonempty closed walks. Zero-cost arcs form a
DAG, so all sums at bounded cost are finite. In fact a walk of cost
at most $t$ visits each block at most three times, by cutting at
successive visits.

For an ordered pair of simple cycles $(P,Q)$ and a common block $v$,
put $p_v=F_v(I_v,O_v)/2$ on the two visits. Then the desired generating
polynomial through degree $t$ is

$$
 2-\det(I-A)+
 \sum_{P,Q} z^{w(P)+w(Q)} \prod_{v\in P\cap Q} p_v .
$$

To prove this, the determinant contributes the empty set, singles and
disjoint pairs with signs $+,-,+$ before subtraction. The disjoint
ordered pairs in the sum supply two copies of each disjoint pair.
Each single visit extends by the zero path argument.

Consider the remaining nonempty balanced external sets of cost at most
$t$ passing all tests. Decompose into simple cycles. There can only be
two and they must intersect. Common blocks occur in the same cyclic
order on both cycles, since a reversed triple would give three
nonempty closed walks by pairing opposite segments between the three
marks, of total cost at least $3g$. Between successive common blocks
there are two internally disjoint segments, with no interior block
shared between segments from different gaps. With $j$ common blocks
there are exactly $2^j$ ordered decompositions into simple cycles.
Choose one segment independently in each gap for the first cycle.
The other segments form the second. Conversely each simple cycle in
a decomposition must go once around the common blocks. This includes
$j=1$ and parallel arcs. All arcs in a passing set are distinct.
The product of the $p_v$ therefore assigns the set weight one.
Any repeated arc or failed local test in the ordered sum gives weight
zero. This proves the formula.

## Evaluating the pair sum

Expand each $p_v=1+(p_v-1)$. The empty marking gives $C^2$.
Use a matrix $T$ indexed by ordered pairs $i=(e_1,e_2)$ of external
arcs with a common head $v$. Allow equal arcs. For a second such
pair $j=(a_1,a_2)$ put

$$
 T_{ij}=\sum_{o_1,o_2\text{ leaving }v}
 \left(F_v(i,(o_1,o_2))/2-1\right)
 R_{o_1,a_1}R_{o_2,a_2},
$$

where $R_{o,a}$ enumerates nonempty walks starting with arc $o$ and
ending with arc $a$. Explicitly, with $W=(I-A)^{-1}$,

$$
 R_{o,a}=[o=a]z^{w_o}
 + z^{w_o+w_a} W_{\mathrm{head}(o),\mathrm{tail}(a)} .
$$

The second term covers walks of at least two arcs. For every $j\ge1$
the weight of pairs with $j$ marked common blocks is
$\operatorname{tr}(T^j)/j$. Each trace term stitches together two
nonempty closed walks. Through cost $t$ each has cost below $2g$ and
is simple, so no marked block repeats. Conversely each marked pair
gives exactly $j$ choices of starting mark by the common cyclic order.
The contribution for a mark uses **all four** incident arc identities.

In summary, for $b$ quotient blocks use

$$
 2-\det(I-A)+C^2+\sum_{j=1}^{b}\operatorname{tr}(T^j)/j .
$$

All matrices have polynomial dimension. Taking $W=\sum_{j=0}^{3b}A^j$
through the cutoff suffices by the visit bound. Determinants and traces
require polynomially many rational operations. With polynomially many
arc choices per step and polynomial walk lengths, the absolute sums
of terms have polynomial bit length. Powers of two from local factors
and factorials from trace divisions likewise have polynomial bit length.
Arc deletions with the original blocks give a witness as in
[Blocks](Blocks.md).

## Reference implementation

Python 3 uses sparse truncated polynomials and no external packages.
The input is a square matrix with entries zero, one or None for missing
edges. The tests use an exhaustive permutation oracle. The solver finds
its own minimum assignment by augmenting along shortest residual paths.

~~~python
from itertools import permutations, product
from fractions import Fraction
from functools import lru_cache


def minimum(c):
    n = len(c)
    matching = {}
    for r in range(n):
        d = {r: 0}
        pred = {}
        for _ in range(r):
            for j, i in matching.items():
                for h in tuple(d):
                    if c[h][j] is None:
                        continue
                    q = d[h] + c[h][j] - c[i][j]
                    if i not in d or d[i] > q:
                        d[i], pred[i] = q, (h, j)
        options = [(d[i]+c[i][j], i, j) for i in d for j in range(n)
                   if j not in matching and c[i][j] is not None]
        if not options:
            return None
        _, i, j = min(options)
        while True:
            matching[j] = i
            if i == r:
                break
            i, j = pred[i]
    return [j for j, i in sorted(matching.items(), key=lambda e: e[1])]


def quotient(c):
    n = len(c)
    p = minimum(c)
    if p is None:
        return None
    a = sum(c[i][j] for i,j in enumerate(p))
    delta = {(i,j): row[col]-row[p[i]] for i,row in enumerate(c)
             for j,col in enumerate(p) if row[col] is not None}
    d = [0]*n
    for _ in range(n):
        for (i,j), w in delta.items():
            d[j] = min(d[j], d[i]+w)
    w = {(i,j): v+d[i]-d[j] for (i,j),v in delta.items()}
    assert min(w.values(), default=0) >= 0
    reach = [{j for j in range(n) if w.get((i,j)) == 0} for i in range(n)]
    for h in range(n):
        for row in reach:
            if h in row:
                row.update(reach[h])
    labels = [min(j for j in reach[i] if i in reach[j]) for i in range(n)]
    B = [[i for i in range(n) if labels[i] == l] for l in sorted(set(labels))]
    b = len(B)
    s = {i:v for v,block in enumerate(B) for i in block}
    E = [(s[i],s[j],cost,i,j) for (i,j),cost in w.items()
         if s[i] != s[j] or cost]
    dist = [[0 if i == j else float("inf") for j in range(b)] for i in range(b)]
    for x,y,cost,i,j in E:
        dist[x][y] = min(dist[x][y],cost)
    for k,x,y in product(range(b),repeat=3):
        dist[x][y] = min(dist[x][y],dist[x][k]+dist[k][y])
    g = min((cost+dist[y][x] for x,y,cost,i,j in E), default=float("inf"))
    return a,g,B,w,E


def coefficients(data,t):
    a,g,B,w,E = data
    if not 0 <= t < 3*g:
        raise ValueError("outside the three-gap range")
    if t < g:
        return [1]+[0]*t
    b = len(B)
    E = [e for e in E if e[2] <= t]

    def add(p,q,f=1):
        for i,v in q.items():
            if i <= t:
                p[i] = p.get(i,0) + v*f

    def mul(p,q):
        r = {}
        for i,x in p.items():
            for j,y in q.items():
                if i+j <= t:
                    r[i+j] = r.get(i+j,0)+x*y
        return r

    def power(P,M):
        rows = {}
        for (j,k),val in M.items():
            rows.setdefault(j,[]).append((k,val))
        R = {}
        for (i,j),p in P.items():
            for k,q in rows.get(j,[]):
                v = mul(p,q)
                if v:
                    add(R.setdefault((i,k),{}),v)
        return R

    def trace_add(D,P,l):
        for (x,y),poly in P.items():
            if x == y:
                add(D,poly,Fraction(1,l))

    A,W,D = {},{(i,i):{0:1} for i in range(b)},{}
    for u,v,h,i,j in E:
        add(A.setdefault((u,v),{}),{h:1})
    P = A
    for l in range(1,3*b+1):
        trace_add(D,P,l)
        for key,val in P.items():
            add(W.setdefault(key,{}),val)
        P = power(P,A)
    # det(I-A) = exp(-D), D starts in degree g.
    result = {0:1}
    add(result,D)
    if t >= 2*g:
        C = {i:v for i,v in D.items() if i < 2*g}
        add(result,mul(C,C),Fraction(1,2))


        @lru_cache(None)
        def R(o,a):
            walk = mul({o[2]+a[2]:1},W.get((o[1],a[0]),{}))
            if o == a:
                add(walk,{o[2]:1})
            return walk

        def F(v,ins,outs):
            rows = {o[3] for o in outs}
            cols = {e[4] for e in ins}
            if min(len(rows),len(cols)) < 2:
                return 0
            mat = [[0 if w.get((i,j)) == 0 else None
                    for j in B[v] if j not in cols] for i in B[v] if i not in rows]
            return int(minimum(mat) is not None)

        pairs = [(x,y) for x in E for y in E if x[1] == y[1]]
        T = {}
        for i in pairs:
            v = i[0][1]
            for o in product([e for e in E if e[0] == v],repeat=2):
                factor = Fraction(F(v,i,o),2)-1
                for j in pairs:
                    term = mul(R(o[0],j[0]),R(o[1],j[1]))
                    if term:
                        add(T.setdefault((i,j),{}),term,factor)
        P = T
        for l in range(1,b+1):
            trace_add(result,P,l)
            if l < b:
                P = power(P,T)
    assert all(v == int(v) and v >= 0 for v in result.values())
    return [int(result.get(i,0)) for i in range(t+1)]


def decide(c,k):
    n = len(c)
    if not 0 <= k <= n:
        return False
    for flip in (False,True):
        if flip:
            k = n-k
            c = [[None if x is None else 1-x for x in row] for row in c]
        data = quotient(c)
        if data is None or k < data[0]:
            return False
        t = k-data[0]
        if t < 3*data[1]:
            return bool(coefficients(data,t)[t])
    return None  # Neither end is covered by this formula.


def test(c):
    n = len(c)
    solutions = [(sum(c[i][p[i]] for i in range(n)),p)
                 for p in permutations(range(n))
                 if all(c[i][p[i]] is not None for i in range(n))]
    data = quotient(c)
    if not solutions:
        assert data is None
        return
    a,g,B,w,E = data
    vals = sorted(set(t for t,p in solutions))
    assert a == vals[0] and g == (vals[1]-a if len(vals)>1 else float("inf"))
    t = min(n-a,3*g-1)
    expected = [set() for _ in range(t+1)]
    perm = minimum(c)
    for red,p in solutions:
        if red-a <= t:
            expected[red-a].add(tuple((i,j) for x,y,h,i,j in E if p[i] == perm[j]))
    assert coefficients(data,t) == list(map(len,expected)), c


if __name__ == "__main__":
    from random import Random
    rng = Random(203)
    for n in range(4):
        for entries in product([None,0,1],repeat=n*n):
            test([entries[i*n:i*n+n] for i in range(n)])
    for n in (4,5):
        for trial in range(120):
            test([[rng.choice([None,None,0,1]) for j in range(n)] for i in range(n)])
    # Two positive loops at one zero component, simultaneously usable.
    c = [[1,0,0],[0,1,0],[0,0,0]]
    assert len(quotient(c)[2]) == 1 and decide(c,2) is True
    test(c)
    print("Matrix formula and gap checks passed")
~~~

Here None from the decision routine indicates that both matrix ranges
missed. In the input matrix it denotes a missing edge. The determinant
calculation uses the formal identity
$\det(I-A)=\exp(-\sum_{j\ge1}\operatorname{tr}(A^j)/j)$, obtained by
differentiating in an auxiliary factor multiplying $A$. Specialization
of that factor to one is valid by the walk bound. Only terms through
the quadratic in the exponential are needed.
