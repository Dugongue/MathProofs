# Which block ranks occur at the fractional Haemers optimum?

All matrices are over $\mathbb Q$. Write $h(G)$ for the fractional Haemers bound of a nonempty finite simple graph. A fitting matrix of block size $m$ has diagonal blocks $I_m$ and zero blocks on distinct nonadjacent pairs. The bound is the infimum of $\operatorname{rank}(M)/m$. We call a sequence asymptotically optimal if these ratios tend to $h(G)$.

Fix the [universal graph](Universal.md) $U$, put $b=1/h(U)$, and let $D$ be its strict rational lower cut. A closed subset of a cube is effectively closed relative to $D$ if an algorithm with membership queries to $D$ lists rational open boxes covering exactly the relative complement. The degree of $D$ is precisely that of uniform approximation of $h$. Indeed a cut gives the value by bisection, and for irrational $b$ approximations suffice for comparisons. In the rational case the cut is computable by hardwiring $b$. We do not require a rationality test.

**Theorem.** The following classes of subsets of $[0,1]^a$ coincide for every $a\ge1$.

1. The nonempty convex sets effectively closed relative to $D$.
2. The sets of simultaneous limits of $\operatorname{rank}(M_{u_i v_i})/m$, $1\le i\le a$, along asymptotically optimal fitting matrices of a finite graph, using designated individual off-diagonal blocks.

In the realization from 1 to 2 all the observed blocks can be chosen on disjoint vertex pairs. The graph can have value $N-b$ for an integer $N$. The claim concerns the entire limit set, with no further slice or optimization. In particular the numbers occurring as the **largest limiting rank fraction of one block** are exactly the right-c.e. reals in $[0,1]$ relative to $D$.

## The upper bound on possible limit sets

Take the closure of the joint profile consisting of normalized total rank and all the observed normalized block ranks, before imposing optimality. It is compact by boundedness and convex by direct sums and repetition. Every rational support value is computable relative to $D$. To see this, clear denominators, and write a minimum of a signed sum of ranks as an infimum of a sum with positive multiplicities up to a known translation. For a negative occurrence of the rank of a square matrix $A$ of order $r m$, use
$$
 -\operatorname{rank}A=\min_X\operatorname{rank}(I-XA)-rm .
$$
The lower bound follows by subadditivity, and equality by inverting on a complement of the kernel. Take independent $X$ for each such occurrence. The free fitting blocks and the entries in the arrays $X$ are arbitrary matrices of order $m$. The resulting sum is the rank of a polynomial block diagonal array. Linearize by Schur complements and use the [pencil equivalence](Models.md) to obtain the infimum after dividing by $m$.

Strict rational separation therefore enumerates the complement in a bounding box relative to $D$. Intersect with the hyperplane where the first coordinate is $h(G)$ and project to the remaining coordinates. This still gives an effectively closed set relative to $D$: to exclude a closed rational box in the projection, wait for a finite cover of its full compact preimage in the bounding box by enumerated complementary boxes. All excluded points are covered by interiors of such tests. The result is exactly the required limit set by the definition of closure, and is nonempty by compactness.

## Removing the oracle from a convex set description

Let $K$ be a set in class 1. There is an ordinary effectively closed convex set $C$ in the cube of coordinates $(x,z,y)$, $y\in[0,1]^a$, satisfying
$$
 z\ge x^2,\qquad \{y:(b,b^2,y)\in C\}=K.
$$

For irrational $b$, simulate all finite oracle answer transcripts of the complement enumeration for $K$. For an output box delete its product with the open interval of $x$ satisfying the transcript strictly (a positive answer at $q$ requires $x>q$, a negative answer $x<q$), leaving $z$ free. This gives exactly the prescribed exclusions at $x=b$. For rational $b$ simply use the ordinary complement enumeration, ignoring $x$. In either case first take the remaining compact set on $z=x^2$, then take its convex hull. This is effectively closed. Indeed strict containment of the initial compact set in any rational open half-space can be recognized by a finite cover test with the complement, and strict separating half-spaces suffice for all points outside the compact convex hull. Compactness of the hull follows by finite-dimensional Carathéodory. Equality in the quadratic inequality requires all components of a convex combination to have the same $x$, proving the fiber assertion by convexity of $K$.

## Optimal packing with the prescribed data

A packing of a conflict graph assigns idempotents on a common space, annihilating one another in both orders on every edge. Its rates are ranks divided by dimension. We now obtain a graph with maximum rate sum in the closure equal to $P+b$ for an integer $P$, such that the projection of that maximizing face to specified rates is exactly $K$.

