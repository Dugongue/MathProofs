# KorasRussellFormsAndSemiAbelianComplementsAreNotRigid

**Status: written proof, not independently audited.** Main cited inputs: Leuenberger's density property for the Koras–Russell cubic, density property ⇒ Gromov ellipticity (Varolin, Kaliman–Kutzschebauch, Forstnerič), Noguchi's logarithmic Bloch–Ochiai theorem and his degeneracy theorem for holomorphic curves in semi-abelian varieties omitting a divisor. No priority is claimed for the ellipticity of the Koras–Russell cubic, which is known.

## Question

A Diophantine definition of the exponential family E = {(c, e^{cz})} over the ring O(C) of entire functions would need a witness that is *rigid*: its coordinate e^{cz} cannot be moved by another solution with the same jets at finitely many points. The package [OkaFibresAndSemiAbelianTorsorsAreNotRigid](../OkaFibresAndSemiAbelianTorsorsAreNotRigid/) excluded closures that are spray-fibred and semi-abelian complements of torus-stable divisors, and left open the Koras–Russell cubic and divisors that are not torus-stable. This package closes the first and the constant case of the second.

## Results

| Claim | Status |
|---|---|
| **Theorem A.** Every twisted form (over a finite extension of C(z)) of a smooth affine variety with the holomorphic density property, in particular of the Koras–Russell cubic x²y + x + s² + t³ = 0, carries no witness rigid in a transcendental function | PROVED (Leuenberger + density ⇒ elliptic, cited) |
| **Corollary A′.** The families x²y + x + a(z)s² + b(z)t³ = 0 are such twisted forms | PROVED |
| **Theorem B.** G_0 semi-abelian over C, D_0 any effective divisor (not necessarily torus-stable) with G_0 ∖ D_0 affine: every entire point of G_0 ∖ D_0 has image closure b + H with H a subtorus and b + H ⊂ G_0 ∖ D_0; its closure over C(z) is a torus coset, and the witness is rigid in no transcendental function | PROVED (Noguchi cited) |
| Constant models only up to C(z)-isomorphism (finitely many bad fibres), isotrivial after a finite extension, non-constant abelian schemes (family big Picard), non-isotrivial Koras–Russell type families | OPEN |
| Is E Diophantine over O(C)? | OPEN |

Net effect: the twisted Koras–Russell class, the last named non-flexible candidate, is not a source of rigid witnesses; a rigid witness must now avoid Gromov-elliptic fibres even when the algebraic symmetries are degenerate, and among semi-abelian complements it can only come from genuinely non-constant or non-trivially twisted families.

## Method

Theorem A: the Koras–Russell cubic is not algebraically flexible (its locally nilpotent derivations all vanish on x = 0), but it has the holomorphic density property (Leuenberger), so complete holomorphic vector fields span every tangent space and it is Gromov-elliptic; the Oka principle with jet interpolation then moves any transcendental coordinate. Theorem B: by Noguchi's logarithmic Bloch–Ochiai theorem the image closure is a translate b + H of a semi-abelian subvariety; by Noguchi's degeneracy theorem for curves omitting a divisor, b + H cannot meet D_0; a closed semi-abelian subvariety of an affine variety is a torus; the coset theorem for entire sections of tori and the linear-group moving theorem finish.

## Open questions

1. Theorem B when the constant model is reached only by a C(z)-isomorphism, so the curve may meet D_0 or the boundary at finitely many points.
2. Semi-abelian schemes that become constant only after a finite extension (curves on finite branched covers of C).
3. The family big Picard hypothesis for complements of ample divisors in non-constant abelian schemes.
4. A parametric density property for non-isotrivial families of Koras–Russell type.
5. Is E Diophantine over O(C)?

## Credits

- M. Leuenberger (density property of the Koras–Russell cubic); D. Varolin, S. Kaliman, F. Kutzschebauch, F. Forstnerič (density property, ellipticity, Oka theory); M. Gromov; M. Koras, P. Russell, L. Makar-Limanov.
- J. Noguchi (logarithmic Bloch–Ochiai; curves in semi-abelian varieties omitting a divisor); J. Noguchi, J. Winkelmann, K. Yamanoi (second main theorem).
- Diophantine problems over entire functions: D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux.
- Earlier packages of this repository: [OkaFibresAndSemiAbelianTorsorsAreNotRigid](../OkaFibresAndSemiAbelianTorsorsAreNotRigid/), [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/), [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/), [EntireSectionsOfTwistedToriAreCosets](../EntireSectionsOfTwistedToriAreCosets/).

See [Proof.md](Proof.md).
