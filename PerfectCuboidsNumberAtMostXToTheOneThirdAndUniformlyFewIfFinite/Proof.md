# Proof

Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

B := ack(23, 7), ack the Ackermann function (Mathlib).

## 0. The surface and what is quoted

A perfect cuboid is a box with positive integer edges a₁, a₂, a₃, face diagonals b₁, b₂, b₃ (b_j the diagonal of the face not containing edge a_j) and body diagonal c, all integers. Following Stoll–Testa (arXiv 1009.0388), let S̄ ⊂ P⁶ be

  a_j² + b_j² = c² (j = 1, 2, 3),  a₁² + a₂² + a₃² = c².

These are equivalent to the usual equations (b₁² = a₂² + a₃² etc.). Perfect cuboids up to similarity correspond to the points of S̄(Q) with a₁a₂a₃ ≠ 0, each cuboid (with ordered edges) to exactly 2⁶ points in the chart c = 1 (independent signs of a₁, a₂, a₃, b₁, b₂, b₃), so finiteness and counts transfer with a factor 64. Call such points *nondegenerate*.

Quoted geometry (no arithmetic input):

- (Q1) S̄ is an irreducible surface with 48 isolated singular points, whose minimal desingularization S is of general type with K_S² = 16 (van Luijk 2000; Stoll–Testa, §1 and §7).
- (Q2) The set G of 140 curves (Stoll–Testa, Def. 3.2): G₀ the 48 exceptional curves of S → S̄; G₁ the 32 conics in the hyperplanes a_j = 0 and c = 0; G₂ the 12 genus-one curves in b_j = 0; G₃ the 48 genus-one curves in a_j = ±a_{j+1}, a_j = ±ic.
- (Q3) S̄ contains no curve of odd degree, and every integral curve of S̄ contained in a linear space of dimension ≤ 4 is a conic of G₁, a genus-one curve of G, or a degree-8 fibre of one of the 28 genus-5 fibrations, of geometric genus 5 or 3 (Stoll–Testa, Thm 7.1 and Thm 7.2, Prop. 5.1).
- (Q4) A rational curve on S̄ other than a conic meets the exceptional divisor with C·E ≥ 8, a geometric genus-one curve with C·E ≥ 4 (Stoll–Testa, Lemma 7.7; the first statement is also in the work they cite as [GFU20]).
- (Q5) For a Pythagorean face a : b, the perfect cuboids with that face are the points with ct ≠ 0 of a smooth genus-5 complete intersection H_{a,b} ⊂ P⁴ of three diagonal quadrics, which has exactly 16 points with ct = 0 (repository package PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC, Thm 1).

Arithmetic inputs: UniformBombieriLang (`Lang`), UniformMordellCountSharp (`Count`), BombieriLangHeights, Mazur's torsion theorem, and the gap lemma (Lemma 1) of the repository package RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily, whose proof is in that package's Proof.md.

## 1. Degenerate curves carry no cuboid

**Lemma 1.** No point of a curve of G lying in the chart c ≠ 0 is nondegenerate over Q.

*Proof.* G₁: the conics lie in a_j = 0 or c = 0. G₂: on b_j = 0 we get a_k² + a_l² = b_j² = 0 for {k, l} = {1,2,3} ∖ {j}, so a_k = a_l = 0 over Q. G₃: on a_j = ±a_{j+1}, the face diagonal of the face with edges a_j, a_{j+1} satisfies b² = 2a_j², so a_j = 0 for a rational point; on a_j = ±ic with c ≠ 0 there is no rational point. G₀ lies over the singular points and is not a curve of S̄. ∎

**Lemma 2.** Let Z ⊂ S̄ be an integral curve of geometric genus ≤ 1 not in G. Then Z spans a linear space of dimension ≥ 5, deg Z ≥ 6, Z is not a component of a fibre of the face fibrations, and Z meets the degenerate locus a₁a₂a₃c = 0 in finitely many points.

