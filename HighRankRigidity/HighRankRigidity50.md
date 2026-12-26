# High-rank rigidity against bounded-rank approximation

We study the weight of changes required to approximate a matrix of growing rank by a matrix of fixed rank. Over arbitrary fields a moment of order one greater than the competitor rank gives a stronger asymptotic lower bound than the sharp bound without source rank growth. Over a fixed finite field and for scalar sites, a different argument gives a lower bound independent of the competitor rank.

## 1. Statements

Take matrices $L$ of rank tending to infinity. Every nonzero column combination has support at least $D>0$ and every nonzero row combination has support at least $E>0$. Support counts positive real masses of row or column sites. A site may contain several scalar positions. The weight $w$ sums products of endpoint masses over nonzero blocks. Let $M$ be arbitrary of rank at most a fixed $l\ge1$.

**Theorem 1.** Over arbitrary fields, possibly varying with the matrix, and arbitrary site dimensions,
$$
 \liminf\frac{w(L-M)}{DE}\ \ge\ G_s,\qquad
 G_s=\min_{0\le z<1}\frac{1-z}{(1-z^s)^2},\qquad s=l+1 .
$$
The minimizer is the unique $z\in(0,1)$ satisfying $2s z^{s-1}(1-z)=1-z^s$. In particular $G_2=27/32$, and
$$
 \lim_{s\to\infty} sG_s=\frac{u_*}{(1-\exp(-u_*))^2}>2,
 \qquad \exp(u_*)=1+2u_*,\quad u_*>0 .
$$
The limits are in this order, first growing source rank at each fixed competitor rank.

**Theorem 2.** For scalar sites over a fixed field of order $q$, for every fixed $l$,
$$
 \liminf\frac{w(L-M)}{DE}\ \ge\ \frac{27q}{32(q-1)} .
$$
In particular over the binary field the bound is $27/16$ for every fixed competitor rank. There is no contradiction in a ratio larger than one, as $DE$ is a product of minimum supports and can be smaller than the total mass of the rectangle.

**Theorem 3.** For every prime power $Q$ and fixed $s=l+1$ there are symmetric unit-mass examples over a single infinite field of characteristic that of $\mathbb F_Q$ with limiting ratio
$$
 \frac{1-1/Q}{(1-Q^{-s})^2}.
$$
Thus Theorem 1 recovers the sharp rank-one limit by $Q=3$. We do not assert sharpness for all higher competitor ranks or for fixed finite fields.

The [distance bound without source rank growth](../ExactRankDistance/RankDistance46.md) gives $(2s-1)/s^2$. The [rank-one limit](../RankOneDistanceLimit/RankOneLimit49.md) treats repeated directions by conditioning on heavy lines. For higher ranks, one must control mass in low-dimensional subspaces, which can contain infinitely many different directions.

## 2. Normalization and bounded active masses

Normalize $D=E=1$ by rescaling masses. Write $N=L-M$ and $t=\operatorname{rank} N$, so $t\to\infty$. It suffices to study subsequences with bounded $w(N)$, say at most $K$. The column and row spaces of $N$ contain distinguished subspaces of codimension at most $l$ where every nonzero vector has support at least one, by intersection with the corresponding space of $L$.

For Theorem 1 we can assume bounded total active masses on both sides at arbitrarily small loss. Here active means incident with a nonzero block. Fix $0<\gamma<1/(4l+4)$. While an active row site has nonzero neighborhood of mass below $\gamma$, remove all the column sites in that neighborhood. Do the same with sides interchanged whenever needed. The rank drops at least one at every step. The first kind of operation preserves the dimension of the current distinguished row subspace under restriction as long as its support bound exceeds $\gamma$. Thus it decreases that codimension by at least one. The distinguished column subspace is intersected with the new column space, so its codimension cannot increase and its support bound persists. For the other operation transpose these roles.

