# One sequence and analytic maps of every finite arity

**Theorem.** There exists a strictly decreasing null sequence $A$ of positive numbers linearly independent over $\mathbb Q$ with the following property. For every $\eta>0$ there is a single compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for every positive integer $d$ and every nonconstant real analytic germ $F$ at zero in $d$ variables,
$$
 F((A\cap(0,r))^d)\not\subset E
$$
for every sufficiently small $r>0$. We can require the sequence to satisfy
$$
 \log(\operatorname{diam} B/\delta(B))/|B|\to\infty
 \qquad (B\subset A\text{ finite},\ |B|\to\infty),
$$
where $\delta$ denotes minimum separation.

In fact the points witnessing escape can always be taken at a **common level** $n$ of the construction below, coordinate $j$ in cluster $j$, for arbitrarily large $n$. This extra requirement rules out simply freezing the other coordinates once and applying one-variable avoidance to the resulting slice.

The one-variable question is [Burgin and Yip, Question 1.2](https://arxiv.org/pdf/2611.19824). We give an example and a mechanism for handling higher arity simultaneously. We do not prescribe an arbitrary sequence.

## Construction

Choose real numbers $\alpha_1=1,\alpha_2,\ldots$ in $[1,2)$ linearly independent over $\mathbb Q$, by avoiding countable rational spans. For each $n\ge2$ choose $L_n$ so large that
$$
 L_n\ge n^{10},\qquad L_n\ge 4 L_{n-1},\qquad
 L_n|\alpha_i-\alpha_j|\ge n^{10}\quad(1\le i<j\le n),
$$
starting with $L_1=1$. Set $b_n=e^{-L_n}$, $a_n=e^{-L_n^2}$ and $\rho_n=e^{-n^6}$. Use
$$
 P_n=\{a_n\rho_n^i:1\le i\le n\},\qquad
 Q_n=\{a_n\rho_n^{n+j}:1\le j\le n\}.
$$

For each $j\le n$ include in $A$ all points of
$b_n^{\alpha_j}+P_n+Q_n$, perturbed separately by less than $a_n^2$ to ensure rational linear independence of the entire family. This is possible since each step excludes only countably many values. Order the result decreasingly. The clusters for different $(n,j)$ are disjoint, as their centres differ by ratios at least $e^{n^{10}}$ within level $n$, and the next level is below $2e^{-4L_n}$.

The sets for each fixed $j$ satisfy condition (1) in [the smooth grid theorem](SmoothGrids.md), using $b_n^{\alpha_j}$ as the centre, since both separations exceed $a_n\rho_n^{2n}$ and $a_n$ decays faster than $b_n^C\rho_n^{2n}$ for every fixed $C$. Hence we can already exclude maps depending on just one coordinate by using that coordinate's cluster and choosing the remaining points in their own clusters at the same level. Use summable budgets over $j$.

## Independent scales for the two derivatives

For any nonzero analytic germ $G$ in $d$ variables, putting
$x_n=(b_n^{\alpha_1},\ldots,b_n^{\alpha_d})$ for $n\ge d$ gives
$$
 G(x_n)=c b_n^\beta(1+o(1)),\qquad c\ne0,\qquad
 \beta\in\sum_{j=1}^d\mathbb N_0\alpha_j.
$$
Indeed only finitely many monomials have weight below any fixed bound, and different monomials have different weights. The least nonzero term gives the assertion by Taylor expansion to integer order strictly greater than its weight.

Take a germ $F$ depending on at least two variables, with nonzero derivative germs in coordinates $i$ and $j$. The respective derivative values at $x_n$ therefore have weights $\beta,\gamma$. In cluster $i$ vary the $P_n$ digit fixing the smallest $Q_n$ digit. In cluster $j$ vary the $Q_n$ digit fixing the smallest $P_n$ digit. In all other clusters used, fix both digits at their smallest. This gives a product array in $A^d$. Expanding $F$ about $x_n$ gives an array
$$
 c_n+\partial_i F(x_n)p+\partial_j F(x_n)q+O_F(a_n^2),
 \qquad (p,q)\in P_n\times Q_n,
$$
where all fixed linear contributions enter $c_n$. The error includes the independent perturbations, by bounded first and second derivatives. It is little-oh of
$$
 a_n\rho_n^{2n} b_n^{\max(\beta,\gamma)}.
$$
Apply the [changing scales lemma](SmoothGrids.md) with multipliers $b_n^\beta,b_n^\gamma$. Only countably many pairs of weights arise over all arities. Intersect the resulting compact sets and all the one-variable sets, with summable measure losses of total less than $\eta$. Arbitrarily late arrays give the assertion.

## Spacing

Let $n$ be the level of the second smallest point of a large finite $B$. Then $|B|\le 1+\sum_{m\le n}m^3$ and $n\to\infty$. If the largest point belongs to an earlier cluster than the second smallest, the ratio of their values is at least $e^{n^{10}/2}$ by the centre estimates. The separation is at most the second smallest value, proving the claim in this case.

Otherwise all points but possibly the smallest belong to the same cluster at level $n$. If the smallest lies beyond the cluster, the diameter is at least $e^{-2L_n}/2$ while the separation is at most $3a_n$. If all are in one cluster, take the first digit where points disagree. Some pair agrees there. As in [the single-sequence example](SmoothGrids.md), separation is then at most $4\rho_n$ times the diameter by geometric summation, since perturbations are smaller than $a_n\rho_n^{2n+2}$. Each bound proves the required limit. $\square$
