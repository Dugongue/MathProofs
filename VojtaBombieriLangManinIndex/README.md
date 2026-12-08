# VojtaBombieriLangManinIndex

**Status: index of written proofs, not independently audited.** Results marked conditional depend on the Vojta / Bombieri–Lang statements announced by L. Alpöge and coauthor in December 2026 (`VojtaConjecture.lean`, `BombieriLangConjecture.lean`, `BombieriLangHeights.lean`, `BombieriLangHypersurface.lean`, `UniformBombieriLang.lean`, from alpo.ge/statements_only.tar.gz). Only the Lean statements are public; the proofs have not been released.

This package indexes the eleven packages that apply these statements to the Manin / Hilbert's tenth problem project: H10 in many unknowns, product systems H_n, three-product systems, product × Pell, degree sets, solution-count levels, and the announced statements' own consistency.

## Packages

| Package | Input used | Main result |
|---|---|---|
| [IntegralPointsInManyUnknownsUnderAnnouncedLangVojta](../IntegralPointsInManyUnknownsUnderAnnouncedLangVojta/) | `LogarithmicHeights.Special` | Integral points on log general type W are bounded in height or lie in a computable proper closed set independent of the field. H10 in n unknowns over Z reduces to non-log-general-type varieties of dimension 2..n−1. A smooth-at-infinity hypersurface or complete intersection in A^n is log general type iff Σd_i ≥ n+1. 3 ≤ ν(Z) ≤ 11 unchanged |
| [GenericHyperbolicEquationsUnderAnnouncedHeights](../GenericHyperbolicEquationsUnderAnnouncedHeights/) | `Hyperbolic` clauses + Brotbek–Deng, Demailly | H10 over Z, N, Q and every number field is decidable on a dense Zariski-open set of degree-d polynomials in N unknowns once d ≥ ⌊(e(N−1))^{2N}/3⌋. Many-variable Thue and generic systems with 2c ≥ N |
| [LangExceptionalSetOfGeneralTypeHypersurfaces](../LangExceptionalSetOfGeneralTypeHypersurfaces/) | `BombieriLangHypersurface` | The exceptional set is an explicit, field-independent finite union of bounded hypersurface sections. Smooth surfaces of degree ≥ 5 in P³ have finitely many curves of geometric genus ≤ 1, of bounded degree. Lang's locus computable in dimension ≤ 3. Smooth quaternary forms of degree ≥ 5 reduce to two-variable H10 over Q |
| [BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces](../BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces/) | `BombieriLangHypersurface` | The OneHypersurfaceOver clause follows from GeneralOver (sketch); discriminant lower bounds for fields cut out by rational lines |
| [UniformBombieriLangCountSpectraBeyondCurves](../UniformBombieriLangCountSpectraBeyondCurves/) | `UniformBombieriLang` | The uniform Bombieri–Lang count implies the announced uniform Mordell count. On varieties whose subvarieties of dimension ≥ 2 dominate general type: explicit Ackermann-size counts, "infinitely many points" is Σ₁, finite-fold = bounded-fold, Π₁-complete |
| [ProductSystemsBandUnderUniformBombieriLang](../ProductSystemsBandUnderUniformBombieriLang/) | `UniformBombieriLang`, `LogarithmicHeights.Special` | Generic H_n of shape k is of general type exactly for n+1 ≤ k ≤ 2n−2 (unconditional). At k = n+1 at most ack(23, n+2) rational solutions; generic H_n at k = n+2 decidable for all n ≥ 3. The statements are silent at k ∈ {2n−1, 2n}, the whole open band of H_3 |
| [CampanaPointsOnPlaneOrbifoldsInSixProductSystems](../CampanaPointsOnPlaneOrbifoldsInSixProductSystems/) | truncated `vojtaExplicit` | m-full values of smooth F(a,b) with deg F·(1−1/m) > 2 lie on an explicit curve or have bounded height. F(a,b) = c⁴d⁵ solved up to the Euclidean (2,2) problem |
| [TruncatedVojtaOnLogCalabiYauProductStrata](../TruncatedVojtaOnLogCalabiYauProductStrata/) | truncated `vojtaExplicit` | Generic strata with 2e ≤ s have no general-type Campana fibration in any base dimension; the H_3 strata are untouched and 3 ≤ m* ≤ 99 does not move. Product × Pell decidable when both factors are m-full |
| [VojtaBoundedDegreeClausesOnCurvesAndUniformity](../VojtaBoundedDegreeClausesOnCurvesAndUniformity/) | `vojtaBothDegrees` clause (i) | Points of degree ≤ r on curves computable uniformly in the field; points of degree e < (δ−1)/2 on smooth plane curves finite and computable. Consistency with Levin (2010) and with Masser (2002): Masser refutes only the exponent-exactly-1 form, not clause (i) |
| [RationalPointsOnGeneralTypeVarietiesDimensionShift](../RationalPointsOnGeneralTypeVarietiesDimensionShift/) | `ProjectiveHeights.Special` | Rational points on general-type (k+1)-folds have the Turing degree of rational points on all k-folds (lower bound unconditional). Every general-type surface has finitely many curves of geometric genus ≤ 1. Dimension-4 gap narrowed to strict Calabi–Yau threefolds |
| [AnnouncedVojtaAbcSzpiroRothRedundancies](../AnnouncedVojtaAbcSzpiroRothRedundancies/) | Vojta, abc, Szpiro, Roth statements | AbcInequalityFields is redundant given AbcInequalityRelative; both Szpiro clauses follow from the announced abc; Szpiro over fields follows from Vojta alone. Vojta's constants are weaker than the announced abc and Roth constants (no conflict) |

