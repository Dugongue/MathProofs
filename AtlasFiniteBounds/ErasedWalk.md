# Exact sampling identities for the growth exponent of three-dimensional loop erasure

**Partial result for Atlas 483.** There is an explicit randomized algorithm using only fair bits and integer arithmetic whose rational output $X$ satisfies

$$
\mathbb E X=\beta,\qquad \mathbb E|X|^{1+\varepsilon}<\infty
$$

for some $\varepsilon>0$, where $\beta$ is the growth exponent of three-dimensional loop-erased random walk. Its expected bit cost is finite. The algorithm needs no constants from scaling estimates. There is also an absolutely convergent series of rationals for $\beta$ in which term $n$ can be calculated deterministically in $\exp(O(4^n))$ bit operations.

These results give an unbiased estimator and a finite counting formula. The estimator is signed and potentially very heavy-tailed. The proof gives no numerical value of $\varepsilon$, certified decimal expansion of $\beta$, or identification with an independently known constant. The problem of evaluating the exponent remains open.

## The scaling input

Let $V_n$ consist of the integer sites of the open Euclidean ball of radius $R=2^n$ about the origin in three dimensions. For $n\ge1$ let $a_n$ be the probability that the chronological loop erasure of a simple random walk from the origin through its first exit visits $z_n=(R/2,0,0)$. By [Li and Shiraishi, Theorem 1.1](https://arxiv.org/abs/1807.00541), at the fixed point $(1/2,0,0)$,

$$
a_n=c\,2^{-(3-\beta)n}(1+O(2^{-\delta n})),\qquad c,\delta>0.
$$

Here their exponent $\alpha$ equals $2-\beta$. In particular, $a_n^{-1}=O(4^n)$ since $\beta>1$, and

$$
\log a_{n+1}-\log a_n=(\beta-3)\log 2+O(2^{-\delta n}).
$$

All logarithms are natural. A straight path to the boundary shows $a_n>0$ for every $n$.

## An unbiased logarithm with controlled variance

Run independent trials of success probability $p>0$ through the $m$th success. Write $L$ for the number of trials and put

$$
Y=\sum_{j=m}^{L-1}\frac1j.
$$

Then $\mathbb E Y=-\log p$ and $\operatorname{Var}Y\le2/m$, uniformly even for rare successes. Indeed $L-m=k$ has probability $p^m(m)_k(1-p)^k/k!$, where $(s)_k$ denotes a rising factorial. Differentiate

$$
p^m\sum_{k\ge0}(s)_k(1-p)^k/k!=p^{m-s}
$$

once and twice in $s$ at $m$. Termwise differentiation is justified by the geometric decay on compact intervals about $m$ for fixed $p$. The first derivative gives the mean and the second gives

$$
\mathbb E\left[Y^2-\sum_{j=m}^{L-1}j^{-2}\right]=(\log p)^2.
$$

The variance bound follows by summing to infinity.

## Sampling the exponent

Let $h_n=\sum_{j=1}^n 2^{-j}/j$. It lies between $1/2$ and $\log 2$ and its error is at most $2^{-n}$. To sample $B_n$, independently run the preceding experiment at scales $n$ and $n+1$, both with $m=4^n$ successes. A success is a walk whose loop erasure visits the specified site. Use the corresponding harmonic sums $Y_n,Y_{n+1}$ to form

$$
B_n=3+(Y_n-Y_{n+1})/h_n.
$$

Writing $\eta=\min(1,\delta)$, the scaling input controls the bias and the variance bound controls the random error. Thus $\|B_n-\beta\|_2=O(2^{-\eta n})$.

Choose $N\ge1$ with probabilities $p_n=(1-2^{-32})2^{-32(n-1)}$. Start at one and continue one more level for each consecutive all-zero block of 32 fresh bits, stopping at the first other block. Independently sample three fresh estimates and return

$$
X=B_1+\frac{B_{N+1}-B_N}{p_N}.
$$

The expectations telescope absolutely since $\sum_n\|B_{n+1}-B_n\|_2<\infty$. Thus $\mathbb E X=\beta$. For $1<q\le2$ the correction has $q$th absolute moment bounded by

$$
C_q\sum_{n\ge1}p_n^{1-q}2^{-\eta q n},
$$

which converges, for example, at $q=1+\eta/64$. This is a single-term randomized telescoping argument, as in [Rhee and Glynn, *Unbiased Estimation with Square Root Convergence for SDE Models*](https://doi.org/10.1287/opre.2015.1404).

**Cost.** At either scale a walk exits in expected $O(4^n)$ steps uniformly over starting sites. Stop the martingale $|S_t|^2-t$ at the minimum of exit and a deterministic cutoff, use the overshoot bound of one, and let the cutoff increase. Markov's inequality and restarting at deterministic blocks of twice the uniform bound give a geometric tail in blocks. Hence the exit time $T$ has $\|T\|_2=O(4^n)$.

With $p$ the success probability at this scale, the number of trials per success is geometric and has fourth norm $O(1/p)$. Hence $\|L\|_4=O(m/p)=O(2^{4n})$. For the total steps per success the second norm is at most

$$
\sum_{j\ge1}\|T\|_2(1-p)^{(j-1)/2}=O(4^n/p),
$$

because reaching trial $j$ depends only on preceding trials. Summing over $m$ successes gives a second norm $O(2^{6n})$ for total steps. This accounts for dependence between duration and success within a trial.

Even scanning a stack linearly at every step costs at most a polynomial in $n$ times the square of total steps. Directions can be sampled by rejection from three bits at constant expected cost. Unreduced harmonic sums have $O(L\log(L+1))$ bits and can be formed by schoolbook arithmetic in $O((1+L)^4)$ operations. The final rational operations add only a constant number of such computations and factors of polynomial size in $n$. Thus the conditional expected bit cost given $N=n$ is $O(2^{16n}\operatorname{poly}(n))$, summable against $p_n$.

## Deterministic rational coefficients

Wire the exterior of $V_n$ to a sink, keeping all six outgoing directions distinct at every site. Let $D_n$ count directed spanning trees oriented toward the sink, and $A_n$ count those in which the path from the origin to the sink contains $z_n$. Then $a_n=A_n/D_n$.

Here is a proof. Set $\Delta=6I-\mathrm{Adj}$ on interior sites. For a fixed simple path from the origin to the sink, with its last edge labelled, remove its interior sites one at a time in path order. In the remaining set $U$, at the current site $v$, summing all initial excursions back to $v$ and taking the prescribed last departure contributes

$$
\frac{1}{6}\big[(I-\mathrm{Adj}_U/6)^{-1}\big]_{vv}
=\frac{\det\Delta_{U\setminus\{v\}}}{\det\Delta_U}.
$$

The suffix must avoid $v$ and all earlier sites, exactly the restriction for the next factor. This last-visit decomposition gives path probability $\det\Delta_{V_n\setminus\mathrm{path}}/\det\Delta_{V_n}$. By the rooted forest form of the matrix-tree theorem, the numerator counts completions of the prescribed path and the denominator counts all trees.

Put

$$
u_n=\frac{A_{n+1}D_n-A_nD_{n+1}}{A_{n+1}D_n+A_nD_{n+1}},\qquad
b_n=3+\frac{2}{h_n}\sum_{j=0}^{n-1}\frac{u_n^{2j+1}}{2j+1}.
$$

The error in the numerator approximation to $\log(a_{n+1}/a_n)$ is bounded by $2|u_n|^{2n+1}/((2n+1)(1-u_n^2))$ by the power series for the inverse hyperbolic tangent. Eventually $|u_n|<3/5$ since $1<\beta\le5/3$. Therefore

$$
\boxed{\displaystyle \beta=b_1+\sum_{n\ge1}(b_{n+1}-b_n)},\qquad
|b_n-\beta|=O(2^{-\eta n}).
$$

This also bounds the absolute tail geometrically, with unspecified constants inherited from the scaling theorem.

## Counting in exponential time in the area of a slice

Choose one outgoing edge at each site and a bit indicating whether the path from that site passes through $z_n$. Fix the bits at the origin and $z_n$ to one and the sink bit to zero. Except at $z_n$, require the bit to equal the parent's bit. On a tree the bits are forced and the origin constraint selects precisely the marked trees.

To cancel assignments with cycles, let $P$ have a one in each interior parent's column of its child's row, with rows pointing to the sink zero. Weight each assignment by $\det(I-P)$. This equals one for a tree by triangular ordering, and vanishes on a directed cycle because the rows on the cycle sum to zero. Summing over bits therefore returns $A_n$. Omit bits altogether for $D_n$.

Expand this determinant while processing rows in order of coordinate planes. Each row selects its own column with sign $+1$ or its interior parent's column with sign $-1$. Reject repeated columns and multiply by $(-1)^k$ for the number $k$ of previously selected columns larger than this one. The accumulated sign is the permutation sign times the entry signs. Check each local bit constraint as soon as its endpoints are known.

In plane $i$ only the columns of planes $i-1,i,i+1$ can be selected. Earlier columns can contribute no inversions and later ones are unused. At the end of plane $i$, reject missing columns in plane $i-1$ and forget it. At termination require all remaining columns used. Outgoing choices and bits likewise need only the current and preceding planes. Each plane has $O(R^2)$ sites with a bounded alphabet. Summing signed counts for identical stored data gives $\exp(O(R^2))$ states. Partial sums have $O(R^3)$ bits by the constant branching per site. This proves the claimed cost, including the polynomial overhead of forming $b_n$ from the counts.

## Finite checks

A separate finite-domain computation assigned each vertex its direction, bit and distance to the sink in $\{1,\ldots,|V|\}$. Requiring the distance to decrease by one along each edge, with sink distance zero, excludes all cycles and gives a unique distance assignment per tree. The Universal Engine graph solver verified the counts by elimination. Both the signed determinant expansion and independent simple-path sums gave the same 17 counts. The origin is $o$ and $x,y,z$ are the coordinate unit vectors. Marks follow vertex order, so the first count is the full tree count.

| Ordered sites | Counts |
| --- | --- |
| $o,x$ | 35, 5 |
| $o,x,y$ | 204, 30, 30 |
| $o,x,y,z$ | 1188, 180, 180, 180 |
| $o,x,y,x+y$ | 1152, 172, 172, 56 |
| $o,x,x+y,x+y+z$ | 1189, 169, 29, 5 |

For $V_1=\{-1,0,1\}^3$, summing over 65,369,598 labelled simple exit paths gives

$$
a_1=\frac{32532513033001713408}{170875128460147163136}
=\frac{14120014337240327}{74164552283049984}.
$$

For reproducibility, fix the first edge to $x$, recursively visit each unused neighbour, and at each prefix add its number of exterior edges times the determinant on unused sites. Six times this sum agrees with the full $27$-site determinant. Weighting each summand instead by the number of visited neighbours of the origin gives the marked numerator directly, since the six choices of first edge and six equivalent choices of mark cancel by symmetry.
