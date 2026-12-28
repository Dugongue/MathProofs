# Random affine copies, exact mixtures and thin parameter sets

For $a\in\mathbb R$ put $\pi_a(b,s)=b+sa$. Write
$$
 K_E(A)=\{(b,s):s\ne0,\ b+sA\subset E\}.
$$
Call $A$ universal if every Lebesgue measurable set of positive measure contains a nondegenerate affine copy of $A$. Lebesgue measure is denoted by $m$.

We give an exact mixture formulation of universality and a simultaneous obstruction to smooth dependence of the copy on its parameters. Both statements allow arbitrarily fast decay of a sequence. For comparison, [Infinite patterns that can be avoided by measure](https://www.cambridge.org/core/journals/bulletin-of-the-london-mathematical-society/article/abs/infinite-patterns-that-can-be-avoided-by-measure/E901DDBAF5718ED8356CDD4D8B199CAC) gives nullity of the set of successful scales for a suitable positive-measure target. Nullity of a coordinate projection alone does not rule out a full arc parallel to the other axis.

## 1. An exact positive decomposition

**Theorem 1.** Let $A$ be compact with at least two points. Fix any probability $\rho$ of full support on $A$. Universality is equivalent to the following statement. For every nonnegative integrable $f$ of integral one there is a probability $\nu$ on the nondegenerate affine maps such that
$$
 f\,dm=\int (a\mapsto b+sa)_*\rho\,d\nu(b,s). \tag{1}
$$
The law can be chosen supported in the sense of full measure on maps taking all of $A$ into $\{f>0\}$, for a chosen measurable representative. For the converse it suffices that (1) holds for normalized indicators of positive-measure compact sets, without any additional support requirement.

*Proof.* Suppose $A$ is universal. Fix a compact $E$ of positive measure. For $j\ge1$ let $K_j$ be the part of $K_E(A)$ with $1/j\le |s|\le j$. This is compact. For some $j$ and $\delta>0$, every open set of measure less than $\delta$ misses at least one whole copy indexed by $K_j$. Otherwise choose for each $j$ an open set meeting all its copies, of measure less than $2^{-j-1}m(E)$. Removing their union contradicts universality.

For each parameter in this $K_j$ write $\rho_{b,s}$ for the corresponding image law. The compact convex set of barycenters of these laws intersects the compact convex set of positive measures on $E$ dominated by $\delta^{-1}m|_E$. In fact, a strict separation in the weak topology would give a continuous function $g$ on $E$ with
$$
 \inf_{K_j}\int g\,d\rho_{b,s}
 >\sup_{0\le\mu\le\delta^{-1}m|_E}\int g\,d\mu
 =\delta^{-1}\int_E g_+\,dm.
$$
Replace $g$ on the left by $g_+$ and take a threshold strictly between the right and left sides. The superlevel set has measure less than $\delta$ and meets every copy. Outer regularity gives the forbidden open set. Compactness here follows from compactness of probabilities on $K_j$ and weak continuity of $(b,s)\mapsto\rho_{b,s}$.

Thus a positive mass of copies has aggregate measure dominated by $m|_E$. Every nonzero residual density $r\ge0$ likewise permits a positive mass of copies with aggregate measure dominated by $r\,dm$, taking $E$ compact of positive measure in some $\{r\ge c\}$ with $c>0$ and scaling the mass by $c$.

Starting with $r=f$, subtract at each step an admissible aggregate of at least half the supremal admissible mass, requiring the copies to lie entirely in $\{f>0\}$. The residual densities can be chosen pointwise decreasing. A nonzero limiting residual would admit a fixed positive mass at every step, impossible since total mass is at most one. Summing the parameter measures gives (1). The choices can be restricted throughout to countable unions of compact parameter sets with copies inside $\{f>0\}$, avoiding measurability issues.

Conversely, in (1) for a compact target $E$, almost every image law assigns mass one to $E$. Its support is $b+sA$ by full support, proving the converse. $\square$

In particular, for $A=\overline{\{a_i:i\ge1\}}$ and arbitrary positive weights $w_i$ summing to one, one law realizes
$$
 \sum_i w_i(\pi_{a_i})_*\nu=f\,dm,\qquad
 (\pi_{a_i})_*\nu\le w_i^{-1}f\,dm. \tag{2}
$$
The copies are coupled through one parameter, while the sampled index is independent of that parameter. Passing to the closure does not change universality, by testing on compact targets.

## 2. Avoidance on all smooth parameter curves

**Theorem 2.** For every infinite bounded $A$ and $\eta>0$ there exists compact $E\subset[0,1]$ with $m(E)>1-\eta$ such that
$$
 \mathcal H^1(K_E(A)\cap C)=0
$$
for every $C^{1,\alpha}$ parametrized plane curve $C$, simultaneously for all $0<\alpha\le1$. In particular this holds on every line in every direction.

One may also include any prescribed countable collection of compact classes of $C^1$ parametrizations, with compactness in the $C^1$ norm.

*Proof.* Normalize $A\subset[-1,1]$ by a fixed affine change, which induces an invertible linear parameter change. It suffices to handle graphs over either parameter axis on compact rational intervals $I$ of positive length. The nonstationary part of any parametrization has countably many such charts up to endpoints by the inverse function theorem. The stationary part has image of zero length, by the one-dimensional area formula.

Fix an integer $M\ge1$ and a rational $0<\alpha\le1$. Consider the graphs $\gamma(t)=(t,g(t))$ or $(g(t),t)$ with $|g|,|g'|,[g']_\alpha\le M$ and $|s(t)|\ge1/M$. For $0<p,\theta<1$ we construct an open deletion $U$ of measure at most $8p$ such that for every graph in this class
$$
 m\{t\in I: \gamma(t)\in K_{[0,1]\setminus U}(A)\}\le 2\theta|I|. \tag{3}
