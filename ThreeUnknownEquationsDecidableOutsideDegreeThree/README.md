# ThreeUnknownEquationsDecidableOutsideDegreeThree

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Is Hilbert's tenth problem decidable for equations in three unknowns? The effective Lang–Vojta height statements
announced by L. Alpöge and coauthor (December 2026, Lean statements without proofs; BombieriLangHeights.lean) decide
integral points on affine varieties all of whose subvarieties of dimension ≥ 2 are of log general type (repository
package PointsOffSpecialSubvarietiesDecidable). This package turns that into an explicit degree threshold for three
unknowns. A degree-d equation whose projective closure and curve at infinity are smooth is of log general type exactly
when d ≥ 4, log Calabi–Yau when d = 3, and log Fano when d ≤ 2.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Smooth closure and smooth curve at infinity: K + D = (d − 3)H; log general type iff d ≥ 4 | PROVED (adjunction) |
| **2.1** | **Degree d ≥ 4, smooth closure and smooth curve at infinity: solvability in Z (or any O_{F,S}) is decidable; infinitude decidable; exact counts computable** | CONDITIONAL on BombieriLangHeights.lean (`FromEquations`, `LogarithmicHeights.Special`) |
| 2.2 | Undecidability locus for three unknowns: empty in degree ≤ 2 (known); proper, hence generic decidability with O(1/H) exceptions, in every degree ≥ 4; degree 3 open | CONDITIONAL for d ≥ 4 |
| **2.3** | **If P(x, y, z) has degree ≥ 4 and its leading form defines a smooth plane curve, the value set P(Z³) is decidable. So a three-unknown polynomial of degree ≥ 4 with undecidable value set must have a singular leading-form curve** | CONDITIONAL, same |
| 3.1 | Smooth surfaces in P³ over a number field: rational points decidable for d ≤ 2 (known), decidable relative to Mordell–Weil ranks for d ≥ 5, outright when the surface has no curves of genus ≤ 1; d = 3, 4 open | CONDITIONAL on BombieriLangHeights.lean (`ProjectiveHeights.Special`) for d ≥ 5 |
| 4.1 | ν(Z) ≥ 4 iff integral points on surfaces in A³ not of log general type are decidable; this class contains the sums of three cubes x³ + y³ + z³ = k, so the lower bound 3 cannot be raised without deciding that problem | CONDITIONAL |
| 4.2 | On families of such surface fibres: infinitude and exact counts decidable fibrewise; finite-fold is Π₁ (vs Π₃ in general) | CONDITIONAL |

## Known versus new

KNOWN: adjunction; Siegel's decision procedure for quadratic equations (and Grunewald–Segal); Hasse–Minkowski; genus-0
integral-point algorithms (Poulakis; Alvanos–Bilu–Poulakis); the conjectural Brauer–Manin decidability for cubic and K3
surfaces; Clemens–Xu on curves in very general surfaces.

New here, as far as we found: the explicit degree threshold for three-unknown Diophantine equations under an effective
Lang–Vojta statement (decidable outside degree 3 on a dense open set of coefficients), the value-set corollary 2.3, and
the reformulation of the bound ν(Z) ≥ 4. These are direct consequences of the announced statements plus adjunction,
and may be folklore among specialists once such statements are assumed.

Reverse direction: the announced statements are consistent with every known three-unknown open problem. Sums of three
cubes, Markoff-type surfaces and product-and-Pell surfaces are all degree 3 or singular at infinity, hence log special,
where nothing is announced.

## Weakest step

The identification of the Lean `LogGeneral` and `IsGeneralType` predicates with classical (log) general type, inherited
from PointsOffSpecialSubvarietiesDecidable. Inside this package everything is adjunction and elimination.

## Open questions

1. Degree 3: are integral points on smooth affine cubic surfaces with smooth cubic curve at infinity decidable (generic
   decidability of UL(3, 3))? This contains the sums-of-three-cubes problem.
2. Surfaces in A³ of degree ≥ 4 with singular curve at infinity: which singularity types keep log general type after
   resolution (computable κ̄ classification)?
3. Four unknowns: very general hypersurfaces of large degree should have all surfaces of log general type, but "very
   general" is not a Zariski-open condition; is the undecidability locus in four unknowns proper in high degree?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangHeights).
S. Lang; P. Vojta; C. L. Siegel; F. Grunewald and D. Segal; H. Hasse and H. Minkowski; D. Poulakis; P. Alvanos and
Yu. Bilu; J.-L. Colliot-Thélène; A. Skorobogatov; H. Clemens; G. Xu; Z.-W. Sun.

Proofs: [Proof.md](Proof.md).
