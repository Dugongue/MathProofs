# Prescribed torsion and Betti gradients along towers exhausting the universal cover

For every prime $p$ and every real $L>0$ there exists a **single closed connected orientable PL six-manifold** $M$ such that for every $x\in[0,L]$ it has connected regular covers $M_j$ of degrees exactly $p^j$, starting at $M$, defined by nested normal subgroups with trivial intersection in $\pi_1(M)$, satisfying
$$
\lim_j p^{-j}\log_p|\operatorname{Tor}H_2(M_j;\mathbb Z)|=x.
$$
The torsion in this degree is elementary abelian of exponent dividing $p$ at every level. One may also fix finitely many independent parameters in separate degrees on one higher-dimensional manifold. There is a closed orientable PL eight-manifold version in which $H_3$ itself is finite elementary abelian and the normalized third mod-$p$ Betti numbers have limits $2x+C$ for an explicit constant $C$. In particular the rational third Betti numbers in this version vanish throughout.

The distinction from the earlier [regular-cover construction](../ResidualSpectra/Manifold.md) is the trivial intersection in the entire fundamental group. These are residual towers. We do not assert cofinality among all finite-index subgroups, asphericity, or hyperbolicity. For context compare [Lück on approximation and homology growth](https://arxiv.org/abs/1203.2827), [Avramidi, Okun and Schreve on nonpositive curvature](https://arxiv.org/abs/2003.01020), and [Chen on characteristic covers](https://hexagonmath.org/2611.01284v1). Here logarithms are divided by the degree and limits taken in the reals, distinct from [Blanchi's adic approximation](https://hexagonmath.org/2612.03378v1).

## The six-manifold

Use [finite presentation](Lamp.md) and [offset removal](ZeroBase.md) to choose a finitely presented group $\Gamma$ and a fixed $a$ by $b$ group-ring matrix $B$ over $\mathbb F_p$ with normalized nullity attaining every value in $[0,L]$. For $L>1$ take enough identical blocks and rescale the target. Let $K$ be a finite presentation complex. Wedge $b$ two-spheres at the basepoint. Attach three-cells imposing $p$ times each sphere and the columns of $B^*$ on the spheres, where star transposes and inverts group elements. Concretely lift coefficients to integers, represent group elements by loops, and sum the corresponding translates in $\pi_2$, using the module convention giving the desired regular operators. This does not alter $\pi_1$. Denote the result by $X$.

For any finite regular quotient $Q$, the lifted complex retracts up to homotopy onto the lift of $K$, since the attaching maps project to nullhomotopic maps there. In cellular chains one can see the splitting directly. Choose the translated spheres with whiskers in the one-skeleton. The new boundary has no component in the old two-cells, and the new two-spheres have zero boundary. Thus
$$
H_2(X_Q;\mathbb Z)=H_2(K_Q;\mathbb Z)\oplus
\operatorname{coker}\bigl[B^*(Q)\bmod p\bigr].
$$
The first summand is free since $K$ has dimension two. The second is elementary abelian of dimension $b|Q|-\operatorname{rank}B(Q)$ because the regular adjoint is the ordinary transpose. This is exactly the nullity of $B(Q)$.

Take a finite simplicial model of dimension at most three using simplicial approximation and mapping cylinders, embed by general position in $\mathbb R^7$, and take the boundary of a compact PL regular neighborhood. Thickening the simplices uses handles of index at most three. From the boundary the dual indices are at least four. Consequently the boundary is connected and induces isomorphisms on fundamental group and on second homology, also in every lifted cover for the latter. The neighborhood retracts to the model. This proves the six-dimensional assertion with no change of indices or of the kernel intersection.

## A pure homology group

Return to $K$. Use the [Moore space construction](../ResidualSpectra/Manifold.md) with $a$ row spaces $S^2\cup_p e^3$ and cones on $b$ column spaces of the same kind. The bottom-sphere maps use translates prescribed by $B$ and extend since every row sphere class is killed by $p$. They and their extensions may all be chosen inside the one-skeleton with the row spaces attached, so the relative cellular summand splits off from $K$ in degrees two and above. In detail the row and column basepoints can be identified via reduced cones, all added two-cells have zero differential, and no added three-cell meets an old open two-cell. The cone sequence gives
$$
H_3(X_Q;\mathbb Z)=\ker B(Q),\qquad
H_2(X_Q;\mathbb Z)=H_2(K_Q;\mathbb Z)\oplus\operatorname{coker}B(Q).
$$
The two matrix terms are additive groups over the prime field. In ambient dimension nine the boundary of the thickening preserves these groups by the dual handle bound of five. Universal coefficients give the normalized third Betti number
$$
2\,\frac{\dim\ker B(Q)}{|Q|}+a-b .
$$
Taking independent blocks in bottom degrees $2,4,\ldots,2r$ and using the simultaneous theorem gives independent normalized primary logarithms in degrees $3,5,\ldots,2r+1$. The new cellular summands are separate, and ambient dimension $2(2r+2)+1$ suffices. This also yields a single manifold realizing the corresponding vector of Betti gradients.

Finally the six-dimensional construction applies to a matrix realizing common-refinement profiles in [the order theorem](InfiniteJoint.md). Use the same presentation complex and one manifold for its $d$ chains. The identity for torsion holds levelwise on every connected based common cover, so every strictly decreasing positive profile there is attained by normalized torsion logarithms. Here the intersected towers use their actual degrees, without separate reindexing.

## Removing the Betti offset

The scalar conclusion of [ZeroBase](ZeroBase.md) lets us take $a=b$ without losing any bounded target interval. Use a scalar covering $[0,1/2]$ and sum at least $2L$ identical copies. Thus $C=0$ is available in the eight-manifold assertion. In particular one fixed universal cover and one fixed homological degree give a continuum of mod-$p$ Betti gradients starting at zero with vanishing rational Betti numbers in that degree. This last argument concerns the single parameter.
