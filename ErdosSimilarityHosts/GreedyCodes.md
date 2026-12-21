# A conditional energy inequality for arbitrary Hadamard gaps

In [Depth collisions](../ErdosSimilarityFibres/DepthCollisions.md) equal-depth collisions were bounded by the energy of a common family of marks, using the special arithmetic of the row depths. Here the row depths $k_1<k_2<\cdots$ need only be positive integers satisfying
$$
 k_{i+1}\ge \lambda k_i,\qquad\lambda>1 .
$$
The new device is a random origin for greedy expansions. Their digits need no divisibility relations. We give an application to nonlinear moving configurations with arbitrary signs.

## The energy inequality

Let $W_d$ be nonnegative random variables labelled by nonnegative integers, with $W=\sum_d W_d\in L^2$, and let $w_i(d)$ denote their conditional expectations on an increasing sequence of sigma algebras $\mathcal F_i$. Set variables with negative labels to zero.

**Theorem 1.** There is a constant $C_\lambda$ such that
$$
 \sum_{i<h}\sum_{j\in\mathbb Z}
 \mathbb E[w_i(j+k_i)w_h(j+k_h)]\le C_\lambda\,\mathbb E W^2 .
 \tag{1}
$$
It also holds with the second factor conditioned at $i$. For every fixed lag added to the second label the same estimate holds with $4C_\lambda$.

By monotone convergence take all lists finite. Replace the conditioning of the second factor by that of the first by the tower property. For any nested sequence of coarsening partitions $\mathcal P_i$ of the labels, define
$$
 B_i(\mathcal P)=\mathbb E\sum_{U\in\mathcal P}
 \left(\sum_{d\in U}w_i(d)\right)^2.
$$
This increases when coarsening $\mathcal P$, and for fixed $\mathcal P$ increases with $i$ by conditional Jensen. Thus
$$
 \sum_i[B_i(\mathcal P_{i+1})-B_i(\mathcal P_i)]\le\mathbb E W^2.
$$
An increment counts both orders of any distinct pair first merged upon moving from partition $i$ to partition $i+1$. Consequently if for each pair $d=j+k_i$, $e=j+k_h$ there is probability at least $c$ of this merger under an independent random choice of the partitions, we have (1) with constant $1/(2c)$. Indeed the pairs for fixed $i$ are distinct. For the lag version use the zero-lag result with label weights $W_d+W_{d+l}$ at $d\ge0$. Whenever the first term contributes, $j+k_h>j+k_i\ge0$.

## Greedy digits

For positive integer denominations $b_1<\cdots<b_s$ with successive ratios at least $10$, represent an integer $z\ge0$ greedily. In descending order take the quotient of the current remainder by $b_i$ as digit $i$, then retain the remainder modulo $b_i$. There may also be an unused final remainder.

Choose a random integer origin $U$ uniformly from $H$ consecutive integers, so that the finitely many arguments $U+d$ under consideration, including intermediate arguments $U+j$, all belong to $[0,2H)$ and are nonnegative. This is possible by increasing $H$ and choosing the first origin to cover the most negative argument. For any fixed relevant $d$, adding $b_i$ to $U+d$ changes just digit $i$, increasing it by one, with probability at least $1-2/9$, provided both arguments are included. Indeed the cells recording digits above $i$ are intervals of integers, with at most
$$
 \sum_{l>i}2H/b_l
$$
interior boundaries on $[0,2H)$. At step $l$ a parent interval of $m$ integers gains at most $m/b_l$ boundaries since all but its last child have length $b_l$. A boundary is crossed by at most $b_i$ choices of origin. Without such a crossing, the remainder before step $i$ increases by $b_i$, so all lower digits stay unchanged.

If $k_i$ themselves have ratios at least $10$, take them as denominations. For fixed $i<h$ compare $U+j+k_i$ and $U+j+k_h$ to $U+j$. With probability at least $5/9$ both additions change just their designated digit. Independently retain each digit by fair coins. Use $\mathcal P_i$ recording only the retained digits at indices at least $i$ of the translated labels. If $i$ is retained and $h$ omitted, the desired merger occurs. This gives probability at least $5/36$.

## Arbitrary fixed gap ratio

