# Consistency audit of the number-field Hilbert-tenth packages, and the unconditional rational counts

Status: written proof, not independently audited.

## 0. Convention

(★): ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). All 41 Alpöge statements are theorems in our convention.

**Counting convention.** Over ℚ the unconditional many-one count is 27: HTP_27(ℚ) is Σ⁰₁-complete (Z.-W. Sun, arXiv 2610.20691). The count 22 holds only under the retained premises of the external 3k+8 selector (ℤℚ Diophantine Project); abc over ℚ (Alpöge statement 4) removes the abc premise of that route but not the selector premises. Every quadratic-field count in the repository (54 for ℚ(i); 101 / 114 for real / imaginary quadratic fields; 102 / 115 for all subrings at once) rests on retained inputs of the ℤℚ Diophantine Project number-field theorem (carrier and rank inputs) and is not unconditional in our convention; none of them uses the 3k+8 selector. No explicit unconditional count is known for any K ≠ ℚ.

We read the fifty content packages of the five rounds against each other and against this convention. Below, each item gives the package, the claim as written, why it conflicts, and the corrected statement with its proof.

## 1. Count labels

**Item 1 (OneEquationIndependentOverEverySubringOfANumberField, Corollary 2.2).** The table gives ν(ℚ) ≤ 22 with the justification "abc over ℚ is Alpöge's theorem", without the selector premises.

**Proposition 1.1.** ν(ℚ) ≤ 27 unconditionally; ν(ℚ) ≤ 22 under the 3k+8 selector premises.

*Proof.* Lemma 2.1 of that package: if K₀ ≤_m HTP_n(R) by a computable reduction, then ν(R) ≤ n. Sun's theorem gives such a reduction with n = 27 over ℚ. The 22 needs the 22-unknown reduction, which keeps the selector premises. ∎

The rows ℚ(i) 54, quadratic 101 / 114 and subrings 102 / 115 of the same table keep their retained premises (the package says so in a footnote; the table should carry the label).

**Item 2 (FewLeftUnknownsOverEveryNumberField).** The "what changed" table says BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 23, "from the 22-unknown count, now unconditional in our convention". Its own main theorem 4 says the thresholds "carry the named inputs of the cited count packages". The two statements of the same package disagree.

**Proposition 1.2.** BLIN_r(ℚ) is Σ⁰₁-complete for every r ≥ 28 unconditionally, and for r ≥ 23 under the selector premises.

*Proof.* Theorem 1.1 of that package: HTP_{r−1}(R) ≤_m BLIN_r(R) over every commutative ring, with integer data, and BLIN_r(ℚ) is c.e. Take r − 1 = 27 (Sun), resp. r − 1 = 22 (selector). Monotonicity in r: an instance of BLIN_r is an instance of BLIN_{r+1} with a zero matrix added. ∎

This restores the round-1 value of HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns, Corollary 5.2 (r ≥ 28), which the table had marked as superseded.

**Item 3 (TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField, Theorem 3.1(c)).** The table gives d(ℚ) ≤ 21, d(ℚ(i)) ≤ 53, real quadratic ≤ 100 / 101, imaginary quadratic ≤ 113 / 114, with no premise labels, and the summary table says "d(K) < ∞ for K ≠ ℚ: theorem, with explicit bounds for quadratic K".

**Proposition 1.3.** d(ℚ) ≤ 26 unconditionally (≤ 21 under the selector premises). For every K and finite S, d(K) < ∞ and d(O_{K,S}) < ∞ unconditionally; the explicit quadratic bounds hold under the retained premises of the quadratic counts.

