# Infinite reachability for real spectrum, and the tiers of visit-count problems

**Status: informal, not independently audited.**

## Question

For M ∈ Q^{d×d} and semialgebraic S, T ⊆ R^d, MR_∞ asks whether some x ∈ S has M^n x ∈ T for infinitely many n. Goel (Hexagon 2612.00955, Theorem 1.3 and Proposition 7.2) decides it for diagonalizable maps with real spectrum, for diagonalizable unit-modulus maps and in the plane. The finite-count problems MR_m are undecidable for a unipotent map of dimension 9 (companion package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets; dimension 10 in Karimov–Kelmendi–Ouaknine–Worrell, arXiv:2403.06515). Where does each visit-count question sit, and does non-diagonalizability, which drives the undecidability of MR_m, also affect MR_∞?

## Results

Say M has *torsion arguments* if λ/|λ| is a root of unity for every nonzero eigenvalue λ. This includes every real spectrum and every map whose eigenvalues are roots of unity, with any Jordan structure.

| # | Statement | Status |
|---|---|---|
| 1 | **MR_∞ is decidable for every rational M with torsion arguments, in every dimension, diagonalizable or not.** More precisely, one computes a semialgebraic Θ ⊆ R^d with: x visits T infinitely often iff x ∈ Θ iff, for some residue r modulo a computable period L, M^n x ∈ T for all large n ≡ r | PROVED (extends Goel's Proposition 7.2 from diagonalizable real spectrum) |
| 2 | **Unbounded counts.** For M whose eigenvalues are roots of unity, "for every m some x ∈ S visits at least m times" is decidable, hence so is "sup_{x∈S} #visits = ∞" | PROVED |
| 3 | **The count is left-c.e. and not computable.** For the shear J_2 ⊕ I_7 and its nine-hyperplane target, c(S) := sup_{x∈S} #visits lies in {0, …, 9, ∞} for every S; "c(S) = ∞" is decidable, each "c(S) ≥ m" is Σ⁰₁, and "c(S) = 9" is Σ⁰₁-complete. So c is approximable from below but not computable | PROVED (with the companion package) |
| 4 | **Algebraic versus real starting points.** For finite m, MR_m has an algebraic witness whenever it has a real one. For MR_∞ over algebraic starting points the problem is Σ⁰₃; over real starting points it is Σ¹₁. For torsion-argument M the two versions coincide | PROVED (upper bounds; no lower bound beyond what is known) |

## The tier picture for maps whose eigenvalues are roots of unity

| question about the visit counts of S | tier |
|---|---|
| some x visits ≥ m times (m ≥ 9, dimension ≥ 9) | Σ⁰₁-complete |
| some x visits ≥ m times (2 ≤ m ≤ 8) | equivalent to integer points in semialgebraic subsets of R^m; open |
| some x visits ≥ 1 time | decidable |
| for every m some x visits ≥ m times | decidable |
| some x visits infinitely often | decidable |

So the undecidability of multiple reachability for these maps lives entirely in exact finite counts: the "limit" questions are decidable, while each fixed threshold from 9 on is Σ⁰₁-complete. The same map J_2 ⊕ I_7 has undecidable MR_9 and decidable MR_∞.

## Corollaries

1. Every non-diagonalizable M ∈ Q^{d×d} with real spectrum has decidable MR_∞; in the plane this covers all non-diagonalizable maps (their eigenvalue is rational). Goel's Theorem 1.3(3) covers the diagonalizable planar maps, so with Result 1 MR_∞ is decidable for every M ∈ Q^{2×2}.
2. The universal versions ("every x ∈ S visits infinitely often", "every x ∈ S visits only finitely often") are decidable for the same class, since Θ is semialgebraic.
3. For torsion-argument M, MR_∞ has an algebraic witness whenever it has a real one. Goel's Remark 7.4 shows that this fails for diagonal maps with two scaled rotation blocks; so the real-versus-algebraic gap needs non-torsion arguments.

## Prior art and credits

Goel (Hexagon 2612.00955), Proposition 7.2, whose grouping-by-base argument is the core of Result 1; the reduction M ↦ M^L with targets M^{-s}T is Goel's opening paragraph of §7. Almagor, Karimov, Kelmendi, Ouaknine and Worrell for ω-regular properties of single orbits of diagonalizable maps (as cited by Goel). Karimov–Kelmendi–Ouaknine–Worrell for MR_m undecidability. Result 1 for non-diagonalizable maps, Result 2, and the tier table are new here as far as we know; Result 1 is a direct extension and may be known to specialists.

## Open questions

- Is MR_∞ undecidable for any rational M? No undecidability is known for infinitely many visits; the KKOW and companion constructions give at most finitely many genuine visits.
- MR_∞ for non-diagonalizable maps with an eigenvalue of non-torsion argument, e.g. J_2 ⊗ R with R the rotation (3+4i)/5 (dimension 4). With a single algebraic starting point, such questions already contain open Diophantine approximation problems (Goel's citation of Karimov's thesis, Theorem 8.2.2; not opened).
- Exact arithmetical tier of MR_∞ over real starting points in general: is it arithmetical at all?
- Is "c(S) = m" complete for the class of differences of Σ⁰₁ sets?
- Unbounded counts for real spectrum that is not unipotent.
