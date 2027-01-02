# Analytic universality of finite sums and the obstruction from mixed variables

Call a compact set universal for a class of maps if every measurable set of positive Lebesgue measure in the line contains an image of the compact set under some map of the class. A finite real linear sum uses independent choices of the points, allowing repetition of sets and arbitrary real coefficients.

**Theorem 1.** For a nonempty compact metric space $X$, the following are equivalent.

1. Some homeomorphic copy in the line is universal for real analytic diffeomorphisms.
2. $X$ has finite Cantor–Bendixson height, that is, $X^{(k)}=\varnothing$ for some finite $k$.
3. In **every** nonempty perfect subset of the line there is a homeomorphic copy $A$ such that every finite sum
$$
 S=g_1(A)+\cdots+g_b(A)
$$
is universal for increasing real analytic diffeomorphisms, for arbitrary real analytic $g_j$ on open intervals containing $A$.

One may embed any finite collection of these sums simultaneously by one map. Even for arbitrarily prescribed $\varepsilon,\sigma>0$, the map can be taken in the form
$$
 f(x)=a+\lambda(x+u(x)),\qquad \lambda>0,\qquad
 u(z)=\int_{-\sigma}^{\sigma}e^{itz}b(t)\,dt,\qquad
 b\in C_c^\infty((-\sigma,\sigma)),\quad \|b\|_1<\varepsilon,
$$
with $u$ real on the line. Thus $f$ extends to an entire function, its perturbation is rapidly decreasing on the line and $\sup_{\mathbb R}|u^{(j)}|\le\varepsilon\sigma^j$ for every $j\ge0$. We require global invertibility only on the real line.

**Theorem 2.** Let $A$ be an infinite copy as in the construction of Theorem 1. Let $F$ be real analytic on a product of open intervals containing $A^d$, and put $S=F(A^d)$. The following are equivalent.

1. $F$ is a sum of functions of the individual coordinates.
2. Every finite real linear sum of $S$ is universal with the maps of Theorem 1.
3. $(S-S)+(S-S)$ is universal for real analytic diffeomorphisms.

In fact for **every** infinite compact $A$ and every nonseparable $F$ as above, $(S-S)+(S-S)$ is avoidable even for $C^{1,\omega}$ diffeomorphisms, for each prescribed continuous nondecreasing concave derivative modulus $\omega$ positive away from zero with $\omega(0)=0$. Here the derivative has modulus at most a constant times $\omega$ on each compact interval. The avoiding set may be compact in $[0,1]$ with measure arbitrarily close to one.

