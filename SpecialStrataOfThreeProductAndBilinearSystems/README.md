# SpecialStrataOfThreeProductAndBilinearSystems

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Earlier work combined the effective Mordell and Lang–Vojta statements announced in December 2026 by L. Alpöge and a coauthor (released without proof) with two open problems: BLIN_3 (bilinear systems with three left unknowns) and H_3 (linear systems over Z with three product constraints). Its conclusion was BLIN_3 ≤_T LOGRAT_{κ̄≤1} ⊕ RANK(Q), with H_3 untouched. The companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces decides every non-special surface conditionally on the announced abc. This package applies that to both problems.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | BLIN_3 ≤_T LOGRAT_sp ⊕ RANK(Q): the remaining LOGRAT queries are only the **Campana-special** log rational surfaces, not all κ̄ ≤ 1 ones (promise reduction, as before) | CONDITIONAL on AbcInequalityFields.lean, EffectiveMordell.lean (`Plane`), BombieriLangHeights.lean (`LogarithmicHeights.Special`); uses Campana's characterisation of special surfaces (cited) |
| 2.1 | The product × Pell stratum pq = L(r, t), r² − dt² = up + vq + w is a quartic del Pezzo minus a **4-cycle of lines** {pq = 0, r² = dt²}: a log Calabi–Yau surface with maximal boundary (the Markoff class), with Galois acting by a reflection of the cycle | PROVED (computation) |
| 2.2 | Generic full-pencil strata: boundary a smooth genus-one quartic (the class of x³ + y³ + z³ = k) | PROVED (computation; genericity cited) |
| 2.3 | All two-dimensional residual H_3 strata (normal, reduced boundary) have κ̄ = 0, hence are special: nothing announced, and nothing in the companion package, decides them. The Zariski density of integral points in product × Pell is consistent with the announcement | CONDITIONAL only through the cited "κ̄ = 0 ⇒ special"; consistency PROVED |
| 3.1 | A one-parameter family with undecidable fibre problem cannot have a general-type orbifold base over the parameter line; all the project's Pell families have Euclidean / non-GT bases | CONDITIONAL on AbcInequalityFields.lean |

## Known versus new

Known: Campana's theory of special varieties; Markoff-type log Calabi–Yau surfaces (Ghosh–Sarnak); Baker–Coates.

New:
- the boundary computations for the H_3 strata;
- the sharpening of the BLIN_3 reduction from κ̄ ≤ 1 to specialness;
- the base-orbifold obstruction for universal one-parameter families.

## Weakest step

The degenerate (cone and reducible) members of the H_3 pencils, which were not traced. Campana's "κ̄ = 0 ⇒ special" in the log setting is cited; without it the weaker statement "no GT-orbifold fibration exists" still follows from the log addition formula.

## Open questions

1. Integral points on log Calabi–Yau surfaces with maximal boundary and a reflection Galois action (the product × Pell stratum): is there a descent (as for Markoff surfaces) deciding them?
2. Do the dimension-3 and dimension-4 H_3 strata (log Fano) ever admit a fibration over a GT orbifold curve?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. F. Campana; A. Ghosh and P. Sarnak; M. Gross, P. Hacking and S. Keel; A. Baker and J. Coates. Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces, PowerfulPolynomialValuesDecidabilityBoundary, BilinearThreeLeftUnknownsUnderAnnouncedHeights, ThreeProductSystemsStrata, ThreeProductGenusOneCurves.
