# Undecidable Hilbert's tenth problem over perfect closures of curve rings

**Status: written proof, not independently audited.**

Undecidability proofs for H10 over F_q[t], F_q(t) and their finite extensions use predicates for p-th powers. In a
perfect ring every element is a p-th power, so those predicates say nothing there. This package proves undecidability
anyway for the perfect closure B^perf of the coordinate ring B = F_q[U] of any smooth affine curve, in odd
characteristic. The key point is that in the ring (not the field), the solution group of a suitable Pell equation stays
discrete: it is ±ε^Z even after adjoining all p-power roots.

Combined with the equivalence for pointless curves (package PointlessCurvesAndPerfectClosuresInHilbertTenth), this
settles the parameter-free problem over pointless curves of genus at least 2.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For non-constant f, h ∈ B^perf, the Frobenius-orbit relation f = h^{p^s} (s ∈ Z) is Diophantine over B^perf. Daans' field formula restricts to the ring because its witnesses are integral | Proved |
| 2 | For suitable d ∈ B (simple zero at a point Q; exactly one place at infinity splits in K(√d)), the Pell group {X² − dY² = 1} over B^perf is ±ε^Z. The ramified point Q bounds the p-power denominators | Proved |
| 3 | Over B^perf the following are Diophantine with parameters: "nonzero", "n ≠ 0" and "n ≥ 0" on ε^n (the last from Eisenträger's integrality at a prime over k^perf) | Proved |
| 4 | **Main Theorem.** p odd: the positive-existential theory of B^perf with finitely many parameters is undecidable. It interprets Pheidas' (N; 0, 1, +, \|_p). Includes F_q[t]^perf | Proved (Pheidas, Eisenträger and Daans' Lemma 4.2 used as cited) |
| 5 | **Corollary.** p odd, U over F_p with no F_p-point and genus ≥ 2 (e.g. y² = N((x^p − x)² + 1)): parameter-free H10_Z(F_p[U]) is undecidable | Proved (via the pointless-curve equivalence) |
| 6 | The field F_q(t)^perf, and K^perf in general; characteristic 2; pointless curves of genus 0 or 1 | OPEN |

## Open questions

1. Is H10 with parameters undecidable over the field F_q(t)^perf? Over the field the Pell conic is not discrete. A yes
   answer would make parameter-free H10 over the function field of a pointless curve of genus ≥ 2 undecidable.
2. Characteristic 2: is there a substitute for Eisenträger's integrality result and for the Pell normalisation?
3. Pointless affine curves of genus 0 or 1, where the endomorphism monoid is too large for the reduction.

## Prior art and credits

T. Pheidas (undecidability of the positive-existential theory of (N, +, \|_p), 1987; H10 over F_q(t)). K. Eisenträger
(integrality at a prime over perfect closures of global fields, arXiv math/0310224). N. Daans (Frobenius-orbit formula,
Lemma 4.2 of arXiv 2509.02290). J. Denef (Pell equations for polynomial rings). A. Shlapentokh and C. Videla (function
fields of positive characteristic). We did not find an earlier treatment of H10 over perfect closures of rings of
S-integers of function fields.

Full statements and proofs: [Proof.md](Proof.md).
