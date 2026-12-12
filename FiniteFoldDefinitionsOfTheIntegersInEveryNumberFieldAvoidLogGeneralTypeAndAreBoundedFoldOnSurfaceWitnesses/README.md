# Finite-fold definitions of the integers in every number field avoid log general type and are bounded-fold on surface witnesses

**Status: written proof, not independently audited. Partial result: it constrains finite-fold definitions and does not construct or exclude one.**

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Whether "X(K) is infinite" is Π⁰₂-complete over K is tied to the classical question over ℤ: Inf_K ≤_m Inf_ℤ, and the converse reduction needs a *finite-fold* existential definition of ℤ (or ℕ) in K, i.e. one in which every integer has only finitely many witnesses.

This package asks what such a definition must look like, using three confirmed statements of Alpöge et al.:
- Lang–Vojta for integral points (statement 25: integral points on a pair of log general type are not Zariski dense);
- the uniform Mordell count (statement 22: #C(F) ≤ Ack(11, g+d+5) for a curve of genus g ≥ 2 over a field F of degree d);
- uniform torsion (statement 32).

The integer coordinate of a witness point is integral at every finite place. That makes the witness points *integral points* with respect to the polar divisor of the integer coordinate, so Lang–Vojta applies. This is a non-archimedean constraint, independent of the archimedean one in DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined.

## Main theorems

Let S ⊆ O_K be infinite and not thin (for example S = ℤ or ℕ: Lemma 0.3), and let S = π(Y(K)) be any existential definition, with π the coordinate carrying the defined element. Let Z range over the irreducible components of the Zariski closure of Y(K).

**Theorem A (witness geometry).** Some component Z has the following properties:
1. dim Z ≥ 2, π|_Z is nonconstant, and π(Z(K)) is not thin. Every curve component has thin image.
2. Let Z̃ be a smooth projective model on which π extends to a morphism to ℙ¹, with D = (π^*∞)_red a normal-crossings divisor. Then the pair (Z̃, D) is **not of log general type**. In particular Z is not of general type.
3. Z is not birational to an abelian variety.

**Theorem B (finite fold forces bounded fold on surfaces).** Suppose the definition is finite-fold and the component Z of Theorem A is a surface. Then:
- π|_Z has geometrically connected fibres, and its general fibre has genus g ≥ 1;
- the number of witnesses per value on Z is **uniformly bounded**: by Ack(11, g + [K:ℚ] + 5) if g ≥ 2, and by the uniform torsion bound T([K:ℚ]) if g = 1;
- if g = 1, infinitely many fibres over S are genus-one curves with a point whose Jacobian has rank 0.

**Corollary C.** A finite-fold definition of ℕ in K, which together with finite-fold representations over ℕ would make "X(K) infinite" Π⁰₂-complete over K, must have a non-thin witness component Z with dim Z ≥ 2 and (Z̃, π^*∞) not of log general type. If that component is a surface, it is a genus ≥ 1 fibration over the integer line with boundedly many witnesses per integer. Genus-0 fibrations (conic bundles, rational and ruled surfaces fibred by π) are excluded on that component.

## What changed

- **DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined:** its Theorem 1 (archimedean: not dominated by ℙ^m × A, not unirational, not general type) gains a non-archimedean companion: the pair (Z̃, π^*∞) is not of log general type. Theorem A.3 is proved there by a different route; here it follows from Lang–Vojta.
- **InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField** and **WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses:** the open item "can the confirmed statements produce finite-fold representations?" gets a partial answer. The confirmed statements do not produce one, but they force its shape (Theorem A) and upgrade finite-fold to bounded-fold on surface witnesses (Theorem B).

## Open questions

1. Is there a finite-fold existential definition of ℤ in some number field (ℚ included)? Even a bounded-fold definition of any infinite non-thin subset of ℤ.
2. Is the log Kodaira dimension condition automatic for genus ≥ 2 fibrations over ℙ¹ with boundary one fibre, or can such a pair be log non-general type with dense integral points?
3. Does finite-fold imply bounded-fold on witness components of dimension ≥ 3?

## Credits

L. Alpöge et al. (Dec 2026, confirmed; statements 22, 25, 32); M. Bhargava, A. Burungale (arXiv 2612.08971); P. Vojta; S. Lang; J.-P. Serre (thin sets); G. Faltings; L. Merel; M. Davis and Yu. Matiyasevich (finite-fold representations).

Files: [Proof.md](Proof.md).