Consequently there are at most $2l$ steps. At every step support bounds stay at least $1-2l\gamma$, so injectivity holds throughout. Rank still tends to infinity since the two codimension budgets also bound the total rank loss. Discard inactive sites and rescale both remaining mass distributions by $1/(1-2l\gamma)$. The distinguished subspaces again have minimum support at least one and both total masses are bounded by a constant depending only on $K,l,\gamma$, by the minimum degrees. A lower bound for this rescaled problem yields the same lower bound times $(1-2l\gamma)^2$ on the original weight. We let $\gamma$ tend to zero at the end.

We temporarily work just with such an $N$ of growing rank with the two distinguished subspaces, and write $K_0$ for a common bound on the two total masses. A collection of column sites spanning at least $s$ scalar column directions has nonzero neighborhood of row mass at least one. Its span meets the distinguished column space nontrivially. The same assertion holds for row sites.

## 3. Finite pattern approximation on a bounded-rank part

Suppose a set of row sites has scalar row span of dimension at most $d$ and total mass at most $K_0$. For each column site consider the pattern of its nonzero blocks on these rows. Given $\theta>0$, the column sites admit a partition into at most $H(d,K_0,\theta)$ cells such that within each cell two patterns differ on row mass at most $\theta$. This bound is uniform in the field and site dimensions.

Indeed on any $m$ row sites the number of possible patterns is at most $(m+1)^{d+1}$. A zero site has its entire row span in the kernel of restriction to the chosen column block. The sum of the zero-site spans is generated by at most $d$ such sites and determines exactly the zero sites by containment. Now take a maximal family of $P$ patterns at pairwise distances greater than $\theta/2$. If there is positive row mass, draw
$$
 m=\lceil (6K_0/\theta)\log(2P)\rceil
$$
sites independently by mass. Each pair coincides on the sample with probability at most $\exp(-m\theta/(2K_0))$. A union bound gives a sample separating all pairs, hence $P\le(m+1)^{d+1}$. This bounds $P$ solely in terms of the displayed parameters because powers of a logarithm grow more slowly than their argument. Assign every pattern to a nearest selected one. Zero total mass is immediate.

## 4. Conditioning on heavy patterns

Fix a small $\theta>0$. The next construction uses only finitely many thresholds independent of the growing rank. Start with all sites retained on each side. Choose a sequence of decreasing positive thresholds $\lambda_1,\ldots,\lambda_m$. At stage $i$, on each side repeatedly set aside all remaining sites whose whole local spans lie within some subspace of dimension at most $l$ carrying more than $\lambda_i$ mass of such remaining sites. Stop when no such subspace exists. We use arbitrary choices. After this stage the sites set aside so far have collective rank at most $d_i=lK_0/\lambda_i$ on either side, since each removal took more than $\lambda_i$ mass.

Take $\lambda_1\le1$. Given $\lambda_i$ choose $\lambda_{i+1}<\lambda_i/2$ so small that
$$
 s H(\lceil d_i\rceil,K_0,\theta)\lambda_{i+1}<\theta .
$$
Take $m>1+2K_0/\theta$. There is a stage $i+1$ whose removed mass on the two sides combined is at most $\theta$. Call all earlier removals heavy, this stage intermediate, and the sites remaining after it residual.

Write $R,C$ for residual row and column masses. Both are at least one for all sufficiently large rank, since the total removed ranks are bounded in terms of the thresholds. For instance impose vanishing on removed row sites in the distinguished column subspace, which is possible nontrivially as its dimension tends to infinity. Let $z$ be the fraction of zeros in the residual rectangle by product mass. Let $\alpha$ be the average mass of nonzero heavy row neighbors of a residual column, and $\beta$ the transposed quantity. Then
$$
 w(N)\ge RC(1-z)+C\alpha+R\beta .
$$

Partition residual columns by Section 3 using the heavy rows. Choose a cell proportionally to its mass and draw $s$ independent mass-proportional columns within it. With probability at least $1-\theta$ they span at least $s$ scalar directions. Indeed while the span has dimension below $s$, the sites contained in it have residual mass at most $\lambda_{i+1}$. The probability of failing to increase the span at any one draw before reaching $s$ is at most this number divided by the cell mass. Sum over the draws and average over cells using $C\ge1$ and the choice of threshold.

