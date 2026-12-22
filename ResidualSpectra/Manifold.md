# Independent prime torsion growth in one closed eight-manifold

Let $P$ be any nonempty finite set of primes. There is a closed connected orientable PL eight-manifold $M$ with free fundamental group and a fixed connected regular cover with deck group $\Gamma$ such that every vector $(x_p)_{p\in P}\in[0,1]^P$ occurs along a tower of intermediate connected finite normal covers $M_j$ with

$$
\lim_j \frac{\log_p |H_3(M_j;\mathbb Z)[p^\infty]|}{[M_j:M]}=x_p
\quad (p\in P).
$$

Here $[p^\infty]$ denotes the primary subgroup. In this degree the whole integral group is finite of exponent dividing $\prod_{p\in P}p$. In particular every value in $[0,\sum_{p\in P}\log p]$ occurs for the normalized natural logarithm of its order. All rational Betti numbers of these covers depend only on their degree. The same conclusions hold for a finite locally CAT(0) cube complex of dimension four in place of the manifold.

In both realizations the chains have trivial intersection **in the deck group**. In the fundamental group their intersection is the fixed kernel defining the regular cover. The two realizations are separate. The manifold is not asserted to be aspherical. A universal-cover result with a different spectrum appears below.

## From matrices to integral homology

Take a finite family of matrices $B_i$ of size $a_i\times b_i$ over $\mathbb F_{p_i}[\Gamma]$, for possibly different primes and a common finitely generated group. Fix integers $d_i\ge 2$. We give a single finite complex for the family. For any finite quotient $Q$ of $\Gamma$ let $B_i(Q)$ act on copies of the regular module, and put $n=|Q|$.

Start with a rose $R$ whose free fundamental group maps onto $\Gamma$. Use a copy of the Moore space

$$
P_i=S^{d_i}\cup_{p_i} e^{d_i+1}
$$

for each row, wedged at the vertex. For each column of $B_i$ make a based map from another $P_i$ to the rose with the row spaces for that matrix. On its bottom sphere use the sum of translates of the row sphere classes given by the column. More explicitly, lift each group label to a loop in the rose, lift scalar coefficients to integers and take the indicated integral combination in the abelian homotopy group $\pi_{d_i}$. The loop action amounts to carrying the sphere along the corresponding path. Label sheets so that transport along a chosen loop acts by its matrix label on the regular basis, using inverse labels if passing from right to left multiplication. Multiplication by $p_i$ kills every row class by the attaching cell, hence also the sum. This gives an extension over the top cell. Attach the cone on the column space by this map, for each column separately. Call the resulting complex $X$.

All the spaces coned off are simply connected and the row spaces are simply connected. Thus $\pi_1(X)=\pi_1(R)$. In the connected $Q$-cover, collapse the lifted rose to a point. Each column and each row has $n$ lifts. After collapse the maps for distinct matrices have separate targets and the result is a wedge of mapping cones, using reduced cones up to homotopy. Indeed the paths traced by the translates lie in the collapsed graph, and one can collapse the separate cone lines from the basepoints to the apices. On reduced integral homology the column map for block $i$ is exactly $B_i(Q)$ in degree $d_i$, the unique degree with nonzero reduced homology of its source or target. The cone sequence gives contributions

$$
H_{d_i+1}:\ \ker B_i(Q),\qquad
H_{d_i}:\ \operatorname{coker} B_i(Q)
$$

as additive groups, and no others. Sum these contributions directly even if degrees coincide. The result computes absolute homology above degree one since the lifted rose induces an isomorphism on $H_1$ and has no higher homology. The $H_1$ assertion follows from the fundamental group isomorphism on the corresponding covers.

Writing $v_i(Q)=\dim\ker B_i(Q)/n$, the normalized base-$p_i$ logarithms of the two orders are exactly $v_i(Q)$ and $v_i(Q)+a_i-b_i$. This is a finite-level identity. It does not require lifting ranks to characteristic zero.

## Two geometric realizations

Put $m=\max_i d_i+2$. Replace $X$ by a finite simplicial model of dimension at most $m$ using simplicial approximation and mapping cylinders for the attachments. Homotopy equivalences lift to the corresponding covers.

