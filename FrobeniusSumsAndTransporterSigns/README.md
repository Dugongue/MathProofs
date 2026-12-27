# Frobenius sums and transporter signs

Seven research notes for review. The unrestricted deterministic polynomial-time reduction of special-linear tensor isomorphism to ordinary tensor isomorphism over $\mathbb F_3$ remains open.

## Main results

**Over any fixed finite field, both problems lie in $\mathrm{Mod}_m\mathrm P$ for every fixed $m\ge2$, including parity.** Count pairs of cosets of an ambient Sylow subgroup for which an ordinary comparison exists between the cosets. Each pair is testable in polynomial time. Orbit sizes make the resulting count nonzero modulo the chosen prime on every positive instance. The proof allows simultaneous determinant constraints and arbitrary stabilizers.

* [The modular counting theorem](twentyone-modular.md) gives the proof for all fixed fields and moduli. For a fixed prime the corresponding modular oracle also finds comparison matrices, a Sylow subgroup of the source group, and the valuation and leading digit of the comparison count. In defining characteristic a sum of local projections computes invariant spaces and the induced comparison on them by parallel queries.
* [Parity and global signs](twentyone-parity.md) specializes the construction to the original ternary question. Among all successful pairs for the ambient Sylow two-subgroup the full affine sign space occurs an odd number of times and every smaller one occurs evenly. For the unitriangular subgroup, seven normalized ternary sums of ordinary pair indicators suffice. Evaluating these normalized sums on positive pairs with ordinary TI available is equivalent to the requested reduction.

## What Frobenius marking buys

A ternary matrix $g$ preserves the added identity marking under the action $B\mapsto g^{[3]}Bg^{-1}$, with brackets denoting entrywise cubes. This keeps all rational comparisons and gives finite grids in moving coordinates. At a distinct isomorphic ternary target the earlier selector centered on the identity gives zero in both its numerator and denominator. The following construction eliminates that degeneracy.

* [Global polynomial formula](twentyone-global.md) gives an explicit denominator nowhere zero on the entire marked orbit, regardless of the three-part of the stabilizer. For any polynomial observation of degree $d$ invariant under the rational source group on the right, the numerator has degree at most $2c_0+3c_1+4c_2+\lfloor d/2\rfloor$ for $c_j$ scalar table entries of arity $j$. A uniform single coefficient with extra ternary variables realizes the formula without automorphism generators. A separate projection gives a short weight for any supplied three-subgroup.
* [Cancellation and precision](twentyone-arithmetic.md) gives a sharp worst-case three-adic precision for counting fibers, the first surviving characteristic coefficient, and a column normalization dividing out a supplied three-subgroup.
* [Exact sums from spans](twentyone-algebra.md) gives deterministic polynomial-time evaluation with ordinary TI under the earlier adaptive covering hypotheses, including circuit weights with bounded intermediate ranks. The least representation rank of any weight with nonzero sum equals the dimension of the projective cover of the trivial module. This can be superpolynomial even for polynomial-size Sylow subgroups in characteristic three.

## Which evaluations ask for more

* [The identity selector](twentyone-selector.md) recovers the whole rigid comparison from one denominator evaluation at a translated point of the original marked orbit. On nonrigid diagrams one such evaluation encodes Boolean counting modulo three even with elementary abelian three-groups and all signs positive. One evaluation after determinant-preserving padding also handles arbitrary entry weights.
* [Secants and tangent lines](twentyone-geometry.md) shows that the specific unweighted rigid formulas can encode the same counting task away from the marked orbit, including on a secant between known endpoints. The tangent construction uses a matrix entry and the denominator. Related formal specializations yield the permanent. These statements give no hardness claim for the sign problem itself.

The coset counts still range over potentially exponentially many pairs. A polynomial degree bound and a small circuit inside an extraction do not give polynomial-time evaluation. The modular upper bounds do not by themselves give a reduction between the two isomorphism problems.

## Earlier results used in the notes

The following labels refer to sections of *Frobenius marking and exact tensor comparison*. The modular counting and parity arguments above are self-contained with respect to this earlier collection.

* **F**. *A polynomial-degree separating equation for every fixed ternary sign after Frobenius marking*.
* **A**. *From adaptive ordinary decisions to exact counts and signed moments*.
* **E**. *Exact transporter spans and moments in mixed comparison*.
* **R**. *Exact comparison through an arbitrary radical with commutative quotient*.
* **K**. *Rigid transporter search across unboundedly many extension fields*.
* **M**. *Mixed field and matrix factors with an arbitrary radical*.
* **C**. *Compressing arithmetic circuits on transporter matrices*.