Thus the expected union of the nonzero neighborhoods has mass at least $1-\theta$. Its heavy contribution is at most $\alpha+(s-1)\theta$ by comparison with the first pattern, and the intermediate part is at most $\theta$. On residual rows let $v$ be the fraction of a cell that is zero on a given row. The chance of missing it in all draws is $v^s$. The joint mean of $v$ over rows and cells is $z$. Convexity bounds the expected union on residual rows by $R(1-z^s)$. Consequently
$$
 \alpha+R(1-z^s)\ge1-(s+1)\theta,
 \qquad
 \beta+C(1-z^s)\ge1-(s+1)\theta
$$
by the same argument on the other side. These bounds work despite arbitrary dependencies among the sites and despite the unknown locations of low-rank concentrations.

## 5. Optimization

Put $[u]_+=\max\{u,0\}$. The preceding bounds imply, up to error at most $2K_0(s+1)\theta$, that $w(N)$ is at least
$$
 RC(1-z)+C[1-R(1-z^s)]_+ +R[1-C(1-z^s)]_+ .
$$
At $z=1$ this is at least two. Otherwise put $a=1/(1-z^s)$. Reducing either variable above $a$ to $a$ only lowers the expression. On $[1,a]^2$ it is affine separately in each variable and attains its minimum at a corner.

At $(a,a)$ the value is $g_s(z)=(1-z)/(1-z^s)^2$. At $(1,a)$ and $(a,1)$ it exceeds or equals this by $z^s(z-z^s)/(1-z^s)^2$. At $(1,1)$ it is $1-z+2z^s$. If $2z^s\ge z$ this is at least $1\ge G_s$. Otherwise subtract $g_s(z)$ and multiply by $(1-z^s)^2$ to obtain
$$
 z^s\big(2z-(3+z)z^s+2z^{2s}\big)\ge0.
$$
This proves the lower bound by first sending $\theta$ and then $\gamma$ to zero.

For the minimizer differentiate $g_s$. Its interior critical equation after division by $z^{s-1}(1-z)$ is
$$
 2s=\sum_{i=0}^{s-1} z^{-i},
$$
whose right side decreases strictly from infinity to $s$. The derivative is negative before that solution and positive after it. In particular $z=1/3$ for $s=2$. For the asymptotic set $z=\exp(-u/s)$. The critical equation becomes the Riemann sum
$$
 2=\frac{1}{s}\sum_{i=0}^{s-1}\exp(iu/s).
$$
Its solution converges to the unique positive solution of $\int_0^1\exp(tu)\,dt=2$, by testing fixed values on either side and using monotonicity. Substitution gives the asserted limit. To see it is strictly above two, for $u>0$ use
$$
 (1-\exp(-u))^2
 =\left(\int_0^u\exp(-t)\,dt\right)^2
 \le u\int_0^u\exp(-2t)\,dt<u/2.
$$

## 6. Fixed finite fields with scalar sites

Return to the original normalized $L,M,N$. We retain the upper bound $K$ on weight but do not perform the peeling of Section 2. Instead remove as preliminary rows all sites of degree below $1/2$, including degree zero, using the original array. There are at most $q^l$ different full rows of $N$ among them. Indeed two with the same full row of $M$ must be identical in $N$, since otherwise their $L$ rows have a difference of support at least one, impossible by their degrees. The row space of $M$ has at most $q^l$ elements. Remove preliminary columns by the same rule from the original array. Remaining total masses are at most $2K$ each.

On either side order the remaining classes of identical full $N$ rows or columns by mass, or equivalently use the threshold construction of Section 4 now setting aside entire classes heavier than the threshold. The number of removed classes through stage $i$ is at most $2K/\lambda_i$ per side in addition to the preliminary types. Use $m>1+4K/\theta$ stages, with thresholds chosen so that
$$
 q^{l+q^l+\lceil2K/\lambda_i\rceil}\lambda_{i+1}<\theta .
