# Effective Mordell and the Manin project: index

This index covers thirteen packages. Each applies the effective, sharp and uniform Mordell statements announced by L. Alpöge and a coauthor in December 2026 to Hilbert's tenth problem, product and bilinear (Manin) systems, Pell families, and degree sets.

**Status.** Every package is a written proof that has not been independently audited. Here, results that use the announced statements are treated as PROVED, with the statements named. The full proofs of those statements are not yet public. Several packages are PARTIAL; this is marked below.

**Announced statements used** (Lean statement files, December 2026): EffectiveMordell (`Plane`), MordellPlaneCurves, EffectiveMordellSharp (`AllDegrees.Mordell`, `AllDegrees.Siegel`, `Superelliptic`, `SmoothPlane`), SharpMordellConjecture, UniformMordellCount, UniformMordellCountSharp. A few packages also use AbcInequalityFields, UniformBombieriLang and LogarithmicHeights.

## Packages

| Package | Main result |
|---|---|
| [RationalPointsOnHigherGenusCurvesInNP](../RationalPointsOnHigherGenusCurvesInNP/) | Whether a genus ≥ 2 curve has a point over K is in NP, uniformly in K; the genus ≥ 2 condition is promised, not checked. All points can be listed in EXP. Unconditional lower bound: the height bound must be linear in the coefficient height and the discriminant term. |
| [IntegralPointsThueMahlerAndTwoUnknownComplexity](../IntegralPointsThueMahlerAndTwoUnknownComplexity/) | Thue and Thue–Mahler equations are in NP, and so are S-integral points on hyperbolic curves. Two-unknown equations over N are NP-complete outside one Pell-type genus-0 case, which is OPEN. |
| [BoundedFoldVersusFiniteFoldOnCurveFamilies](../BoundedFoldVersusFiniteFoldOnCurveFamilies/) | Over Z, bounded-fold on curve families is Σ₂-complete; this is unconditional. Over Q and number fields, finite-fold equals bounded-fold and is Π₁-complete. Over Q that collapse is equivalent to weak uniformity. |
| [UniformCountsOnCurveStrataOfProductSystems](../UniformCountsOnCurveStrataOfProductSystems/) | H_n instances that are curves: the solutions on genus ≥ 2 components are bounded by a function of n alone. Genus 0 and genus 1 strata over Z have unbounded counts. |
| [FieldUniformTwoUnknownEquationsAndRankDegrees](../FieldUniformTwoUnknownEquationsAndRankDegrees/) | Two-unknown H10 over all number fields at once is Turing-equivalent to ranks over number fields, and is bounded by ranks of abelian varieties over Q. D_2(K) is Σ₁-complete exactly when RANK(K) computes the halting problem. |
| [ManinBilinearSystemsCurveSlices](../ManinBilinearSystemsCurveSlices/) | Manin systems of quotient dimension ≤ 1 are decidable relative to RANK(Q) for every B. For B = uv they are equivalent to it. The integral slice is decidable apart from one Pell divisibility residue. |
| [SharpMordellClausesAbcHallAndOptimality](../SharpMordellClausesAbcHallAndOptimality/) | Reads the sharp statement clause by clause. Its genus-0 clause is exactly uniform abc; its genus-1 clauses give Hall and Szpiro; the only thing beyond abc is uniformity in moduli. |
| [SharpMordellInFamiliesSterilityAndPellParameters](../SharpMordellInFamiliesSterilityAndPellParameters/) | Sterility: specialising in families gives finiteness only over hyperbolic parameter orbifolds, so product × Pell strata are untouched. Bound on perfect-power Pell values. |
| [ChevalleyWeilDescentAndAnnouncedMordellHeights](../ChevalleyWeilDescentAndAnnouncedMordellHeights/) | The degree-uniform Mordell clause implies the Siegel clause and an explicit weak abc over every number field. |
| [EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata](../EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata/) | Étale descent decides no H_3 or BLIN_3 stratum that was not already decidable. Proved through Riemann–Hurwitz and the invariance of κ̄ and of Campana-specialness. |
| [TwoUnknownPellExponentialEquationsOverTheIntegers](../TwoUnknownPellExponentialEquationsOverTheIntegers/) | PARTIAL. One Pell-exponential equation in base and index is equivalent to D_2(Z), so it is decidable. Unconditionally, there is a bound on the index that is uniform in the base. The least undecidable number of unknowns in this language is between 3 and 11. |
| [SuperellipticAndFermatQuarticBoundsForUnitAndThueMahlerEquations](../SuperellipticAndFermatQuarticBoundsForUnitAndThueMahlerEquations/) | PARTIAL. Explicit bounds for unit equations, S-unit sums and Thue–Mahler, and a count bound for unit equations. Euclidean powerful-value cells such as type (2,2) are out of reach of the entire Mordell family. |
| [PolynomialImageDegreeSetsDecidabilityLadder](../PolynomialImageDegreeSetsDecidabilityLadder/) | PARTIAL. Polynomial-image degree sets are recursive for n ≤ 2. The sums-of-three-cubes set is a degree set. The least undecidable rung is between 3 and 12. |

## What changes for the Manin project

- **Decided now:** genus ≥ 2 and hyperbolic curve strata, with explicit bounds and complexity mostly in NP. This includes Q-BLIN slices of quotient dimension ≤ 1 relative to RANK(Q), and two-unknown Pell-exponential equations.
- **Reduced exactly to RANK:** genus-1 strata, and two-unknown H10 uniformly over number fields.
- **Untouched (special / log Calabi–Yau):** H_3 surface strata, product × Pell, the BLIN_3 special residue, and Euclidean powerful values (type (2,2)). Neither descent nor family specialisation can reach them.

## Open questions

- Is there NP-hardness inside the hyperbolic stratum?
- Do short certificates for C(K) = ∅ exist?
- The Pell-type genus-0 residue with two places at infinity.
- Simultaneous Pell over number fields, for r ≥ 3.
- The few-left-unknowns table (BLIN_r, LinHTP).
- Is sums of three cubes recursive?
- Type (2,2).

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz; announcement x.com/__alpoge__/status/2130080183470411888). Classical authors are cited in the individual packages.
