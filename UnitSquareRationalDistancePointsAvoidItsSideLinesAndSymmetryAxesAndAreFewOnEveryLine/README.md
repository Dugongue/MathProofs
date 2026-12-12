# Unit square: rational-distance points avoid its side lines and symmetry axes and are few on every line

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.** Only UniformMordellCountSharp is used, in Theorem 6. Theorems 1 and 3–5 are classical-tool arguments.

Wikipedia's list of unsolved problems (arithmetic geometry) asks whether there is a point in the plane at rational distance from all four corners of a unit square. We do not settle the existence question. We answer the open question left by RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily: which lines carry curves of genus ≤ 1 on the rational-distance surface X_□, and what the ranks of the visible genus-one curves are.

## Main theorems

Let U be the set of points at rational distance from the four corners. Classically U ⊂ Q².

- **Theorem 1 (lines carrying low genus).** For any four real centres and any real line L, every component of the preimage of L on the rational-distance surface has genus 1 + 2^{r−2}(2m − 4), where m is the number of mirror classes (a point and its reflection in L) among the centres off L. So genus ≤ 1 occurs iff m ≤ 2.
- **Corollary 2.** For the unit square these lines are exactly the four side lines and the two mid-lines (genus 1) and the two diagonals (genus 0).
- **Theorems 3, 4.** Both genus-one curves are E ≅ y² = x³ − 2x + 1 (side lines) and y² = x³ − 11x + 14 (mid-lines). Each has E(Q) ≅ Z/4 (2-isogeny descent; rank 0), and all four rational points lie at infinity. **No point of a side line or a mid-line of the unit square is at rational distance from all four corners.** No point of a diagonal is either (Lemma 5).
- **Theorem 6.** Every other line contains at most 8·ack(11, 23) points of U, and at most one if it is irrational. The proof uses UniformMordellCountSharp, since all preimage components have genus 2 to 17.
- **Corollary 7.** If U is infinite, its infinite part lies on a rational or positive-rank elliptic curve of X_□ whose image in the plane has degree ≥ 2. Otherwise #U ≤ ack(23,7)·(16 + ack(23,7)¹²).

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Unit square rational dense problem (existence) | open; uniform gap or a rational/elliptic family | still open. Now: U meets none of the 8 side/symmetry lines; ≤ 8·ack(11,23) points on any other line; any infinite family lies over a curve of degree ≥ 2 | 2-descent, Riemann–Hurwitz, UniformMordellCountSharp |
| Ranks of the six visible genus-one curves | open question of the previous package | SOLVED: rank 0, torsion Z/4, no affine points | classical |
| Lines on X_□ with genus ≤ 1 lifts | open | SOLVED: exactly 8 lines plus the line at infinity, for any four centres via mirror classes | Riemann–Hurwitz |

## Open questions

1. Does X_□ contain a curve of genus 0 with infinitely many rational points, or of genus 1 with positive rank, lying over a plane curve of degree ≥ 2? This is now the whole gap: the analogue of Stoll–Testa's Question 7.5 for the unit square. The conics are the next case to check.
2. Do Theorems 3 and 4 appear in the classical literature? The arguments are elementary and we found no reference.
3. Is the bound in Theorem 6 close to the truth? We know of no rational line with even one point of U.

## Credits

L. Alpöge et al. (Dec 2026): UniformMordellCountSharp (and, through the earlier package, UniformBombieriLang). J. Silverman and J. Tate (2-isogeny descent); A. Weil, J. Cremona, S. Y. An et al. (Jacobians of quartics); T. Nagell and É. Lutz; M. Stoll and D. Testa (arXiv 1009.0388, the cuboid analogue). R. K. Guy, Unsolved Problems in Number Theory, D19 (the problem). Builds on RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily and RationalDistanceProblemsAndCuboidsModuloRanks.

Proofs: [Proof.md](Proof.md).
