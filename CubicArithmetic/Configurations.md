# Hilbert irreducibility for configurations on cubic hypersurfaces

Let $X_i$ be smooth projective cubic hypersurfaces over $\mathbb Q$ of dimension at least two and let $d_i\ge1$. Write $T$ for the product of ordered configuration spaces of $d_i$ distinct geometric points on $X_i$, times an optional affine space. Distinctness is within each block. Write $G=\prod_i S_{d_i}$. Let $U$ be any nonempty Zariski open over $\mathbb Q$ in $T/G$.

The Hilbert property means that rational points cannot be covered by a proper closed set and the images of rational points of finitely many dominant generically finite maps of degrees greater than one from integral varieties. We may shrink to a common open where these are finite étale, discarding lower-dimensional images.

**Theorem.** Assume Theorems I and II of GPT-6.3 Astra, [*Rational points on cubic surfaces and the decidability of cubic equations*, version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf). The following conditions are equivalent.

1. Each $X_i$ with $3\nmid d_i$ has a rational point.
2. $U$ has a rational point.
3. $U$ has the Hilbert property.
4. $U$ has an adelic point orthogonal to $\operatorname{Br}U[3]$.
5. $U$ has an adelic point orthogonal to $\operatorname{Br}U$.

In (3) one can require every configuration to be a single closed point in its block, with full symmetric Galois group, the normal closures jointly linearly disjoint from each other and from any prescribed number field. These conditions are decidable using the cited manuscript. The implication (1) to (3), including the Galois refinement, uses neither of its arithmetic theorems.

