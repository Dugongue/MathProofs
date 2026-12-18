# Arithmeticity is undecidable for Zariski-dense subgroups of SL₄(ℤ) and SL₅(ℤ)

**Status:** written proofs, informal, for review. Not independently audited.

Extends Xuyang Peng, Hexagon 2612.02544, which answers Detinko's question (BIRS Question 5.2, ICERM Problem 5.3: is arithmeticity / finite index of a finitely generated Zariski-dense subgroup of SL_d(ℤ) decidable?) negatively for d ≥ 6 only (his Cor. 6.1). The new ingredient replaces his Sym² ⊕ Sym² representation (which needs SL₆) by a single tensor product g₁ ⊗ g₂ on ℚ² ⊗ ℚ² with the functional ℓ = X₁₂ + X₂₁.

| # | Result | Status |
|---|---|---|
| 1 | Four-dimensional control lemma: for ρ(g₁,g₂) = g₁ ⊗ g₂, v = e₁ ⊗ e₁, ℓ = X₁₂ + X₂₁, one has \|ℓ(ρ(g)v)\| ≥ ‖ρ(g)‖/K for every nontrivial word g, with K = 4((r+1)²+1)² | PROVED |
| 2 | Peng's Theorems 1.1 and 1.2 hold in SL₄(ℤ) and SL₅(ℤ) | PROVED |
| 3 | Peng's Corollaries 1.3, 5.1, 5.2 hold in SL₄(ℤ) and SL₅(ℤ): a fixed Zariski-dense thin subgroup with undecidable membership, a fixed transvection target deciding the dichotomy, no certificates for thinness. Together with Peng: every d ≥ 4 | PROVED |
| 4 | d = 4 is optimal for reductions through F₂ × F₂ or F₂ × ℤ (SL₃(ℤ) contains neither; repository note SubgroupMembershipInSL3ZAndTheZariskiDenseCore, Theorem C) | PROVED (cited) |

A thin subgroup of SL₄(ℤ) with undecidable membership was already known via Mihailova; the new point is a Zariski-dense one, and arithmeticity in dimensions 4 and 5.

Files: [ArithmeticityInSL4AndSL5.md](ArithmeticityInSL4AndSL5.md) (full proofs); `check_control.cpp` (random-word sampling of the control inequality, 388,796 pairs, no violations; sanity check only).

Open: Detinko's question for SL₃(ℤ); least tuple length in SL₄(ℤ); Sp₄(ℤ).

Credits: method and the d ≥ 6 theorem are Xuyang Peng's (Hexagon 2612.02544); the question is Detinko's.
