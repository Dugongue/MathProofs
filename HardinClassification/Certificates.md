# Hardin's tables, individual widths and square counts

These are applications of the [classification theorem](Classification.md) to R. H. Hardin's constant-stress tables. See the [OEIS collection](https://oeis.org/search?q=%22constant-stress%22) and the individual links below. The tables and their companion sequences overlap. We give mathematical results without a first-solution claim.

**Earlier work.** The [TrureTuring recurrence collection](https://github.com/the-omega-institute/trureturing/tree/b1a8f9a2804aea8935977acc8e53cbb8d449fc4a/D5/S3/Combinatorics/TraceAvoidingArrays/Recurrence) includes Lean arguments for A235280, A235289, A235301, A235310 and A235319 and for the three explicit square recurrences below. Our calculation also certifies minimality. The [earlier common-order argument](../ArrayRecurrences/Stress.md) treated $2z<3D$. The classification extends the finite case to $z<2D$ by retaining edges, and supplies the converse and tilted exceptions.

## Scope

The census comprises 54 bivariate tables, 354 individual widths and 31 square entries. The classification gives 32 tables with a common recurrence and 22 without one. Among the 31 separately listed square sequences, 26 have rational generating functions and five have no polynomial-coefficient linear recurrence. All fixed widths have rational generating functions, even when the table has no common recurrence.

The [coefficient tables](Coefficients.md) specify exact generating functions and minimal recurrences for 248 fixed widths. They include all 230 individual widths with empirical recurrence formulas, including the separate long coefficient files, and the 69 associated generating functions, as well as additional widths in the common-order cases. The following arguments and code suffice to reproduce the numerical claims without reading external data.

## Fixed widths

A state is a legal row of length $k+1$. Join two states if they form a legal pair of consecutive rows, retaining loops when allowed. With symmetric zero-one adjacency matrix $M$ we have $a_j=T(j,k)=\mathbf1^\top M^j\mathbf1$. Isolated states can be discarded since $j\ge1$.

For a reported order $r$, compute $a_1,\ldots,a_{2r+2}$. Form the leading Hankel matrices from $a_2,a_3,\ldots$. The spectral weights now have the positive factor $\lambda^2$ at every nonzero visible eigenvalue. Thus the leading order-$r$ matrix is positive definite and the next determinant vanishes exactly when there are $r$ distinct visible nonzero eigenvalues. This follows by factoring the Hankel matrix as a Vandermonde matrix times the diagonal of positive weights times its transpose. Solving the first $r$ equations gives the unique minimal recurrence by the same factorization. Its coefficients are integers, since its monic polynomial is a rational factor of the monic integral characteristic polynomial. Multiplying by the denominator gives the numerator in the coefficient tables.

The code below uses fraction-free elimination. The successive pivots are the leading principal determinants by the bordered determinant identity. In the direct walk generator each path of $k$ transitions between ordered vertical pairs spells exactly one ordered pair of rows. Base $z+1$ encoding is injective at fixed length.

For the 22 tables with a reported common order one can avoid long row enumeration by using the mask calculation below. Start with all edges present. At each position count words by the parity and value of the last letter and the intersection of all edge masks so far. Discarding an empty mask loses no walks. The side exchange in the theorem gives the factor $1/2$. Both algorithms compute exact integers.

## Three explicit diagonal claims

For the three tables below, let $R$ denote a common order, $r$ the minimal square order, and $c$ the vector in $a_n=\sum_{j=1}^r c_j a_{n-j}$ for $n>r$. The last number is the determinant of $(a_{i+j+1})_{0\le i,j<r}$ modulo $1\,000\,000\,007$.

| Square entry | Table | $R$ | $r$ | Determinant residue |
|---|---|---:|---:|---:|
| [A235270](https://oeis.org/A235270) | [A235280](https://oeis.org/A235280) | 9 | 11 | 167811375 |
| [A235281](https://oeis.org/A235281) | [A235289](https://oeis.org/A235289) | 6 | 7 | 18464861 |
| [A235290](https://oeis.org/A235290) | [A235301](https://oeis.org/A235301) | 10 | 11 | 690593404 |

In the same order, the coefficient vectors are

~~~text
1 23 -23 -200 200 820 -820 -1584 1584 1152 -1152
1 9 -9 -26 26 24 -24
4 23 -92 -200 800 820 -3280 -1584 6336 1152 -4608
~~~

The finite tests below verify the first $R^2$ residuals in each case. The theorem propagates these identities indefinitely. Each displayed determinant is nonzero, ruling out any smaller order. To verify the three common upper bounds independently, enumerate all reachable masks and sum their walk counts once per distinct mask. By positivity this sum has exactly the union of the visible spectra away from zero. Apply the fixed-width determinant test to that sum.

## A uniform extension of four parameter identities

For ordinary arrays with $D>z$, each square has a high diagonal and a low diagonal. Each high endpoint exceeds either low endpoint since the other pair can account for at most $z$ of the difference. The high sites therefore occupy one checkerboard color throughout the connected grid of squares.

For every integer $i\ge0$ increase all high entries by $i$ and keep the low entries unchanged. This bijects $(z,D)$ with $(z+i,D+2i)$. In the larger array a high entry is at least $(D+2i)-(z+i)>i$ and a low entry is at most $2(z+i)-(D+2i)=2z-D<z$, so subtraction is legal and recovers the smaller array. The sign of the diagonal difference is preserved. This proves the parameter identities of [A235280](https://oeis.org/A235280), [A235289](https://oeis.org/A235289), [A235310](https://oeis.org/A235310) and [A235319](https://oeis.org/A235319) for every positive shift in their notation by starting with their first listed member.

## The alternative local rule for A234266

For [A234266](https://oeis.org/A234266), replace $x$ by $2-x$ on one checkerboard color. Stress two becomes a square sum of two or six. Mark entries equal to one. Every square now has zero or two marks. With zero marks the number of twos is odd. With two marks the unmarked entries agree.

In the alternative model the six absolute pair differences must sum to six. For sorted entries $a\le b\le c\le d$ that sum is $3(d-a)+(c-b)$. Thus the extremes must be zero and two and the middle two must agree. This gives exactly the same zero-mark rule, but with two marks the unmarked entries must differ.

Write $m_{ij}$ for the binary mark array. Even parity on each square gives $m_{ij}=m_{i0}+m_{0j}+m_{00}$ modulo two. Flip zero and two on unmarked sites where $i+j+m_{i0}$ is odd. On an unmarked square this flips an even number of sites. For two marks the two unmarked sites have opposite flip bits. This is immediate for horizontal neighbors, holds vertically because their first-column marks agree, and holds diagonally because their first-column marks differ. The map keeps the marks fixed and is its own inverse, proving equinumerosity.

## Closed forms proposed by Colin Barker

Here $a_n=T(n,1)$ for the specified companion entry. The even column starts at $m=1$, the odd at $m=0$. These are parity forms of the October 2018 proposals.

| Entry | $a_{2m}$ | $a_{2m+1}$ |
|---|---|---|
| [A234220](https://oeis.org/A234220) | $16\cdot16^m+9\cdot20^m$ | $64\cdot16^m+40\cdot20^m$ |
| [A234259](https://oeis.org/A234259) | $4\cdot4^m+5\cdot6^m$ | $8\cdot4^m+12\cdot6^m$ |
| [A234875](https://oeis.org/A234875) | $(4+50\cdot4^m)/3$ | $32\cdot4^m$ |
| [A235271](https://oeis.org/A235271) | $10\cdot4^m+10\cdot6^m$ | $16\cdot4^m+24\cdot6^m$ |
| [A235282](https://oeis.org/A235282) | $4\cdot4^m+4\cdot3^m$ | $8\cdot4^m+12\cdot3^m$ |

For verification each even term $A b^m$ contributes $A b x^2/(1-bx^2)$ and each odd term $A b^m$ contributes $Ax/(1-bx^2)$. Adding gives the corresponding numerator and denominator in the coefficient tables after cancellation.

## Reproducible arithmetic

Run the following as one Python program. Only the diagonal determinant routine uses SymPy.


~~~python
from itertools import islice
from collections import defaultdict
def walks(z,d,t,k):
    L=range(z+1)
    alphabet=[(a,b) for a in L for b in L if not t or a!=b]
    nexts={p:[q for q in alphabet if abs(p[0]-p[1]-q[0]+q[1])==d
              and (not t or (p[0]!=q[0] and p[1]!=q[1]))] for p in alphabet}
    adj=defaultdict(list)
    def visit(p,a,b,j):
        if j==k:
            adj[a].append(b)
        else:
            for q in nexts[p]:
                visit(q,a*(z+1)+q[0],b*(z+1)+q[1],j+1)
    for p in alphabet:
        visit(p,*p,0)
    ids={v:i for i,v in enumerate(adj)}
    rows=[[ids[w] for w in row] for row in adj.values()]
    v=[1]*len(rows)
    while True:
        v=[sum(v[j] for j in row) for row in rows]
        yield sum(v)

def recurrence(a,r):
    h=a[1:]
    H=[h[i:i+r+1] for i in range(r+1)]
    prev=1
    for i in range(r):
        p=H[i][i]
        assert p>0
        for j in range(i+1,r+1):
            for k in range(j,r+1):
                H[j][k]=H[k][j]=(p*H[j][k]-H[j][i]*H[i][k])//prev
        prev=p
    assert H[r][r]==0
    c=[]
    for i in reversed(range(r)):
        b=H[i][r]-sum(H[i][r-1-j]*v for j,v in enumerate(c))
        v,rem=divmod(b,H[i][i])
        assert rem==0
        c.append(v)
    num=[a[i]-sum(c[j]*a[i-j-1] for j in range(i)) for i in range(r)]
    assert all(a[i]==sum(c[j]*a[i-j-1] for j in range(r)) for i in range(r,len(a)))
    return c,num

from collections import Counter
def machine(z,d,t):
    m=2*d
    s=z+1
    def ok(e,h,c,a,b):
        x,y=(a+h)%m,(a+c)%m
        u,v=(b+h+e*d)%m,(b+c+(1-e)*d)%m
        return (max(x,y,u,v)<=z and abs(x+v-y-u)==d
                and (not t or (x!=y and u!=v and x!=u and y!=v)))
    masks={(e,h,c):sum(1<<(s*a+b) for a in range(s) for b in range(s)
                       if ok(e,h,c,a,b))
           for e in range(2) for h in range(m) for c in range(m)}
    S=Counter({(0,0,(1<<(s*s))-1):1})
    while True:
        T=Counter()
        for (e,h,g),w in S.items():
            for c in range(m):
                f=g & masks[e,h,c]
                if f:
                    T[1-e,c,f]+=w
        S=T
        counts=Counter()
        for (_,_,f),w in T.items():
            counts[f]+=w
        yield counts

def graph(s,f):
    return [[s+b for b in range(s) if f>>(s*a+b)&1] for a in range(s)]+[
            [a for a in range(s) if f>>(s*a+b)&1] for b in range(s)]

def moments(s,f,n):
    rows=graph(s,f)
    y=[1]*(2*s)
    for _ in range(n):
        y=[sum(y[j] for j in row) for row in rows]
        yield sum(y)

def strip(z,d,t,k,r,compressed=False):
    if not compressed:
        a=list(islice(walks(z,d,t,k),2*r+2))
    else:
        C=next(islice(machine(z,d,t),k-1,k))
        a=[0]*(2*r+2)
        for f,w in C.items():
            for i,v in enumerate(moments(z+1,f,len(a))):
                a[i]+=w*v
        assert all(v%2==0 for v in a)
        a=[v//2 for v in a]
    return recurrence(a,r)

def check_bound(z,d,R):
    m=2*d
    s=z+1
    start=(0,0,(1<<(s*s))-1)
    todo=[start]
    seen={start}
    graphs=set()
    for e,h,F in todo:
        for c in range(m):
            G=0
            for a in range(s):
                for b in range(s):
                    i=s*a+b
                    if not (F>>i)&1:
                        continue
                    x,y=(a+h)%m,(a+c)%m
                    u,v=(b+h+e*d)%m,(b+c+(1-e)*d)%m
                    if max(x,y,u,v)<=z and abs(x+v-y-u)==d:
                        G |= 1<<i
            if not G:
                continue
            graphs.add(G)
            state=(1-e,c,G)
            if state not in seen:
                seen.add(state)
                todo.append(state)
    sums=[0]*(2*R+2)
    for G in graphs:
        for i,v in enumerate(moments(s,G,len(sums))):
            sums[i]+=v
    recurrence(sums,R)


def diagonal(z,d,R,c):
    s=z+1
    r=len(c)
    L=R*R+r
    cache={}
    a=[]
    for n,C in enumerate(islice(machine(z,d,0),L)):
        for f in C:
            if f not in cache:
                cache[f]=list(moments(s,f,L))
        a.append(sum(w*cache[f][n] for f,w in C.items())//2)
    assert all(a[j]==sum(v*a[j-i-1] for i,v in enumerate(c)) for j in range(r,L))
    H=[a[i:i+r] for i in range(r)]
    from sympy import Matrix
    det=int(Matrix(H).det(method='bareiss'))
    assert det
    return a[:r],det%1000000007
for z,d,R,c in [(4,5,9,[1,23,-23,-200,200,820,-820,-1584,1584,1152,-1152]),(3,4,6,[1,9,-9,-26,26,24,-24]),(3,3,10,[4,23,-92,-200,800,820,-3280,-1584,6336,1152,-4608])]:
 check_bound(z,d,R)
 print(z,d,diagonal(z,d,R,c))
~~~
