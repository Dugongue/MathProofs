# Doubly exponential coordinates at point-degree three — proofs

Status: informal, not independently audited. The proof is modulo the construction T_F of DesarguesForcingAndTheConcurrenceWallAtThree, as amended in MinimalCollinearityForcingGadgets (Thm 3.2), and the value program of BoundedDegreeConcurrenceUniversality (§§2–3). Both are used exactly as stated there.

## 1. A cross-ratio height bound

**Lemma 1.1.** Let A, B, U, V be distinct collinear points of P²(ℚ) with integer representatives whose entries have absolute value ≤ H. Then their frame value (cross-ratio) satisfies |fv(A,B,U;V)| ≤ 4H⁴.

*Proof.*
- Some standard basis vector e_i lies off their line λ. Projection from e_i is a projective isomorphism λ → P¹, so it preserves frame values.
- Put [P, Q] = det(P, Q, e_i). This is a 2×2 minor, so it is an integer with |[P, Q]| ≤ 2H², and it is nonzero for distinct points of λ.
- In the chart A ↦ 0, B ↦ ∞, U ↦ 1 one has fv = ±[A,V][B,U] / ([B,V][A,U]).
- The numerator has absolute value ≤ (2H²)² and the denominator is a nonzero integer. ∎

## 2. The configurations

Let F_n be the flattened system x_0 − 2 = 0 and x_{i+1} − x_i² = 0 for 0 ≤ i < n. Its value program Φ_{F_n} (input package, §2, with x_i = a_i − b_i) has O(n) relations, since each equation has bounded size and coefficients of absolute value ≤ 2. Let C_n = T′_{F_n} be the 3-point-line scheme of MinimalCollinearityForcingGadgets, Thm 3.2. It has O(n) points, every line has exactly 3 points, and every point lies on ≤ 7 lines. Let C_n^* be its dual: every point lies on exactly 3 lines and every line has ≤ 7 points.

**Theorem 2.1.** C_n and C_n^* are faithfully realisable over ℚ.
1. In every faithful realisation of C_n over ℝ, some four collinear declared points have |fv| ≥ 2^{2^n − 1}.
2. Every faithful realisation of C_n over ℚ with integer homogeneous coordinates of absolute value ≤ H has H ≥ 2^{(2^n − 3)/4}.
3. Every faithful realisation of C_n^* over ℚ with integer point coordinates of absolute value ≤ H has H ≥ 2^{(2^n − 7)/8}.

Since C_n has N = O(n) points, the bounds are 2^{2^{Ω(N)}}.

*Proof.*
- **Realisability.** F_n has the rational zero x_i = 2^{2^i}, so completeness (source Lemma 2.2, with K = ℚ) gives a realisation of C_n over ℚ. Dualise to get one of C_n^*.
- **(1).** Take a realisation over K = ℝ. By soundness (source Lemma 2.1 and input Lemma 2.1), the port values give a real zero of F_n with x_i = a_i − b_i, where a_n and b_n are frame values of ports, i.e. of four collinear declared points. The real zero is unique: x_n = 2^{2^n}. So max(|a_n|, |b_n|) ≥ 2^{2^n − 1}.
- **(2).** Combine (1) with Lemma 1.1: 4H⁴ ≥ 2^{2^n − 1}.
- **(3).** In a realisation of C_n^* with integer points of size ≤ H, every line contains at least three of the points. Its coordinates can be taken as the cross product of two of them, which has entries of absolute value ≤ 2H². Those lines form a realisation of C_n with integer coordinates ≤ 2H². By (2), 2H² ≥ 2^{(2^n − 3)/4}. ∎

**Remark.** Over ℝ, statement (1) says that some ratio of products of distances along a declared line is at least 2^{2^n − 1}. So any realisation drawn with bounded coordinates must also have points at doubly exponentially small distances. This is the point-degree-3 analogue of the classical doubly exponential coordinate phenomenon for order types and unrestricted incidence configurations (Goodman–Pollack–Sturmfels; not opened here and not needed for the proof).
