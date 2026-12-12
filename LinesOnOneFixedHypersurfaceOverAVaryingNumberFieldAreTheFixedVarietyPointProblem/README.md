# Lines on one fixed hypersurface over a varying number field are the fixed-variety point problem

**Status: written proof, not independently audited.** This is a partial result. Whether one fixed smooth hypersurface over ℚ has an undecidable "K-line" problem as K varies remains **OPEN**. We prove it conditionally, on a uniform definability hypothesis for real quadratic fields that is open and is implied by an open question of an earlier package.

## Summary

Fix a smooth hypersurface X over ℚ. Its line field spectrum is

  Λ_X = {number fields K : X has a K-line}.

The input K is given by a minimal polynomial. Λ_X is c.e. and closed under passing to larger fields.

By Hexagon 2612.00619 (D. Ganz), Theorem 2.1, applied over ℚ, F(X) ≅ W over ℚ and therefore after every base change. So Λ_X is the point spectrum A_W = {K : W(K) ≠ ∅} of a fixed projective ℚ-scheme, and every A_W arises this way.

**Theorem 1.** For every projective W/ℚ there is a smooth hypersurface X/ℚ with Λ_X = A_W. Conversely, Λ_X = A_{F(X)}.

**Theorem 2 (decidable spectra).** Λ_X is decidable, by one algorithm taking K as input, when F(X) is any of the following:
- finite;
- of dimension ≤ 1 with no geometric component of genus 1;
- hereditarily of general type.

The inputs are effective Mordell uniform in the field (Alpöge et al., statement 16, confirmed), effective Bombieri–Lang (statements 25–27) and Hasse–Minkowski. If F(X) is a smooth genus-one curve C, then Λ_X = {K : C(K) ≠ ∅}, which is open.

**Theorem 3 (conditional).** Assume (UQ): a single existential formula over ℚ defines ℤ inside every real quadratic field ℚ(√p), p an odd prime. Then there is one smooth hypersurface X/ℚ such that {p : X has a ℚ(√p)-line} is c.e.-complete.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Λ_X ranges exactly over the point spectra A_W of projective ℚ-schemes | PROVED |
| 2 | Decidable Λ_X for finite F, curve F without genus-one components, and hereditarily general-type F, uniformly in K | PROVED |
| 2′ | F(X) a smooth genus-one curve without a ℚ-point | OPEN (needs control of Ш over varying K) |
| 3 | Under (UQ): a fixed X/ℚ with c.e.-complete line spectrum along real quadratic fields | CONDITIONAL on (UQ) |
| 3′ | 2612.00619 Theorem 16.1 compactification works uniformly over real quadratic fields not containing √2, using Siegel's four-square theorem | PROVED |
| Q | One fixed X/ℚ with undecidable Λ_X | OPEN |

## Why the hypothesis is needed

- UniformDiophantineIntegersAcrossNumberFields, Theorem 2.1, shows that no single existential formula defines ℤ in all number fields. So any fixed X must exploit a restricted family of fields.
- (UQ) is implied by that package's open question 1 at d = 2 (one formula for all quadratic fields).
- A fixed W cannot read off the field K without some uniformly definable subset: every Diophantine condition over ℚ is Galois-stable. The integers are the natural such subset.

## Prior art

We searched for "fixed variety rational points varying number field undecidable" and for "Fano scheme lines rational points undecidable" and found nothing. The varying-class problem H10(𝒞) studied in HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure is dual to this one: it fixes the class of fields and lets the polynomial vary. Here the polynomial is fixed and the field varies.

## Open questions

1. Unconditionally, is there a projective W/ℚ (equivalently a smooth hypersurface X/ℚ) with undecidable A_W?
2. Is (UQ) true? A Denef–Lipshitz-type uniform construction over the rings of integers of real quadratic fields does not suffice, because points over the field K are needed.
3. Line spectra of fixed hypersurfaces whose Fano scheme is a genus-one curve: decidable relative to Ш data along the varying field?

## Credits

- D. Ganz, Hexagon 2612.00619 (Theorems 2.1 and 16.1).
- L. Alpöge et al. (Dec 2026, confirmed), statements 16 and 25–27.
- M. Bhargava and A. Burungale (arXiv 2612.08971).
- C. L. Siegel (sums of four squares in number fields); M. Davis, H. Putnam, J. Robinson and Y. Matiyasevich.
- Repository packages: UniformDiophantineIntegersAcrossNumberFields, HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure, TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass.
