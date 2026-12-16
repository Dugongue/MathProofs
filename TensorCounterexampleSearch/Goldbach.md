# The distance to a one-term drop in integral rank

For each finite nonempty set $E$ of even numbers at least four, we construct a three-way integer tensor. The input coordinates are binary, one per target and candidate summand up to half the largest target. Within those coordinates, the minimum number of bit changes that make the integral rank attain its flattening bound is

$$
\min_{N\in E}\#\{p\le N/2 : p,\ N-p\text{ are prime}\}.
$$

This also equals the minimum number of primes that must be deleted from the permitted summands to leave some target without a representation. Every local ring attains the flattening bound before and after every change. We prove the result directly. It applies to a family of finite windows, with no uniform lower bound asserted as the windows grow.

## A matrix parameter

Let $A$ be a $b\times m$ integer matrix, $b,m\ge1$. Set $s=m+2$ and $r=12s+24+b$. The construction below gives a tensor $T(A)$ of dimensions

$$
(2s+9+b)\times(s+5)\times r
$$

with a split third flattening of rank $r$. Each entry of $A$ occurs in its own single tensor position, and all remaining entries are fixed integers of absolute value at most five. The following statements concern ordinary three-way rank with all three factors over the indicated ring.

1. The integral rank is $r$ if $A$ has a zero column and $r+1$ otherwise. Every length-$r$ integral decomposition reveals a zero column, and each zero column occurs.
2. For a unital subring $D\subseteq\mathbb Q$, the rank is $r$ exactly when $A$ has a zero column or at least one of $2,3,5$ is invertible in $D$. Otherwise it is $r+1$.
3. Every nonzero commutative local ring gives rank $r$. The same holds for every nonzero finite congruence ring.
4. Grouped products of $a\ge1$ tensors of the same format attain $r^a$ over the integers exactly when each input has a zero column. At equality a single term reveals one such column per input.

### Slice construction

Use ordinary indices $O=\{u,v,w\}\sqcup S$ with $S=\{\alpha,\beta\}\sqcup\{1,\dots,m\}$. Add the pivot index $0$ on both sides, one extra column $h$, and one extra row $\ell$ per linear form in the list below. A form acts on the ordinary part of a matrix $M$.

$$
\begin{aligned}
M_{iu}-M_{ui} &\qquad(i\in O\setminus\{u\}),\\
2M_{\alpha u}+3M_{\beta u}+\sum_{j=1}^m M_{ju}-5M_{uu},&\\
M_{vu}-M_{\alpha u}-M_{\beta u},\qquad M_{wu}-M_{uu},&\\
\sum_{j=1}^m A_{lj}M_{ju}&\qquad(1\le l\le b).
\end{aligned}
$$

There are $s+5+b$ forms. Write $f_{\ell ij}$ for their coefficients. For the first group call $\ell(i)$ the row of the form for $i$. Write $E_{ij}$ for a matrix unit. Use the following ordered slice list.

- Start with $D_0=E_{00}+E_{u0}+E_{0u}$.
- Take $E_{i0},E_{0i}$ for $i\in O\setminus\{u\}$, all $E_{ih}$ for $i\in O$, all $E_{\ell u}$ for extra rows, and all $E_{\ell(i),i}$.
- Take one matrix for each $(i,j)\in O^2$ except pairs of distinct elements of $S$,

$$
P_{ij}=\left(e_i+\sum_\ell f_{\ell ij}e_\ell\right)(e_j+e_h)^t .
$$

Finally, from $P_{ju}$ for $1\le j\le m$ subtract $\sum_l A_{lj}E_{\ell_l u}$, with $\ell_l$ the extra row corresponding to input row $l$. This last operation isolates each parameter $A_{lj}$ in position $(\ell_l,h)$ of that slice. It is a unimodular change of slices. All rank arguments can therefore use the original $P_{ij}$.

There are $7s+9$ matrices $P_{ij}$, so the total is $r$. Read the coefficient of $D_0$ at the pivot, those of $P_{ij}$ at their ordinary entries, then subtract and read the remaining units. This supplies an integral left inverse. In particular every nonzero commutative ring gives a lower bound $r$ by passage to a residue field. The upper bound $r+1$ follows by splitting $D_0$ into its first column and $E_{0u}$.

### The normalized simple matrices

Every matrix in the slice span satisfies $M_{u0}=M_{0u}=M_{00}$, $M_{\ell 0}=M_{0h}=0$, $M_{ij}=0$ for distinct selectors $i,j\in S$, and $M_{\ell h}=\sum_{ij} f_{\ell ij} M_{ij}$. In a simple matrix with pivot one normalize both pivot coordinates of the factors to one by reciprocal unit scaling. Their extra coordinates vanish. The tie forms make ordinary coordinates the same on both sides. Write these as $x_i$. Then

