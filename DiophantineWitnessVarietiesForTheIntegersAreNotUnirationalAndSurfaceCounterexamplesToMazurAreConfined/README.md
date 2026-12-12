# Diophantine witness varieties for the integers are not unirational, and surface counterexamples to Mazur are confined

**Status: written proof, not independently audited.**

## Summary
ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). One archimedean continuity argument, with ℤ closed and discrete in ℝ and ℂ, plus subanalytic finiteness, gives three results:

1. a restriction on the geometry of every Diophantine definition of ℤ;
2. the reduction of the surface case of Mazur's conjecture to four explicit classes;
3. the same reduction for the Hindry–Silverman union form of Bombieri–Lang.

## Main theorems
**Theorem 1 (witness geometry).** Take any Diophantine definition, with any number of unknowns, of any infinite subset of ℤ, or more generally of any infinite set that is closed and discrete at one archimedean place. Look at the Zariski closure of its witness points; every dense component on which the integer coordinate is nonconstant has these properties:
- it is not dominated by ℙ^m × A for any abelian variety A with A(K) dense;
- in particular it is not K-unirational, not K-rational, and not K-birational to ℙ^m × A or to C × ℙ^m;
- by Bombieri–Lang (Alpöge statement 25) it is also not of general type.

**Theorem 2 (Mazur for surfaces).** At every archimedean place, the following surfaces satisfy Mazur's conjecture:
- surfaces with non-dense points, which includes all surfaces of general type by Bombieri–Lang;
- surfaces that are K-birational to ℙ², to E × ℙ¹, or to an abelian surface.

So a surface counterexample, which is the open case d_M(K, v) = 2, must be of one of four types:
- (R) geometrically rational but not K-rational;
- (E) an irrational conic bundle over a positive-rank elliptic curve;
- (K0) K3, Enriques or bielliptic;
- (K1) properly elliptic.

**Theorem 3 (BL union form).** The Hindry–Silverman union form of Bombieri–Lang holds for:
- all curves;
- all K-unirational varieties;
- all varieties K-birational to ℙ^m × A with A(K) dense;
- the surfaces of Theorem 2.

The method is that every K-point on a K-rational curve lies in an elliptic image, through a degree-2 map E → ℙ¹. So any counterexample to the union form lies outside these classes. The witness components of Theorem 1 are exactly such candidates.

## What changed
- **AbelianImagesAndDiophantineIntegersOverEveryNumberField.** There the union form was left OPEN with no structure. It now has a list of classes where it holds and a list of four surface types where a counterexample must live.
- **HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField (§4, d_M ≥ 2).** The lower bound stays at 2, but the surface case is now confined to four classes.
- **MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField.** By Theorem 1, the counterexamples built there from definitions of ℤ are never unirational, rational or of abelian type.

## Open questions
- A surface counterexample to Mazur in classes (R), (E), (K0) or (K1).
- The union form for K3 and elliptic surfaces.
- Whether a witness component can be rationally connected over K̄.

## Credits
L. Alpöge et al. (abc, Bombieri–Lang; confirmed); M. Bhargava, A. Burungale; G. Faltings; B. Mazur; M. Hindry, J. Silverman; J. Koenigsmann; E. Bierstone, P. Milman (subanalytic sets).