Use [Chen, Corollary 8](https://arxiv.org/abs/2612.24922) for $C$. It supplies a finite list of subspaces with homogeneous integer rank equations on their sums, including designated ranks whose vector, multiplied by a fixed positive integer and normalized by total span, ranges over $C$ in the closed rank cone with the equations imposed. In particular each point has approximating finite arrangements satisfying the equations up to negligible relative error. This follows by rationally approximating the coefficients of finite conic sums and taking direct sums. The converse follows by compactness of the normalized rank body.

Here and below equations on signs include their reversals. Use the four equal corners and subspace-sum encoding from [Section 3 of the planar proof](Offsets.md), placing the subspaces in the first corner $e$ and requiring the total-span event to be $e$. Impose the prescribed rank equations by the rectangular comparisons there. For each coordinate take a fresh event in $e$ and impose that its rank equals the indicated multiple of the designated rank. Write $X,Z,Y_i$ for the resulting events. Thus for dimension $m$ and negligible relative error, the limit points of their ranks divided by $m/4$ belong to $C$. Conversely for an approximating arrangement choose the new events as coordinate projections of the required ranks clipped to the corner size, which costs negligible relative error. The section just cited proves both the rank comparisons and their reversed realizations.

In the first corner impose the upper endpoint systems for $1/h(U)$ and $1/h(U\boxtimes U)$ with readouts $X,Z$. Here $\boxtimes$ denotes strong product, so the endpoints are $b,b^2$ by [Bukh and Cox](https://arxiv.org/abs/1802.00476). For clarity use the elementary graph systems of [Upper endpoints](Control.md). Each vertex event in $e$ is a conjugate of the readout by two signs on $e$ and conflicts hold on distinct nonedges. Encode each corner sign as the restriction of an ambient sign commuting with $e$, by multiplication by $e$ on both sides. At maximum residual rank $\eta$ the compressed signs have square error $O(\eta)$ and can be repaired there at that cost by keeping them on the kernel of their square defect and using identity on a complement. The elementary endpoint estimate gives
$$
 \operatorname{rank}X\le b m/4+O(\eta),\qquad
 \operatorname{rank}Z\le b^2 m/4+O(\eta).
$$

For every $y\in K$ the joint ranks $(b,b^2,y)$ are attainable in the limit. Use independent near-optimal packings for the two graphs, with dimensions matched to the arrangements by repetitions to common multiples. Readouts can be made coordinate by conjugation. Their ranks match the required ranks to negligible relative error, so use those very readouts as $X,Z$ in the rank comparisons. The other graph generators are independent of the subspace variables, and the rank comparison entries still have the transposed reversals required there. Conversely every limiting solution with $x=b$ has $z=b^2$ by the two inequalities for $z$, hence $y\in K$.

For each $Y_i$ introduce an ambient event $R_i$ equal to the sum of its four copies transferred by the corner swaps (identity for the first corner). Its rank is $4\operatorname{rank}Y_i+O(\eta)$ by the corner supports and pairwise annihilation up to $O(\eta)$, using the addition and projection maps as in the planar argument.

Apply the partition construction of the [appendix](Appendix.md). Give each label weight $K_0$ times its partition multiplicity and add four to the positive part of $X$. For $p$ partitions and total deficit $\Delta$ the weighted rank sum is at most
$$
 K_0 p m + b m - (K_0-C_0)\Delta
$$
for a fixed $C_0$ by the endpoint estimate and finite penalty argument. Take an integer $K_0>C_0$. The preceding models and the repair in the appendix attain the bound asymptotically with negligible relative deficit. Every asymptotically maximizing sequence must have negligible relative deficit and $x\to b$. Replace integer weights by independent copies with all conflicts between conflicting classes. Selecting maximum-rank representatives can only increase the objective, so on a maximizing sequence each copy differs in rank from the maximum by $o(m)$. Consequently $P=K_0 p$ works and choosing one copy of each positive $R_i$ gives the desired projection.

## Reading optimal packings in individual blocks

Here is a general observation about the layer construction, independent of the oracle argument. Let $H$ be any conflict graph on $n$ vertices with supremal rate sum $\sigma$. Use $L=2n$ layers in the construction of the [appendix](Appendix.md). Thus the graph $G$ is the complement of the following conflict graph. There are $L$ pairwise conflicting anchors, and each layer induces $H$ and conflicts with all anchors except its own. Across distinct layers vertices conflict precisely when their first indices differ.

We have $h(G)=L+n-\sigma$. The private-space construction in the appendix works unchanged with $L$ anchors. For the other direction factor any fitting matrix of block size $m$ through dimension $Lm+f$ equal to its rank. The anchor idempotents split off $L$ copies of dimension $m$, leaving a common remainder $W$ of dimension $f$. Write $U_{il}$ for the block column into the factor space and $V_{il}$ for the row test at index $i$ of layer $l$. They use only their own anchor and $W$. Write $U^W,V^W$ for their components through $W$.

For any group $A$ of $n$ layers, let $U_A^W$ collect the block columns and $V_A^W$ the block rows. The row elimination argument of the appendix applied just to these layers yields
$$
 \operatorname{rank}(V_A^W U_A^W)\ge(n-\sigma)m .
$$
Indeed the input and row restrictions cost in total at most $n$ times the rank of this matrix, and each layer must lose at least $(n-\sigma)m$ to give an anchor packing. This proves the asserted formula and shows that in any asymptotically optimal sequence the displayed rank is $f-o(m)$.

Split into two disjoint groups $A,B$ of $n$ layers each, with fixed $l\in A,h\in B$. The rectangular matrix $V_A^W U_B^W$ is block diagonal by first index, with blocks $D_i$, and has rank $f-o(m)$ by the preceding estimate for both groups and the rank inequality for a product. Set $d_i=\operatorname{rank} D_i$. The rank of $V_{il}^W$ is at most $d_i+o(m)$ since $U_B^W$ has corank $o(m)$ in $W$. Likewise $\operatorname{rank}U_{ih}^W\le d_i+o(m)$.

In layer $h$ restrict each block input to $\ker U_{ih}^W$. The retained inputs lie entirely in the anchor, so matching row tests give an exact packing of $H$ of ranks $m-\operatorname{rank}U_{ih}^W$. Thus the ranks lost sum to at least $(n-\sigma)m=f-o(m)$. Since $\sum d_i\le f$, each loss equals $d_i+o(m)$. The same argument restricting row tests in layer $l$ gives $\operatorname{rank}V_{il}^W=d_i+o(m)$. Therefore the individual block
$$
 M_{(i,l),(i,h)}=V_{il}^W U_{ih}^W
$$
has rank $d_i+o(m)$. Indeed the selected block row and block column inside $D_i$ each have rank $d_i+o(m)$ by the near-full ranks of $U_B^W,V_A^W$. Their intersection has rank at least the sum of those two ranks minus $d_i$, by factoring $D_i$ through dimension $d_i$.

The simultaneous limits of these blocks are consequently the coordinatewise complements of limiting optimal packing rates. Conversely the private-space construction realizes every such complement since the cross-layer pairing at equal index has rank exactly the private dimension. Apply this result to the preceding packing graph, choosing the **negative** binary parts of the $R_i$ as indices. Their rates tend to the complements of the prescribed data because the partition deficits vanish relatively. This proves the theorem with $N=L+n-P$.

Finally projections of compact sets effectively closed relative to $D$ have maxima right-c.e. relative to $D$ by the finite cover test. Every such number $x$ in the unit interval occurs by taking $K=[0,x]$. The theorem makes no assertion that $D$ is noncomputable.

## A two-block comparison equivalent to planar closedness

There is a **single graph** and a fixed pair of its off-diagonal blocks such that the following problem in $e\in\mathbb N$ is $\Sigma^0_2(D)$-complete under ordinary computable many-one reductions. Write $(x,y)$ for the two limiting rank fractions. For a computable sequence of dyadic thresholds $a_e$, ask whether
$$
 \max(ex+y)>a_e .
$$
In particular this problem and [two-row closedness](Planar.md) reduce to one another. The upper bound follows for any graph by the effective closedness proved above. Indeed the strict test is existence of a positive rational margin for which intersection with the corresponding closed half-space is nonempty. For a fixed margin emptiness is enumerable in $D$.

For the lower bound let $W_j^D$ enumerate all oracle-enumerable sets. Put
$$
 r_j=2^{-|W_j^D|},\qquad 2^{-\infty}=0 .
$$
These are uniformly right-c.e. relative to $D$. Take $x_0=0$, $x_{j+1}=x_j+d_j$ for $d_j=2^{-j-3}$, and set
$$
 y_j=\tfrac12-\sum_{l<j}(l+\tfrac12)d_l .
$$
The limiting point is $(1/4,1/8)$. Take the convex hull of this point together with all segments
$$
 \{x_j\}\times[y_j,y_j+(d_j/8)r_j].
$$
This is a nonempty compact convex subset of the unit square effectively closed relative to $D$. Indeed the segments before taking convex hull have upper approximations by closed rational intervals relative to $D$, and their tail lies within an effectively shrinking box about the limiting point. Strict half-space tests then give the same assertion for the hull.

Set $a_e=ex_e+y_e$. The successive differences of $ex_j+y_j$ equal $(e-j-1/2)d_j$. The unique highest base point is at $j=e$, and every other base point loses at least $d_j/2$ by the first step toward the maximum. The limiting point also falls strictly below the maximum. Thus even after the bonuses
$$
 \max(ex+y)=a_e+(d_e/8)r_e.
$$
Apply the theorem to these two coordinates. The strict test says exactly that $W_e^D$ is finite, a complete predicate as explained in the planar proof. In this example every individual maximum is dyadic, even though the strict comparison problem has the stated complexity.