Choose $L$ with $\lambda^L\ge10$. For pairs $h-i\ge L$ choose independent fair bits on all indices and keep an index as a denomination precisely when its bit is one and every bit at positive distance less than $L$ from it is zero. Distinct kept indices have distance at least $L$, and any two indices at distance at least $L$ are both kept with probability at least $2^{-4L}$. Apply the greedy construction to this list, recording in partition $i$ the retained digits whose original indices are at least $i$. The same merger argument, with a factor $2^{-4L}$ in its probability, bounds all these terms.

For each $1\le r<L$, consider just $h=i+r$. Use denominations
$$
 b_i=k_{i+r}-k_i.
$$
On each residue class modulo a fixed $M$ with $(1-\lambda^{-1})\lambda^M\ge10$ these denominations grow by factors at least $10$. Indeed $b_{i+M}\ge(1-\lambda^{-1})k_{i+M+r}$ while $b_i\le k_{i+r}$. Apply the single-addition argument to each such list separately. For $e=d+b_i$ just digit $i$ differs with probability at least $7/9$. Record all digits whose original indices are at least the partition index. The desired merger follows. Summing over finitely many residue classes and offsets proves (1). $\square$

## Nonlinear displacements

Here is a version of the resulting estimate for actual positions. Let $A_0$ be a nonnegative integer, $l_i=A_0+k_i$, and let $y_i(x,t)$ be real $C^1$ functions on the unit square satisfying
$$
 |y_i-x|\le C 2^{-l_i}.
$$
Suppose for $i<h$ that the absolute Jacobian determinant of $(y_i,y_h)$ is at least $c 2^{-l_i}$ and the map has multiplicity at most $M$. For nonnegative measurable functions $V_d$ on the line one then has
$$
 \sum_{i<h,j\ge0}\iint_{[0,1]^2}
 V_{j+l_i}(y_i)V_{j+l_h}(y_h)\,dx\,dt
 \le C'\left\|\sum_{d\ge A_0} V_d\right\|_{L^2(\mathbb R)}^2
 \tag{2}
$$
where $C'$ depends only on $\lambda,C,c,M$ and $i,h$ start at one.

Take an integer $D\ge0$ with $2^D>6C$. At the spatial length $2^{D-l_i}$ one of three dyadic grids with origins $0,2^D/3,2\cdot2^D/3$ has a cell $I$ containing $[x-C2^{-l_i},x+C2^{-l_i}]$, since boundary sets are separated by one third of a cell. Use ordinary change of variables with multiplicity, valid by local invertibility and a countable decomposition into injective pieces. Writing $d=j+l_i$, $e=j+l_h$, the contribution associated to such a cell is bounded by
$$
 M c^{-1}2^{l_i}\int_I V_d\int_I V_e
 = M c^{-1}2^D \int_I (\mathbb E_i V_d)(\mathbb E_i V_e).
$$
Here $\mathbb E_i$ averages on this grid at level $l_i-D$. Sum by (1) with label weights $V_{A_0+d}$, $d\ge0$, in the equal-conditioning version. Conditional Jensen and the same energy argument apply to Lebesgue measure, or one may normalize on each cell of the coarsest grid and sum. This proves (2).

## A single host for all smooth motions at these depths