## Dependency web

- **Log Lang–Vojta (`LogarithmicHeights.Special`)** → integral points in n unknowns, the log-general-type threshold Σd_i ≥ n+1, H_n at k = n+2.
- **Projective heights (`ProjectiveHeights.Special`, `Hyperbolic`)** → generic hyperbolic equations, the dimension shift, Lang's locus in dimension ≤ 3.
- **Hypersurface clause** → explicit exceptional sets, quaternary forms, genus ≤ 1 curves on surfaces in P³.
- **Uniform Bombieri–Lang** → count bounds, Σ₁ / Π₁ levels, the H_n general-type band; implies the announced uniform Mordell count.
- **Truncated Vojta** → Campana points on plane orbifolds (six-product systems); its only new content beyond abc and orbifold Mordell is Campana conditions on bases of dimension ≥ 2.
- **Bounded-degree Vojta, clause (i)** → points of bounded degree on curves, uniform in the field.

## Consequences for the Manin project

| Object | Effect |
|---|---|
| H10 in n unknowns over Z, N | reduces to non-log-general-type subvarieties; generic decidability from degree (e(N−1))^{2N}/3 |
| ν(Z), ν(N), m* | unchanged: 3 ≤ ν(Z) ≤ 11, 3 ≤ ν(N) ≤ 9, 3 ≤ m* ≤ 99 |
| Product systems H_n | general type exactly at n+1 ≤ k ≤ 2n−2; decidable at k = n+2; silent at k ∈ {2n−1, 2n} |
| Three-product systems H_3 | log Calabi–Yau strata untouched by every announced Vojta/Bombieri–Lang statement |
| Product × Pell | decidable when both factors are m-full, not when only one is |
| Degree sets | smooth quaternary forms of degree ≥ 5 reduce to two-variable H10 over Q |
| Solution-count levels | "infinitely many" Σ₁, finite-fold = bounded-fold Π₁-complete on the dominated-by-general-type class |

## Open questions

1. The H_3 open band k ∈ {2n−1, 2n} and the log Calabi–Yau strata: no announced statement reaches them.
2. The four-unknown gap: can a smooth-at-infinity log-general-type V ⊂ A⁴ contain a log-special surface with unknown integral points?
3. Is the generic open set in the hyperbolic decision procedure decidable for a given integer polynomial?
4. Three-dimensional Campana bases under truncated Vojta.
5. Clause (i) uses the unramified support, which is stronger than the form Masser (2002) leaves open: is there a wild-ramification counterexample?
6. Does any combination of the announced statements give the announced linear Roth threshold?

## Credits

L. Alpöge and coauthor (announced statements, December 2026). P. Vojta; E. Bombieri; S. Lang; F. Campana; D. Masser; A. Levin; G. Brotbek and Y. Deng; J.-P. Demailly; C. Hacon, J. McKernan and C. Xu; O. Debarre and M. Klassen; L. Caporaso, J. Harris and B. Mazur; D. Abramovich; R. Zhang (survey). Individual packages list their sources.
