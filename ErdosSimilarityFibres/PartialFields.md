# Partial fields and simultaneous polynomial prescriptions modulo the excluded scales

Write $\mathcal D$ for a countable collection of finite subsets of $\mathbb N$ closed under passage to subsets and containing every singleton. The intended interpretation is that the variables in a member of $\mathcal D$ may be used together, with arbitrary field operations. The other supports allow prescribed values modulo a vector space of excluded dilations.

**Theorem.** In [Independent multipliers](IndependentMultipliers.md), for any fixed $\mathcal D$ we can arrange the following additional property. Let $\pi:\mathbb R\to\mathbb R/G$ be the quotient of $K$-vector spaces. For every assignment $T_\nu\in\mathbb R/G$ to the monomials in countably many variables with finite exponent array $\nu$ and $\operatorname{supp}\nu\notin\mathcal D$, there exist $x_i\in[1,2]$ such that
$$
 K(x_i:i\in S)\subseteq G\quad(S\in\mathcal D),\qquad
 \pi(x^\nu)=T_\nu\quad(\operatorname{supp}\nu\notin\mathcal D).
$$
Every fixed finite projection of the choices of $x$ has full Hausdorff dimension. The $x_i$ may be required jointly algebraically independent over $K$. The field $K$ and the space $G$ are fixed before the assignments. One can retain the size and quotient conclusions of [Products of any order](ProductsOfAnyOrder.md).

As a special case partition the indices into $d\ge2$ infinite classes. Allow all finite supports missing at least one class. Every choice of countably indexed $d$-way tensor entries in $\mathbb R/G$ is then realized by taking products of one input from each class. The field generated over $K$ by the inputs from **any proper subset of the classes** lies inside $G$. In addition, every mixed moment involving all classes can be prescribed independently, even products with arbitrarily large exponents or several inputs from the same class. The quotient is used only as a vector space, and products are taken in the real field before projection.

## The new generators

Use the requests and the field $K$ of the independent multipliers construction, including the additional controls on finite powers of $K$ from the product construction. Add a compact set of pairs
$$
 (x,t)\in[1,2]^{\mathbb N}\times[0,1]^{\mathcal M},
 \qquad \mathcal M=\{\nu:\operatorname{supp}\nu\notin\mathcal D\}.
$$
Here all arrays are finitely supported with nonnegative integral entries. The $t_\nu$ are representatives of the desired quotient values, possible since $\mathbb Z\subset K\subseteq G$. They range freely over the entire indicated cube before the construction. Each fibre will be nonempty.

At level $j$ include the following extra types of summands in $G_j$.

* Use $c(x^\nu-t_\nu)$ with $c\in K_j$, $\nu\in\mathcal M$, total degree at most $j$ and indices at most $j$.
* Use $c F(x)$ with $c\in K_j$ and $F=P/Q$ a rational function in any one allowed support among the first $j$ indices. Use polynomials of degree at most $j$ with coefficients in $K_j$, where $|Q(x)|\ge1/j$.

Keep the total number of summands at most $j$ and allow independent input pairs. These are compact parameter ranges once the compact set of pairs is constructed. They give uniform size bounds $U$ in the test by the degree and denominator bounds. In the union over levels the new summands are closed under scalar multiplication by $K$ and finite sums are permitted. All field values from an allowed support occur on some level.

For a request, approximate the coefficients by substitution of the field centres as in the independent multipliers proof. This gives finite lists of residuals $c(x^\nu-t_\nu)$ and of rational functions $R=cP/Q$ with real coefficients. Discard identically zero denominators. In ordering these choices one must avoid using the centre values of a rational function in the size bound $U$ on the true multipliers. Use the original denominator bound for the true expressions. After choosing all frequencies, the field children can be made so small that the corresponding centre denominator is at least $1/(2j)$ in absolute value wherever the true input satisfies the denominator restriction. This follows by uniform continuity of the coefficient maps and of polynomial evaluation on a compact box. On these inputs the centre value of each summand is then as close as required for the frequency tests. In particular no valid input uses a discarded denominator.

Choose a common point $e$ in the open cube for the finitely many coordinates so that every retained denominator is nonzero there. Write $R(x)=(R(x)-R(e))+R(e)$. Add the finitely many $R(e)$ to the list used for the constant terms, before forming its sums of length at most $j$. Their size is immaterial because they occur only in the list of candidate phases in the later coordinates. The numbers $n,\delta,\alpha$ for the torus test are chosen after making this finite enlargement.

## Why the targets are unrestricted

In each row impose the near-integer conditions on all functions
$$
 a_k c(x^\nu-t_\nu),\qquad a_k(R(x)-R(e))
$$
with $k$ preceding that row and $a_k$ the selected sequence value. After multiplication by the row frequency the distance to an integer must be at most $\alpha$. Impose rational conditions only where the centre denominator is nonzero. This is closed since failure occurs in an open set. At every needed input the denominator is nonzero by rounding. Define the compact set of pairs by all these conditions.

If an integer combination of the functions is constant in $x$, every residual monomial coefficient vanishes. For any forbidden support $S$ differentiate once in each variable of $S$. This kills every allowed rational function since none of their supports can contain $S$. The remaining polynomial is zero. Distinct monomials whose supports contain $S$ give distinct nonzero differentiated monomials. Their coefficients therefore vanish. Run this argument for every forbidden support represented. Cancellation of a coefficient cancels the corresponding $t_\nu$ as well. What remains vanishes at $e$, so the constant is zero. The argument applies on any open box of definition by polynomial identities after clearing denominators.

Trivial characters are thus independent of the targets. For every other character, the oscillatory integral over a fixed positive-volume box tends to zero uniformly in $t$. The additive constant depending on $t$ has no effect on the absolute value. The remaining phase is a fixed nonconstant rational function. Some first partial derivative is a nonzero rational function. On finitely many closed grid boxes with disjoint interiors covering all but arbitrarily small volume, the denominators and this derivative are bounded away from zero in absolute value, since polynomial zero sets have measure zero for nonzero polynomials. Integration by parts in that variable proves decay.

## Choosing the fibres

For the row vector of length $D_h$, the Haar argument of [Products of any order](ProductsOfAnyOrder.md) gives, for high enough frequency, at least a fraction
$$
 c_h=\tfrac12\lceil4/\alpha_h\rceil^{-D_h}
$$
of each parent box satisfying the stricter row tolerance $\alpha_h/2$, uniformly over targets. Exclude a small open neighbourhood of all denominator zero sets of that row, losing less than $c_h/2$ of each parent's relative volume. Surviving good points have uniform positive distance from those sets for this finite grid. A sufficiently fine subdivision makes the full inequalities valid on every child meeting those points.

Use the grids on increasing numbers of coordinates as in the product construction, replacing $c_h$ by $c_h/2$. The next bound is known before the current subdivision in the same order of choices. Require frequencies to satisfy both the original averaging tests and the new ones, possible since each holds for every sufficiently large frequency. The resulting probability on each target fibre gives zero mass to sets of less than full dimension in each finite projection. The algebraic independence argument in the product construction applies without change.

Finally the rounded summands are listed constants plus controlled oscillations, or controlled residuals. Thus all later coordinates in the torus test have the same error bound as before. Earlier coordinates and the separated diagonal use only $U$ and the lower cutoff on true multipliers. This proves independent exclusion. The nullity proof of the product construction applies with the enlarged constant list. Each pair over the chosen representatives gives $x^\nu-t_\nu\in G$ on forbidden supports and every defined rational value on allowed supports in $G$. $\square$