$$

Choose $n$ distinct $a_i\in A$ with $(1-p)^n<\theta$. For every $t$ at most one of the derivatives of $z_i(t)=\pi_{a_i}\gamma(t)$ can be zero, since the graph velocity is nonzero. To ensure a uniform quantitative version, choose instead $n+1$ distinct points. There is a constant $c>0$ such that at most one derivative has absolute value less than $2c$ at each $t$. Indeed the second smallest absolute value is positive on the compact set of allowed velocities. Partition $I$ into a fixed finite number $J$ of intervals sufficiently short that derivative oscillations are at most $c$ on each. For each graph and each interval retain $n$ indices with $|z_i'|\ge c$ throughout, using the left endpoint. Each retained function is monotone there. All $n+1$ images at each time are mutually separated by at least $\min_{i\ne j}|a_i-a_j|/M$.

Take mesh $u$ reciprocal to a large integer. Independently mark each cell of the mesh meeting $[-u,1+u]$ with probability $p$, using half-open cells. Let $U$ be the union of the open $u$-neighborhoods of the marked cells. Its expected measure is at most $4p$ for small $u$.

For a fixed graph let $Z$ be the length of times at which all retained images on the current interval belong to $[-u,1+u]$ and their cells are unmarked. Then $\mathbb E Z\le(1-p)^n|I|$ by separation. Changing one mark alters $Z$ by at most $Jnu/c$ by monotonicity and the derivative bound. Since there are $O(1/u)$ marks, bounded differences gives
$$
 \Pr(Z>2\theta|I|)\le\exp(-c_0/u)
$$
for a constant $c_0>0$ independent of the graph. This estimate follows by exposing one mark at a time and applying the bounded-increment martingale inequality.

There is a uniform $u/2$ net within the graph class with logarithmic cardinality $O(u^{-1/(1+\alpha)}\log(1/u))=o(1/u)$. Indeed record function values rounded to mesh $u/16$ on a partition of step at most $c_1u^{1/(1+\alpha)}$. Linear interpolation incurs error at most $2M$ times the step to the power $1+\alpha$, so choosing $c_1$ small and one actual representative per occupied record suffices. A union bound over the net and Markov's inequality for deletion length give a realization with all representative bounds and $m(U)\le8p$.

Every successful time for an arbitrary graph is counted by $Z$ for its representative. The images differ by at most $u/2$ since $|a_i|\le1$, and a marked representative cell would put the actual image inside $U$. The retained indices are chosen on the representative only. This proves (3).

Use countably many tests covering the two axes, intervals, bounds, rational exponents and $\theta\downarrow0$, choosing the sum of their $8p$ strictly less than $\eta$. The remaining compact set works by (3) and the Lipschitz bound on each graph. Any positive Hölder exponent admits a smaller rational one on a compact interval. $\square$

For the compact-class assertion, restrict parametrizations to closed rational subintervals on which one velocity component is bounded away from zero by $1/q$ and $|s|\ge1/q$, $q$ a positive integer. Include endpoints of the original parameter intervals among the allowed endpoints. On each restricted class the derivative has a common modulus of continuity. Use the original time variable, compact allowed velocities bounded away from zero and the same partition argument. A net with logarithmic size $o(1/u)$ still exists. For any fixed large $R$, sample both coordinates at steps $Ru$ with a possibly shorter last step and round to mesh $u/64$. Interpolation error is at most $Ru$ times the common velocity modulus at $Ru$, hence below $u/64$ for all sufficiently small $u$ with $R$ fixed. Each rounded coordinate after the first has $O(1+R)$ possibilities given its predecessor by the velocity bound. Thus the upper limit of $u$ times the logarithmic net size is $O(\log(1+R)/R)$, which tends to zero. Choose representatives within each record so that both coordinates are within $u/4$ of those of the represented curves. The same deletion argument and countable intersection apply. Stationary points still contribute zero length.

## 3. A necessary singular mixing law

If a bounded infinite $A$ were universal, take the target of Theorem 2 and let $f$ be its normalized indicator. Apply (2) to a countable dense sequence in $\overline A$. The resulting probability is concentrated on $K_E(A)$ but gives zero mass to every $C^{1,\alpha}$ curve. Indeed projection of its intersection with this set is Lebesgue null in every direction, and even one absolutely continuous marginal suffices. Both the translation and scale distributions are therefore atomless. One can additionally arrange that the scale distribution is singular by intersecting the target with a positive-measure compact target having null successful scale projection, using the result cited above and choosing $\eta$ sufficiently small after that target is fixed.

This excludes every representation by countably many smooth parameter curves, including any countable family of affine relations between scale and translation. It does not exclude diffuse laws on the remaining parameter set. In particular the argument gives no nullity for arbitrary Lipschitz curves, whose uniform covering entropy can be of order $1/u$.