$$
\begin{gathered}
x_u=x_w=1,\quad x_v=x_\alpha+x_\beta,\quad
x_i x_j=0\ (i\ne j\text{ in }S),\\
2x_\alpha+3x_\beta+\sum_{j=1}^m x_j=5,\qquad
A(x_1,\ldots,x_m)^t=0 .
\end{gathered}
$$

Conversely these equations suffice. Form the outer product and subtract $D_0$ and the ordinary entries times $P_{ij}$. The extra row entries in column $h$ cancel by the displayed forms. The other residual entries are on listed units, since a coefficient in a form uses only column $u$ or the second column of its tie. Thus this simple matrix can replace $D_0$ with determinant one, giving a rank-$r$ decomposition by expanding all slices in the resulting basis.

Over $\mathbb Q$ exactly one selector is nonzero. The possibilities are $\alpha$ with $5/2$, $\beta$ with $5/3$, or $j$ with $5$ for a zero column $j$. Their normalized matrices all have entries integral at five and agree modulo five.

### Why arbitrary decompositions obey the test

In a length-$r$ decomposition the matrix factors form a basis of the slice span. Indeed the flattening is $LY$, with $L$ listing those factors. A left inverse of the flattening makes $Y$ left invertible. It is square over a commutative ring, hence invertible by determinants.

If $5$ is a nonunit in $D\subseteq\mathbb Q$, then $D$ is contained in the rationals integral at five by Bézout on a reduced fraction. Reduce the basis modulo five. Every factor with nonzero pivot in characteristic zero is a scalar multiple of one of the rational normalized matrices, with scalar its pivot in $D$. Thus all these factors reduce into the same line. Splitness makes the reductions independent, so exactly one has nonzero rational pivot. Its pivot generates the unit ideal since $D_0$ belongs to the span. Normalizing gives a point over $D$. The list above now proves necessity, since $5/2\in D$ forces $1/2\in D$ and likewise for three. Over the integers the pivot is a sign, and the selector position with value five after normalization identifies the zero column.

If two or three is invertible, the corresponding auxiliary selector gives a normalized point directly, including over local rings where at least one is invertible. Finite congruence rings follow by assembling decompositions over prime power factors coordinatewise.

When five is invertible there is a different completion. For $p=2,3$ multiply both factors of the corresponding auxiliary point by $p$ to obtain an integral simple matrix $B_p$. These matrices belong to the integral slice span by the integral left inverse and rational membership. Remove $D_0,P_{vw},P_{vv}$, the last two corresponding to ordinary positions absent from all forms. Insert $B_2,B_3$ and $e_v(e_w+4e_v)^t$. The third replacement is in the span since $E_{vh}$ is a listed unit. Reading the three removed coordinates gives

$$
\begin{pmatrix}4&9&0\\10&15&1\\25&25&4\end{pmatrix},
\qquad \det=5 .
$$

Thus the replacement is a basis over $D$. In particular, if no column vanishes, $\mathbb Z[1/5]$ attains the bound even though no simple matrix in its slice span has unit pivot.

### Grouped products

The tensor product of the left inverses gives splitness. A simple matrix in the product span normalized at the all-zero pivot is a product of normalized matrices from the individual spans. To prove this, write its factors as $f,g$ with both pivot coordinates one. Restrict all but one slot to index zero on both sides, obtaining normalized factors $x,y$ in the remaining slot. Now set the other row indices arbitrarily while keeping the other column indices zero. The resulting matrix $d y^t$ still belongs to that slot's span by contraction. Its pivot equations give $d_u=d_0$ and zero extra coordinates. The ties give $d_i=d_0y_i=d_0x_i$ for every ordinary position. Hence $d=d_0x$. Repeating across slots factors $f$, and the same argument with rows and columns interchanged factors $g$. Consequently all normalized rational products again coincide modulo five. The independence and unit argument works verbatim. The converse follows by tensoring the simple bases.

## Goldbach windows

Index the columns by $N\in E$ and the rows by integers $2\le p\le\max(E)/2$. Take

$$
A_{pN}=[2p\le N]\,[p\text{ prime}]\,[N-p\text{ prime}].
$$

For a binary input, the minimum Hamming distance to a zero column is its minimum column weight. The isolated tensor coordinates transfer this distance exactly to rank $r$. Changes outside these coordinates are excluded. For a fixed target the distinct unordered representations are disjoint as sets of primes, since a summand determines its partner. This includes a singleton when the primes coincide. Destroying all representations of that target costs exactly one deletion per representation. Minimizing over the targets proves the second distance formula.

For example, among even targets from 100 to 200 the minimum distance is three. The representations of 128 are $19+109$, $31+97$ and $61+67$. Deleting $19,31,61$ uncovers 128.

## Reproduction

Save the block as `goldbach.py` and run `python goldbach.py` with assertions enabled. The default checks include a direct search through 10,000, the deletion example, and the slices for $4,6,8,10$. Run `python goldbach.py --search` to examine all even numbers in order and print the first counterexample if one exists. Every individual test is finite because trial division through the square root decides primality. The unbounded search has no positive stopping rule.

