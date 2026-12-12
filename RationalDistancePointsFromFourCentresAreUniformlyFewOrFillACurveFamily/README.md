# Points at rational distance from four centres are uniformly few, or fill a rational or elliptic family

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

Wikipedia's list of unsolved problems (arithmetic geometry) asks: *is there a point in the plane at rational distance from all four corners of a unit square?* We do not answer it. We prove a uniform dichotomy for that problem and for every configuration of four centres, from the `Lang` clause of UniformBombieriLang (Alpöge et al., Dec 2026) and the general-type property of the four-centre surface.

## Main theorems

Let B = ack(23, 7) (Ackermann function). For four distinct centres S in K², K a number field of degree ≤ 6, let J_K(S) be the set of points of K² whose distances to the four centres are all in K (squared distances are squares in K).

- **Theorem A (uniform structure).** J_K(S) is covered by at most B points and the images of at most B irreducible curves of geometric genus ≤ 1 on the surface X_S = {d_j² = |Q − P_j|²}, each cut out in degree ≤ B. The bound does not depend on S or K. The same holds for any r ≥ 4 centres.
- **Theorem B (gap).** Either J_K(S) is infinite, or #J_K(S) ≤ B·(T_K + B¹²), with T_Q = 16 (Mazur) and T_K the TorsionConjecture bound for degree 6. For K = Q this is < B¹⁴, for every configuration. If infinite, infinitely many points lie on one curve over K of genus 0 with a K-point (a parametric family) or of genus 1 with positive rank.
- **Theorem C (counting).** Over Q, if X_S has no rational curve with infinitely many rational points, the points of J_Q(S) of height ≤ T number O((log T)^{ρ/2}), ρ the largest rank of the genus-one curves of Theorem A.
- **Corollary D (logic).** "J_Q(S) is infinite" is equivalent to the Σ⁰₁ sentence "J_Q(S) has more than B(16 + B¹²) points"; the set of four-point configurations with infinitely many common rational-distance points is computably enumerable. Without the gap it is Π⁰₂.
- **Theorem E (unit square).** The set U of points at rational distance from the four corners lies in Q², and either #U ≤ B(16 + B¹²) or U contains infinitely many points of one rational or positive-rank elliptic family on X_□. Visible genus-one candidates are the four side lines and the two mid-lines.

The core is a gap lemma (Lemma 1 in Proof.md): an irreducible surface of general type cut out in degree ≤ σ in N ≤ σ variables has, over every number field of degree ≤ σ, either at most ack(23, σ+1)·(T_K + ack(23, σ+1)^{2N}) points or a rational or positive-rank elliptic curve. The ingredients are UniformBombieriLang (`Lang`), Heintz's Bézout inequality, the plane-curve bound on singular points, and Mazur/uniform torsion.

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Unit square rational dense problem (existence) | open | open; uniform gap (≤ B(16+B¹²) or a family), covering by ≤ B curves of genus ≤ 1, log-power count without a rational family; reduces to finite search plus finitely many Mordell–Weil questions (prior package, now unconditional) | UniformBombieriLang `Lang`, BombieriLangHeights |
| Rational distances from r ≥ 4 given points | non-density (Corvaja–Turchet–Zannier, under Bombieri–Lang) | PARTIAL: uniform in the configuration and in K, [K:Q] ≤ 6 | same |
| Erdős–Ulam (no dense rational-distance set) | open | solved in every dimension by Alderliefste (hexagonmath 2612.00825, from UniformBombieriLang), not re-packaged here | external |

## Open questions

1. Which curves of geometric genus ≤ 1 lie on X_□? Are they only the lifts of the side lines and the mid-lines (an analogue of Stoll–Testa's Question 7.5 for cuboids)? A positive answer plus the ranks of those six genus-one curves would decide the unit-square problem up to the ≤ B isolated points, which BombieriLangHeights bounds in height.
2. Does any four-centre configuration over Q have J(S) finite but nonempty with more than a handful of points? The gap B(16 + B¹²) is surely far from the truth.
3. Is RANK(Q) reducible to the family problem "J(S) ≠ ∅"? (Open question 1 of RationalDistanceProblemsAndCuboidsModuloRanks.)

## Credits

L. Alpöge et al. (Dec 2026): UniformBombieriLang (`Lang`), TorsionConjecture, BombieriLangHeights. P. Corvaja, A. Turchet, U. Zannier, arXiv 2403.02030 (the four-centre surface). T. Tao (2014) and S. Kovács (2018) (general type, Erdős–Ulam reduction); J. Shaffaf (2018); K. Ascher, L. Braune, A. Turchet, arXiv 1901.02616 (uniformity); F. Alderliefste, hexagonmath 2612.00825 (Erdős–Ulam in every dimension). B. Mazur (torsion); L. Merel (uniform torsion); J. Heintz (Bézout inequality, 1983). Builds on the repository package RationalDistanceProblemsAndCuboidsModuloRanks.

Proofs: [Proof.md](Proof.md).
