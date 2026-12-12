# Perfect cuboids number O(X^{1/3}), and are uniformly few if finite

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

Wikipedia's list of unsolved problems names the existence of perfect cuboids (integer edges, face diagonals and body diagonal). We do not decide existence. Combining the `Lang` clause of UniformBombieriLang and UniformMordellCountSharp (Alpöge et al., Dec 2026) with Stoll and Testa's classification of low-degree curves on the cuboid surface (arXiv 1009.0388), we prove the following trichotomy and counting bound.

## Main theorems

B = ack(23, 7) (Ackermann function).

- **Theorem A (covering).** All perfect cuboids lie on at most B isolated points and at most B curves of geometric genus ≤ 1 on the cuboid surface. Each curve lies outside the 140 known curves, has degree ≥ 6, spans at least a P⁵ and is horizontal for the face fibrations.
- **Theorem B (gap).** Either there are infinitely many perfect cuboids up to similarity, or at most B·(16 + B¹²).
- **Theorem C (shape).** If there are infinitely many, they include a rational parametric family (degree ≥ 6, C·E ≥ 8) or the points of an elliptic curve of positive rank (degree ≥ 6, C·E ≥ 4), with infinitely many face shapes.
- **Theorem D (counting).** The number of primitive perfect cuboids with body diagonal ≤ X is O(X^{1/3}). Without a rational family it is O((log X)^{ρ/2}).
- **Theorem E (one face).** A given Pythagorean face a : b carries at most (ack(11, 11) − 16)/16 perfect cuboids up to similarity (genus-5 face curve plus uniform Mordell), and the face-by-face question is decidable.
- **Corollary F.** "Infinitely many perfect cuboids" is the Σ⁰₁ sentence "more than B(16 + B¹²) of them".
- **Corollary G.** If Stoll–Testa's Question 7.5 has a positive answer (every curve of genus ≤ 1 on the surface is one of the 140 known curves), there are at most B perfect cuboids, all of explicitly bounded height. The problem is then a single finite search.

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Existence of perfect cuboids | open; Bombieri–Lang ⇒ not Zariski dense (folklore, van Luijk); finite search plus Mordell–Weil questions (prior package, conditional then) | open; gap B(16+B¹²) or a rational/elliptic family of degree ≥ 6; count O(X^{1/3}); ≤ (ack(11,11)−16)/16 per face; finite search if Question 7.5 holds | UniformBombieriLang `Lang`, UniformMordellCountSharp, BombieriLangHeights, Stoll–Testa |
| Cuboid conjectures (Sharipov, polynomial irreducibility) | open | not touched (algebraic, not arithmetic) | n/a |
| Euler bricks | infinitely many (Saunderson) | nothing new: K3 surface, outside Bombieri–Lang | n/a |

## Open questions

1. Stoll–Testa Question 7.5: are all curves of geometric genus ≤ 1 on the cuboid surface among the 140 known ones? With Corollary G this is the whole remaining gap between "perfect cuboid" and "finite search".
2. Can the exponent 1/3 be lowered without classifying curves? A lower bound e ≥ 8 on the degree of a non-G rational curve would give X^{1/4}.
3. Do the genus-one curves allowed by Theorem A have rank 0 for some structural reason, e.g. through the modular description of the surface as a quotient of X(8) × X(8) (Beauville; Stoll–Testa §4)?

## Credits

L. Alpöge et al. (Dec 2026): UniformBombieriLang, UniformMordellCountSharp, BombieriLangHeights, EffectiveMordell. M. Stoll and D. Testa, arXiv 1009.0388 (Picard group, curves of low degree, Lemma 7.7, Question 7.5). R. van Luijk, On perfect cuboids (thesis, Utrecht 2000). A. Beauville (modular description). B. Mazur (torsion). J. Heintz (Bézout inequality). Builds on the repository packages RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily (gap lemma), PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC, PerfectCuboidFaceQuotientsTwistPairsAndTorsion and RationalDistanceProblemsAndCuboidsModuloRanks.

Proofs: [Proof.md](Proof.md).
