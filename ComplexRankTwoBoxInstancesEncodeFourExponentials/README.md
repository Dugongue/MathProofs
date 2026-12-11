# Complex rank-two box instances encode four exponentials

**Status:** informal, not independently audited. Every statement is unconditional. The four exponentials conjecture appears only as the open statement being encoded.

## Question

Goel (Hexagon 2612.00955, Question 8.1(2)) asks whether multiple reachability MR_m, m ≥ 2, is decidable for M = diag(2) ⊕ 3R on R^3, where R is the rotation with cos θ = 3/5 and sin θ = 4/5. This matrix has complex spectrum and modulus rank two. In his Section 8 he notes that here "the scale variables of Section 6 and the torus variables of Section 5 interact". We show that already for m = 2 this interaction carries a four exponentials statement that mixes the angle θ with log 2 and log 3.

## Result

| # | Statement | Status |
|---|---|---|
| Thm 4.1 | For M = diag(λ) ⊕ rR_θ (λ, r > 1 rational and multiplicatively independent; R_θ ∈ Q^{2×2} a rotation of infinite order) there is an explicit family of MR_2 and OMR_2 box instances. The source is a sector cone with a pinned ratio x_1/\|x′\|. The targets are one thin slab in x_1 and one thin annular sector. **Every instance is positive iff θ/π ∉ Q + Q·log r/log λ.** If the relation holds, a negative instance is computable from it | PROVED |
| Cor 5.2 | Question 8.1(2): for diag(2) ⊕ 3R, every box instance of MR_2 is positive iff θ/π ∉ Q + Q·log 3/log 2 | PROVED |
| Prop 5.1 | The four exponentials conjecture implies θ/π ∉ Q + Q·log r/log λ. The matrix is [[iθ, iπ], [log(λ^{q_0}r^{q_1}), log λ]] | PROVED |
| Cor 5.3 | Over the class diag(λ) ⊕ rR_θ, the set where the relation holds is a priori Σ⁰₂. It is Σ⁰₁ relative to any decision procedure for MR_2 | PROVED |
| status of the hinge | θ/π is transcendental (Gelfond–Schneider). Membership in Q + Q·log 3/log 2 is a 2×2 four exponentials instance, open as far as we know | — |

## Mechanism

Each target piece is visited at most once, so two visits pin the times n_1 (slab) and n_2 (annular sector). The modulus conditions couple through the pinned ratio and become n_2 log r − n_1 log λ ∈ K. The angle conditions become n_2θ ∈ Q (mod 2π). So every instance asks whether the image of Ψ(n_1, n_2) = (n_2 log r − n_1 log λ, n_2θ) meets a box K × Q in R × R/2πZ. By Pontryagin duality the image is dense exactly when no character (y, c) kills it. Such a character exists exactly when θ/π ∈ Q + Q·log r/log λ. A cone-density lemma moves the density into the admissible time region, which contains the kernel ray (log r, log λ).

## Calibration

| class | hinge at the first m where it appears | status |
|---|---|---|
| modulus rank 1, any spectrum (Goel Thm 1.1) | θ/π ∉ Q | true |
| real spectrum, rank 2 (Goel Thm 1.2) | log r/log λ ∉ Q (Gelfond–Schneider, Lemma 6.1) | true |
| **complex spectrum, rank 2, m = 2** | **θ/π ∉ Q + Q·log r/log λ (four exponentials)** | open |
| real spectrum, rank 3, m = 3 (companion package BoxSentencesAreRankThreeReachabilityInstances) | 1/log 2, 1/log 3, 1/log 5 Q-independent (four exponentials) | open |
| real spectrum, rank 3, m = 2 | 2×2 log determinants nonzero (four exponentials); box families give lattices | — |

So Question 8.1(2) hits transcendence at m = 2, one visit earlier than Question 8.1(1). For m = 1 both are decided by Almagor–Ouaknine–Worrell (d ≤ 3).

## What this does and does not say

It does not say that MR_2 for diag(2) ⊕ 3R is undecidable, nor that it is equivalent to the conjecture. It says the following. Any procedure that decides the problem must answer "yes" on the whole family if the four exponentials instance holds. Any single "no" on the family would refute the instance. So an unconditional decision procedure, with a proof of correctness, settles this instance. The same holds for Goel's real rank-three case, as the companion package shows.

## Prior art

- D. Goel, Hexagon 2612.00955: Question 8.1(2), Section 8, Lemma 6.1.
- S. Almagor, J. Ouaknine, J. Worrell, STACS 2019: the semialgebraic orbit problem (m = 1) in dimension ≤ 3.
- T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, LICS 2025 (arXiv:2403.06515): multiple reachability.
- Our package SingleOccurrenceExistentialPresburgerWithPowersIsDecidable (Theorem C, box sentences) and the companion package BoxSentencesAreRankThreeReachabilityInstances: the real-spectrum analogue. This package answers its open question 3.
- Four and six exponentials: S. Lang, *Introduction to Transcendental Numbers* (1966); M. Waldschmidt, *Diophantine Approximation on Linear Algebraic Groups* (2000), both cited by name.

## Open questions

1. Is MR_2 for diag(2) ⊕ 3R decidable under the four exponentials conjecture, together with the announced effective Subspace theorem? The k = 2 clustering of Goel's Section 6 combined with the torus density of Section 5 should only meet 2×2 matrices of logarithms of the form above.
2. Which m first produces three-term relations (sums of three products of logarithms) for complex rank 2? This is the analogue of the companion package RankThreeReachabilityNeedsZeroTestsForProductsOfLogarithms.

## Credits

D. Goel (the question); S. Lang, K. Ramachandra, M. Waldschmidt (four and six exponentials); A. O. Gelfond, T. Schneider; L. Pontryagin (duality).
