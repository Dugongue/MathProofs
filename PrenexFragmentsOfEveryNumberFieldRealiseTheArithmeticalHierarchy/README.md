# The prenex fragments of every number field realise the arithmetical hierarchy

**Status: written proof, not independently audited.**

## Summary

For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971). This package places first-order questions over K in the arithmetical hierarchy, level by level. Because ℕ has an *existential* definition in K, and also one without parameters, relativising to ℕ adds no quantifier block. So the fragment of Th(K) with n alternating quantifier blocks is exactly Σ⁰_n-complete, for every n and every number field, with or without parameters. The same translation places the natural Diophantine questions over K (infinitude of projections, inclusion, totality, decidability of a family) at their arithmetical levels. It also makes the field-parametrised rows of our decidability-frontier tables 1-complete over every number field.

## Main theorems

1. **Theorem 2.1.** For every number field K and n ≥ 1, the true prenex Σ_n-sentences of K form a Σ⁰_n-complete set, and the true Π_n-sentences a Π⁰_n-complete set, under one-one reductions. This already holds for parameter-free sentences, and one computable translation preserves the block pattern.
2. **Corollary 2.2.** H10(K) and parameter-free H10(K) are 1-complete (computably isomorphic to the halting set). The ∀∃-theory of K is Π⁰_2-complete and the ∃∀-theory is Σ⁰_2-complete. Σ_n(K) ≡_1 Σ_n(L) for any two number fields K, L.
3. **Lemma 1.2, Lemma 3.2.** ℕ is existentially definable in K without parameters, and K ∖ ℕ, K ∖ ℤ are Diophantine. So ℕ is both existentially and universally definable.
4. **Theorem 3.1.** Over every number field K: "the projection of a Diophantine family is infinite" is Π⁰_2-complete ("finite" is Σ⁰_2-complete); inclusion of Diophantine sets is Π⁰_2-complete and of zero sets Π⁰_1-complete; "solvable for every parameter t ∈ K" is Π⁰_2-complete; "H10 restricted to a one-parameter family is decidable" is Σ⁰_3-complete.
5. **Corollary 4.1.** Over every number field K, 1-completeness holds for: incidence realisability with every point on three lines (at most seven points per line); rank-3 partial matrix completion; and K-points on smooth projective varieties. Every valued field with residue field K (K((t)), Puiseux and Hahn series over K, K(V) with a smooth K-point) has Σ⁰_1-hard H10.
6. **Corollary 4.2 (motivic).** The point character μ_pt : K₀(Var_K) → ℤ, defined through K₀(Var_K)/(𝕃) ≅ ℤ[SB_K], is not computable on classes of smooth projective varieties, for every number field K.

## Results

| Statement | Status |
|---|---|
| Lemma 1.1, 1.2: ℕ existentially definable in K, also parameter-free | PROVED |
| Thm 2.1: Σ_n(K), Π_n(K) are Σ⁰_n-, Π⁰_n-complete, parameter-free too | PROVED |
| Cor 2.2: H10(K), parameter-free H10(K) 1-complete; ∀∃ / ∃∀ levels | PROVED |
| Lemma 3.2: K ∖ ℕ, K ∖ ℤ Diophantine | PROVED |
| Thm 3.1: infinite projection Π⁰_2, inclusion Π⁰_2 / Π⁰_1, totality Π⁰_2, family decidability Σ⁰_3 | PROVED |
| Cor 4.1: concurrence-wall incidences, MC_3, smooth projective points 1-complete; residue inheritance | PROVED (from the cited reductions) |
| Cor 4.2: μ_pt uncomputable | PROVED |
| "F(K) has infinitely many solutions" (counting points, not projections) Π⁰_2-complete | OPEN (needs a finite-fold Diophantine model of ℕ in K) |
| One formula for all K of degree d | OPEN |

## What changed versus earlier packages

- HilbertTenthCompleteForFinitelyGeneratedRings: its open item "parameter-free H10 for number fields" is closed (Corollary 2.2). Its open item "number fields" among finitely generated fields is closed too.
- MyhillCollapseForDiophantineProblems and ArithmeticalLevelsAboveHilbertTenth: every number field joins the collapsed stock, and the level placements proved over ℤ and over ℚ (assuming Bhargava–Burungale) hold verbatim over every K.
- LogicalFormOfDecidabilityQuestions: the quantifier-block count over K is now exactly the arithmetical level.
- Decidability-frontier tables (incidences at the concurrence wall, matrix completion, residue inheritance): rows with base field K were "≡ H10(K)"; they are now 1-complete for every number field.
- K₀(Var) point character: computability over ℚ was left unsettled; it fails over every number field.

## Open questions

1. Is ℤ finite-fold Diophantine in some (every) number field? This decides whether counting infinitude of solutions is Π⁰_2-complete.
2. Is there a single parameter-free existential formula defining ℕ in every number field of degree d?
3. The least number of quantifiers in an existential definition of ℕ in K, as a function of degree and signature.

## Score

6/10. A uniform, exact placement for every number field and every quantifier level, plus several table rows closed. Each step is short once (★) is available; the value is that the levels are exact and parameter-free.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; J. Robinson; J. Park (universal definition of rings of integers); B. Poonen (J. Eur. Math. Soc. 2009); J. Nicaise and E. Shinder; Y. Matiyasevich, M. Davis, H. Putnam; S. Kleene; J. Myhill; H. Rogers. D. Ganz, Hexagon 2612.00484 (the decidability-frontier framework).

Related packages: HilbertTenthCompleteForFinitelyGeneratedRings, MyhillCollapseForDiophantineProblems, ArithmeticalLevelsAboveHilbertTenth, LogicalFormOfDecidabilityQuestions, DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility.

Proofs: [Proof.md](Proof.md).
