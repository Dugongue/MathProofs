# Fixed-order tests for partial sums and products of tensors

We consider the universal comparison problem of [Ganz, Theorem 5.1](https://hexagonmath.org/pdf/2612.05887v1) and [Barez, Theorems 7–8](https://hexagonmath.org/pdf/2612.06905v1) with tensor order held fixed. The question here is how the rate for the full family compares with a nonnegative linear combination of rates for subfamilies. We give two different exact tests for asymptotic slice rank. For order three both tests concern asymptotic partition rank as well.

Write $g(T)=\lim_n\operatorname{SR}(T^{\boxtimes n})^{1/n}$ for finite tensors of order $k\ge3$, where the product groups corresponding legs. We use [Barez, Theorem B](https://hexagonmath.org/pdf/2612.01299v1) as an external input. Over any field,

$$
g(T)=\min_{\theta\in\Delta}F_\theta(T),
\qquad \Delta=\{\theta\in\mathbb R_+^k: \sum_j\theta_j=1\}.
$$

Each $F_\theta$ is additive on direct sums and multiplicative on grouped products. For nonzero $T$, $\log F_\theta(T)$ is a supremum of linear forms with bounded nonnegative coefficients by formula (4) there. Indeed each weighted slice rate is bounded by the largest leg dimension by using one leg of maximum weight. Thus $F_\theta(T)$ extends to a finite convex function on the affine span of the simplex. For zero tensors use the constant zero extension.

## 1. A simultaneous lower bound on all partial sums

For $T_1,\ldots,T_m$ write $I=[m]$ and $S(A)=g(\bigoplus_{i\in A} T_i)$ with $S(\varnothing)=0$.

**Theorem 1.** There are masses $d_L\ge0$ indexed by nonempty $L\subseteq I$ of size at most $k$ with

$$
S(I)=\sum_L d_L,\qquad
S(A)\ge\sum_{L\subseteq A}d_L\quad(A\subseteq I).
$$

At most $m$ masses need be nonzero. The same holds for any functions $S(A)=\min_{\theta\in\Delta}\sum_{i\in A}f_i(\theta)$ with $f_i$ nonnegative on the simplex and finite convex on its affine span.

**Proof.** For $m\ge1$ choose a common point $x$ minimizing the full sum. The convex sum rule and the normal cone optimality condition give subgradients $b_i\in\mathbb R^{k-1}$ of $f_i$ at $x$ in affine coordinates with $\langle\sum_i b_i,y-x\rangle\ge0$ for every $y\in\Delta$. The sum rule applies since the functions are finite on the whole affine space. Consider the compact polytope

$$
w\ge0,\quad \sum_iw_i=m,\quad \sum_iw_i b_i=\sum_i b_i.
$$

Every vertex has support of size at most $k$, since a dependence among the corresponding columns $(1,b_i)$ would permit a two-sided perturbation. The all-ones vector is a convex combination of at most $m$ vertices by Carathéodory in the normalization hyperplane. Each such vertex $w$ gives a sum $\sum_iw_i f_i$ minimized at $x$ by the subgradient inequality. Assign its value there times its combination coefficient to the mass on $\operatorname{supp}w$. This accounts exactly for the full minimum. For a partial sum evaluated at any $y$, expand by the same convex combination, discard vertices whose supports escape $A$ using nonnegativity, and bound each remaining complete sum below by its value at $x$. Minimize in $y$. Taking $f_i(\theta)=F_\theta(T_i)$ proves the tensor assertion. $\square$

## 2. The exact coefficient cone and strict dependence on order

**Theorem 2.** Fix any field and real $c_A\ge0$. Then $S(I)\le\sum_{A\subseteq I}c_A S(A)$ holds for every tuple exactly when

$$
\sum_{A\supseteq L}c_A\ge1
\quad(1\le |L|\le k).
$$

Failures have witnesses with entries in $\{0,1\}$.

**Proof.** Theorem 1 gives sufficiency by summing over $L$. For necessity, place the identity matrix of dimension $D\ge2$ on legs $a,b$ with unit factors elsewhere. Its functional is $D^{\theta_a+\theta_b}$ by the support formula (1) of Barez. In every product basis its support contains a perfect matching by the determinant expansion, so a uniform matching attains both entropy upper bounds. The grouped product of these edge tensors along a star centered at $j$ therefore has functional $D^{1+(k-2)\theta_j}$.

Fix $L$ of size $\ell$ and partition the $k$ legs into nonempty blocks $B_i$ indexed by $i\in L$. For label $i$ take the grouped product of the stars centered in $B_i$, then the direct sum of $D^{k-|B_i|}$ copies. Use zero tensors outside $L$. For $i\in L$ this gives

$$
F_\theta(T_i)=D^{k+(k-2)\theta(B_i)},
\qquad \theta(B_i)=\sum_{j\in B_i}\theta_j.
$$

If $A$ misses a label of $L$, placing all weight in its omitted block gives the minimum $|A\cap L|D^k$. Otherwise convexity gives the minimum $\ell D^{k+(k-2)/\ell}$ by equal block weights. Divide by this latter value and let $D$ grow. The required inequality for $L$ follows. $\square$

For $m=k+1$ we obtain $S(I)\le\sum_{i\in I} S(I\setminus\{i\})$ at order $k$. At order $k+1$ the ratio of left to right is unbounded. The proof uses $L=I$ and singleton blocks.

**Partition rank consequence.** All the witnesses in Theorem 2 have exactly the same rates for asymptotic partition rank in characteristic zero. In particular the deletion inequality for four labels holds at order three for partition rank and fails by an unbounded factor at order four.

**Proof.** It suffices to work over the complex numbers by field invariance in [Barez, Theorem 1](https://hexagonmath.org/pdf/2612.06905v1), as the entries are rational. Partition rank is bounded by slice rank. For the reverse rate bound use Theorem 5 there. At any fixed relative Frobenius error strictly between zero and one the logarithmic approximation rate is the least bipartition entropy of the normalized pure tensor. Exact rank dominates this approximation cost.

Normalize each nonzero summand $T_i$ separately and give the $b=|A\cap L|>0$ summands equal squared amplitude using an invertible block scaling on one leg. Exact partition rank of every power is unchanged. Each cut sees orthogonal blocks on both sides, so its entropy is $\log b$ plus the average of the block entropies. For the cut with smaller side $U$ of size $a$ the block entropy in units of $\log D$ is

$$
k-|B_i|+a|B_i|+(k-2a)|B_i\cap U|.
$$

Indeed copies contribute the first term and each crossing identity edge contributes one unit, as seen from its uniform squared Schmidt coefficients. This expression is at least $k$. If all blocks occur, the average equals $k+[2a(k-a)-k]/\ell$, minimized at $a=1$. In either case the resulting lower bound reaches the slice rate of Theorem 2 after exponentiation. The empty case is immediate. $\square$

## 3. A finite test by stars and odd cycles for partial products

For nonzero complex tensors put $P(A)=\log g(\boxtimes_{i\in A}T_i)$ with $P(\varnothing)=0$. Consider spanning graphs on the $k$ legs whose components are stars with at least one edge of weight one (all edges of a star have weight one), or odd cycles with every edge of weight one half. Label each edge by any member of $I$, allowing repeated labels. Let $d(A)$ denote the minimum weighted degree after keeping the edges labelled in $A$ and retaining all vertices.

**Theorem 3.** For $c_A\ge0$, the inequality $P(I)\le\sum_A c_A P(A)$ holds for every such tuple precisely when every labelled graph above satisfies

$$
\sum_A c_A d(A)\ge1.
$$

A failing graph gives a binary tensor witness using only identity edges of dimensions two and four. Each leg of each tensor has dimension at most $4^{k-1}$, independently of the number of tensors.

**Proof.** For the complex case use the identification of the singleton upper support functional with the quantum functional by Sakabe, Doğan and Walter (Theorems I.1 and I.5 as cited in [Barez, Section 1.4](https://hexagonmath.org/pdf/2612.01299v1)). Thus $\log F_\theta(T_i)=\max_{v\in C_i}\theta\cdot v$ where $C_i$ is the closed convex hull of the one-leg entropy vectors of normalized states in the local invertible orbit. Passing to the closure preserves the supremum by continuity. Every such vector satisfies $v_j\le\sum_{h\ne j}v_h$, since a pure state's opposite sides have the same entropy and entropy is subadditive. This persists under convex combinations.

The bilinear minimax theorem on the compact convex sets $\Delta$ and $\prod_{i\in A} C_i$ gives

$$
P(A)=\max_{v^i\in C_i}\min_j\sum_{i\in A} v^i_j .
$$

Choose optimizing vectors once for $I$. Each $v^i$ is a weighted degree vector of a loopless graph. Indeed, partition a circle of circumference $\sum_j v^i_j$ into consecutive arcs of lengths $v^i_j$. Pair antipodal points. No arc exceeds a semicircle, so almost every pair lies in different arcs. The length in arc $j$ paired with arc $h$ is symmetric in $j,h$ and gives the edge weight. Zero vectors require no edges. Label this graph by $i$ and superpose the graphs. The minimum degree is $P(I)$ and every partial minimum degree is at most $P(A)$.

If $P(I)>0$ divide all weights by it. This puts the vector of weights in the fractional edge cover polyhedron of the complete graph with one parallel edge for each label, defined by nonnegativity and degree at least one at each vertex. The sum of partial minimum degrees weighted by $c_A$ is concave and coordinatewise nondecreasing. It suffices to bound it below on extreme points, since the polyhedron is the convex hull of its vertices plus the nonnegative orthant by polyhedral decomposition. The case $P(I)=0$ is automatic.

For completeness the positive edge columns of the incidence matrix restricted to tight degree rows at an extreme point are independent. Otherwise a small perturbation in either direction along a dependence preserves feasibility. In particular parallel edges cannot both occur. Each connected component is a tree with at most one slack vertex or a unicyclic graph with all vertices tight, by counting columns. Every leaf is tight since an incident weight exceeding one would make both endpoints slack. Its edge has weight one, so a neighbor with any further edge is slack. Thus a tree with more than two vertices is a star, since all leaves must meet the same vertex. A unicyclic component has no leaves and hence is a cycle. An even cycle has an alternating dependence, and tightness forces weights one half on an odd cycle. This proves sufficiency.

Conversely take a test graph. Replace every edge of weight $w$ by the identity edge of dimension $2^{2w}$ and group all edges of each label into its tensor, using the scalar unit for unused labels. The edge formula from Theorem 2 and minimization over the simplex give $P(A)=2(\log 2)d(A)$ for every $A$. Since $d(I)=1$ this realizes every failed test. $\square$

For order three the tests reduce to coverage of every singleton and pair as in Theorem 2, together with

$$
\sum_{A\supseteq L} c_A+
\tfrac12\sum_{|A\cap L|=2} c_A\ge1
\qquad (|L|=3).
$$

The stars give singleton and pair coverage. Triangles with repeated labels are then automatic, and those with distinct labels give exactly the displayed inequalities. For three labels the three pair terms with coefficient one suffice for products, while the same direct-sum comparison fails by an unbounded factor.
