# The logical form of Schanuel's Conjecture

**Status: PROVED (Theorems 1–3 and Corollary 4, with full informal proofs in Proof.md). Schanuel's Conjecture remains open.** This package determines where Schanuel's Conjecture sits logically. It proves nothing about its truth.

Schanuel's Conjecture (SC): if z_1, …, z_n ∈ ℂ are linearly independent over ℚ, then trdeg_ℚ ℚ(z_1, …, z_n, e^{z_1}, …, e^{z_n}) ≥ n. Real SC is the same statement for z_i ∈ ℝ.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma A | (Finite subcover for analytic sets.) If X is a real-analytic subset of an open set in ℝ^N, B̄ is a closed ball inside that open set, and X ∩ B̄ lies in a countable union of real-linear subspaces H_q, then X ∩ B̄ lies in finitely many of them. | proved (Łojasiewicz stratification, Baire, identity theorem) |
| Theorem 1 | (Computable counterexamples.) If SC fails, it fails at a **computable** tuple z ∈ ℂ^n. The same holds for real SC. | proved |
| Theorem 2 | (Arithmetical level.) ZFC proves that SC is equivalent to a Π⁰₃ sentence of arithmetic, and so is real SC. Its negation has the form "there exist n, a variety V over ℚ with dim V < n, and an index e of a computable point z, such that (z, e^z) ∈ V and z is ℚ-linearly independent". The first conjunct is Π⁰₁ and the second Π⁰₂. | proved |
| Theorem 3 | (Real SC is a first-order scheme over ℝ_exp.) Real SC holds iff for every n and every ℚ-variety V ⊂ ℂ^{2n} with dim V < n there is a finite set Q ⊂ ℤ^n ∖ {0} such that ℝ_exp ⊨ ∀x (⋀_j P_j(x, e^x) = 0 → ⋁_{q∈Q} q·x = 0). Hence real SC holds in ℝ_exp iff it holds in every model of Th(ℝ_exp). If Th(ℝ_exp) is decidable, real SC is equivalent to a Π⁰₂ sentence. | proved (uses Wilkie's o-minimality and analytic cell decomposition for ℝ_an,exp); last clause conditional on decidability |
| Corollary 4 | (Absoluteness.) The truth value of SC, and of real SC, is the same in any two models of ZFC with the same natural numbers, for example V and L, or V and any forcing extension. No independence proof by forcing or by inner models is possible. An independence proof would need models with different (non-standard) arithmetic, as in Gödel's theorems. | proved |
| Remark 5 | Classical consequences have the same shape when written naively. "e and π are algebraically independent" and "e + π is irrational" are Π⁰₂, and they become Π⁰₁ only when an explicit transcendence or irrationality measure is added. | proved (elementary) |

## What is not settled

- **Is SC equivalent to a Π⁰₂ or a Π⁰₁ sentence?** Lowering the level to Π⁰₁ would mean that a counterexample, if one exists, can be certified by a finite computation. Every counterexample (z, e^z) ∈ V with dim V < n is an *atypical* intersection of the n-dimensional graph of exp with V inside ℂ^{2n}: the expected dimension is n + dim V − 2n < 0. Such intersections do not survive perturbation, so the standard certificates for regular zeros of square systems (interval Newton, Krawczyk, Smale α-theory) do not apply. This is a heuristic remark, not a theorem.
- The obstacle we hit when trying to reach Π⁰₂: cutting a positive-dimensional component by rational affine hyperplanes gives isolated points, which are Π⁰₁-certifiable as members of singleton classes, but loses control of ℚ-linear independence. The bad parameters form a meagre set, while the available algebraic parameters are only countable. Theorem 1 avoids this by choosing computable rather than algebraic cuts. That raises the level by one quantifier (the totality of the index), and Π⁰₃ is what remains.
- Theorem 3 refutes a tempting barrier: "real SC is not a statement about the first-order theory of ℝ_exp". Its truth is fully determined by *which* sentences ℝ_exp satisfies. What no structural property of the theory (decidability, o-minimality, model completeness) can do is shown in the companion package BarriersToSchanuelsConjecture.

## Credits

Schanuel (1960s, stated in Lang's *Introduction to Transcendental Numbers*, 1966). Macintyre–Wilkie, "On the decidability of the real exponential field" (1996). Wilkie, model completeness and o-minimality of ℝ_exp (JAMS 1996). van den Dries–Miller, "On the real exponential field with restricted analytic functions" (Israel J. Math. 1994), analytic cell decomposition. Łojasiewicz, semianalytic stratification (IHES notes 1965). Shoenfield absoluteness (1961), used here only in its arithmetic special case. Effective Baire category and singleton Π⁰₁ classes: standard computable analysis (Weihrauch, *Computable Analysis*, 2000). Project context: OperationLawsIndex (a59358e) and ExistentialTransmissionTheorem (1b04a44) in github.com/Dugongue/MathProofs.
