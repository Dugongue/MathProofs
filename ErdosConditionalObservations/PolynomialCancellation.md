# Conditional cancellation for all polynomials in an observation and logarithmic scale

Let $A$ be bounded and infinite, $K\subset\mathbb R$ compact, $I$ a compact interval of positive length separated from zero. Write
$$
 P_I=\{(x,t):t\in I,\ x+tA\subset K\},\qquad
 Y_a=x+at,\qquad L=\log|t|.
$$
Write $c$ for the infimum of the lengths of open $U\subset\mathbb R$ meeting $x+tA$ for every $(x,t)\in P_I$. Let $B\subset\overline A$ be a nonempty countable set with weights $w_a>0$ summing to one. Use $e(u)=\exp(2\pi i u)$.

**Theorem.** Suppose $c>0$. Let $J$ be a compact interval separated from zero with $I\subset\operatorname{int} J$. For every $D>1/c$ there is a single probability $\mu$ on $P_J$ such that
$$
 (Y_a)_*\mu\le (D/w_a)\,dy\quad(a\in B)
 \tag{1}
$$
and for each $a\in B$ and all fixed integers $d\ge0$, $k\ge1$,
$$
 \lim_{R\to\infty}\ 
 \sup_{\substack{\|F\|_\infty\le1\\ \max_{j,l}|p_{jl}|\ge R}}
 \left|\int F(Y_a)\,
 e\left(\sum_{j=0}^d\sum_{l=1}^k p_{jl}Y_a^j L^l\right)d\mu\right|=0.
 \tag{2}
$$
Here $F$ is complex Borel and the coefficients are real. Terms independent of $L$ can always be absorbed into $F$ and do not count toward $R$.

For instance one cannot detect the moving frequencies $v(Y_a-\theta)^2$ in log scale, even with an arbitrary bounded test of the observation, uniformly over all real $\theta$ as $|v|\to\infty$. Another example is equidistribution of $nL^2$ modulo one against any fixed bounded weight from the observation. More generally for any finite list $Q_1,\ldots,Q_r$ of real polynomials in $(y,L)$ independent modulo polynomials in $y$ alone, every continuous $\Phi$ on $\mathbb T^r$ satisfies
$$
 \sup_{|F|\le1}
 \left|\int F(Y_a)
 \left(\Phi(nQ_1(Y_a,L),\ldots,nQ_r(Y_a,L))
          -\int_{\mathbb T^r}\Phi\right)d\mu\right|\longrightarrow0
$$
as $n\to\infty$, using normalized Haar measure on the torus. This follows from (2) for each nonconstant character and uniform trigonometric approximation.

As a consequence, to prove nonuniversality it suffices to build a positive compact $K$ ruling out such laws on every rational band $J$, with anchor choices allowed to depend on the band. Each smaller rational band $I$ then has zero cost. Cover the nonzero scales by countably many such smaller bands and use open deletions of total length less than $|K|$.

The initial marginal bound uses the argument of [Left to Solve, note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). The first frequency estimate uses the affine averaging from [Conditional cancellation](ConditionalCancellation.md). We give the proof here to explain a simplification. All high frequency estimates are preserved exactly under outward dilations. One can therefore keep whole families of admissible measures and apply finite differences within them.

## 1. Families surviving small deletions

A family consists of probabilities on $P_H$ satisfying (1) and a finite list of the following bounds, where $H$ is an intermediate compact band. Order monomials $y^j L^l$, $j\ge0$, $l\ge1$, lexicographically by $(j,l)$ with $j$ first. A bound with data $(a,j,l,S,\epsilon)$ requires
$$
 \left|\int F(Y_a)e(Q(Y_a,L))\,d\mu\right|\le\epsilon
 \tag{3}
$$
for every $|F|\le1$ and every polynomial $Q$ with leading monomial $y^j L^l$ and absolute leading coefficient at least $S$. Throughout (3), disregard terms independent of $L$. There is **no** degree bound on terms of lower $y$-degree. Each family is weakly compact and convex since $P_H$ is compact and continuous $F$ suffice by approximation in the observation marginal.

Say the family survives if some $\eta>0$ guarantees a member supported on copies missing $U$ whenever $U$ is open of length less than $\eta$. The support condition is closed since the failure of avoidance is open.

The family with $H=I$ and no bounds (3) survives. Indeed for $|U|<c-1/D$ the remaining family of copies costs at least $c-|U|>1/D$. If its probabilities cannot satisfy (1), a finite list of nonnegative continuous test inequalities is infeasible by compactness. Separating the compact convex image of probabilities from the lower orthant of admissible values gives nonnegative multipliers. Collecting terms by anchor produces finitely many nonnegative continuous functions on $K$ with
$$
     \sum_a f_a(Y_a)> D\sum_a w_a^{-1}\int_K f_a(y)\,dy=:R
$$
on every remaining copy.
Some $f_a(Y_a)>w_a R$. The union in $K$ of those superlevel sets has length at most $1/D$ by Markov's inequality for $R>0$, and length zero for $R=0$. A slightly larger open set hits every remaining copy since $a\in\overline A$. This contradicts the cost bound.

Use affine maps $h(y)=b+s y$ with $s\ge1$. The new parameters are $(b+s x,s t)$ and the variables become $(h(Y_a),L+\log s)$. Marginal bounds are preserved because $s\ge1$. Every bound (3) is preserved, since the leading coefficient becomes $s^j$ times the old one and the terms independent of $L$ can be absorbed into $F$.

Suppose our family survives, $\eta$ as above, and $H\subset\operatorname{int}H'\subset J$. Fix $m$ and use any $m$ maps $h_i$ sufficiently close to the identity with $s_i\ge1$ so that $s_i H\subset H'$ and
$$
 \sum_{i=1}^m |K\setminus h_i^{-1}K|<\eta/3.
