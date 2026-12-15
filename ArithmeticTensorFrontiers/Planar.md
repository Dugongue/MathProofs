# No planar threshold separation for the coloring tensors

*Mathematical proofs for review. No priority or formal verification claim.*

## 1. The question and answer

Consider a placed three-tensor with sites $X,Y,Z$, dimensions $N,N,r$ and a proposed threshold of $r$ simple terms. Put

$$
u=|X-Y|,\qquad W=(|X-Z|+|Y-Z|+u)/2 .
$$

Here $W$ is half the perimeter, using the length for a segment and zero for a point. Can a planar spectral functional $H$ prove that more than $r$ terms are needed by the strict inequality $H(T)>W\log r$?

**Theorem 1.** For every such tensor and placement,

$$
H(T)\ \le\ W\log r-u\left(\log r-\sqrt{2}\log N\right).
$$

Consequently the strict inequality is impossible if $r\ge N^{\sqrt{2}}$. For the coloring construction it is impossible even on every negative instance. The result holds also for finite-place local values on integral tensors. Section 4 determines the exact best dimension-only bound obtainable with one auxiliary point, in any tensor order.

We assume only the following standard properties of compatible placed functionals. Values add on products, a wire of dimension $d$ costs its length times $\log d$, and separate linear maps at each site cannot increase the value. For the local version at a finite place require only integral maps. The systems allow arbitrary auxiliary sites and insertion and deletion of one-dimensional factors. A wire means $\sum_{j=1}^d e_j\otimes e_j$. At coincident sites the same array can be produced locally at cost zero. These rules appear in [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) and [Simultaneous adelic comparison and arithmetic tensor geometry, §1](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf). A system with the planar diagonal law prices the shared $r$-symbol label at $W\log r$. An exact $r$-term expression is a restriction of this label, justifying the proposed test for ordinary rank. An argument about border rank would generally need additional justification for taking limits. On the coloring family the positive instances already have exact expressions.

## 2. An auxiliary site

For a tensor with legs of dimensions $d_i$ at $x_i$ and any point $P$, use one wire from $P$ to each $x_i$. At $P$ contract the joint index against the coefficient array of the desired tensor. This is a single allowed local map, integral if the coefficients are integral. All legs at the same site may be grouped, and a leg located at $P$ can be output directly. Consequently

$$
H(T)\le \sum_i (\log d_i)|x_i-P|.
$$

The same proof works at finite places. The argument places no restriction on the cost of computing the coefficients of the local map.

For three sites, let $M$ be the midpoint of $XY$. Travel from $M$ toward $Z$ by $\min(u/2,|M-Z|)$ to obtain $P$, using $P=M$ if $Z=M$. By the parallelogram identity,

$$
|P-X|^2+|P-Y|^2=2|P-M|^2+u^2/2\le u^2 .
$$

Also $|M-Z|\le(|X-Z|+|Y-Z|)/2$ by convexity. Since $W\ge u$, this gives $|P-Z|\le W-u$. Thus for arbitrary nonnegative weights $a,b,c$,

$$
a|P-X|+b|P-Y|+c|P-Z|
\le u\sqrt{a^2+b^2}+(W-u)c.
$$

Take $a=b=\log N$, $c=\log r$ to obtain Theorem 1. These pointwise bounds also hold for a supremum over compatible systems.

## 3. Application to border-rank hardness