*Proof.* Theorem 3.1(c) there: d(R) ≤ N − 1 whenever HTP_N(R) is undecidable, because a nonzero H ∈ ℤ[u₁, …, u_N] cuts out a hypersurface of dimension N − 1. With N = 27 for ℚ this gives 26. Finiteness for every K: by (★) some HTP_N(K) is undecidable, with N = N_K finite (the unknowns of any definition of ℤ in K plus 11, by Sun's eleven-unknown theorem over ℤ); for O_{K,S}, use the subring-uniform definition of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField. ∎

**Item 4 (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, README).** Main theorem 4 and the summary row "Counts, quadratic K, all subrings: 102 / 115" state the counts under a rank condition alone, and Corollary 4.2 is headed "field counts now unconditional in our convention". The Proof (Corollary 4.1) correctly keeps "the retained inputs of [BK]". Corrected reading: 102 / 115 (and 54 / 101 / 114, and 22 for the conductor-7 and conductor-9 cubics) hold under the retained inputs of their sources; abc over K is no longer among those inputs. The unconditional content is the existence of some finite subring-uniform count N_K for every K.

**Item 5 (ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain).** The package text is correct (Theorem 2.1: "Both keep the retained premises of the external 3k + 8 selector"). Its one-line summary in the run record read "HTP_22(ℚ) complete" without the label; nothing in the package needs changing.

## 2. Computability claims

**Item 6 (TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField).** Its title, and the sentence "A definition of ℤ in K is computable … This improves the round-1 choice bound ∅″ to computable", state unconditionally what its Theorem 2 proves only as an equivalence: K ↦ φ_K is computable iff a computable choice of Pheidas predicates exists. This was already corrected by ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower. Correct status: unconditionally the choice K ↦ φ_K is computable in ∅″ (UniformDiophantineIntegersAcrossNumberFields, Theorem 3.1); in ∅′ under computable witness bounds; computable iff Pheidas predicates are computable along one cofinal chain. The unconditional computable choice is open, and the route through a parity-class formula is a genus-one rank question not covered by the 41 statements (round-4 counts report).

## 3. Citations

**Item 7 (RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, Lemma 1.1).** The lemma attributes to Mazur–Rubin Theorem 1.2 the existence, for all large ℓ, of cyclic degree-ℓ extensions preserving the rank. That theorem gives positive density only. The statement used is true and is supplied by Mazur–Rubin Proposition 8.8 (Sel(M/K, E[ℓ]) = 0 implies rank E(M) = rank E(K)) with Theorem 9.21, as done in RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump. The theorems of the earlier package stand; its citation should be read through the later one.

## 4. Scope clarifications (no conflict)

**Item 8 (smooth projective points).** PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, Corollary 4.1(4), says that K-points on smooth projective varieties are 1-complete, citing Poonen's Châtelet-bundle theorem. SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField says that Poonen's method gives only a Turing reduction. Both are right, for different classes. Poonen's method produces a finite disjoint union of smooth projective pieces; a disjoint union is smooth projective but not geometrically integral. So the round-1 row is about smooth projective varieties, possibly disconnected, in unbounded dimension. The round-3 and round-4 rows are about one smooth projective geometrically integral variety, in dimension ≥ n_K + 3 and then ≥ n_K + 2, with everywhere-local points. The atlas lists them as separate rows.

**Item 9 (O_K/K flips).** UnitDilationLawOverEveryNumberField says the O_K/K flip lives only over ℚ and imaginary quadratic fields. SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations says DP of Sol lattices Aff(O_K), K with infinite unit group, is open. These agree: the flip statement is "within the known decidable classes" (its Theorem 3.2), not a claim that Aff(O_K) is undecidable for other K.

**Item 10 (BLIN_2 over different rings).** "BLIN_2 is NP-complete" (round 1) is over ℤ. Over a general O_{K,S}, BLIN_2 is decidable when O_{K,S} is principal (round 2), decidable off the infinite unit-orbit branch (round 3), in NP off that branch for fixed (K, S) (round 4); the unit-orbit branch is open. Over a field K, BLIN_1 and BLIN_2 are decidable (round 1). No package claims BLIN_2(O_{K,S}) is decidable in general, and none claims it is hard.

**Item 11 (ℤ Diophantine versus H10 undecidable over function fields).** NumberFieldResidueFieldsForceUndecidableHilbertTenth proves H10(F(t)) Σ⁰₁-complete for every number field F, unconditionally. TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField proves that ℤ is Diophantine in F(t) only under two Garcia-Fritz–Pasten conjectures. These are different questions, and both statuses are correct.

**Item 12 (uniform definitions: rings versus fields).** UniformDiophantineIntegersAcrossNumberFields says no formula defines ℤ along a family cofinal in a large algebraic field. DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet uses one integer system defining ℤ over O_L for infinite totally real L with rank stability. No conflict: the second is about rings of integers of non-large fields; ℤ Diophantine in an infinite algebraic field (as a field) remains open.

## 5. Result

No package states that the same problem is both decidable and Σ⁰₁-hard. Items 1–4 are label errors in the count tables; Propositions 1.1–1.3 give the unconditional replacements. Item 6 is an overstated computability claim, already superseded. Item 7 is a citation repaired by a later package. Items 8–12 are scope differences that a reader could take for conflicts.

## References

- L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2611.16130 and 2612.08971.
- Z.-W. Sun, arXiv 2610.20691 (27 unknowns over ℚ); Z.-W. Sun (eleven unknowns over ℤ).
- B. Mazur, K. Rubin, Diophantine stability (Proposition 8.8, Theorem 9.21).
- B. Poonen, Existence of rational points on smooth projective varieties, J. Eur. Math. Soc. 11 (2009).
- J. Brox et al., ℤℚ Diophantine Project (3k+8 selector; number-field rows).
- Repository packages named in each item.