The proof uses [Kollár's unirationality theorem](https://arxiv.org/abs/math/0005146). For comparison, [Demeio, Theorem 3.1](https://arxiv.org/abs/1808.09808) gives the Hilbert property for a single smooth cubic hypersurface with a point over a number field. The issue here is simultaneous specialization on the unordered quotient, even when some cubics have no rational point.

## Moving branch divisors

Let $Z$ be a product of Weil restrictions of smooth cubics of dimension at least two over number fields to $\mathbb Q$, each cubic having a point over its defining field. Allow a projective space factor. We claim that $Z$ has the Hilbert property. Moreover, given a rational point $P$, one can avoid the indicated finite union of thin sets arbitrarily close to $P$ at any fixed finite list of places.

Unirationality passes to these restrictions by restricting parametrizations of dense opens in affine spaces. Restrict a dominant parametrization to a general linear subspace of dimension $\dim Z$ to obtain a generically finite rational map $f$ from projective space. This is possible by the full differential rank at a general point in characteristic zero. Over an algebraic closure, $Z$ is a product of smooth cubic hypersurfaces and projective space. It is simply connected by Lefschetz and the product theorem.

Let $B$ be the branch divisors on this geometric product of the Galois closure of $f$. Let $D$ range over the finitely many branch divisors of the Galois closures of all geometric components of the proposed covers. On a smooth cubic the third-intersection map $\tau_z$ from a fixed point $z$ is a birational involution. At any fixed smooth point $x$, a general line through it meets the cubic in three distinct points by separability of projection and avoidance of the tangent hyperplane. Thus for general $z$ the involution is an isomorphism near $x$, and $\tau_z(x)=\tau_x(z)$ ranges densely.

Apply such involutions coordinatewise, and projective automorphisms on the projective factor. At a chosen general geometric point of each $D$ we may require the transformation and its inverse to be local isomorphisms and the inverse image of the point to miss $B$. These are finitely many nonempty open conditions on the transformation parameters. The centers on conjugate factors vary independently over the algebraic closure by Weil restriction. Rational parameter choices are dense by unirationality. Postcompose $f$ with such a transformation. Its geometric Galois closure is now unramified at the generic point of every $D$.

Any intersection with one of the target geometric Galois closures is unramified in codimension one. Purity of the branch locus on the smooth complete product and simple connectivity make it trivial. Thus the moved parametrization preserves geometric integrality of each pulled-back geometric component on a suitable open, by linear disjointness. For an integral arithmetic cover, Galois still permutes these components transitively. Its pullback remains integral of the same degree. Hilbert irreducibility on projective space now proves the claim about thin sets.

For the approximation assertion choose a general rational parameter $a$ with $f(a)=y$. On each cubic choose $z$ as the third point through $P$ and $y$ in that factor. These centers still range densely, being given by birational involutions in $y$. Choose the projective automorphism taking the projective coordinate of $y$ to that of $P$. As $y$ and this choice vary, the joint parameters dominate the transformation space, since the projective coordinate of $y$ is the inverse image of the fixed point. Rational choices are dense by the rational local sections of the projective linear action. Thus all branch conditions still hold and the moved map takes $a$ to $P$. Hilbert irreducibility with local approximation near $a$ proves the refinement.

## The exact condition for a subgroup of label permutations

For $H\le G$ let $V$ be a nonempty open of $T/H$. A continuous homomorphism $\rho$ from the absolute Galois group of $\mathbb Q$ to $H$ gives in each block a finite étale algebra, one field per orbit of the label action. Call the homomorphism admissible if every such orbit field gives a point of the corresponding $X_i$.

* $V$ has a rational point exactly when there is an admissible homomorphism.
* $V$ has the Hilbert property exactly when, for every finite Galois $M/\mathbb Q$, there is an admissible surjection whose fixed field of the kernel is linearly disjoint from $M$.

Indeed the ordering torsor of a point gives the first necessity. Conversely twist the ordered space by the specified label action. It is an open of a product as above, since descent of the factors over each orbit is Weil restriction. The map to the quotient is dominant and rational points of this twist are dense. Their ordering torsors have the prescribed type.

For the second necessity use the product of the ordering torsor with the constant extension by $M$ over $V$. This is an arithmetically integral torsor, possibly geometrically disconnected, under $H\times\operatorname{Gal}(M/\mathbb Q)$, because the ordered space is geometrically integral. Avoid all its quotients by proper subgroups. A rational point remaining has full image in the product group, as required.

For sufficiency take any finite list of integral covers to be avoided, restricted to a finite étale open. Pull each back to the ordered space above $V$. Its geometric components form a transitive set under the combined action of the absolute Galois group and $H$. Indeed quotienting by $H$ recovers the original integral cover, whose geometric components are Galois transitive. Take $M$ large enough that the arithmetic permutations on these finite sets factor through its Galois group. On the prescribed twist the new arithmetic action still acts transitively, because the joint image is the full product. Consequently the covers pull back to integral covers of unchanged degrees. The moving argument on the twist avoids them simultaneously. One can enlarge $M$ by any additional finite extension before making the choice.

## Realizing full symmetric groups

Assume condition (1). If $X_i$ has a rational point, choose an arbitrary degree $d_i$ field with group $S_{d_i}$ disjoint in normal closure from the previous fields and prescribed constants. This follows by Hilbert irreducibility for the generic monic polynomial, including the constant extension. Degree one is immediate.

Otherwise write $d_i=3m$. Choose a smooth plane section $C$ over $\mathbb Q$ by Bertini. In the complete system $|\mathcal O_C(m)|$ of dimension $d_i-1$, consider the open of reduced divisors. Its torsor ordering the points is geometrically integral. Over the algebraic closure choose an elliptic origin. The line bundle fixes the sum, so the last point is uniquely determined by the first $d_i-1$ and we have an open in $C^{d_i-1}$. Hilbert irreducibility, again adjoining the given constants, produces one degree $d_i$ closed point with full symmetric group disjoint in normal closure. Its field supplies a point on $X_i$. Iteration proves the required independence. The subgroup criterion with $H=G$ proves (3), since the twist can subsequently impose arbitrary nonempty opens and avoid the given covers.

## Necessity and the Brauer class on the quotient

A local configuration of degree prime to three gives a point over an extension of degree prime to three and hence a local point on the cubic by Coray, *Algebraic points on cubic hypersurfaces*, Theorem 4.7. Thus if local points on $U$ exist everywhere, each factor tested in (1) is locally soluble. In dimension at least three Theorem II gives rational solubility.

Suppose a tested surface $X_i$ has no rational point. By Theorem I it is Brauer–Manin obstructed. By [Rivera and Viray, Lemma 3.3 and Proposition 2.3](https://arxiv.org/abs/2111.03546) there is $\alpha\in\operatorname{Br} X_i[3]$ with constant local invariants $c_v$ of nonzero sum. Over every finite extension $L/\mathbb Q_v$ its invariant at every point is $[L: \mathbb Q_v]c_v$.

On $U$ take the universal degree $d_i$ finite étale scheme marking one point of this block. Pull $\alpha$ back by evaluation and corestrict to obtain $\beta\in\operatorname{Br} U[3]$. On any local point the fibre is a product of fields, so compatibility of local invariants with corestriction gives

$$
\operatorname{inv}_v\beta=\sum_j[L_j: \mathbb Q_v]c_v=d_i c_v .
$$

Its sum is nonzero since $3\nmid d_i$. Hence (4) implies (1). Together with (3) implying (2) and rational reciprocity giving (2) implies (5) implies (4), this finishes the equivalence. This argument never infers existence of an adele on an open from separate local points.

Use Theorem I for surface decisions and Theorem III on projective charts in higher dimension. Given the affirmative criterion, one can also require simultaneous irreducibility of finitely many monic polynomials regular on $U$ with invertible discriminants there. The extra test is irreducibility of each over $\mathbb Q(U)$. Indeed the root covers are finite étale over a normal base. Generic reducibility persists by decomposition, and in the other direction avoiding proper subgroup quotients of the joint Galois closure preserves its full arithmetic group.

## Plane curve exception

If a factor is instead a symmetric power of a smooth plane cubic $C$, the Hilbert property always fails. If a rational effective divisor of the indicated degree exists, identify the corresponding Picard variety with its elliptic Jacobian $E$. The Abel map has geometrically integral projective-space fibres. Finitely many translates of doubling cover $E(\mathbb Q)$ by Mordell–Weil. Their pullbacks are integral covers of degree four capturing every rational point, also after taking the other independent factors and restricting to a nonempty open. Without a rational effective divisor there are no rational points to begin with.