The following application extends the normalized-product method of [Martingale copies](MartingaleCopies.md) to this whole class of depth sequences and to nonlinear motions. For fixed depths $k_i$ put
$$
 w(d)=\big(1+\#\{i:k_i\le d\}\big)^\beta,\qquad \beta=1/4 .
$$

**Theorem 2.** Fix $\varepsilon>0$, $C\ge1$, $0<c\le1$ and $M\ge1$. There exist a compact $E\subset(0,1)$ of measure greater than $1-\varepsilon$ and a positive-measure $X\subset E$ with the following uniform property. For every sufficiently large $N$ set $A_0=k_N$. For **any** family of motions as in (2) additionally satisfying
$$
 c2^{-l_i}\le |\partial_t y_i|\le C2^{-l_i},
 \qquad |\partial_t^2 y_i|\le C2^{-l_i}
$$
with continuous indicated derivatives, a set of bases $x\in X$ of measure at least $|X|/2$ has a set of parameters $t\in[0,1]$ of Hausdorff dimension one such that every $y_i(x,t)$ lies in $E$. The motions may be chosen after $E$ and differently for each $N$. The set of successful bases may depend on the motions.

For example $y_i=x+2^{-A_0}(1+t)u_i$ is allowed for arbitrary signed $u_i$ with $a2^{-k_i}\le|u_i|\le b2^{-k_i}$ and uniform relative separation $|u_i-u_h|\ge a2^{-k_i}$ for $i<h$, using constants depending on $a,b$. Nonlinear choices include replacing $1+t$ by independent functions of $t$ with derivatives bounded away from zero, bounded first and second derivatives and bounded values, whenever the differences of the velocities satisfy the same separation. In this last case injectivity of the joint map follows from strict monotonicity of the difference of displacements. No common list of velocities, parameter dimension or eventual choice of signs needs to be specified to build the host.

### An analytic criterion

For the indicator $f$ of a compact $E\subset(0,1)$ define
$$
 V_d(y)=\sup_\phi\left|\int f(y+2^{-d}s)\phi(s)\,ds\right|,
$$
where $\phi$ has support in $[-2C,2C]$, integral zero and total variation at most one on the line. Each convolution is continuous, hence the supremum is measurable. Assume
$$
 \sum_{d\ge0}w(d)V_d\in L^2(\mathbb R).
 \tag{3}
$$
Write $h_i^j$ for the conditional average in $t$ of $f(y_i(x,t))$ on dyadic intervals of depth $j$, and $q_i=h_i^0$. Assume on $X$ that $q_i\ge1/2$ and
$$
 \prod_i\max(1,h_i^j/q_i)\le C_1 w(j)
 \tag{4}
$$
with a fixed constant. We verify below that a common host satisfies these assumptions.

On any depth-$j$ parent the difference of child averages is bounded by $C_2 V_{j+l_i}(y_i)$ at every parent position. Indeed change variables from $t'$ on the parent to $s=2^{j+l_i}(y_i(x,t')-y_i(x,t))$. The signed difference of the two normalized child densities has zero integral, support in $[-C,C]$, and bounded total variation depending only on $c,C$. Its absolute density on either half-image is $2^{1-l_i}/|\partial_t y_i(x,t')|$. This is bounded and as a function of $t'$ has bounded derivative; monotone substitution preserves its variation, and there are only the endpoint jumps.

For any finite list of initial rows put $P_j=\prod_i h_i^j/q_i$. On each parent in $t$ the integrated linear terms of $P_{j+1}-P_j$ vanish. Telescoping the product once, then each coefficient of a single increment again to its parent value, leaves one term per unordered pair of increments, multiplied by a product of remaining factors split between parent and child values. These factors contribute at most $C_1^2 w(j+1)^2$. The increment estimates and (2) applied with $w(d)V_d$ show that the sum over all nodes of the positive parts of parent mass minus total child mass, with masses $\int_I P_j\,dt$, integrated over $X$, is at most
$$
 C_3 \left\|\sum_{d\ge A_0} w(d)V_d\right\|_2^2 .
$$
This tends uniformly to zero by (3).

For clarity, a node of depth $j$ has capacity $\int_I P_j\,dt$. The maximal flow in the finite tree up to any depth is at least one minus the sum of the positive losses just estimated. Indeed the maximal mass through each node is the smaller of its capacity and the sum of its children's maxima, giving the bound by induction. For sufficiently large $N$, for each list length at least $|X|/2$ in measure of bases have total loss at most $1/2$. Their limsup over list lengths has measure at least $|X|/2$. At any such base take a diagonal limit of flows of mass $1/2$, using truncation depths equal to the list lengths. Each cylinder has mass at most $C_1 2^{-j}w(j)$. Any violating row at a limiting parameter makes all sufficiently fine cylinders containing it have zero capacity once that row is included, by continuity and closedness. Thus pushing forward the path measure gives dimension one for successful parameters since $w(j)=O((1+\log(2+j))^\beta)$.

### A host meeting the criterion

Set
$$
 d_n=\lfloor(k_n+k_{n+1})/2\rfloor,\quad
 L_n=B+\lceil2\log_2 n\rceil,\quad p_n=2^{-L_n}
$$
for a large integer $B$. Start sufficiently late at $n_0$ so $d_n+2L_n<k_{n+1}$ and all gaps $k_{n+1}-d_n$ grow at least geometrically in the sense of a lower bound by a fixed positive multiple of $\lambda^n$. From a compact interval inside $(0,1)$ of length greater than $1-\varepsilon/2$ remove
$$
 H_n=\{y: \{2^{d_n} y\}\in(0,p_n)\},\qquad n\ge n_0.
$$
The resulting compact $E$ has the required length when $n_0$ is large. The events use disjoint digit blocks on the unit interval. Take as $X$ a positive-length subset in a fixed interior subinterval of the starting interval avoiding the closed $2^{-(d_n+k_{n+1})/2}$-neighbourhoods of all $H_n$. This is possible since the added losses are $O(2^{-(k_{n+1}-d_n)/2})$, summable with arbitrarily small tails. Restrict $X$ further to a positive-length subset of density points of $E$ with uniform convergence of centred relative deficits to zero, by the density theorem and Egorov's theorem on dyadic radii. This guarantees $q_i\ge1/2$ for all large $N$ by the derivative lower bound and confinement to distance $C2^{-l_i}$.

We use the following discrepancy estimate. For the periodic indicator $F_m$ of avoiding all stripes starting at $m$, let $Q_m=\prod_{n\ge m}(1-p_n)$. Then
$$
 \left|\int_I(F_m-Q_m)\right|\le C_4 p_m 2^{-d_m}
 \tag{5}
$$
for any interval $I$ on the line. Telescope the product by replacing factors by their means starting at the finest end of a finite truncation. At index $n$ the coarser factors are constant on each aligned period of length $2^{-d_n}$. Thus only two incomplete periods can contribute, with cost at most $4p_n2^{-d_n}$. Sum the geometric bound and take limits. In particular the estimate against any compactly supported test of bounded variation is at most the same bound times its variation by integration by parts.

For $m=\max(i,N)$ the observation arc misses earlier stripes by the extra margins. Choose an integer $R$ so large that $\lambda^{-R}<(\lambda-1)/8$. For $|i-N|\ge R$ we have $d_m-l_i\ge c_0 k_m$ for some $c_0>0$ by the choice of midpoint and large $n_0$. In this case (5), applied to the pushforward of normalized volume on a depth-$j$ interval, yields
$$
 |h_i^j-Q_m|\le C_5 p_m 2^{j+l_i-d_m}.
$$
The density has variation at most $C_5 2^{j+l_i}$ by the same derivative calculation as above. Thus $-\log q_i\le C_6\,2^{-B}/m$ and $1-q_i$ is bounded below by a positive constant times $2^{-B}/m$ by the product formula. In particular the sum of the individual missing fractions diverges even at a fixed base. For $j\le c_0 k_m/2$ the excess of $h_i^j/q_i$ above one is bounded by $C_7 p_m 2^{-c_0 k_m/2}$, summably in $i$ uniformly in $N$. For larger $j$ just use $h_i^j\le1$. The rows needing this last bound have $k_i\le 2j/c_0$ and hence number at most $\#\{i:k_i\le j\}+O_\lambda(1)$. Summing $1/m\le 1/i$ over them and taking $B$ large gives (4), since the remaining $|i-N|<R$ rows contribute at most $2^{2R}$ to the product. All constants in these estimates may be chosen independently of $B$ by taking $n_0$ sufficiently large after $B$.

Finally check (3). For $d_n\le d<d_{n+1}$ split $f$ into the product of the initial interval indicator with the factors through $n$, and the tail $F_{n+1}$. Replacing the tail by its mean costs at most $O_C(p_{n+1}2^{d-d_{n+1}})$ in $V_d$ by (5). Indeed in the rescaled test support the coarser factors have a bounded total number of distinct jumps. Those from factors before $n$ align with the grid of mesh $2^{-d_n}$ in original coordinates, and the $n$th stripe adds at most two per period. The error is supported in a fixed bounded interval. Its weighted norms sum since $w(d)\le (1+n)^\beta$ in this range and $\sum_n n^\beta p_n<\infty$.

The test against the coarse product is bounded by the sum of its oscillations from individual factors. More explicitly subtract each factor's average on the test support by telescoping the product with the product of these averages, which integrates to zero against $\phi$. Use $\|\phi\|_\infty\le1$ and the fact that all factors and averages are in $[0,1]$. The initial interval contributes only within $O_C(2^{-d})$ of its endpoints, with summable weighted norms. For each earlier or current stripe $H_l$ and $s=d-d_l\ge0$, the resulting bound is at most
$$
 C_8\min(1,2^{s-L_l})
 \mathbf 1_{\{\operatorname{dist}_{\mathbb T}(2^{d_l}y,\{0,p_l\})
                  \le 2C\,2^{-s}\}} .
$$
Indeed the test support must meet a boundary and meets at most $4C+2$ periods in units of the stripe. Restrict these bounds to a fixed bounded interval containing all relevant $y$. It suffices to estimate on a unit period. Enlarge the displayed phase set to all dyadic cells of depth $s$ meeting it, of total length $O_C(2^{-s})$. For $0\le s\le2L_l$ the resulting sum over $s$, including weights, is a function of digits $d_l+1$ through $d_l+2L_l$ up to null endpoints. These functions are independent for different $l$. Their means are $O_C(l^\beta(1+L_l)2^{-L_l})$ and their norms in $L^2$ are $O_C(l^\beta 2^{-L_l/2})$, by summing the geometric bounds on either side of $s=L_l$. The means and squared norms are summable, giving convergence in $L^2$. For $s>2L_l$, sum individual weighted norms bounded by
$$
 O_C((1+l+s)^\beta 2^{-s/2}).
$$
These are summable over $l,s$ because $L_l\ge 2\log_2 l$. This proves (3) and the theorem. $\square$

The result gives hosts containing many copies even with nonlinear perturbations and with nonsummable missing fractions. The regularity tests (3) and (4) have not been shown for arbitrary positive-measure hosts.


## Arbitrarily large Hausdorff gauges

In fact one can prescribe any gauge $g$ with $g(r)/r\to\infty$ as $r\downarrow0$ and obtain infinite Hausdorff $g$-measure of the successful parameter sets in Theorem 2, still with divergent total missing fractions. We give the modifications since they allow the gauge to approach length arbitrarily slowly.

Replace $w(j)$ by the nondecreasing, divergent weight
$$
 W_*(j)=\min\left\{w(j),\
 \left(1+\inf_{0<r\le2^{-j}}g(r)/r\right)^{1/2}\right\}.
$$
Only monotonicity and the upper bound by $w$ were needed in the analytic criterion. The resulting path mass bound $C_1 2^{-j} W_*(j)$ is $o(g(r))$ on intervals of length $2^{-j-1}<r\le 2^{-j}$, after counting at most three cylinders. This implies infinite gauge measure.

Use stripes only at a sparse increasing sequence of indices $n_a$, $a\ge1$, chosen with
$$
 n_{a+1}\ge 2 n_a,\qquad
 W_*(\lfloor c_0 k_{n_a}/2\rfloor)\ge e^a,
$$
where $c_0$ is the gap constant in the proof. At these indices set $L_n=B+\lceil\log_2 n\rceil$, $p_n=2^{-L_n}$, setting $p_n=0$ at all unused indices and ignoring their factors. Start sufficiently late. All summability estimates for (3) hold by sparsity. In particular the series of means costs at most a constant times $\sum_a n_a^{\beta-1}(1+\log n_a)$ and the series of variances at most a constant times $\sum_a n_a^{2\beta-1}$. In (5) use the first active index at or beyond $m$ instead of $m$ in the right side. For the tail error in (3), sum the same geometric bound over all depths up to the next active stripe at once, using $W_*(d)\le (1+n_a)^\beta$ at every depth before $d_{n_a}$.

For $|i-N|\ge R$ put $m=\max(i,N)$ as before. The bound on $-\log q_i$ now has the form $C_9 \sum_{n\ge m}p_n$ by (5), and $1-q_i$ is comparable to this sum. In particular the total of the latter deficits diverges since $\sum_n n p_n=\infty$. For $j\le c_0 k_m/2$ the excess estimates remain summable, with $p_m$ in their upper bounds replaced if needed by $1$. For larger $j$ the logarithm of the contribution to (4) is bounded by
$$
 C_9 \sum_a p_{n_a}\min(n_a,J),\qquad
 J=\#\{i:k_i\le 2j/c_0\}.
$$
By geometric growth this is at most $C_9 2^{-B}(2+\#\{a:n_a\le J\})$. For every index counted, $e^a\le W_*(j)$ by construction. Increasing $B$ now gives (4) with the desired weight. The finitely many exceptional rows at each $N$ are handled as before.

The resulting parameter set in the $(x,t)$ plane has Hausdorff dimension two. Indeed a cover by balls of diameters $r_i$ induces on each vertical line a cover by intervals of length at most $r_i$ for those balls meeting the line. For any $0<s<1$, integrating the resulting sum of $s$th powers in $x$ costs at most $\sum_i r_i^{s+1}$. Along covers of mesh tending to zero, the slice sums tend to infinity on the positive-measure set of successful bases. Fatou's lemma gives the lower bound $1+s$ for the planar dimension.