*Proof.* If Z spanned a space of dimension ≤ 4, (Q3) would put Z in G or make it of geometric genus 3 or 5. A nondegenerate curve in P^n has degree ≥ n, so deg Z ≥ 5, and deg Z is even by (Q3), so ≥ 6. A fibre of a face fibration (fix the point (a₁ : a₂ : b₃) of the conic a₁² + a₂² = b₃², and similarly for the other two faces) lies in the P⁴ cut out by two linear conditions, so a fibre component spans at most a P⁴. Finally S̄ ∩ {a_j = 0} and S̄ ∩ {c = 0} are unions of conics of G₁ (for a_j = 0: a_k² + a_l² = c², b_j = ±c, b_k = ±a_l, b_l = ±a_k), so Z is not contained in the degenerate hypersurface, and an irreducible curve meets a hypersurface not containing it in finitely many points. ∎

## 2. Main theorems

Work in the affine chart c = 1: S_aff ⊂ C⁶ with coordinates (a₁, a₂, a₃, b₁, b₂, b₃), cut out by four quadrics. So N = 6, σ = 6 and B_σ = ack(23, 7) = B. S_aff is an irreducible surface of general type by (Q1) (general type is birational, and S_aff is a dense open subset of S̄).

**Theorem A (covering).** There are at most B points and at most B integral curves Z₁, …, Z_m ⊂ S̄ of geometric genus ≤ 1, not in G, each cut out in degree ≤ B, such that every perfect cuboid lies (up to similarity) on one of these points or curves. Each Z_i has degree ≥ 6, spans at least a P⁵, is horizontal for the three face fibrations, and satisfies (Q4).

*Proof.* Lemma 1(a) of the gap-lemma package (the `Lang` clause applied to S_aff over K = Q) covers S_aff(Q) by ≤ B points and ≤ B curves of geometric genus ≤ 1. Curves whose closure is in G carry no nondegenerate point (Lemma 1), so drop them. The rest satisfy Lemma 2. ∎

**Theorem B (gap).** Either there are infinitely many perfect cuboids up to similarity, or there are at most B·(16 + B¹²) of them.

*Proof.* Suppose finitely many. For each Z_i of Theorem A, Z_i(Q) is finite: otherwise Z_i(Q) is infinite and, by Lemma 2, all but finitely many of its points are nondegenerate. The proof of Lemma 1(b) of the gap-lemma package then bounds #Z_i(Q) ≤ 16 + B¹² (not defined over Q: ≤ B⁷ points by Bézout and Heintz; defined over Q of genus 0 with finitely many points: only singular points, ≤ B¹²; genus 1 of rank 0: ≤ 16 torsion points by Mazur plus ≤ B¹² singular points). Adding the ≤ B isolated points gives ≤ B(16 + B¹²) nondegenerate points, hence at most that many cuboids. ∎

**Theorem C (shape of an infinite family).** If there are infinitely many perfect cuboids, then one curve Z of Theorem A is defined over Q and either (i) Z̃ ≅ P¹_Q: a rational parametric family of perfect cuboids, of degree ≥ 6, passing through singular points of S̄ with C·E ≥ 8; or (ii) Z̃ is an elliptic curve over Q of positive rank, Z of degree ≥ 6 with C·E ≥ 4. In both cases Z is horizontal for the face fibration, so infinitely many face shapes occur.

*Proof.* Lemma 1(c) of the gap-lemma package and Theorem A. Horizontal curves map onto the base of the face fibration; in case (i) the image of Z(Q) is infinite, in case (ii) the map Z̃ → base is nonconstant and E(Q) is infinite, so its image is infinite because fibres of a nonconstant map are finite. ∎

**Theorem D (counting).** Let PC(X) be the number of primitive perfect cuboids with body diagonal c ≤ X. Then

  PC(X) = O(X^{1/3}),