```python
"""Run without options for checks, with --search for unbounded search."""
from fractions import Fraction
from itertools import count
from math import isqrt
import sys


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def search(last=None):
    for n in count(4, 2):
        if last is not None and n > last:
            return None
        if not any(prime(p) and prime(n-p) for p in range(2, n//2 + 1)):
            return n


def table(targets, deleted=()):
    def kept(p):
        return p not in deleted and prime(p)
    return [[int(2*p <= n and kept(p) and kept(n-p)) for n in targets]
            for p in range(2, max(targets)//2 + 1)]


def outer(x, y):
    return {(i, j): a*b for i, a in x.items() for j, b in y.items() if a*b}


def add(M, N, c=1):
    for ij, a in N.items():
        M[ij] = M.get(ij, 0) + c*a
        if not M[ij]:
            del M[ij]


def tensor(A):
    m = len(A[0])
    S = range(4, 6+m)  # 4, 5 are the two auxiliary selectors
    n = len(S)
    O = range(1, 4+n)  # u, v, w have indices 1, 2, 3
    h = 4+n
    ties = [{(i, 1): 1, (1, i): -1} for i in O if i != 1]
    F = ties + [{(i, 1): a for i, a in enumerate([-5, 0, 0, 2, 3]+[1]*m, 1)},
                {(2, 1): 1, (4, 1): -1, (5, 1): -1},
                {(3, 1): 1, (1, 1): -1}]
    start = h+len(F)
    F += [{(6+j, 1): a for j, a in enumerate(row)} for row in A]
    D = {(0, 0): 1, (1, 0): 1, (0, 1): 1}
    units = [(i, 0) for i in O if i != 1] + [(0, i) for i in O if i != 1]
    units += [(i, h) for i in O] + [(h+l, 1) for l in range(len(F))]
    units += [(h+i-2, i) for i in O if i != 1]
    P = {}
    for i in O:
        for j in O:
            if i in S and j in S and i != j:
                continue
            x = {i: 1}
            x.update({h+l: f[i, j] for l, f in enumerate(F) if f.get((i, j))})
            P[i, j] = outer(x, {j: 1, h: 1})
    assert 1+len(units)+len(P) == 12*n+24+len(A)
    # Use fixed slices except for the input entries.
    T = [D] + [{ij: 1} for ij in units]
    for ij, B in P.items():
        T.append({(i, j): a for (i, j), a in B.items() if i < start or j != 1})

    def coordinates(M):
        R = M.copy()
        a = R.get((0, 0), 0)
        add(R, D, -a)
        b = [R.get(ij, 0) for ij in P]
        for B, c in zip(P.values(), b):
            add(R, B, -c)
        u = [R.pop(ij, 0) for ij in units]
        assert not R, R
        return [a]+u+b  # in the simple completion of D, before entry isolation

    return T, coordinates


def check():
    assert search(10000) is None
    targets = list(range(100, 201, 2))
    A = table(targets)
    d, j = min((sum(col), j) for j, col in enumerate(zip(*A)))
    lost = [p for p, row in enumerate(A, 2) if row[j]]
    assert len(lost) == d and not any(row[j] for row in table(targets, lost))
    print("window", targets[j], "distance", d, "deleted", lost)

    A = table([4, 6, 8, 10])
    T, coords = tensor(A)
    for k, B in enumerate(T):
        c = coords(B)
        assert c[k] == 1 and all(t == 0 for t in c[k+1:])
    for p in (2, 3):
        x = {0: 1, 1: 1, 2: Fraction(5, p), 3: 1, p+2: Fraction(5, p)}
        assert coords(outer(x, x))[0] == 1
    x = {0: 2, 1: 2, 2: 5, 3: 2, 4: 5}
    y = {0: 3, 1: 3, 2: 5, 3: 3, 5: 5}
    B = [outer(x, x), outer(y, y), outer({2: 1}, {2: 4, 3: 1})]
    for M in B:
        coords(M)
    (a,b,c),(d,e,f),(g,h,i) = [[M.get(ij, 0) for M in B]
                               for ij in [(0,0), (2,3), (2,2)]]
    assert a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g) == 5
    A[0][0] = 0  # remove 2+2
    U, coords = tensor(A)
    assert sum(len(X.items() ^ Y.items()) for X, Y in zip(T, U)) == 1
    z = {0: 1, 1: 1, 3: 1, 6: 5}
    assert coords(outer(z, z))[0] == 1
    print("slices", len(T), "determinant", 5, "one-entry witness checked")


if __name__ == "__main__":
    if sys.argv[1:] == ["--search"]:
        print(search())
    elif not sys.argv[1:]:
        check()
    else:
        raise SystemExit("expected no arguments or --search")
```
