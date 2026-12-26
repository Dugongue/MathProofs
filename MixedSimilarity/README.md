# Polynomial images of sums of d + 1 infinite sets

## Results

**Theorem 1.** Given $d\ge1$, infinite $A_0,\ldots,A_d\subset\mathbb R$ and $\eta>0$, there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that
$$
 P(A_0+\cdots+A_d)\not\subseteq E
$$
simultaneously for **every** nonconstant real polynomial of degree at most $d$. If all summands have finite accumulation points, one can also take a closed 1-periodic avoiding set of measure greater than $1-\eta$ in every unit interval.

The same sets work after independent bi-Lipschitz changes of variables on the summands, with no prescribed distortion bound. For example, three arbitrary infinite sets suffice for every quadratic and linear polynomial. The summands may coincide.

Compare [Burgin, Gao and Yip, Theorem 1.5](https://arxiv.org/abs/2611.19824), which uses $d+2$ infinite summands. We use the reverse ordering of frequency corrections in [Ganz, The two-summand case of the Erdős similarity conjecture with independent dilations](https://hexagonmath.org/abs/2612.05234v1). The additional ingredient is a phase array that survives every sum of functions each missing a coordinate. We need no bound on the complexity of the phases contributed by lower interactions.

Here is a more general local statement. A monomial has support the set of variables appearing with positive exponent. Ignore the constant monomial.

**Theorem 2.** Fix finitely many positive reference sequences $a_{j,n}\to0$. One closed 1-periodic set of measure greater than $1-\eta$ per period has the following property. Choose real sequences $x_{j,n}$ with
$$
 M^{-1}a_{j,n}\le |x_{j,n}|\le M a_{j,n}
$$
eventually, for some finite $M\ge1$. Choose any real analytic germ $F$ at the origin whose Taylor supports include a maximal support $S$ and a nonempty support $R$ disjoint from $S$. Then for every sufficiently late cutoff there is a tuple of indices beyond that cutoff whose image under $F$ lies outside the set. Indices in different coordinates are independent choices.

The sequences, signs, distortion and germ may all be chosen after the avoiding set. For instance the hypothesis covers $xy+zw$ and arbitrary analytic perturbations whose supports preserve the stated condition. It does not require a nonconstant restriction to any individual axis.

We give informal proofs. The Erdős similarity problem for an arbitrary single infinite set remains open in this work.

## A phase array insensitive to lower interactions

Write $\|t\|$ for distance to the nearest integer. Fix $0<p<1/16$ and $h\ge1$. There are $N$ and phases $\theta_J$, $J\in[N]^h$, such that for every choice of functions $g_j$ of all the indices except $J_j$,
$$
 \left\|\theta_J+\sum_{j=1}^h g_j(J_{\widehat j})\right\|\le p/4
$$
holds on at least $pN^h/8$ entries. For $h=1$ the function is constant.

Indeed take independent uniform phases and round each nuisance value modulo one to a grid with $\lceil 8h/p\rceil$ points. For fixed rounded values the number of hits within $p/8$ has mean $pN^h/4$. The probability of fewer than half that many is at most $\exp(-pN^h/32)$ by the binomial lower tail bound. There are at most $\lceil 8h/p\rceil^{hN^{h-1}}$ rounded systems, so a union bound works for large $N$. Undoing the rounding costs at most $p/8$.

## Finite frequency choices

Fix $L\ge2$, the array above, and $K=N^h$. Choose an integer $C>100L/p$ and $0<\rho<p/(100L)$. Suppose positive scales $d_J$ decrease by a factor at most $\rho$ in some ordering of the entries. For every vector $b\in\{0,\ldots,2C-1\}^K$ form
$$
 B_b=\sum_J b_J/(C d_J).
$$
For arbitrary $A\in\mathbb R$ and arbitrary signed values $d_J\le |T_J|\le Ld_J$ there is a label $b$ with
$$
 \|(A+B_b)T_J-\theta_J\|<p/8\quad\text{for all }J.
$$
Choose the digits from smallest scale to largest. At entry $J$ the available step has magnitude in $[1/C,L/C]$ and the range spans more than a period, so the current residual can be made at most $L/C$. All subsequently chosen larger scales change this entry by at most $2L\rho/(1-\rho)$. This argument uses only that $A$ is common to the array.


## A finite periodic obstruction

Enumerate the labels by $i=1,\ldots,m$, $m=(2C)^K$, reserving 0 for no correction. Choose $D$ so large that $(1-(8L)^{-m})^D<p$. Use $D$ stages, each with $m$ row scales $u_{s,i}$, written $u_1,\ldots,u_{Dm}$ in stage order. Choose them with
$$
 Lu_1<p/10,\qquad u_{n+1}<p u_n/(1000LDm)
$$
and append one extra positive scale $u_{Dm+1}$ satisfying the same ratio bound.

Each stage $s$ has its own column scales $d_{s,J}$ as above. Write $B_{s,i}$ for the corresponding frequency choices and $B_{s,0}=0$. Require
$$
 L\max_J d_{s,J}\sum_{\ell>s}\max_i B_{\ell,i}<p/8 .
$$
This can be arranged by choosing the stages in reverse order when the column scales can be made arbitrarily small.

Consider real configurations with anchor $x$, row centers $w_{s,i}$ and entries $y_{s,i,J}$ satisfying
$$
 u_{s,i}\le |w_{s,i}-x|\le L u_{s,i},\qquad
 |y_{s,i,J}-w_{s,i}|\le u_{Dm+1}.
$$
At each stage suppose there is a single array $T_{s,J}$, common to all its rows, satisfying
$$
 d_{s,J}\le |T_{s,J}|\le Ld_{s,J},\qquad
 y_{s,i,J}=T_{s,J}+\sum_{j=1}^h f_{s,i,j}(J_{\widehat j}).
$$
All functions in the sum may be arbitrary and different in every row. We will exclude all these configurations at cost less than $6p$ per period. Even if fewer than $pK/8$ entries per row are omitted, the conclusion holds with the anchor and row centers retained.

Work on representatives in $[0,1)$, first discarding the strips of width $p$ at the two ends. For each position $n$ take an independently uniformly shifted periodic union $M_n$ of half-open intervals of length $u_n/2$ and period $4Lu_n$ on the line. Use its restriction to the unit interval. At stage $s$ give a point $z$ label $I_s(z)$ equal to the first $i$ whose mask does not contain it, or zero if every mask contains it. At fixed $z$ the probability of zero is $(8L)^{-m}$ independently across stages. By averaging, fix masks for which points never receiving zero have measure less than $p$. Discard those points.

Also discard the points within $2Lu_{n+1}$ of any endpoint of the original mask $M_n$ for every position $n$. The total cost is less than $p$ by the ratio bounds, since at most $10/u_n$ such endpoints have neighborhoods meeting the interval. Finally put
$$
 B(z)=\sum_s B_{s,I_s(z)}
$$
and discard the points with $\|B(z)z+\gamma\|\le p/2$. Some common $\gamma$ costs at most $p$ by averaging on the circle. Take a compact subset of the remainder losing less than $p$ further measure, and extend it with period one. This set is closed and its measure per period exceeds $1-6p$.

Suppose a configuration survives. All points have the same integer part as the anchor by the strip removal and displacement bounds. Subtract that integer everywhere, absorbing it into a function missing a column index. Take any stage $s$ with $I_s(x)=0$. At the position $n$ for row $i$, the displacement from the anchor cannot change any earlier mask membership because $x$ survived the endpoint deletion. At position $n$ it takes $w_{s,i}$ out of the mask, being larger than the interval length and smaller than the intervening gap. Thus
$$
 I_\ell(w_{s,i})=I_\ell(x)\quad(\ell<s),\qquad I_s(w_{s,i})=i.
$$
All entries in the row have exactly the labels of its center, by the endpoint margin at the center. In particular their frequency is
$$
 B_i'=A+B_{s,i}+R_i,\qquad A=\sum_{\ell<s}B_{\ell,I_\ell(x)},\qquad
 0\le R_i\le\sum_{\ell>s}\max_j B_{\ell,j}.
$$
Choose $i$ by the finite frequency lemma for this $A$ and $T_s$. By reverse ordering, $\|B_i'T_{s,J}-\theta_J\|<p/4$ for every $J$. All other terms of $B_i'y_{s,i,J}+\gamma$ are functions missing at least one column index. The phase array therefore puts at least $pK/8$ entries in the final discarded arc. At least one is present, a contradiction.

## Selecting analytic scales

We detail the uniformity needed when the germ and the individual sequences are unknown. For a nonzero analytic series $G$ vanishing at zero in $k$ variables, choose its least exponent $\nu$ in lexicographic order reading coordinates $k,k-1,\ldots,1$. Then
$$
 G(z)=c z^\nu+\sum_{j=1}^k z_j^{\nu_j+1}
                 \left(\prod_{\ell>j}z_\ell^{\nu_\ell}\right)H_j(z),\qquad c\ne0 .
$$
Group all other monomials by the first differing coordinate in this order. Absolute convergence on a smaller box makes the factored series bounded there.

Suppose $|c|$ has fixed positive lower and finite upper bounds, the $H_j$ have a common bound, and the box and $M$ are fixed. Select finite lists of reference magnitudes on successive axes $1,\ldots,k$, within the box even after distortion. Make the largest magnitude on axis $j$ sufficiently small relative to the product of the previous minima raised to their respective exponents. Indeed the ratio of the $j$th error to $|c z^\nu|$ is bounded by
$$
 \frac{\sup|H_j|}{|c|}\,
 \frac{|z_j|}{\prod_{\ell<j}|z_\ell|^{\nu_\ell}},
$$
which can be made less than $1/(2k)$ for every allowed distortion. Thus $|G|$ lies between two fixed positive constants times the reference monomial. When every $\nu_j>0$, its values on the reference grid can also be made $\rho$-separated in decreasing order. For each successive axis make the ratio of successive powers at most $\rho$ times the ratio of the previous smallest to largest product. This separates whole copies of the previous list and preserves all internal separations. All choices use only the bounds and the reference sequences.


### Proof of Theorem 2

Freeze all axes outside $R\cup S$ at zero. This is legitimate for a proposed containment in a closed set by passing to limits in the frozen axes. Denote the remaining coordinates by $u$ on $R$ and $v$ on $S$, with $h=|S|$. Two series matter:
$$
 G(u)=F(u,0)-F(0,0),\qquad
 T(v)=\text{sum of all terms involving every coordinate of } S .
$$
The first is nonzero by the choice of $R$. The second is nonzero and independent of $u$ by maximality of $S$. Every exponent of its leading monomial is positive. Group the remaining terms of $F$ by a missing column coordinate. This gives exactly the array decomposition required above.

Fix bounds as in the scale selection for both series, a common bound on the first derivatives of $F$ on the smaller box, and a lower cutoff on all indices. Choose $L$ large enough to cover both ratios of comparison constants. Use the finite obstruction with these $h,L,p$. Choose one tuple of row indices per position, successively, by applying the scale selection to $G$ with singleton lists. Use its lower comparison constant times the reference monomial as $u_n$. Since the exponent is nonzero these numbers can be made as small as required, including on axes where the exponent vanishes by taking all the coordinates small. Append the extra scale.

Now choose $N$ indices on each column axis at each stage in reverse stage order. Use the lower comparison constant for $T$ times each reference product as $d_{s,J}$. The separation and reverse bounds follow from scale selection. Make all column inputs small enough that $|F(u,v)-F(u,0)|\le u_{Dm+1}$ by the derivative bound. The anchor, centers and entries are respectively $F(0,0)$, $F(u,0)$ and $F(u,v)$. Zeros are available by closure if all actual tail tuples lie in the proposed closed set. The finite obstruction contradicts this containment.

Only countably many choices of data are needed. Use the supports, leading exponents, integer upper bounds for distortion, derivatives, coefficients, reciprocal nonzero leading coefficients and factored remainders, rational box radii, and all integer cutoffs. Retain one closed periodic set for each choice with the sum of all $6p$ less than $\eta$. Their intersection has the asserted measure and gives the conclusion for all sufficiently late cutoffs. In particular each germ is used only inside a box of convergence.

### Proof of Theorem 1

If some summand is unbounded, it stays unbounded under every bi-Lipschitz change and fixing the other summands gives an unbounded polynomial image. The compact assertion follows immediately in this case. Whenever every summand has a finite accumulation point, select distinct points tending to such a point on each axis, avoiding the limit itself. Take their distances to the limit as reference sequences. Each changed sequence converges by the Lipschitz bound and its signed differences from its new limit satisfy the required two-sided estimates by passage to the limit.

Let $b$ be the sum of the new limits and let $e$ be the actual degree of the polynomial. The germ $F(z)=P(b+\sum_{j=0}^d z_j)$ contains a monomial on every $e$-element support, with coefficient $e!$ times the leading coefficient. These supports are maximal, and there is a nonconstant pure power on a remaining axis since $e\le d$. Apply Theorem 2. Restricting the closed periodic set to $[0,1]$ gives the compact assertion as well. Every bounded infinite real set has a finite accumulation point, completing all cases. $\square$
