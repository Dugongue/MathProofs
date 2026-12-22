# Lasserre ranks on two parity relaxations

We address [Dave Goel, Exact Lasserre Barriers and Seven-Hierarchy Separations for Binary Polytopes, Conjecture 4.2](https://hexagonmath.org/pdf/2612.00144v4#page=15), also [Conjecture 7.2 of the expanded version](https://hexagonmath.org/pdf/2612.00145v4#page=32). With the indexing of those papers, write $r_k$ for the Lasserre rank of $R_k$ and $s_d$ for that of the linear matroid parity relaxation $P_{\rm MP}(M_d,P_d)$. Then

$$
r_1=1,\qquad r_k\le k-1\quad(k\ge2),\qquad k-r_k=\Theta(\sqrt{k}),
$$

and

$$
r_d\le s_d\le d+1,\qquad \lim_{d\to\infty}s_d/d=1.
$$

Thus the conjectured equality $r_k=k$ fails for every $k\ge2$. The second result gives the leading constant for matroid parity. We also give an exact finite criterion for $r_k$.

## Levels and slices

At level $t\ge0$ use normalized linear functionals $\mathcal L$ on multilinear polynomials of degree at most $2t+2$, with products reduced by $x_i^2=x_i$. Require $\mathcal L(p^2)\ge0$ for $\deg p\le t+1$ and $\mathcal L(gp^2)\ge0$ for every defining linear inequality $g\ge0$ and $\deg p\le t$, with equality for defining equations. The projection takes the first moments. Rank is the first level giving the integer hull.

Write $x(S)=\sum_{i\in S}x_i$. The first relaxation in the box $[0,1]^{2k}$ imposes $x([2k])=k$ and

$$
|T|-1-x(T)+x([2k]\setminus T)\ge0
\qquad (|T|\equiv k\pmod 2).
$$

Its integer hull is empty, since any Boolean support of size $k$ violates its own inequality.

If the level is feasible we can average the functional over all coordinate permutations. For this average let $m_i$ be the value of any squarefree monomial of degree $i$. Multiplying the cardinality equation by such a monomial gives

$$
(2k-i)m_{i+1}=(k-i)m_i,\qquad 0\le i\le\min(2t,2k-1).
$$

Indeed products of two degree-at-most-$t$ monomials are allowed by polarization. With $m_0=1$, these are precisely the moments of the uniform distribution on the $k$-subsets through every degree needed by the localizing constraints. Conversely that distribution automatically passes the moment, box and equation tests. Thus feasibility is equivalent to its passing every parity test.

On the slice, the inequality for $T$ has slack $k+|T|-1-2x(T)$, at least one when $|T|\ne k$. For $|T|=k$ write $j=k-x(T)$. Its slack $2j-1$ is negative only at the point $T$. In testing a polynomial $p$ we may average it under permutations preserving $T$. This fixes its value at $T$ and can only decrease the positive terms by convexity. The average is a polynomial in $j$ of degree at most $t$. Indeed the average of a monomial using $a$ coordinates inside and $b$ outside is

$$
\frac{\binom{k-j}{a}\binom{j}{b}}{\binom{k}{a}\binom{k}{b}} .
$$

Every polynomial of degree at most $t$ in $j$ is itself an allowed test. Counting the subsets at each distance, we obtain the exact feasibility criterion

$$
\sum_{j=1}^k (2j-1)\binom{k}{j}^2 p(j)^2\ \ge\ p(0)^2
\quad\text{for all }\deg p\le t. \tag{1}
$$

At $t=k$ the polynomial vanishing at $1,\ldots,k$ with value one at zero refutes feasibility.

## A dual polynomial and a strict counterexample

For $0\le t<k$ put $a=k-t-1$ and define

$$
H_{k,a}=\min_{\deg q\le a,\ q(0)=1}
\sum_{j=1}^k\frac{q(j)^2}{2j-1}.
$$

Then level $t$ is feasible precisely when $H_{k,a}\le1$. To see this, consider the vectors $v_j=\binom{k}{j}p(j)$ for $1\le j\le k$ as $p$ ranges over the degree-$t$ space (degrees up to $t$). These form a subspace of dimension $t+1$. The functional $v\mapsto p(0)$ is well defined. Its coefficient vectors on the ambient space are exactly

$$
c_j=(-1)^{j+1}q(j),\qquad \deg q\le a,\quad q(0)=1 .
$$

Indeed $\sum_{j=0}^k(-1)^j\binom{k}{j}p(j)q(j)=0$ by the $k$th finite difference identity. This gives an injectively parametrized affine family of dimension $a=k-(t+1)$, exhausting all extensions. In the norm with squared weights given by $\sum(2j-1)v_j^2$, the squared norm of the functional on the subspace is the smallest squared dual norm of an extension, by orthogonal projection. This is exactly $H_{k,a}$, proving the criterion.

At $t=k-1$ only $q=1$ is available. The sum of reciprocal odd numbers through $2k-1$ exceeds one as soon as $k\ge2$. Equivalently, take $p(0)=1$ and

$$
p(j)=\frac{(-1)^{j+1}}{\binom{k}{j}(2j-1)H_{k,0}}
\quad(1\le j\le k).
$$

The same finite difference identity in reverse shows its interpolant has degree at most $k-1$, and the left side of (1) is $1/H_{k,0}<1$. For $k=1$ level zero passes and level one fails.

## Size of the rank deficit

For $a$ of order $\sqrt{k}$ a Fejér polynomial gives a small dual norm. Put $N=\lceil2\sqrt{k}\rceil$ and define

$$
q(j)=\left|\frac1N\sum_{\ell=0}^{N-1}e^{i\ell\theta}\right|^2,
\qquad \cos\theta=1-2j/k .
$$

Pairing conjugate terms shows this is a polynomial of degree at most $N-1$ in $j$. It equals one at zero and the geometric sum gives $q(j)\le k/(N^2j)$ for $1\le j\le k$. Thus its squared dual norm is bounded by $\frac1{16}\sum_{j\ge1}j^{-2}<1$. For sufficiently large $k$, level $k-N$ is feasible.

Conversely suppose $H_{k,a}\le1$, and take a minimizer $q$ (the objective is coercive on this finite-dimensional affine space by injectivity of evaluation). For $k\ge2$ we must have $a\ge1$. The polynomial $u(x)=(q(x)-1)/x$ has degree at most $a-1$ and

$$
\sum_{j=1}^k u(j)^2
\le2\sum_{j=1}^k\frac{q(j)^2}{2j-1}
+2\sum_{j=1}^k j^{-2}<6 .
$$

Let $M=\max_{[1,k]}|u|$. Markov's polynomial inequality on this interval gives $\max|u'|\le2a^2M/(k-1)$. Starting at a point of maximum modulus, in one direction an interval of length $(k-1)/(4a^2)$ lies inside $[1,k]$ and has $|u|\ge M/2$. If $a\le\sqrt{k-1}/200$, this interval contains at least $10000-1$ integers. Hence $M^2<24/9999$, so $M<1/20$. In particular $q(1)>19/20$ and $q(2)>9/10$. Their two terms alone give $H_{k,a}>1$, a contradiction. This proves $k-r_k=\Theta(\sqrt{k})$.

## Linear matroid parity

Use the reduced description of Goel §3.1, with $2d+1$ variables $z$ in the unit box and inequalities

$$
d+|J|-2z(J)\ge0\qquad(J\subseteq[2d+1]).
$$

The integer hull is the box cut by $\sum_i z_i\le d$. Indeed the Boolean solutions have at most $d$ ones, and a vertex of this cut box cannot have two fractional coordinates by opposite perturbations, or a single fractional coordinate by integrality of the bound.

Test the uniform distribution on supports of size $d+1$. The slack is at least zero except possibly for $|J|=d+1$, by $z(J)\le\min(|J|,d+1)$. For such a $J$ the slack is $2j-1$ where $j=d+1-z(J)$. As before averaging a test about $J$ reduces it to a polynomial in $j$ of no larger degree. The shell multiplicities are now $\binom{d+1}{j}\binom{d}{j}$, at least $\binom{d}{j}^2$ for $0\le j\le d$, with equality at zero. Thus (1) for $k=d$ implies all these tests. At every level below $r_d$ this distribution is feasible but projects outside the integer hull. Hence $s_d\ge r_d$.

At level $d+1$, take $|J|=d+1$ and test its inequality with the monomial $z_J=\prod_{i\in J}z_i$. The reduced product is $-z_J$, forcing $\mathcal L(z_J)=0$ by moment positivity. The corresponding moment matrix row vanishes by positive semidefiniteness. All moments of degree at least $d+1$ therefore vanish, since any larger support is the union of such a $J$ with at most $d$ more indices.

For each support $S$ of size at most $d$, truncate the Boolean point indicator $z_S\prod_{i\notin S}(1-z_i)$ by deleting terms of degree above $d$. The resulting polynomial agrees with that indicator on every support of size at most $d$. Its square therefore has the same expectation as the full indicator, since any multilinear polynomial vanishing on those supports has zero coefficients through degree $d$ by inclusion-exclusion. Moment positivity gives nonnegative expectations of all these indicators. The larger point indicators have expectation zero, and all point indicators sum to one. This represents the first moments by a probability distribution on feasible Boolean points. Consequently $s_d\le d+1$, proving the stated limit.
