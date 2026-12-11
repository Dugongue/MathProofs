# Rational extension complexity is undecidable

**Status: written proof, not independently audited.** Uses as named inputs: Z is Diophantine in Q (proved in Bhargava–Burungale, arXiv 2611.16130), Shitov's universality theorem for nonnegative factorizations (arXiv 1606.09068), and Theorem 2 / Lemma 8 of Hexagon 2612.01153. No computation is used.

## Summary

Hexagon 2612.01153 answers a question of Oelze, Vandaele and Weltge: a rational polytope need not have a minimum-size extended formulation with rational coefficients, and the gap xc_Q(P) − xc_R(P) can be any positive integer. Its key tool is a computable polytope P_A with xc_F(P_A) = c(A) + r_F(A) for F = Q and F = R, where r_F is nonnegative rank over F. We combine this with Shitov's universality theorem and the undecidability of rational solubility (from Z being Diophantine in Q) to settle the computability question for the rational side: deciding xc_Q(P) ≤ r for rational polytopes is Σ⁰₁-complete. Real extension complexity, in contrast, is decidable (Tarski). Hence the Oelze–Vandaele–Weltge gap is not a computable function, there is no computable bound on the size of the coefficients of optimal rational extended formulations, and xc_Q is computable from above but not from below. For rational nonnegative rank itself we locate the frontier in the target rank: r_Q(A) ≤ k is decidable for k ≤ 3 (it coincides with the real question, by Cohen–Rothblum and Kubjas–Robeva–Sturmfels) and undecidable for one fixed k₀ already on matrices of one fixed size.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | {(P, r) : P rational polytope, xc_Q(P) ≤ r} is Σ⁰₁-complete; so is {(A, k) : r_Q(A) ≤ k} | PROVED (inputs: Z Diophantine in Q; Shitov; 2612.01153) |
| 2a | xc_R and r_R are computable on rational inputs | PROVED (Tarski; Yannakakis over R) |
| 2b | P ↦ xc_Q(P) − xc_R(P) is not computable (and takes every value h ≥ 0) | PROVED |
| 2c | No computable function of the input size bounds the bit size of a minimum-size rational extension (or of an optimal rational nonnegative factorization) | PROVED |
| 2d | xc_Q is upper but not lower semicomputable | PROVED |
| 3a | r_Q(A) ≤ k is decidable for every k ≤ 3; there r_Q(A) ≤ k ⟺ r_R(A) ≤ k | PROVED (from Cohen–Rothblum, Kubjas–Robeva–Sturmfels) |
| 3b | There are fixed m, n, k₀ and a computable family A_t ∈ Q_{≥0}^{m×n} with {t : r_Q(A_t) ≤ k₀} Σ⁰₁-complete | PROVED, modulo shape-uniformity of Shitov's construction, read off from his proof |
| 4 | The set of rational polytopes having a minimum-size rational extension (xc_Q = xc_R) is Σ⁰₁ | PROVED |
| 4' | That set is Σ⁰₁-complete | OPEN |
| 5 | Decidability of r_Q(A) ≤ k for 4 ≤ k < k₀; of r_Q for rank-3 matrices; of xc_Q for polygons | OPEN |

## Open questions

1. **Exact threshold.** What is the least k for which r_Q(A) ≤ k is undecidable? We know 4 ≤ k_min ≤ k₀. The real and rational questions already differ at k = 5: the matrix of Chistikov–Kiefer–Marušić–Shirmohammadi–Worrell has real rank 5 and rational rank 6. Whether they differ at k = 4 is open.
2. **Rank three and polygons.** Chistikov et al. ask whether r_Q = r_R for rational matrices of rank 3. Slack matrices of rational polygons have rank 3, so this is also the question whether xc_Q = xc_R for all rational polygons. Is xc_Q computable in dimension 2, or in any fixed dimension?
3. **0/1-polytopes.** 2612.01153 leaves open whether 0/1-polytopes always have optimal rational extensions. Is xc_Q decidable on 0/1-polytopes?
4. **The OVW property.** Is {P : xc_Q(P) = xc_R(P)} Σ⁰₁-complete? This needs a universality construction that also pins the real rank exactly.
5. **Polynomial-time version.** Is xc_R(P) ≤ r ∃R-complete for V-polytopes? The construction of 2612.01153 can be exponential, so it does not transfer Shitov's ∃R-completeness.

## Credits

- Hexagon 2612.01153, P. Graham, *A rational polytope whose rational extension complexity exceeds its real extension complexity* (Theorem 2, Lemma 8).
- Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, arXiv 1606.09068.
- M. Bhargava and A. Burungale, arXiv 2611.16130 (Z is Diophantine in Q).
- J. E. Cohen and U. G. Rothblum, LAA 190 (1993); K. Kubjas, E. Robeva and B. Sturmfels, Ann. Statist. 43 (2015); D. Chistikov, S. Kiefer, I. Marušić, M. Shirmohammadi and J. Worrell, SIAM J. Appl. Algebra Geom. 1 (2017), who posed the computability question for rational nonnegative rank.
- M. Oelze, A. Vandaele and S. Weltge, arXiv 1406.4895 (the rational extension question); M. Yannakakis, JCSS 43 (1991).
- The Σ⁰₁-completeness of {(A, k) : r_Q(A) ≤ k} alone was recorded earlier in this repository (NamedOpenProblemTransfers, RationalNonnegativeRank); this package adds the polytope transfer, the semicomputability and bit-size consequences, and the fixed-shape frontier.