* Embed the model by general position in $\mathbb R^{2m+1}$ and take a compact PL regular neighborhood $W$. Its boundary $M$ is closed and orientable. A regular neighborhood is built with handles of indices at most $m$ by thickening the simplices in increasing dimension. Reversing this decomposition attaches handles of index at least $m+1$ to the boundary. Thus the boundary is connected and induces an isomorphism on fundamental groups. For every induced finite cover the inclusion of the boundary induces homology isomorphisms through degree $m-1$, by the same relative handle bound. This retains all the displayed torsion groups. The middle rational homology of the boundary vanishes since $H_m(W_Q;\mathbb Q)=H^m(W_Q;\mathbb Q)=0$ by the calculation, and $H_{m+1}(W_Q,\partial W_Q;\mathbb Q)\cong H^m(W_Q;\mathbb Q)$ by duality. Poincaré duality determines the upper rational Betti numbers from the lower ones. The lifted rose has first Betti number $1+n(\operatorname{rank}\pi_1(R)-1)$.
* Apply [Leary, A metric Kan–Thurston theorem, Theorem A](https://arxiv.org/abs/1009.1540) to the simplicial model. The resulting finite locally CAT(0) cube complex maps to the model by an isomorphism on homology with every pulled-back local coefficient system from the model. In particular the induced map on fundamental groups is surjective. Indeed, coefficients in the regular integral module of the target fundamental group give in degree zero a free abelian group on the cosets of the image mapping by augmentation to $\mathbb Z$, which forces one coset. For each $Q$, use coefficients $\mathbb Z[Q]$. The associated chain complexes compute the homology of the corresponding connected covers by lifting simplices with all choices of initial sheet. Thus this aspherical realization has the same integral homology in every degree as the covers of $X$. Its dimension is at most $m$, and one may retain the $m$-dimensional model in the construction.

## Choosing the towers

For each $p\in P$ take the group $\Gamma_p$ and matrix from [the interval theorem](../LimitIntervals/Towers.md). Take $\Gamma=\prod_p\Gamma_p$ and regard each matrix as supported on its factor. Choose the chains for the requested real numbers independently and take their levelwise direct product. This is residual in $\Gamma$. On the finite product quotient each factor acts by a direct sum of regular copies, so its normalized nullity is unchanged. Set all $d_i=2$. Only the kernels contribute in degree three, and the different primary groups separate them exactly. This proves the assertion.

More generally, for any finite list of pairs $(p,d)$ with $p$ prime and $d\ge2$, assign distinct matrix coordinates within each prime using the simultaneous version of the interval theorem. If the degrees $d$ within each prime differ by at least two, all normalized primary log orders in the requested degrees $d+1$ are independently prescribable in $[0,1]$. The common manifold dimension is $2\max d+4$.

## Exhausting the universal cover

For any prime $p$ and integer $h\ge1$ there is a closed connected orientable PL eight-manifold for which the spectrum of normalized base-$p$ log orders of third integral homology along **residual normal chains of the fundamental group of $p$-power index** has zero in its $h$-th derived set. The first derived set consists of accumulation points and this operation is iterated.

Use [the free group accumulation theorem](../DiscreteExtensions/Towers.md) over $\mathbb F_p$, which builds on [the positive-characteristic counterexample, note 195](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails). Here the rose maps isomorphically onto the free group in the theorem. Use its single block matrix at $d=2$ and the boundary construction. Every residual chain corresponds in both directions under the fundamental group isomorphism. The normalized logarithm agrees identically with the normalized nullity at each finite level, hence the two spectra agree. This assertion uses neither a quotient of the fundamental group nor a change of the manifold while taking derived sets. It does not give an interval of universal-cover limits.

For context on growth invariants see [Lück, Approximating L²-invariants and homology growth](https://arxiv.org/abs/1203.2827) and [Grabowski and Schick on homology gradients](https://arxiv.org/abs/1410.1693). The elementary torsion here occurs in consecutive degrees, so a single-degree growth assertion should not be interpreted as one about alternating torsion sums.

## Intersections of finite covers

There is also a joint version on the same type of eight-manifold. Fix a finite set of primes and a positive integer $d$. For each prime prescribe an arbitrary law on $d$ bits. Use one matrix per prime from [the joint law theorem](Laws.md) with that arity, reduced in its own characteristic. Use the common group there and the same cone construction in degree two. For every nonempty subset of the $d$ towers take the connected based common cover corresponding to the intersection of the subgroups at that level. The normalized primary logarithms in degree three then converge to the respective probabilities that all selected bits are one. Thus the homology of these common covers recovers every atom by inclusion-exclusion. Taking inverse images under the epimorphism from the rose commutes with intersections, so the common covers used here are exactly those tested by the joint law theorem.

For a single prime the [pure tower construction](Pure.md) instead gives translated probabilities with only $p$-group deck quotients. In the one-tower case the degree may be prescribed as $p^j$ at every step by [index refinement](Scalar.md). All these conclusions concern the fixed regular cover.
