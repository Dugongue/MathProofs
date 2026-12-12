# Magic squares of squares are uniformly few, or lie on a curve over a plane curve of degree at least two

**Summary.** The list asks whether there is a 3×3 magic square whose entries are nine distinct squares. Such squares are the rational points, off a degenerate locus, of a surface V ⊂ P⁸. V is a complete intersection of six quadrics with 256 A₁ points, and it is of general type (Auel–Singer, arXiv 2609.09351; Bruin–Thomas–Várilly-Alvarado, arXiv 1912.08908). We take the uniform Bombieri–Lang statement of Alpöge et al. (Dec 2026) as a theorem. With it we prove the following. Over ℚ, and uniformly over real number fields of bounded degree, there are either at most an explicit number B' of such squares up to scaling, or a rational curve or positive-rank elliptic curve of them. We also prove, unconditionally, that any such family lies over a plane curve of degree ≥ 2 in Lucas' parameters (a : b : c). The only curves of genus ≤ 1 on V that lie over lines are 128 degenerate rational curves (a = 0 or b = 0) and 16 elliptic curves over c = 0, and the latter have no real points.

## Main theorems

- **Theorem 2.2 (unconditional).** The curves of geometric genus ≤ 1 on V lying over a line of P² are exactly the 64 + 64 rational curves over a = 0 and b = 0, where the squares have 3 distinct entries, and the 16 elliptic curves over c = 0, where the magic sum is 0. Every other line carries only curves of genus ≥ 5.
- **Theorem 4.1.** Let K be a real number field, σ = max(8, [K:ℚ]), B = ack(23, σ + 1), and T_K the uniform torsion bound (T_ℚ = 16). Then either #{magic squares of distinct nonzero squares over K, up to K*²} ≤ 2⁻⁸B(T_K + B¹⁶ + 1), or one of the ≤ B curves of genus ≤ 1 covering V(K) carries infinitely many nondegenerate K-points. That curve is ≅ P¹_K or an elliptic curve of positive rank, and its image in P² is a curve of degree ≥ 2. Without a rational family, the count up to height T is O((log T)^{ρ/2}).
- **Corollary 4.2.** "Infinitely many" is equivalent to "more than an explicit number", which is a Σ⁰₁ statement.

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| 3×3 magic square of squares (list, number theory: general) | open; V of general type and algebraically quasi-hyperbolic (known) | PARTIAL: uniformly few or an explicit kind of family; no family over a line; existence open | UniformBombieriLang (`Lang`) via the gap lemma; uniform torsion; line classification (new, unconditional) |

**Status:** written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

## Open questions

1. Classify the finitely many curves of genus ≤ 1 on V over plane curves of degree ≥ 2 (conics first). This is the analogue of Stoll–Testa's Question 7.5 for the cuboid.
2. Compute the Mordell–Weil ranks of the genus-1 curves on that list.
3. Find an explicit height bound off those curves. With 1–3, existence becomes a finite search.

## Credits

É. Lucas (parametrization); A. Auel and B. Singer (arXiv 2609.09351); N. Bruin, J. Thomas, A. Várilly-Alvarado (arXiv 1912.08908); A. Bremner; L. Alpöge et al. (Dec 2026, UniformBombieriLang and uniform torsion); B. Mazur; G. Faltings. The gap lemma is from our package RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily.

Proofs: [Proof.md](Proof.md).
