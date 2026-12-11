# Proof of the unified statement

The unified statement in README.md is a conjunction of clauses. Each clause is a theorem of a package of this run or of an earlier package. This file records which theorem proves each clause and checks that the clauses fit together. Nothing here is new mathematics beyond the assembly.

## Clause 1: one moving invariant

Fix E over a field K. "Mordell–Weil data" means the torsion subgroup, the rank, and a set of generators of E(K). Over ℂ(t) the corresponding datum is the Picard number ρ of the Kodaira–Néron model.

| Problem | Statement | Source |
|---|---|---|
| Configuration realisability CUB_E | Decided from (torsion, [rank > 0]); uniformly over ℚ, CUB_ℚ ≡_T POS | PlaneCubicsCarryNoConcurrenceWall, Thms 2, 3 |
| Curve layer and genus-one layer | Over number fields CL ≡_T rank ⊕ Faltings sets; over global function fields CL ≡_T rank; over ℂ(t) CL ≡_tt ρ | CurveLayerOverGlobalFunctionFields Thm 1(c); HilbertTenthForCurvesOverCtAndPicardNumbers Thm C; earlier curve-layer packages |
| H10 of (ℚ; +, 0, 1, Γ_E) | Every Diophantine set is a linear image of a union of Faltings cosets; decidable in rank 0, and relative to Mordell–Weil under the announced effective Faltings cosets | HilbertTenthProblemForAdditionAndAnEllipticCurve |
| Elliptic Skolem nP ∈ V | Infinite part computable from Mordell–Weil data; exceptional set computable under the announced effective Faltings cosets | EllipticSkolemProblemMeetsEllipticSchanuel, Thm 1, Rem 4′ |
| Rank and generator predicates | All decidable under Ш[p^∞] finite for one p (Manin–Cassels) | RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers, Thm 7 |

"Undecidability does not live in the curve" combines two packages:
- RanksOverInfinite… shows the only Σ⁰₂-completeness comes from varying the field;
- PlaneCubics… (off-curve points) and the genus law of HilbertTenthProblemForAddition… (parabola anchor) show that undecidability returns exactly when one leaves the curve.

The clause "BSD is only Π⁰₁" is TheBirchSwinnertonDyerConjectureIsPiOne.

## Clause 2: the two exceptions

- **Weil–Châtelet group.** In GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing, Theorem B, the nilpotent [C_ξ] − [C_{uξ}] depends on ξ ∈ H¹(K, E), not on E(K). Theorem D embeds Ш(E)/Aut(E) in the local–global kernel of K₀. Neither is a function of the Mordell–Weil data: both are visible already when E(K) is trivial and Ш or H¹ is not.
- **Period lattice.** In ReachabilityForTranslationsOnProductsOfEllipticCurves, Theorem D, positivity of every open-target instance across two non-isogenous real curves is equivalent to an elliptic four-exponentials statement about (u_i, ω_i). Inside one isogeny class it is decided (Theorem A). The deciding datum is the archimedean period lattice, not E(K).

## Clause 3: arithmetic extremes

TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily proves the unconditional lower bound (log 5)/2 and the window up to log 6 under announced statement 8. LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements derives the absolute Lang constant from announced statement 8 and Petsche's theorem.

## Consistency checks

- **Mazur's 16 is used twice:** in the 18-point scheme (PlaneCubics…) and in the rank-0 counts 16ⁿ (row "Uniform Bombieri–Lang counts"). Both use only |E(ℚ)_tors| ≤ 16.
- **K₀ nilpotents versus the Desargues read-out.** The K₀ nilpotents need H¹ elements of order 5. The configuration problem never sees H¹, since it works with E(K) only. So the two exceptions are disjoint from Clause 1, as claimed.
- **Over algebraically closed fields** both exceptions disappear: H¹ = 0, and over ℂ all E(ℂ) are isomorphic as groups. This matches the minimal-dimension 4 result for K₀ nilpotents over ℂ (GrothendieckRingNilradical) and the E-independence of CUB_E over ℂ.
