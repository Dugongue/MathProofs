# Iterated counting questions on one fixed object realise every arithmetical set

Status: informal, not independently audited. Proofs in `Proof.md`. All results PROVED (unaudited). Inputs: the base construction of FixedObjectUniversalityForDecisionProblems, and the Π₂- and Σ₃-completeness of Inf and Cof relativised to the jumps ∅^{(k)} (Soare, ch. IV; Post's theorem).

## The question

OneFixedObjectRealisesEverySigmaThreeAndSigmaOneOneSetWithExactIndexSets (2ec0025) showed that, on one fixed object with a pinned bilinear interface, the questions "infinitely many solutions in a third marking" and "all but finitely many" run through every Π⁰₂ and every Σ⁰₃ set. Its open question 2 asked for every level Σ⁰_n. Here is the answer.

## Results

Let P have a pinned bilinear interface (B unimodular; for general B with B ⊗ ℚ ≠ 0 the status of the base Theorem 1.3). For j ≥ 0 write ∀^∞ m for "for all but finitely many m" and ∃^∞ m for "for infinitely many m".

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Normal form.** For every j ≥ 0: the Σ⁰_{2j+1} subsets of ℕ are exactly the sets {n : ∀^∞ m₁ … ∀^∞ m_j V(n, m̄)}, and the Π⁰_{2j+2} subsets are exactly the sets {n : ∃^∞ m₀ ∀^∞ m₁ … ∀^∞ m_j V(n, m₀, m̄)}, with V c.e. The passage from an index of the set to an index of V is computable, and back | PROVED |
| Thm 2 | **One object, every level.** For each N there are one object X_N and markings m_0, m_1, m_2, μ_0, …, μ_N such that, with Sol(e, n, k̄) := P(X_N, m_0 + e m_1 + n m_2 + Σ k_i μ_i): for each j ≤ N, as e varies, {n : ∀^∞ k_1 … ∀^∞ k_j Sol(e, n, k̄)} runs through exactly all Σ⁰_{2j+1} sets, and {n : ∃^∞ k_0 ∀^∞ k_1 … ∀^∞ k_j Sol} through exactly all Π⁰_{2j+2} sets (unused k_i set to 0). Complements give Π⁰_{2j+1} and Σ⁰_{2j+2}. So one fixed object carries every arithmetical set of level ≤ 2N + 2 as the answer set of a counting question | PROVED |
| Thm 3 | **Exact index sets at every level.** For the Σ⁰_n family on X_N: "empty" is Π⁰_n-complete, "finite" Σ⁰_{n+1}-complete, "infinite" and "= ℕ" Π⁰_{n+1}-complete, "cofinite" Σ⁰_{n+2}-complete, "computable in ∅^{(n−1)}" Σ⁰_{n+2}-complete, "Turing-equivalent to ∅^{(n)}" Σ⁰_{n+3}-complete; every nontrivial property is undecidable | PROVED (relativised Soare) |
| Thm 5 | **Σ¹₁ by chains on the same kind of object.** There are one object Y and markings m_0, …, m_4 such that, with Sol(k, a, x, y) := P(Y, m_0 + k m_1 + a m_2 + x m_3 + y m_4) (all entries in ℤ), the sets {a : there is an infinite sequence (x_t) of integers with Sol(k, a, x_t, x_{t+1}) for all t}, as k varies, are exactly all Σ¹₁ sets. The index-set table of 2ec0025 Thm 3 holds for this family. So a fixed CW pair or a fixed partial integer matrix already carries every Σ¹₁ set, without Witt vectors or entire functions | PROVED |
| Cor 4 | The arithmetical hierarchy is "Rice-complete" on one object: for every n there is a natural question about one fixed object (a CW pair, a partial integer matrix, a lattice, a weak plane configuration over ℚ) whose answer sets are exactly the Σ⁰_n sets | PROVED |

## Comparison

- The base package realises Σ⁰₁ (n = 1, j = 0). The package 2ec0025 realises Π⁰₂ and Σ⁰₃ (j = 0, 1). Thm 2 continues the ladder to every level with the same mechanism: one more marking per two levels.
- MurphysLawForGeometricDecisionProblems realises single complete sets at Σ⁰₁, Π⁰₂, Σ⁰₃ and Σ¹₁ on one variety by closure tests. Thm 2 realises every set of every arithmetical level, through counting questions only.
- Universal formulas with prenex alternating quantifiers over ℤ for each level of the arithmetical hierarchy are classical (Kleene normal form with the universal Diophantine equation). The counting form, in which every quantifier is "infinitely many" or "all but finitely many" over a *positive existential* fixed matrix, is what makes the questions natural for fixed objects. We did not find this normal form stated; it is a routine consequence of the relativised Inf/Cof completeness.

## Open questions

1. Can the number of markings be bounded independently of the level, for example by coding the counted variables into one marking? Counting quantifiers do not commute with pairing, so a direct coding fails.
2. Thm 5 reaches Σ¹₁ through chains of markings. Is there a natural Σ¹₁ question on one fixed object that quantifies over a single infinite object (a map, a path) rather than a sequence of markings?

## Credits

E. Post; S. C. Kleene; H. Rogers; R. Soare; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich.
