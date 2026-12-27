# Where the determinant goes under classical changes of group

Let $k=\mathbb F_3$. We distinguish the ordinary isomorphism problem for three independent general linear maps, the corresponding determinant-one problem, and isometry problems for one map. An oriented comparison asks for a specified sign in the supplied bases. The reductions below use the same ground field unless a quadratic extension is explicitly specified.

## What changing the oracle gives

On $H=X\oplus X^*$ use the alternating or symmetric hyperbolic pairing
$$
\langle(x,f),(y,h)\rangle=h(x)\mp f(y).
$$
Every $g$ on $X$ extends by $g\oplus g^{-t}$. On the quadratic extension $E=\mathbb F_9$ with conjugation $\sigma$ the Hermitian version uses $g\oplus(g^\sigma)^{-t}$. For $g$ rational over $k$ all three extensions have determinant one on the doubled space. In particular imposing special orthogonal or special unitary determinant on this lift does not test the original sign.

For independent tensor actions, pad a covariant tensor into the first halves. A transporter respects its minimal supports by contraction, and the induced maps between these supports extend to general linear maps between the original spaces in matching formats. Conversely the displayed lifts work. This is the support argument of [Hyperbolic Embeddings for Tensor Isomorphism](https://hexagonmath.org/pdf/2612.06535v1). For the symmetric case one can enlarge the hyperbolic spaces to standard dot-product spaces by a bounded complement over $k$. Indeed pairs of equal diagonal signs can be negated simultaneously by the sum and difference basis. For the reverse decision use the original tensors and the fixed pairings as a bounded-order tensor diagram, then [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

For clarity, a unitary comparison over $E$ reduces to ordinary tensor comparison over $k$ by restriction of scalars. Require multiplication by the extension generator as a fixed operator. Express tensor products over $E$ by their bilinear product arrows on underlying ternary spaces, and express the Hermitian form as a bilinear map over $k$ with pointwise fixed output $E$. For the other direction it is important to enforce descent. The following paragraph spells out this condition at the level of a system.

On the doubled spaces with standard hyperbolic Hermitian matrix also impose the symmetric bilinear pairing of the very same matrix. A matrix preserving both is fixed by $\sigma$ by canceling the invertible matrix in the two isometry equations. Ternary hyperbolic lifts preserve both. Thus the padded tensor plus these pairings as a unitary system gives exactly the desired comparison. For passage from systems to a single unitary tensor one needs a unitary packing theorem, not the general linear packing theorem alone. The earlier *Classical tensor isomorphism and code equivalence*, unitary section, treats the fixed-field comparison. Merely comparing the padded tensors after extending coefficients would a priori allow extension-field transporters. None of the results below uses that shortcut.

## A common hard family for symmetric and alternating forms

Let $A$ be a commutative unital local $k$-algebra of even dimension $a$, residue $k$, with radical cube zero. Use $W=A\oplus A\oplus A^*$. We construct both a symmetric and an alternating concise trilinear form on $W$. Give the value
$$
F(x,y,\lambda)=\lambda(xy)
$$
on the three different summands in the displayed order. Extend by symmetry or alternation, setting repeated summand triples to zero. For the symmetric version the formal cubic polynomial $p(x,y,\lambda)=\lambda(xy)$ has this full polarization, defined by taking the coefficient of $stu$ on three vectors with parameters $s,t,u$. No division by six is involved.

**Proposition.** For two such tables of equal size the attainable signs of single-map isometries of either form are exactly the attainable signs of algebra isomorphisms. In fact the same assertion holds for formal cubic equivalences, and the determinant triples of independent transporters of either trilinear form are precisely the corresponding diagonal triples of signs. Here and below this last statement concerns sign sets, not equality of the three maps.

Conciseness follows by using the unit and evaluation. Consider triples of operators $D_i$ such that applying $D_i$ in slot $i$ gives the same form for all three choices. Each operator preserves the summands. Indeed use two arguments from one summand and a third from another. Applying the operator on the third gives zero. Applying it on one repeated argument tests its component in the missing summand against all pairs in the other two, which separates that component. Vary the third summand. Now on one ordering the equality says
$$
(D_1x)y=x(D_2y)=D_3^t(xy).
$$
Putting either input equal to one shows all three indicated actions are multiplication by the same element, transposed on the dual. Permuting summands over slots connects all nine slot-summand positions: each triple has three distinct slots and summands, and any two permutations differing by a transposition share a position. Thus the entire centroid of triples is the diagonal copy of $A$ in this representation.

Conjugation by an independent transporter identifies the centroid algebras, giving one algebra isomorphism $\alpha$ for all slots. The map $L_\alpha=\alpha\oplus\alpha\oplus\alpha^{-t}$ is a simultaneous transporter and has sign $\det\alpha$. Dividing each original map by this reference leaves an $A$-linear automorphism of $W$.

Every such automorphism has positive determinant. Here is a proof avoiding any freeness assumption on $A^*$. Both $A$ and $A^*$ have endomorphism ring $A$ acting by multiplication or its transpose, by duality and evaluation at one. A unit acts with the same residue scalar on every radical layer of $A$, hence has determinant one by even dimension, also on $A^*$. If the two modules are isomorphic, ordinary block elimination over a local ring reduces an invertible matrix to shears, exchanges of even-dimensional copies, and unit actions. Otherwise a composite $A\to A^*\to A$ cannot be a unit, since the spaces have equal dimension and both maps would be isomorphisms. In the identity obtained by multiplying an automorphism by its inverse, the first diagonal entry is a sum of composites, at least one a unit by locality. It must pass through an $A$ copy. Exchange those copies if necessary, eliminate its row and column by determinant-one block shears, and repeat on the remaining $A$ copy. This proves the assertion. A polynomial equivalence preserves polarization and the reference also preserves the cubic itself, giving the polynomial claim.

By *One residue field and one constrained mode suffice over the ternary field*, even-dimensional local algebra orientation already suffices for unrestricted ternary special-linear tensor comparison using at most seven nonadaptive tests. The proposition therefore gives the same reduction to any of the displayed single-map comparisons on the constructed family. The reverse on this family follows by passing to independent special-linear transporters, with a common target frame change to select the requested sign. The dimension is $3a$. This supplies a local-centroid version complementary to *The unrestricted determinant question on alternating trilinear forms*, which treated scalar centroids.

## One spinor constraint

Regard either trilinear form as a tensor supported on $X=W^*$ in $H=X\oplus X^*$, with quadratic form $q(x,f)=f(x)$. Use one simultaneous orthogonal map on all slots. The support is exactly $X$, so every orthogonal transporter preserves that maximal totally singular subspace. Its matrix is a product of a Levi map $g\oplus g^{-t}$ and a unipotent shear. The shear is upper triangular with identity diagonal blocks by the pairing equation, and has order dividing three. Every such transporter has determinant one on $H$.

Use the spinor norm with reflections in nonsingular vectors $v$ mapped to the square class of $q(v)$. On this parabolic the spinor norm is precisely $\det g$ modulo squares. Indeed shears of odd order contribute trivially, as do lifts of elementary additions. On a hyperbolic pair $e,f$, the product of reflections in $e+tf$ and $e+f$ scales the two axes by $t^{-1},t$ and has spinor class $t$. Diagonal maps and elementary additions generate the general linear group. Over $k$ the square class distinguishes the two signs. This calculation also permits defining the character on the parabolic directly by the restriction determinant.

Consequently unrestricted special-linear comparison is equivalent under constant-query reductions to a **single simultaneous orthogonal map with prescribed spinor class** on these padded symmetric tensors, and separately on these padded alternating tensors. In the reverse direction restrict back to the given first half and use the proposition. No decision procedure for arbitrary spinor constraints is assumed. With only the full orthogonal group, or only ambient determinant one, the same comparisons detect ordinary equivalence and forget the orientation. This pinpoints the extra bit that a reduction through an orthogonal oracle must still obtain.