$$
Again choose two successive stages with combined intermediate mass at most $\theta$ and refer to earlier removed classes as heavy. The residual masses $R,C$ are at least one: the removed row sites, including the preliminary ones, span bounded dimension in $N$, hence also in $L$ after adding at most $l$ dimensions. A nonzero column combination of $L$ can vanish there for sufficiently large rank. Likewise for columns.

Partition the residual columns by their **full $M$ column** and by their exact entries of $N$ on all preliminary and heavy rows. Each identical removed row type needs only one entry to specify it. Thus the number of cells is at most the power of $q$ in the threshold condition. Draw a cell proportionally to mass and then two independent mass-proportional columns within it. The probability of equal full $N$ columns is at most $\theta$, by the residual class mass bound and cancellation of the cell mass in averaging.

When the columns differ, their difference in $N$ equals their difference in $L$. It has weight at least one and vanishes on every preliminary and heavy row. Therefore the expected mass of differing residual entries is at least $1-2\theta$. For a residual row and selected cell write $u$ for its fraction of nonzero entries by mass. The conditional probability of disagreement is one minus the sum of squares of the fractions at each field value. By Cauchy-Schwarz this is at most
$$
 1-(1-u)^2-u^2/(q-1)=2u-\frac{q}{q-1}u^2 .
$$
If $\delta$ is the nonzero density on the residual rectangle, concavity gives
$$
 R\left(2\delta-\frac q{q-1}\delta^2\right)\ge1-2\theta,
 \qquad
 C\left(2\delta-\frac q{q-1}\delta^2\right)\ge1-2\theta
$$
by the two orientations. Writing $c=q/(q-1)$ gives
$$
 w(N)\ge RC\delta\ge
 \frac{(1-2\theta)^2}{\delta(2-c\delta)^2}.
$$
For $0\le\delta\le1$ this denominator has maximum $32/(27c)$ at $\delta=2/(3c)$. Let $\theta$ decrease to zero, proving Theorem 2.

## 7. Higher-codimension projective examples

Fix a prime power $Q$. Use one field $K$ of rational functions over $\mathbb F_Q$ in countably many independent variables. For $t>s$ let $X$ have as rows one representative of each line of $\mathbb F_Q^t$. Let $H$ be a $t$ by $l$ matrix of independent variables. Its Gram matrix is nonsingular, as seen by specializing its columns to distinct coordinate vectors. Put
$$
 P=I-H(H^{\mathsf T}H)^{-1}H^{\mathsf T},\qquad
 L=XPX^{\mathsf T},\qquad M=X(P-I)X^{\mathsf T}.
$$
Their ranks are $t-l$ and $l$, since $X$ has full column rank and $P$ projects onto the kernel of $H^{\mathsf T}$ along the column space of $H$.

Every nonzero vector in that kernel has coordinates of $\mathbb F_Q$-linear span dimension at least $s$. Indeed a vector with smaller coordinate dimension lies in the $K$-span of at most $l$ vectors over the base field, by expanding each coordinate in a common basis of its entries. On any such fixed span $H^{\mathsf T}$ is injective by independence of its variables: a full-rank minor is nonzero by specializing the linear map to one injective on that span. Conversely the kernel meets a coordinate space of dimension $s$ nontrivially by dimension, so the minimum is exactly $s$.

For a vector of coordinate dimension $s$ the dot product map on $\mathbb F_Q^t$ has kernel dimension $t-s$ over $\mathbb F_Q$. Counting projective zeros shows that the two minimum supports of $L$ are exactly
$$
 D=E=(Q^t-Q^{t-s})/(Q-1).
$$
The difference $XX^{\mathsf T}$ has $Q^{t-1}$ nonzeros per row among $(Q^t-1)/(Q-1)$ sites. Its ratio is therefore
$$
 \frac{w(L-M)}{DE}=(1-Q^{-t})\frac{1-1/Q}{(1-Q^{-s})^2}.
$$
This proves Theorem 3. The large coefficient field in this construction is essential to the argument that all small base-field spans avoid the kernel. $\square$