$$
This uses continuity of affine changes in $L^1$ for $1_K$. For every target open deletion $U$ of length less than $\eta/(3m)$ we can delete the union of these source defects and all $h_i^{-1}U$, covering by an open set of length less than $\eta$. Choose a surviving source $\nu$ **after** the maps and deletion are known. Its average image is supported on copies missing $U$ in $P_{H'}$, satisfies (1) and preserves all prior bounds (3). Here $x+tA$ misses each defect whenever it misses the open covering, so every image copy really lies in $K$.

## 2. The first frequency bound

Given a surviving family and $a\in B$, $\epsilon>0$, we can add a bound (3) at $(0,1)$ with some $S$, enlarging $H$ to $H'$ as above and preserving survival. Draw $m$ independent maps using $b$ uniform on $[-r,r]$ and $\log s$ independently uniform on $[0,w]$. For a test $F$ and $Q=vL$, the absolute integral on the average image is at most
$$
 \frac{D}{w_a}\int_K\left|m^{-1}\sum_i e(v\log s_i)F(h_i(y))\right|dy
$$
for every source obeying (1). The expectation of this last bound is at most
$$
 \frac{D|K|}{w_a}\left(
 m^{-1/2}+\frac{1}{\pi w|v|}
       +\frac{(\exp(w)-1)\sup_K|y|}{r}\right).
$$
Indeed the fluctuation costs at most $m^{-1/2}$ by the variance bound. The mean uses the interval average of $F$ centered at $s y$, differing from the one centered at $y$ by at most $|(s-1)y|/r$. The remaining constant average is multiplied by the Fourier transform of the uniform interval in $\log s$.

Choose $m$ large, $r$ small as required in Section 1, $w$ sufficiently small relative to $r$, then $S$ large so this expectation is less than $\epsilon$ for all $|v|\ge S$. For any convex combination of finitely many continuous-test absolute errors, choose one tuple of maps making the corresponding average upper bound less than $\epsilon$. Apply Section 1 for any given $U$ of length less than $\eta/(3m)$.

On the compact convex set of probabilities satisfying the previous bounds on $P_{H'}$ and missing this $U$, the absolute errors are continuous convex functions. Their joint upper image, consisting of vectors dominating some vector of errors, is closed and convex. Separation would give a convex combination violating the preceding estimate if the vector with all entries $\epsilon$ were outside. Thus any finite list is feasible. Compactness proves all the new inequalities simultaneously, and the budget for $U$ is unchanged across finite lists.

## 3. Differences of phases

Suppose a bound at the lower index specified below has already been secured at anchor $a$ with error at most $\epsilon^2/2$ and threshold $S_0$. Choose $m$ with $1/m\le\epsilon^2/2$.

* For $(0,l)$, $l\ge2$, use $(0,l-1)$ as the lower index. Choose fixed maps with distinct $\log s_i$ and $b_i=0$.
* For $(j,l)$, $j\ge1$, use $(j-1,l)$ as the lower index. Choose fixed maps with distinct $b_i$ and $s_i=1$.

Choose them close enough to the identity for Section 1. Set $Q_i(y,L)=Q(h_i(y),L+\log s_i)$. If $Q$ has leading coefficient $p$ at the desired index, then $Q_i-Q_h$, for $i\ne h$, has the indicated lower index with leading coefficient, respectively,
$$
    p\,l\,(\log s_i-\log s_h),\qquad p\,j\,(b_i-b_h).
$$
In the second case lower $y$-degrees also drop by one or disappear, regardless of their $L$-degree. Thus for some fixed $S$ all these coefficient magnitudes exceed $S_0$ when $|p|\ge S$.

Choose $\nu$ as in Section 1. Cauchy–Schwarz bounds the squared error of the average image by
$$
 \int\left|m^{-1}\sum_i F(h_i(Y_a))e(Q_i(Y_a,L))\right|^2d\nu
 \le m^{-1}+\epsilon^2/2\le\epsilon^2.
$$
The off-diagonal terms use the previously secured bound (3) with the product of the two observation tests, conjugating the second. Thus the required bound is added while preserving survival.

## 4. A single limit law

Enumerate every $(a,j,l,2^{-n})$, $n\ge1$. Each request needs only a finite chain of preliminary bounds, descending first in $j$, then in $l$, with successively smaller tolerances as prescribed in Section 3. Install each chain in reverse using Sections 2 and 3. Use intermediate bands increasing strictly inside $J$ throughout. Regard the resulting nonempty families on their respective bands as subsets of the probabilities on $P_J$. The constraint lists are nested even though the bands are increasing. Any weak cluster point satisfies (1) and every installed bound.

To prove (2), suppose a sequence of tests and coefficient arrays contradicts it. Pass to a subsequence with errors bounded away from zero, with every coefficient either convergent or tending to infinity in absolute value, at least one of the latter. Take the highest divergent index. The sum of the higher terms converges uniformly on $K\times\{\log|t|:t\in J\}$ to a fixed polynomial $W$. By uniform trigonometric approximation in $L$ and a finite partition of $K$ one can approximate $e(W(y,L))$ uniformly to arbitrary accuracy by a finite sum $\sum_i f_i(y)e(v_i L)$ with bounded $f_i$ and fixed real $v_i$. Only the coefficient at $(0,1)$ changes in each summand after removing the higher terms. The selected leading coefficient still diverges. The installed bounds give convergence to zero for each summand, a contradiction.

This establishes (2) for polynomials of arbitrary fixed degrees. It does not assert cancellation for arbitrary measurable frequencies chosen as functions of the observation, or settle nonuniversality for all infinite patterns.
