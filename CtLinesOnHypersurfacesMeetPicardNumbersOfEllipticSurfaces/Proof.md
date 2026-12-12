# Proofs

K = ℂ(t), k = ℚ̄(t). Inputs are hypersurfaces, and projective systems, with coefficients in k.

RHO is the function sending a Weierstrass elliptic surface y² = x³ + a(t)x + b(t) over ℚ̄ to the geometric Picard number of its Kodaira–Néron model, as in package 4f70b1b.

## 0. ℂ(t)-points versus k-points

**Lemma 0.1.** A projective k-scheme W has a K-point iff it has a k-point.

*Proof.* A K-point involves finitely many complex constants c, algebraically independent over ℚ̄ after a choice of transcendence basis. The point is a point over ℚ̄(c)(t) = the function field of a ℚ̄-variety B with coordinate t. It defines a rational map from an open subset of B × 𝔸¹ to W. Specialise c to a ℚ̄-point of B at which the denominators are nonzero. This is possible because ℚ̄-points are Zariski dense. ∎

## 1. Theorem 1 (transfer)

- **LINE ≤ PT.** F(X) ⊂ Gr(2, N+1) is computed from X by expanding the equation along a parametrised line. A K-line is a K-point of F(X).
- **PT ≤ LINE.** Given projective W/k, Ganz's Theorem 2.1 (2612.00619) gives smooth X/k with F(X) ≅ W over k. It needs only an infinite base field. It is effective over k: enumerate candidate equations in the ideal of the model S = W × ℙ¹ inside ℙ^N, and test smoothness and the equality F(X) = F(S) by Gröbner bases over k̄. Genericity guarantees that the search terminates (2612.00619, the effectivity remark of §13).

Both reductions preserve 𝒞, since F(X_W) ≅ W. ∎

## 2. Theorem 2 (curve layer)

**Upper bound.** If F(X) has dimension ≤ 1, then its K-points are decided by the curve-layer algorithm of 4f70b1b, Theorem A: truth-table reducible to RHO, with at most one query per genus-one component, χ-graded. Projective curves are covered by finitely many affine charts, each an affine curve system in the language of 4f70b1b. A curve with coefficients in ℚ̄(t) has the same status: 4f70b1b works over ℚ̄(t) throughout, since its surfaces are over ℚ̄.

**Lower bound.** By 4f70b1b, Theorem B, RHO ≤_tt existence of K-points on genus-one curves y² = g(x) (smooth projective models), with g ∈ ℚ̄[t][x] of degree 4. By Theorem 1 each such curve is F(X) for a smooth X over k. So RHO ≤_tt LINE(K; F(X) a curve).

**Genus one.** 19d8f53, Theorem E: G1(K) ≡_T {(S, m) : ρ(S) ≥ m}. Transfer through Theorem 1.

**Decidable cases.** By 19d8f53, Theorems A and B: χ(J) ≤ 1 gives the Hasse principle, decided by a finite local test; χ(J) = 2 (K3) is decided by Poonen–Testa–van Luijk. By 4f70b1b, Theorem E: everything is decidable under the Tate conjecture for divisors. ∎

## 3. The dimension ladder

**N ≤ 3.**
- N ≤ 2: a smooth plane curve of degree ≥ 2 contains no line, and a line always contains itself.
- N = 3, d = 1: a plane contains lines.
- N = 3, d = 2: F(Q) is geometrically two disjoint conics, defined over K(√disc). If disc is a square, each component is a conic over K, which has a K-point by Tsen. If not, the two components are conjugate, and a K-point would lie on a component defined over K, of which there is none.
- N = 3, d ≥ 3: a smooth surface of degree ≥ 3 has finitely many lines, so F(X) is a finite k-scheme. Its k-points are found by factoring over k, which is computable.

**N = 4.**
- d = 1: F = Gr(2,4) has points.
- d = 2: a smooth quadric in 5 variables over a C₁ field (u-invariant 2) has an anisotropic part of dimension ≤ 1. Its Witt index is therefore 2, so it contains a K-line.
- d ≥ 4: dim F(X) ≤ 1. A 2-dimensional family of lines would either cover X, impossible for d ≥ N = 4 in characteristic 0, or sweep a surface containing a 2-dimensional family of lines, which is a plane. A plane in a smooth threefold in ℙ⁴ contradicts Lefschetz. A plane P is a divisor on X, and Pic(X) = ℤH, so [P] = kH and deg P = H²·P = kd. That is a multiple of d ≥ 4, never 1. This is the same argument as 1c1102b, Thm 1c, which is characteristic-0 and field-independent. Apply Theorem 2.
- d = 3: F(X) is the Fano surface (Clemens–Griffiths, Altman–Kleiman), smooth of general type, with Albanese the intermediate Jacobian. If 𝒳 is isotrivial then F(X) is a constant surface after a finite base change and has ℂ-points, hence K-points: a constant ℂ-point is a K-point. Otherwise the question is OPEN.

**N = 5.** Package 1c1102b, Theorem 2, uses SchemeOfLinesSharpBounds Theorem C: every smooth curve is F(X) for a smooth X ⊂ ℙ⁵, effectively. Its proof is a genericity-plus-Gröbner argument over an infinite field of characteristic 0. Granting it over k, genus-one curves C/k map to fourfolds X_C ⊂ ℙ⁵ with F(X_C) ≅ C, and {ρ ≥ m} ≡_T G1(K) ≤_m LINE_5(K). We record this row as CONDITIONAL on that verification.

**N ≥ 6, d = 3.** For every smooth cubic X ⊂ ℙ^N_ℂ, F(X) is smooth of dimension 2N − 6 (Altman–Kleiman; Barth–Van de Ven). It is connected for N ≥ 4, and ω_F = O_F(d(d+1)/2 − N − 1) = O_F(5 − N), so F is Fano for N ≥ 6.

Spread X to 𝒳 → U ⊂ ℙ¹ with smooth fibres, and let 𝓕 → U be the relative Fano scheme. Its fibres are smooth Fano, hence rationally connected (Campana; Kollár–Miyaoka–Mori). Compactify and resolve 𝓕 to Y → ℙ¹. Graber–Harris–Starr gives a section, whose generic point is a K-point of F(X). ∎

**d(d+1)/2 < N, general F smooth.** Assume F(X_s) is smooth of the expected dimension 2N − 3 − d for general s. Then ω = O(d(d+1)/2 − N − 1) is anti-ample and F(X_s) is connected for 2N − 3 − d ≥ 1 (Debarre–Manivel; Barth–Van de Ven). The same argument applies. A pencil spanned by a general member satisfies the hypothesis. ∎

**All N.** By Theorem 1, LINE(K) = ⋃_N LINE_N(K) is ≡_m PROJ(K), since every projective W is some F(X). ∎

## 4. What died
- An unconditional Σ⁰₁-hardness of LINE(ℂ(t)) would solve the famous open problem of H10 over ℂ(t), at least in its projective form. Not attempted.
- Projective versus affine H10 over ℂ(t): we tried to build π: Y → ℙ¹ with π(Y(K)) = 𝔸¹(K), the analogue of Poonen's Châtelet bundles. Over a C₁ field:
  - conic bundles always have points (Tsen);
  - single anisotropic norm-form fibres A(y) = tN(y) in n variables of degree n have no guaranteed solutions.
  No construction found. Recorded as Question 3.
- Cubic threefolds via Buium's effective Mordell–Lang: the bounds we know are for curves, or are stated without an effective height for surfaces in a 5-dimensional ppav. Left open.