and, if no rational family as in Theorem C(i) exists, PC(X) = O((log X)^{ρ/2}), ρ the largest Mordell–Weil rank of the genus-one curves Z_i defined over Q (PC is bounded if ρ = 0).

*Proof.* For a primitive integer cuboid, c is the largest coordinate, so the projective height of the point of S̄(Q) is c. Points of height ≤ X on the ≤ B isolated points and finite Z_i(Q): O(1). On a rational Z_i of degree e ≥ 6 the normalization is given by binary forms of degree e without common zero, so H(ν(t)) ≫ H(t)^e and the count is ≪ X^{2/e} ≤ X^{1/3}. On a genus-one Z_i of positive rank ρ_i, comparison of the Weil height of the hyperplane class (ample, degree e on Z̃_i) with the Néron–Tate height gives ≪ (log X)^{ρ_i/2}. At most B curves contribute. ∎

**Theorem E (one face).** For every Pythagorean face shape a : b there are at most (ack(11, 11) − 16)/16 perfect cuboids with that face, up to similarity. Over a number field F of degree d (edges and diagonals in F, face a : b with a, b ∈ F) there are at most ack(11, 10 + d) such cuboids up to similarity.

*Proof.* By (Q5) the cuboids with face a : b are the points of H_{a,b}(Q) with ct ≠ 0. H_{a,b} is a smooth projective geometrically integral curve of genus 5, so UniformMordellCountSharp (`Count`, bound ack(11, g + [F:Q] + 5)) gives #H_{a,b}(Q) ≤ ack(11, 11). Points with ct ≠ 0 have all five coordinates nonzero over Q (y_k² = c² + (·)t² > 0), so the 16 sign changes of (c : t : y₁ : y₂ : y₃) modulo the global sign act freely on them, and each orbit is one cuboid up to similarity (the third edge is |c/t|). Subtract the 16 trivial points. Over F of degree d the same argument gives #H_{a,b}(F) ≤ ack(11, 10 + d), and the cuboids over F with that face are at most that many. ∎

The face count is also decidable face by face: effective Mordell for H_{a,b} (Alpöge et al., Dec 2026, EffectiveMordell / effective abc, as in Result 4 of PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC, now unconditional) computes H_{a,b}(Q).

**Corollary F (logic).** "There are infinitely many perfect cuboids" is equivalent to "there are more than B(16 + B¹²) perfect cuboids up to similarity", a Σ⁰₁ sentence (a priori it is Π⁰₂). Existence of one perfect cuboid is Σ⁰₁ as always.

**Corollary G (Stoll–Testa Question 7.5).** If every curve of geometric genus ≤ 1 on S̄ lies in G (Stoll–Testa, Question 7.5), then there are at most B = ack(23, 7) perfect cuboids up to sign, and by BombieriLangHeights each has explicitly bounded height, so the perfect cuboid problem becomes a single finite search.

*Proof.* Under the hypothesis no curve of Theorem A survives, so all nondegenerate points are among the ≤ B isolated points; BombieriLangHeights bounds the height of points off its explicit exceptional set, which under the hypothesis consists of curves in G (see RationalDistanceProblemsAndCuboidsModuloRanks, Result 6 and open question 4). ∎

## 3. What is not proved

- Existence of a perfect cuboid. Theorems B–D say: none, or at most B(16 + B¹²), or an infinite rational or elliptic family of degree ≥ 6, horizontal for the face fibrations; the count is O(X^{1/3}) in all cases.
- Stoll–Testa's Question 7.5 is open; only curves of degree ≤ 6 and curves in linear spaces of dimension ≤ 4 are classified.
- The "cuboid conjectures" of Sharipov (irreducibility of certain polynomials attached to the cuboid equations) are algebraic, not arithmetic, and are not touched.
- Euler bricks (drop the body diagonal) form a K3 surface (three quadrics in P⁵); Bombieri–Lang says nothing there, and Euler bricks are infinite (Saunderson's family).
