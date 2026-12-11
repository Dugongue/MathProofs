# Polynomial Pell solvability: coRP over ℚ, decidable over finitely generated fields, every c.e. degree over computable fields

**Status: written proof, not independently audited.**

## Summary

Abel's theorem on the polynomial Pell equation A² − D B² = 1 (B ≠ 0) is now Lean-verified in the form "solvable iff the continued fraction of √D in K((1/X)) is eventually periodic, with period ≤ 2(deg A − g)" (Palomar entry PALOMAR-2026-12-11-000020). We ask how hard it is to *decide* solvability, uniformly in the genus g, and over which fields it can fail to be decidable. Over ℚ the problem is in coRP with g part of the input and in P for each fixed g: solvability is equivalent to the vanishing of N·[∞⁺ − ∞⁻], N = #J(F_p) for the least odd good prime p, and that vanishing is the rank deficiency of one explicit Hankel-type integer matrix, tested modulo a random prime by Jacobian arithmetic. Over every finitely generated field of characteristic 0 it is decidable. Over computable fields it is c.e., and every c.e. Turing degree occurs, already for the single quartic family D_c(t) = (t² − 3 − c²/2)² − 8ct − 8 − 6c², the quartic model of the Masser–Zannier section (2, c) on the Legendre curve. This is the Pell analogue of the result that every c.e. degree is the degree of H10 over some computable field (D. Ganz, Hexagon 2612.00860), with one fixed equation family in place of all of H10.

## Main theorems

- **Theorem A.** PELL(ℚ) (squarefree D ∈ ℚ[t], dense binary input, g unrestricted) is in coRP; for each fixed g it is in P. For D monic squarefree in ℤ[t] and any odd prime p ∤ disc D: Pell(D) ⇔ N_p·P_D = 0 ⇔ an explicit 2N_p × (2N_p − g + 1) matrix built from the Laurent coefficients of √D has a nonzero kernel.
- **Corollary 4 (uses the Lean statement `abel_pell`).** The continued fraction of √D is either not eventually periodic or periodic from index 1 with period ≤ 2(2N_p − g) ≤ 4(1 + √p)^{2g}; a solvable Pell equation has a solution of degree ≤ 2N_p. If 3 ∤ disc D, degree < 2·7.47^g.
- **Theorem C.** Pell solvability is decidable over every explicitly given finitely generated field of characteristic 0, and over every computable algebraic extension of ℚ.
- **Theorem B.** For each c.e. set W there is a computable field K_W of characteristic 0 with PELL(K_W) ≡_T W and W ≡_m {n : Pell(D_{x_n}) solvable over K_W}. So the degrees of PELL(K), K computable of characteristic 0, are exactly the c.e. degrees.

## Relation to the Palomar entry and the literature

- Palomar entry: PALOMAR-2026-12-11-000020, author D. Goel; compared theorem `EffectiveUniformMMRegistry.abel_pell` (also `abel_elementary`, `lem_3_2`), source repository `david44hello/paper_effective-uniform-manin-mumford-bft-pell-abel`, commit 802f94e, Lean 4.35.0, standard axioms. We read the Lean statement: unconditional, any field with 2 ≠ 0, D monic squarefree of degree 2g + 2; it contains the continued-fraction criterion and the bound period ≤ 2(deg A − g), but **not** the torsion criterion (condition (d) of the source paper). We use the torsion criterion as a classical input (Abel 1826, Chebyshev; Zannier's survey on Pell in polynomials; Kollár, "Pell surfaces") and prove the precise linear-algebra form we need (Lemma 1). The source paper's main theorems (uniform Abel–Pell etc.) are not formalized and are not used.
- Known before: decidability of Pell for a single D over ℚ̄ (torsion test); the finite-field criterion (Kollár); Masser–Zannier finiteness in families; Kedlaya/Harrison point counting; injectivity of torsion reduction (Katz). We did not find a complexity classification uniform in the genus, nor the computable-field degree result; the search was limited (web and our own reports).
- Our programme: Theorem B parallels "every c.e. degree is H10 of a computable field" (Hexagon 2612.00860) and the fixed-object universality pattern; Theorem A contrasts with the NP-completeness of bounded integer Pell-type problems (binary quadratics x² + 9^k y² = n).

## Results

| Statement | Status |
|---|---|
| Lemma 1: N·[∞⁺ − ∞⁻] = 0 ⇔ explicit linear system has a nonzero solution ⇔ ∃ (A, B), deg A = N, A² − DB² ∈ K*; Pell ⇔ torsion | PROVED (classical, self-contained proof) |
| Lemma 2: 4^k σ_k ∈ ℤ, \|4^k σ_k\| ≤ k(8H)^k for √D = t^{g+1}Σσ_k t^{−k} | PROVED |
| Corollary 4: explicit period and degree bounds via #J(F_p) | PROVED, using the Lean-verified `abel_pell` |
| Theorem A: PELL(ℚ) ∈ coRP uniformly in g; ∈ P for fixed g | PROVED (uses Kedlaya–Harrison point counting and standard Jacobian arithmetic on split models) |
| Theorem C: decidable over finitely generated fields of characteristic 0 | PROVED |
| Lemma 5: D_c is the quartic model of (E_λ, (2, c)), λ = 2 − c²/2 | PROVED (explicit computation) |
| Lemma 6: (2, c) is non-torsion generically (2P = (25/4, …) at c = 1 after scaling) | PROVED |
| Lemma 7: infinitely many torsion parameters | KNOWN (Masser–Zannier; Betti map density, Corvaja–Masser–Zannier, André–Corvaja–Zannier) |
| Theorem B: every c.e. degree, via one quartic family | PROVED |
| PELL(ℚ) ∈ P with g in the input | OPEN |
| Any hardness lower bound for PELL(ℚ) | OPEN |
| Non-squarefree D (jet conditions) over transcendental computable fields | OPEN (not treated) |

## Open questions

1. Is polynomial Pell solvability over ℚ in deterministic polynomial time when the genus is part of the input? The randomness is used only for one zero test of a minor of an exponentially large structured matrix.
2. Is the minimal Pell degree over ℚ bounded polynomially in g (uniform torsion for the points ∞⁺ − ∞⁻)? Corollary 4 gives only 2·#J(F_p).
3. For the fields K_W of Theorem B, is H10(K_W) of degree exactly W?

## Score

6/10: a clean, citable complexity and degree classification of a classical decision problem, using the newly Lean-verified Abel theorem for the explicit period bound; no famous problem settled. Proposed Top-40 position: about 30 (next to "fields with every c.e. degree").

## Credits

Abel's theorem: N. H. Abel (1826); Lean formalization by D. Goel (Palomar entry above). Section (2, √(2(2 − λ))): D. Masser and U. Zannier. Point counting: K. Kedlaya, M. Harrison. Torsion reduction: N. Katz. Computable-field and H10 degree results: D. Ganz, Hexagon 2612.00860.
