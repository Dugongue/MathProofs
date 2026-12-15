# Kissing numbers by a finite sum of matrix signatures

For every dimension $n\ge 2$ the expression below uses integer arithmetic, signs and floors with explicit bounds. It requires no angular gap, candidate configurations or choice of a relaxation level. It includes configurations that exist only at exact contact.

**Scope for [Problem 78](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).** This exact arithmetic expression is too large to settle the first unknown numerical case by the checks here. Decidability already follows from real quantifier elimination. The point is to avoid both a variable per pair of balls and the full expansion into subsets of pairs. For comparison, [the bounds in dimensions five and seven](https://hexagonmath.org/2611.00376v1) address numerical evaluation.

## 1. The formula

For each $k=2,\ldots,3^n-1$ take vectors $u_i$ in $\mathbb R^{n-1}$ for $1\le i<k$, padding all coordinates after the first $\min(i,n-1)$ with zeros. List the free coordinates in order as $x_1,\ldots,x_d$. Use these $m=\binom k2$ integer polynomials $f_j$, numbered from zero, single indices first and pairs in lexicographic order.

$$
3-\|u_i\|^2,\qquad
4\|u_i-u_l\|^2-(1+\|u_i\|^2)(1+\|u_l\|^2)
\quad (i<l).
$$

Put $L=2(k-1)^2+1$, $D=L^d$. Introduce a formal letter $Z$ and write

$$
g_j=f_j+Z^{-1},\qquad P=\prod_{j=0}^{m-1}g_j .
$$

Use the $D$ monomials with every exponent below $L$ as indices. Reduce by linearity and repeated substitution at the first exponent at least $L$,

$$
x_i^L\longmapsto Z^{m+1}\partial_i P.
$$

Write $[w]B$ for the coefficient at index $w$ after reducing $B$. For a subset $S$ of the polynomial indices define the symmetric matrix

$$
H_S(u,v)=\sum_w [w]\left(wuv\, P^2\prod_{j\in S}g_j\right)
$$

where $w,u,v$ are monomial indices. All entries are integer Laurent polynomials. Set $c_S(Y)=\det(YI-H_S)$. In coefficient order from highest to lowest degree in $Y$, replace each nonzero Laurent coefficient by the sign of its **highest** power of $Z$, and omit zeros. Let $V$ count sign changes in this list. Define

$$
s(S)=V(c_S(Y))-V(c_S(-Y)).
$$

Take the smallest power of two $q\ge 2$ with $q>D(m-1)$. In $\mathbb F_q$ choose any binary basis and let $b\cdot y$ denote the binary dot product of coordinate lists. Form $S(a,b)=\{j:b\cdot a^j=1\}$, with $a^0=1$ even at zero. Define

$$
N_k=\left\lfloor \frac{1}{q^2}\sum_{a,b\in\mathbb F_q}s(S(a,b))\right\rfloor .
$$

Then the answer in dimension $n$ is

$$
\boxed{\displaystyle \tau_n=1+\sum_{k=2}^{3^n-1}\left(1-\left\lfloor\frac{1}{1+N_k}\right\rfloor\right).}
$$

The average inside the floor can be replaced by the uniform average over all $2^m$ subsets without rounding when that costs less. For large $k$ the field version uses $O(m^2D^2)$ signatures and can be much smaller. Both versions specify all observations before receiving any answers.

## 2. Contacts and critical points

Divide the vectors to the touching centers by two. Their lengths must be one and their pairwise distances at least one. Conversely such vectors suffice. Volume comparison with a ball of radius three, including the central ball, gives $k+1\le3^n$. Rotate one point to the north pole. Parametrize the others by

$$
\frac{(2u_i,\ \|u_i\|^2-1)}{1+\|u_i\|^2}.
$$

This covers the sphere except for the north pole. Squared distances to that pole and between these points are $4/(1+\|u_i\|^2)$ and $4\|u_i-u_l\|^2/((1+\|u_i\|^2)(1+\|u_l\|^2))$. Thus the conditions are precisely $f_j\ge0$. An orthogonal change of the first $n-1$ coordinates permits the zero padding by extending each previous subspace by one dimension to contain the next vector until full dimension is reached.

For the proof specialize $Z=1/t$ with $0<t<1$. On $g_j\ge0$ every coordinate has absolute value at most two. Consider

$$
F=P-\frac{t^{m+1}}{L+1}\sum_i x_i^{L+1}.
$$

At any original solution $P\ge t^m$, so $F>0$ for all sufficiently small $t$. On the boundary of the relaxed compact set a factor vanishes and $F\le0$. Its maximum is therefore interior with every $g_j>0$ and $\nabla F=0$. Conversely, if even a sequence of such strict points exists as $t$ decreases to zero, a convergent subsequence gives an original configuration. Thus feasibility is equivalent to a strictly positive sign pattern at a real critical point for all sufficiently small $t$.

The degree of $P$ in the free variables is at most $2(k-1)+4\binom{k-1}2=L-1$. The critical equations are precisely the substitution rules, each lowering total degree by at least two. Two possible first substitutions at distinct coordinates can each be followed on every term by replacing the other original factor. Both orders yield the product of the replacements times the unused monomial. Induction on degree gives the same final reduction. All multiples of the relations therefore reduce to zero, so the indices form a basis of the quotient algebra. Its dimension is $D$ even at specializations with multiple roots.

## 3. From signatures to the all-positive count

At fixed positive $t$, $H_S$ represents the bilinear form $\operatorname{Tr}(M_{uvh})$ where $h=P^2\prod_{j\in S} g_j$ and $M$ denotes multiplication in the quotient. Its signature is

$$
\sum_{\xi\ \mathrm{distinct\ real\ critical}}\operatorname{sign} h(\xi).
$$

Here is the Hermite trace argument including multiplicities. After complexification the commuting coordinate multiplication matrices split into simultaneous generalized eigenspaces by successively decomposing each matrix. Each eigenvalue tuple solves the relations by triangularization. Every solution occurs since evaluation is a joint eigenvector of the dual operators. On each block the trace of multiplication by a polynomial is the block dimension times its value at that tuple. Evaluation onto the distinct points is surjective by interpolation using a separating linear functional. Conjugation gives the corresponding real surjection by averaging conjugate interpolants. A real block therefore contributes a one-dimensional form of weight equal to a positive multiplicity times $h(\xi)$. A conjugate pair contributes a multiple of $\operatorname{Re}(h(\xi)z^2)$, zero or with one sign of each kind. The unused kernel contributes zero.

A symmetric matrix has real spectrum. Descartes' rule on its characteristic polynomial and the reflected polynomial counts positive and negative eigenvalues exactly. Indeed the two variations sum to at most the degree after removing zero roots, since a gap of $j$ degrees contributes at most $j$ to the two variations together. For sufficiently large positive $Z$ every coefficient sign is its leading Laurent sign, simultaneously for this finite family. Hence $s(S)$ is exactly the indicated signature in the common small-$t$ regime.

A point with a vanishing factor contributes zero to every query. A remaining point with negative index set $B$ contributes $(-1)^{|S\cap B|}$. Uniform averaging over subsets keeps exactly the all-positive points. For the shorter query family averaging over $b$ keeps exactly points with

$$
\sum_{j\in B}a^j=0\quad\text{in }\mathbb F_q.
$$

This is binary character orthogonality. The all-positive points survive every $a$. Every other point survives at most $m-1$ choices by the polynomial root bound. There are at most $D$ distinct real points. The excess of the average over the desired integer lies in $[0,D(m-1)/q]$, strictly below one. Taking the floor proves the count. This use of the polynomial small-bias construction of [Alon, Goldreich, Håstad and Peralta](https://johanhastad.se/almostindep.pdf) needs only a one-sided rounding bound. Since feasible sizes form an initial interval, the boxed expression follows.

## 4. Size and a noise allowance

The formula uses $k^{O(d)}$ bit operations per size for these coefficients. Indeed the degrees to reduce are at most $3d(L-1)+3(L-1)$. Tabulate all monomials through this degree in increasing degree order. Their number is at most $(C L)^d$ by the binomial bound for an absolute $C$. Each path has length $O(dL)$, the Laurent exponent range is $O((d+1)L(m+1))$ in absolute value, and coefficient bit lengths are polynomial in $d,k$ before the determinants. Each multiplication by a replacement increases the absolute coefficient sum by a factor at most $L\prod_j(1+\|f_j\|_1)$, using the sum of absolute coefficients as norm. The initial products satisfy the analogous cubed bound with an additional factor $D$ for traces. Clearing Laurent powers, determinant coefficients have bit lengths polynomial in $D,d,k$ by expansion. Evaluation and interpolation in the two letters on integer grids of one more than the cleared degrees suffice in polynomial time in these parameters. A binary field model can be found by trial division of monic binary polynomials of degree $\log_2 q$ in time polynomial in $q$.

More generally let a commutative unital real algebra of finite dimension $D$ be observed through these weighted signatures for $m$ elements, using $P$ equal to their product. The same derivation counts its distinct real points of any specified strict sign pattern by changing signs before querying. If $q>4D(m-1)$ and a fraction $\eta<1/(8D)$ of the answers are corrupted arbitrarily, clip them to $[-D,D]$ and round the average to the nearest integer. The error is bounded by $D(m-1)/q+2D\eta<1/2$. Thus the observations recover a count even in the presence of wrong signs or missing responses filled with zero.

## 5. Reproducing the contact test

Start with a north pole on the unit circle and use $u=\sqrt3 x$ for a new point. Fix the three other parameters $0,\sqrt3,-\sqrt3$. After positive rescaling the four inequalities for the new point have left sides

$$
1-x^2,\quad 9x^2-1,\quad 1+3x,\quad 1-3x.
$$

The only possibilities are $x=\pm1/3$. Fixing also the point at parameter $1/\sqrt3$ adds $x^2-x\ge0$, removing one possibility. Fixing its negative as well adds $x^2+x\ge0$, removing the other. The fixed points alone always satisfy the constraints. These checks test completion of prescribed configurations.

Run with Python 3.12, SymPy 1.14 and the Universal Engine graph module graphs.py. The script uses $L=1+\deg P$ since the specialized products have even degree. It starts with the two-point problem, then checks the three completions. It computes the Laurent signs symbolically on the first two examples, including the two isolated contacts. For speed the final two use the fixed value $Z=1000$ and test only that specialization. Replacing both local assignments involving the cutoff by their first alternatives runs the symbolic calculation throughout. Multiplying each factor by $Z$ multiplies the entire signature matrix by a positive scalar after specialization, with the substitution rule adjusted accordingly.

The rows give matrix size, field size and recovered critical point count. The graph calculation checks, for every possible negative set, the number of field elements at which the set contributes to the average.

~~~text
3 2 1
7 32 2
9 64 1
11 64 0
~~~

~~~python
from sympy import symbols, Poly, prod, ZZ
from sympy.polys.matrices import DomainMatrix
from collections import Counter
from itertools import product
import graphs

x,Z = symbols('x Z')

def signatures(fs):
    m = len(fs)
    Z = symbols("Z") if m <= 4 else 1000
    R = ZZ.poly_ring(Z) if m <= 4 else ZZ
    # Positive rescaling clears denominators.
    gs = [Poly(1+Z*f,x,domain=R) for f in fs]
    P = prod(gs)
    L = P.degree()+1
    assert L%2 == 1
    rel = Poly(x**L,x,domain=R)-P.diff()*Z
    def coeffs(p):
        return list(reversed(p.rep.to_list()))
    def column(p):
        a = coeffs(p.rem(rel))
        return a+[R.zero]*(L-len(a))
    powers = [Poly(1,x,domain=R)]
    for i in range(1,5*L):
        powers.append((powers[-1]*x).rem(rel))
    tr = [sum(column(powers[i+j])[j] for j in range(L))
          for i in range(3*L)]
    def sig(mask):
        h = P**2
        for j,g in enumerate(gs):
            if (mask>>j)&1:
                h *= g
        a = column(h)
        seq = [sum(c*tr[i+j] for j,c in enumerate(a))
               for i in range(2*L-1)]
        H = DomainMatrix([seq[i:i+L] for i in range(L)],(L,L),R)
        cc = H.charpoly()
        def variation(r):
            signs = [(1 if (c.LC if m <= 4 else c)>0 else -1)*r**j
                     for j,c in enumerate(cc) if c]
            return sum(a!=b for a,b in zip(signs,signs[1:]))
        return variation(1)-variation(-1)
    return L,[sig(i) for i in range(1<<m)]

def check(fs):
    D,s = signatures(fs)
    m = len(fs)
    q = 1 << max(1,(D*(m-1)).bit_length())
    poly = {2:3,4:7,8:11,16:19,32:37,64:67,128:131}[q]
    def mul(a,b):
        c = 0
        while b:
            if b&1:
                c ^= a
            a <<= 1
            if a&q:
                a ^= poly
            b >>= 1
        return c
    assert all(len({mul(a,b) for b in range(q)})==q for a in range(1,q))
    def mask(a,b):
        z,h = 1,0
        for j in range(m):
            h |= ((z&b).bit_count()%2)<<j
            z = mul(z,a)
        return h
    hist = Counter(mask(a,b) for a,b in product(range(q),repeat=2))
    # Independently count zero hashes for every possible negative set
    # using a table on the field element and the negative set.
    data = []
    for B in range(1<<m):
        for a in range(q):
            z = 0
            for j in reversed(range(m)):
                z = mul(z,a)^((B>>j)&1)
            if not z:
                data.append([B,a])
    p = dict(kind="graphs", domains=[1<<m,q], order=[1,0],
             constraints=[dict(scope=[0,1], allowed=data)])
    r = graphs.solve(p)
    assert graphs.verify(p,r)
    for B,(_,num) in enumerate(r["certificate"]["tables"][0]):
        assert num == q if B==0 else num<=m-1
        assert num*q == sum(v*(-1)**((B&i).bit_count()) for i,v in hist.items())
    z = sum(v*s[i] for i,v in hist.items())
    assert sum(s)==(1<<m)*(z//(q*q))
    return D,q,z//(q*q)

base = [1-x*x,9*x*x-1,1+3*x,1-3*x]
for fs,expected in [([3-x*x],1),(base,2),
                    (base+[x*x-x],1),(base+[x*x-x,x*x+x],0)]:
    row = check(fs)
    print(row,flush=True)
    assert row[-1]==expected

~~~