These results use the branching and finite configuration obstructions in [*Which compact sets have all finite sums universal with prescribed derivative modulus?*](../ExactSpectraAndTensorProducts/SmoothSums.md), abbreviated SS, building on [Okechukwu](https://hexagonmath.org/2701.00776v1), [Yavicoli](https://arxiv.org/abs/2612.43180) and [Ganz](https://hexagonmath.org/2612.05234v1). For (1) implies (2) in Theorem 1, SS §5 gives separated binary trees of every depth and arbitrarily strong separation in every copy of a space of infinite height. SS §2 therefore gives avoidance for $\omega(t)=t$, which covers analytic diffeomorphisms. To cover decreasing maps as well, apply the same argument to the reflected copy and intersect the two avoiding sets with arbitrarily small losses.

The new positive construction permits a varying derivative on the source. This matters even for an infinite convergent sequence. Requiring a constant derivative on it forces a real analytic map to be affine. In that setting the two-summand obstruction already prevents the simultaneous conclusion. The construction below translates each group of very close points as a unit, before allowing those points to receive separate translations at the next stage.

## 1. A copy with isolated scales

By the elementary coding in SS §5, a compact metric space with $X^{(k)}=\varnothing$ embeds in the binary sequences with at most $k$ ones. To recall the argument, each layer of isolated points is countable and the space has a clopen basis by choosing ball radii outside its distance sets. The last nonempty layer is finite. Split the space into clopen pieces each containing one such top point. Record the piece by the position of a first one. Within a piece, code its top point by an all-zero tail. Partition the rest into compact clopen annuli about the top point using a decreasing neighborhood basis, split these into pieces with one top point each and enumerate them. Record the piece by the position of the next one in the remaining coordinates and recurse. Continuity at the all-zero tails follows since indices escape every finite set there, and the height decreases at every step.

Enumerate the vertices of the full rooted binary tree with parents before children, starting at $1$. Assign the root an arbitrary point of the prescribed perfect set. The left child inherits the point of its parent. The right child of vertex $n$ receives another point in the perfect set, at distance $s_n$ from that parent. Write
$$
 L_n=2^{n^2},\qquad \rho_n=s_n^{L_n}.
$$
Choose $s_1<1/8$ and then $0<s_{n+1}<2^{-3n-8}\rho_n^2$. Each parent is already assigned and the perfect set has no isolated points. Path limits give a continuous injection by the tail bound after the first unequal choice. Let $A$ be the image of the specified subspace of sequences. Fix now a finite list of the sums in the theorem. Choose a late finite cut of the tree and keep the frontier cylinders meeting the specified subspace. Enlarge $A$ to $A_*$ using all paths in these cylinders with at most $k$ ones. By the tail bound the cut can ensure that $A_*$ lies in a compact interval inside all the domains. After the cut, following only left children is always allowed.

## 2. Separation after analytic substitutions

We use a fact about nonzero values on this particular sequence of scales. For an analytic expression in a bounded number of distinct $s_i$, taken in increasing index order with last index at most $n$, there is an exponent $C$ such that all its nonzero values have absolute value at least $s_n^C$ for large $n$. Here we allow any fixed finite list of expressions and require analyticity near all limiting tuples that arise, including tuples with frozen initial indices.

Indeed, if this failed, take nonzero values smaller in absolute value than $s_n^j$ along a sequence with $j,n\to\infty$. Fix the expression by a subsequence. Each successive index can be held fixed or made to tend to infinity. The latter form a final segment. Substitute the fixed coordinates, leaving an analytic germ at zero on this segment. It is nonzero since the selected values are nonzero. Take the first nonzero monomial in lexicographic order comparing the **last** variable first, then the penultimate and so on. Its contribution is asymptotic to the whole value. To see this, for variables $x_1,\ldots,x_h$ in the indicated order and chosen exponent $\nu$, group the remaining terms by the last place $i$ differing from $\nu$. Their absolute sum divided by the chosen term is at most
$$
 C'\,x_i \prod_{j<i}x_j^{-\nu_j},
$$
by absolute convergence on a fixed smaller polydisc, since the later powers coincide and the $i$th power is at least $\nu_i+1$. This tends to zero by the scale choice. Each factor in the chosen monomial is at least $s_n$, giving a contradiction. With no varying indices the claim is immediate.

For each $n$ after the chosen cut, use paths of $A_*$ truncated by going left after vertex $n$. Let $P_n$ be the union of the resulting finite sets of sum values in the list. Then $P_n\subseteq P_{n+1}$, and the union over $n$ contains all the desired sums, because each path has only finitely many right turns. With $b_0$ the largest number of summands and $H=kb_0$, the following properties hold for large $n$.

* $|P_n|\le C_1 2^{b_0 n}$. Distinct points of $P_n$ have separation at least $s_n^C$. Indeed a difference is one of finitely many analytic expressions in at most $2H$ distinct scales, by recording signs, coincidences and summand labels. All relevant limiting arguments of the analytic functions belong to the compact domain interval.
* Each point of $P_{n+1}$ has a unique parent $p\in P_n$ obtained by dropping the last increment, at distance at most $C_2s_{n+1}$ by the mean value theorem. Uniqueness follows from the separation, regardless of different representations. The children of $p$ include $p$ itself and number at most a fixed $B$. Indeed only one tree vertex splits at a step. For each summand the change is zero or the difference of its function on the two children of that **same** vertex. There are at most $2^{b_0}$ possible changes per sum in the list.
* Give a point the largest budget $h=H-\#\{\text{right turns used, counted with multiplicity}\}$ over its representations at that step. The unchanged child has the same budget. Every distinct child has budget at most $h-1$ because every representation drops at least one right turn in passing to its unique parent.

## 3. Independent translations of clusters with a spectral bound

Given real $v_p$ with $|v_p|\le\rho_n$ for $p\in P_n$, there is a real function $V$ of the form
$$
 V(z)=\int e^{itz}b_n(t)\,dt
$$
taking the value $v_p$ at every child of $p$ in $P_{n+1}$. For all sufficiently large $n$ we can arrange that the smooth densities $b_n$ are supported in a common compact subinterval of $(-\sigma,\sigma)$ and
$$
 \max_{0\le j\le n}\|b_n^{(j)}\|_\infty\le 2^{-n}.                          \tag{1}
$$

Take a nonnegative even smooth probability density $\phi$ of sufficiently small compact support about zero so that its transform $\Phi(x)=\int e^{itx}\phi(t)\,dt$ exceeds $1/2$ throughout a fixed compact interval $I$ containing every $P_n$. We can require $\|\phi^{(j)}\|_\infty\le D^{j+1}((j+1)!)^2$ for some $D$. Indeed take the law of a sum of independent centered uniforms of lengths $c/i^2$, $i\ge1$, for sufficiently small $c>0$. Differentiating the first $j$ factors gives normalized finite differences, the next factor gives a density bounded by $(j+1)^2/c$, and one more ensures continuity. This proves the estimate and smoothness. The reciprocal of $\Phi$ is analytic near $I$ with $|(1/\Phi)^{(j)}|/j!\le D^{j+1}$ there on the real interval, enlarging $D$.

Interpolate the values $v_p/\Phi(x)$ at children $x$ of $p$ by the real Newton polynomial $P$ in order along the line. The divided differences of order $j$ on consecutive nodes in a single group are bounded by $\rho_n D^{j+1}$ by the mean value formula for divided differences. Every interval spanning distinct groups has length at least $s_n^C/2$ for large $n$. The divided difference recursion now gives the bound $\rho_n D(D+4s_n^{-C})^j$ on every consecutive list of order $j$. In particular, with $M=|P_{n+1}|$, the sum of absolute monomial coefficients of $P$ is at most
$$
 \rho_n(D' s_n^{-C})^M
$$
for a fixed $D'$ by expanding the Newton products on the bounded interval. No inverse power of the within-group spacing was used.

Take $V=P\Phi$ and $b_n=P(i\,d/dt)\phi$ by integration by parts. For derivatives up to $n$ their density bound is at most
$$
 \rho_n(D's_n^{-C})^M D^{M+n+1}((M+n+1)!)^2 .
$$
This is below $2^{-n}$ eventually, since $M\le C_1 2^{b_0(n+1)}$ and $L_n=2^{n^2}$ dominates $(M+n+1)\log(M+n+2)$, with $s_n<1/8$. This proves (1).

## 4. A density argument with a fixed number of budget levels

Take a compact subset $E$ of positive measure of the proposed target by inner regularity. For $h=0,\ldots,H$ put
$$
 \delta_h=\frac{1}{8(8B+8)^h},\qquad d_h(n)=\delta_h(1-2^{-n}).
$$
We will maintain for each $p\in P_n$ of budget $h$ that the interval centered at $f_n(p)$ of radius $\lambda\rho_n$ misses at most the fraction $d_h(n)$ of its length from $E$. The maps have the form $f_n(x)=a+\lambda(x+u_n(x))$. Start sufficiently late at $n_0$ that (1) holds at every subsequent step and $\sum_{n\ge n_0}2\sigma 2^{-n}<\min(\varepsilon,1/(2\sigma))$. Thus the cumulative spectral bound for the perturbations ensures $1/2\le f_n'/\lambda\le 3/2$ throughout. We will enlarge $n_0$ further only by conditions independent of $a,\lambda$. Start with $u_{n_0}=0$. Choose $a$ a density point of $E$ and $\lambda>0$ sufficiently small. All initial intervals lie in a fixed multiple of $[-\lambda,\lambda]$ translated by $a$, and have length $2\lambda\rho_{n_0}$, so the initial conditions hold.

Fix a parent $p$ of budget $h$ and let $J$ be its current interval of length $l=2\lambda\rho_n$. Write $D(y)$ for the fraction missing from $E$ in the interval centered at $y$ of radius $\lambda\rho_{n+1}$. By integration,
$$
 l^{-1}\int_J D(y)\,dy\le d_h(n)+\rho_{n+1}/\rho_n .
$$
For each distinct child $x$ other than $p$ let $e_x=f_n(x)-f_n(p)$, with $|e_x|\le 2\lambda C_2s_{n+1}$. We need one $y\in J$ such that
$$
 D(y)\le d_h(n+1)=d,\qquad
 D(y+e_x)\le d_{h-1}(n+1)=d'\quad\text{for every such child}.          \tag{2}
$$
When there are no such children, including the case $h=0$, the mean estimate suffices for large $n$. Otherwise put $m=|\{y\in J:D(y)\le d\}|$ and $b=2\max_x|e_x|$. If (2) fails, except within the boundary strips of total length at most $b$, each point counted in $m$ translates by some $e_x$ to a point of $J$ where $D>d'$. Thus the latter set has measure at least $(m-b)/B$. It follows that
$$
 \int_J (D-d)\ge (d'-d)(m-b)/B-dm\ge -b,
$$
since $d'-d\ge Bd$. But the mean estimate gives an upper bound strictly less than $-b$ for all large $n$, because
$$
 \rho_{n+1}/\rho_n + 2C_2s_{n+1}/\rho_n < \delta_H 2^{-n-1}.
$$
This proves (2) uniformly. The point of the excess estimate is that no fixed proportion of the acceptable centers needs to survive from one step to the next.

Use §3 with $v_p=(y-f_n(p))/\lambda$ for these choices, independently for all parents. Set $u_{n+1}=u_n+V$. This gives the required intervals since all the children receive precisely that one translation at the parent and their budgets satisfy §2. By (1) the spectral densities sum in $C^\infty$ to a density of the required support and norm. The resulting real map $f$ is analytic with a positive uniform derivative lower bound and is onto. Each point in a desired sum belongs to every sufficiently late $P_n$. Its image under $f_n$ is within $\lambda\rho_n$ of $E$, and hence its image under $f$ belongs to $E$ by closedness. This finishes Theorem 1.

## 5. Why mixed analytic variables obstruct the conclusion

For Theorem 2, separability gives analytic summands by fixing all but one coordinate in turn. Thus (1) implies (2) by Theorem 1, and (2) implies (3). We prove the stronger avoidance assertion.

Assume $A$ is any infinite compact subset of the line and $F$ is not separable. After reordering variables write $F(x,y)$ where $y$ is scalar and $\partial_y F$ depends on $x$. Indeed if each first derivative depended only on its own variable then integration would give separability. Fix an accumulation point $a\in A$. In the Taylor coefficients of $F(x,a+t)$ there is a first coefficient $c_m(x)$ of positive order $m$ nonconstant on the product of the other intervals, by analytic continuation in $y$. The set $c_m(A^{d-1})$ is infinite. Otherwise a nonzero polynomial in one variable vanishing on those finitely many values, composed with $c_m$, would vanish identically by the one-variable identity theorem applied in succession to all variables. Connectedness would force constancy.

Fix a derivative bound parameter $T\ge2$ and a deletion budget $0<p<1/16$. Use $q,\rho,\sigma_0$ from [SS, §3](../ExactSpectraAndTensorProducts/SmoothSums.md). Choose $x_0,\ldots,x_q$ in $A^{d-1}$ so that the values $c_m(x_j)$ approach $c_m(x_0)$ in nonzero successive distances of ratio at most $\rho/2$, possible by compactness. For small nonzero $t$ with $a+t\in A$ put
$$
 z_j=F(x_j,a+t)-F(x_j,a)\in S-S.
$$
We have
$$
 z_j-z_0=t^m\big(c_m(x_j)-c_m(x_0)+O(t)\big).
$$
Consequently $r_j=|z_j-z_0|$ for $j\ge1$ have successive ratios at most $\rho$, with $r_1<1/T$ and $r_1/r_q$ bounded independently of $t$. The cluster need not be centered at the origin. The lower-order terms cancel because they are common to the entire cluster.

Take any increasing map $g$ with $T^{-1}\le g'\le T$ and $|g'(x)-g'(y)|\le T\omega(|x-y|)$ on the convex hull of $(S-S)+(S-S)$. The configuration
$$
 x=g(2z_0),\qquad w_i=g(z_i+z_0),\qquad y_{ij}=g(z_i+z_j)
$$
has $r_i/T\le |w_i-x|\le T r_i$ and
$$
 |y_{ij}-w_i-g'(2z_0)(z_j-z_0)|\le T r_1\omega(2r_1)\le\sigma_0 r_q
$$
on choosing $t$ sufficiently small, independently of $g$. The finite obstruction of SS §3 supplies a compact subset of $[0,1]$ of measure greater than $1-4p$ avoiding every such configuration. Intersect over integer $T$ with summably small budgets. Decreasing diffeomorphisms are covered too by symmetry of the source. This proves Theorem 2, since real analytic derivatives are Lipschitz on compact intervals.

For example, for the constructed infinite $A$ all finite sums of analytic functions of independent individual points are universal even with the spectral restriction. Yet the fourfold signed sum $AA-AA+AA-AA$, with $AA=\{xy:x,y\in A\}$, is avoidable under any fixed derivative modulus as above.

## 6. A sharp regularity threshold for substitutions

Let $M_0=1$ and $\mu_j=M_j/M_{j-1}\ge1$ be nondecreasing with limit infinity. Use the class of smooth functions with all partial derivatives of total order $j$ bounded on each compact subbox by $C R^j M_j$ for some $C,R>0$ independent of $j$. This condition is on the **input functions** $g_i,F$. The diffeomorphisms in the positive conclusion still have the entire extensions with the spectral bound of Theorem 1.

**Theorem 3.** If $\sum_{j\ge1}1/\mu_j=\infty$, Theorems 1 and 2 hold with the analytic input functions replaced by functions of this class. The same copy works for all these choices of $M$. If the series converges, every infinite compact $A\subset\mathbb R$ admits a single univariate input function $g$ of this class such that $g(A)$ is avoidable even by $C^{1,1}$ diffeomorphisms.

For the divergent case use the [Denjoy–Carleman theorem, Rainer, Theorem 3.6](https://www.tuwien.at/mg/arainer/wp-content/uploads/2025/03/survey-uet.pdf#page=13). Every shifted weight $M_{j+r}/M_r$ still gives quasianalyticity, as the divergent series has only lost a finite prefix. Thus derivatives of fixed order retain uniqueness from their full jet, even if they need a shifted weight. Restrictions to coordinate slices and precomposition by affine maps preserve the derivative estimates by the chain rule.

Here is the replacement for the analytic separation argument of §2. After freezing the fixed indices consider the remaining smooth germ $G(x_1,\ldots,x_h)$ at zero for the varying scales, with any fixed shifted weight. A nonzero germ has some nonzero partial derivative at zero, possibly of order zero. Let $j$ be the least order such that $\partial_h^j G(x_1,\ldots,x_{h-1},0)$ is a nonzero germ. Taylor expansion in $x_h$ gives
$$
 G(x)=x_h^j\big(H(x_1,\ldots,x_{h-1})+O(x_h)\big)
$$
with a nonzero coefficient germ $H$ satisfying a further shifted estimate. By induction on the number of variables, along the varying scales $|H|\ge x_{h-1}^C$ eventually for some $C$, using a nonzero constant for the base case. Since $x_h$ is smaller than every fixed positive power of $x_{h-1}$ eventually, this gives the required lower bound by a power of $x_h$. The same subsequence contradiction proves separation. For §5, uniqueness in one variable follows from quasianalyticity, since zeros accumulating at an interior point force a zero jet by repeated Rolle. If every positive Taylor coefficient in the last variable is constant across the other variables, the differences of the corresponding slices are constant by this same uniqueness. A nonconstant coefficient takes infinitely many values on $A^{d-1}$ by successive one-variable uniqueness, since a slice with only finitely many values on $A$ is constant. These arguments justify the two uses of analyticity in §5.

Now suppose the series converges. Use the smooth step of SS §6 to obtain a smooth bump $W$ supported inside $(-1,1)$ with $W(0)=1$ and $(\|W^{(j)}\|_\infty/M_j)^{1/j}\to0$, by taking the difference of two translated and rescaled steps. Choose distinct points $a_i$ of $A$ converging to a further point and pairwise disjoint intervals $(a_i-r_i,a_i+r_i)$ about them. Choose $b_i>0$ so small that
$$
 b_i r_i^{-j}\|W^{(j)}\|_\infty\le 2^{-i}M_j\qquad\text{for every }j\ge0 .
$$
This is possible by the root limit for each fixed radius. Partition the points into successive blocks of $2^n$ points for $n\ge1$. Choose numbers $|v_i|\le b_i$ in each block forming the leaves of a separated binary tree of depth $n$ with separation parameter $2^{-n-3}$ as in SS. Such finite trees are obtained by successively placing two sufficiently small copies apart and scaling the result to the smallest allowance of the block. The sum
$$
 g(x)=\sum_i v_i W((x-a_i)/r_i)
$$
converges uniformly with every derivative and has the required estimates. Its values on $A$ contain all the prescribed trees. SS §2 therefore gives avoidance, completing the proof.

*Status.* Informal proofs. The avoidance result concerns a signed sum of the mixed image. No assertion of avoidance for that image alone, or of universality under affine similarities, is needed.