Use the selector graph of [D. Ganz, Complex Tensor Border Rank Is NP-Hard, Chapters 3–5](https://hexagonmath.org/pdf/2612.02001v1). For a graph on $m\ge1$ vertices with $g$ edges take two copies. At each vertex there are three genuine colors and a dummy. Distinct parts in one copy are completely joined except for identical genuine colors on adjacent vertices. Join the copies completely. Each of two selectors is adjacent to all ordinary symbols except dummies in its own copy. The selectors form one more part, and there are no edges within a part. There are $a=8m+2$ vertices, $k=2m+1$ parts and

$$
E=2(16\binom m2-3g)+16m^2+14m=32m^2-2m-6g
$$

compatible pairs. The symmetric pencil has side $N=a+1$. Its parameters are the $E$ edge variables, the $a-k+1$ coordinates of a vector whose sums over the parts agree, and optionally an independent corner entry. We include both versions, with the corner determined or free. Thus

$$
r\ge E+a-k+1=32m^2+4m+2-6g\ge29m^2+7m+2.
$$

In fact $r>N^{3/2}$ because

$$
(29m^2+7m+2)^2-(8m+3)^3
=841m^4-106m^3-411m^2-188m-23\ge113m^4.
$$

Theorem 1 gives a strict shortfall of at least $(3/2-\sqrt2)u\log N$ when $X\ne Y$. When $X=Y$, the third flattening of the construction has rank $r$, so the geometric value then equals $W\log r$ by reduction to an identity matrix. This endpoint shows that no positive placement-independent shortfall is possible. Neither the count of full cliques nor the existence of a coloring was used.

The conclusion concerns the raw tensor with its three intact legs. It covers every invertible change of bases at fixed dimensions in the geometric case, and every integral array of these dimensions in the finite-place case. It also survives taking products of independently placed copies. Indeed the widths of their individual triangles are bounded by the half-perimeter of the joint convex hull, by monotonicity of planar perimeter under inclusion. To see monotonicity, the total variation of a convex polygon boundary projected onto any line is twice its projected width. Integrating over directions gives a fixed positive multiple of perimeter by summing over edges. Therefore a product of $n$ copies has value at most the joint width times $\log(r^n)$, even if the placements differ.

The test ruled out here is a comparison against the full diagonal threshold. This leaves open whether two exact values below threshold can differ in a way that distinguishes the answers. Passing to the equations of the slice space, splitting a mode into separately located factors, or permitting archimedean maps with charged operator norms changes the problem.

## 4. Exact optimization of the single auxiliary site bound

We prove a geometric result independent of tensor theory. Let $w_1,\ldots,w_n$ be positive weights with $n\ge2$. Write $W(x)$ for the half-perimeter of the convex hull of a planar list $x=(x_1,\ldots,x_n)$, using the conventions of §1. Define

$$
F(x)=\min_{P\in\mathbb R^2}\sum_i w_i|x_i-P|,
\qquad K(w)=\sup_{W(x)>0}\frac{F(x)}{W(x)}.
$$

The minimum exists by continuity and growth at infinity. The tensor application takes $w_i=\log d_i$, omitting trivial dimensions.

For three nonnegative capacities sorted as $a\le b\le c$, define

$$
D(a,b,c)=
\begin{cases}
a+b & c\ge a+b,\\
c & c<a+b,\ c^2\ge a^2+b^2,\\
abc/(2\Delta) & c^2<a^2+b^2 ,
\end{cases}
$$

where $\Delta$ is the area of the triangle with sides $a,b,c$ in the last case. For unsorted inputs use the sorted value.

**Theorem 2.** Partition the indices into three groups, permitting empty groups. For each partition take the three sums of its weights. Then $K(w)$ equals the largest $D$ of these triples. Some placement on at most three sites attains it.

**Proof, step 1.** We will use a dual description of the minimum,

$$
F(x)=\max\left\{\sum_i p_i\cdot x_i\mid \sum_i p_i=0,\ |p_i|\le w_i\right\}.
$$

Subtracting $P$ from each $x_i$ gives the upper bound on every such sum. For equality take a minimizing $P$ and use $p_i=w_i(x_i-P)/|x_i-P|$ when $x_i\ne P$. The sum of these vectors has norm at most the sum of weights at $P$, since otherwise moving $P$ infinitesimally toward that sum has negative directional derivative. Choose the other vectors to cancel it by allocating proportionally to their weights. This proves the formula. In particular $F$ is convex in the list. Each point in the convex hull is a convex combination of its vertices. Taking products of these combinations bounds $F$ by its maximum among all lists assigning each index to one of the vertices. Such lists have no greater width, so it suffices for the upper bound to consider points already on the boundary, ordered cyclically. Equal points are consecutive. In the segment case order the two endpoints in blocks.

**Step 2.** For these cyclically ordered points, take maximizing vectors $p_i$ and define $Q_i=\sum_{j=1}^i p_j$, with $Q_0=Q_n=0$. For any $O$, indexing cyclically gives

$$
F(x)=\sum_i(Q_i-O)\cdot(x_i-x_{i+1})
\le 2 W(x)\max_i |Q_i-O|.
$$

The sum of the distances between consecutive sites is exactly $2W(x)$. Minimize the radius on the right. The center of a smallest enclosing disk lies in the convex hull of its boundary points, as otherwise a small move toward that hull decreases the maximum distance. More explicitly, the direction from the center toward its nearest point in the hull has strictly positive scalar product with every boundary displacement. All other points have strict slack. A convex combination for the center needs at most three points, by removing an affinely dependent point at a time. Those two or three boundary points have the same minimum enclosing radius as the full list. For any alternative center their weighted mean squared distance increases by the square of its displacement from the original center. The radius-zero case needs no argument.

Take these boundary points in cyclic **index** order, repeating a point if necessary. The intervening three blocks of increments $p_i$ partition the indices. The lengths of the three chords are bounded by the weight sums on the blocks.

**Step 3.** The greatest possible diameter of the minimum enclosing disk of a triangle with side lengths bounded respectively by $a,b,c$ is $D(a,b,c)$. Indeed the minimum enclosing radius squared of three points $Q_i$ is

$$
\max_{\alpha_i\ge0,\ \sum\alpha_i=1}
\sum_{i<j}\alpha_i\alpha_j|Q_i-Q_j|^2 .
$$

The expression equals the weighted mean squared distance from the weighted centroid. Moving the reference point to the disk center bounds it above by the squared radius. The boundary weights in step 2 attain this bound. Thus the squared radius is monotone in the three distances whenever both triples exist. If $c\ge a+b$, the distances $a,b,a+b$ are feasible and dominate every feasible triple componentwise. Otherwise $a,b,c$ themselves are feasible. For a right or obtuse triangle the diameter is the longest side, since the disk on that diameter contains the third point. For an acute triangle all three points are needed, so the diameter is the circumdiameter $abc/(2\Delta)$ by the sine rule and the area formula. This proves the bound and establishes $K\le\max D$.

**Step 4.** To attain any positive $D$, choose a triangle $Q_1,Q_2,Q_3$ realizing step 3, possibly collinear. Number its vertices so the side $Q_i-Q_{i-1}$ belongs to group $i$. Translate its disk center to zero and let $\rho=D/2$. Choose the boundary weights $\alpha_i$ of step 2. Define three sites by

$$
x_i-x_{i+1}=\alpha_i Q_i .
$$

These differences sum to zero. The perimeter, with a segment counted twice, is $\sum_i\alpha_i|Q_i|=\rho$. At site $x_i$ give the indices of group $i$ vectors summing to $Q_i-Q_{i-1}$, split in proportion to their weights. This is feasible by the side bounds, with zero vector sum for an empty group. If a group is empty, its adjacent vertices $Q_i,Q_{i-1}$ are equal. Choose the boundary weights with $\alpha_i=0$ by combining their coefficients, so $x_i=x_{i+1}$ and the unoccupied site can be dropped. A positive $D$ entails at least two nonempty groups. By the dual formula these vectors give

$$
F(x)\ge\sum_i Q_i\cdot(x_i-x_{i+1})
=\sum_i\alpha_i|Q_i|^2=\rho^2.
$$

Dividing by $W(x)=\rho/2$ proves the converse. $\square$

## 5. When can this method exclude a strict separation in all placements?

**Corollary.** Give one designated leg weight $c>0$. Let at least two other legs have positive weights of sum $A$ and minimum $b$. Then

$$
K(w)\le c \quad\Longleftrightarrow\quad c^2\ge b^2+(A-b)^2 .
$$

For sufficiency, if the designated group shares its site with another index, the other two group sums total at most $A-b\le c$. The bound follows by choosing that site as the auxiliary point for the three groups in Theorem 2. If the designated group is alone and one of the other groups is empty, choose the occupied other site. Otherwise the remaining sums are $s,A-s$ with $b\le s\le A-b$, and $s^2+(A-s)^2\le b^2+(A-b)^2$. Section 2 bounds every such placement by $cW$. Conversely, if the squared inequality fails, use the three groups of weights $c,b,A-b$. If $A-b>c$ then both $A-b$ and $b+c$ exceed $c$, so $D>c$. Otherwise $c$ is largest and the triangle is acute, with circumdiameter strictly greater than $c$. Apply Theorem 2.

In particular, the constant $\sqrt2$ of Theorem 1 for equal first dimensions is exact for this geometric optimization. This sharpness does not assert any tensor attains its optimized upper bound. The one-point construction can lose information about its coefficients.

A further consequence is that the bound $K$ itself is an NP-hard optimization problem for general integer weights written in binary. Let their sum be $S>0$. Then $K=S/2$ if and only if a sublist sums to $S/2$. Indeed each partition with a largest group at least half the total gives $D$ at most $S/2$, with equality precisely at half. If each group is smaller than half then the triangle is nondegenerate. In the right or obtuse case the diameter is strictly smaller than half. In the acute case its angles $A_i$ lie in $(0,\pi/2)$, so the sine rule gives $S=D\sum_i\sin A_i>2D$ using $\sin x>2x/\pi$ in that interval. This gives a reduction from the NP-complete equal-sum partition problem of [Karp, Reducibility Among Combinatorial Problems](https://doi.org/10.1007/978-1-4684-2001-2_9). It concerns binary-encoded weights, not the cost of processing a dense tensor whose dimensions would be exponential in those weights.
