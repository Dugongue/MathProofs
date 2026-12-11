# Proofs

t_k(P) is the number of lines meeting P in exactly k points. A triple of points is *proper* if its entries are distinct.

**Fact A** (Raz–Sharir–de Zeeuw, arXiv 1504.05012, Theorem 6.1, opened). Let C₁, C₂, C₃ be irreducible algebraic curves in ℂ² of degree ≤ d, not necessarily distinct, and let Sᵢ ⊂ Cᵢ be finite. Then the number of proper collinear triples in S₁ × S₂ × S₃ is O_d(|S₁|^{1/2}|S₂|^{2/3}|S₃|^{2/3} + |S₁|^{1/2}|S₂|^{1/2} + |S₁| + |S₂| + |S₃|), unless C₁ ∪ C₂ ∪ C₃ is a line or a cubic curve. In particular, if every |Sᵢ| ≤ n, the count is O_d(n^{11/6}).

(The printed statement has "|S₁|^{1/2}|S₁|^{1/2}" in the second term. Either reading gives O_d(n^{11/6}) when all |Sᵢ| ≤ n.)

**Fact B** (Melchior's equation, as in Green–Tao, arXiv 1208.4714, eq. (3.5), opened). Let P ⊂ ℝP² be finite and not collinear, and let M_s be the number of s-gonal faces of the dual arrangement. Then N₂ = 3 + Σ_{k≥4}(k − 3)N_k + Σ_{s≥4}(s − 3)M_s, where N_k = t_k(P).

**Fact C** (Hirzebruch inequality, as stated in arXiv 1407.2966, Theorem 3.4, opened). For an arrangement of d lines in ℂP² with t_d = t_{d−1} = 0, we have t₂ + (3/4)t₃ ≥ d + Σ_{k≥5}(k − 4)t_k, where t_k is the number of points where exactly k lines meet.

**Basic count.** If P has no five collinear points, then each point p ∈ P lies on at most (n − 1)/3 four-point lines, since those lines partition P \ {p} and each takes 3 of its points. Also t₂ + 3t₃ + 6t₄ = C(n, 2).

## Theorem 1

Let P ⊂ ℂ², |P| = n, with no five collinear points, and P ⊂ Γ = Z(f) for a nonzero polynomial f of degree ≤ D. (For P ⊂ ℝ² and real f, pass to the complex zero set. Collinearity of points of ℝ² is the same over ℝ and ℂ.)

Write Γ = Γ₁ ∪ … ∪ Γ_r with r ≤ D irreducible components, and assign each p ∈ P to one component containing it. Let S_j be the set of points assigned to Γ_j.

**Step 1: line components.** If Γ_j is a line, then |S_j| ≤ 4 because no five points are collinear. So the set P_lin of points assigned to line components has at most 4D points. By the basic count, at most 4D(n − 1)/3 = O_D(n) four-point lines contain a point of P_lin.

**Step 2: the remaining lines.** Let ℓ be a four-point line with all four points p₁, …, p₄ assigned to non-linear components Γ_{a₁}, …, Γ_{a₄}. The line ℓ is not a component of Γ, since every line component has been dealt with in Step 1. Call an index triple {i, j, k} *exceptional* if Γ_{a_i} ∪ Γ_{a_j} ∪ Γ_{a_k} is a line or a cubic.

The union of distinct irreducible curves of degree ≥ 2 has degree ≥ 4 as soon as two of them are distinct. So a triple is exceptional iff a_i = a_j = a_k and that component is an irreducible cubic.

If all four triples were exceptional, then a₁ = a₂ = a₃ = a₄ = a with Γ_a an irreducible cubic. Then ℓ would meet Γ_a in four distinct points without being a component of it, which contradicts Bézout. So some triple {i, j, k} is not exceptional, and (p_i, p_j, p_k) is a proper collinear triple in S_{a_i} × S_{a_j} × S_{a_k}. It determines ℓ.

Hence the number of such lines is at most the sum, over the ≤ D³ ordered triples (a, b, c) of components that are not exceptional, of the number of proper collinear triples in S_a × S_b × S_c. By Fact A this is O_D(n^{11/6}).

Adding Step 1 gives t₄(P) = O_D(n^{11/6}).

**General k ≥ 4** (no k + 1 collinear). The same argument applies: line components carry ≤ k points; each point lies on ≤ (n − 1)/(k − 1) lines with k points; among the k ≥ 4 points of a line that is not a component, choose 4 and argue as above. ∎

## Corollary 2

Let Γ have degree ≤ D and let P′ = P \ Γ. Every four-point line either contains a point of P′ or has all four points on Γ.
- The first kind number at most |P′|(n − 1)/3, by the basic count.
- The second kind number O_D(n^{11/6}), by Theorem 1 applied to P ∩ Γ, which still has no five collinear points and has at most n points.

So cn² ≤ t₄ ≤ |P′|(n − 1)/3 + O_D(n^{11/6}), which gives |P′| ≥ 3cn − O_D(n^{5/6}). ∎

## Theorem 3

Let P ⊂ ℝ², n ≥ 5 points with no five collinear. Then P is not collinear, and Fact B with N_k = 0 for k ≥ 5 gives t₂ ≥ 3 + t₄. Combined with the basic count,

  6t₄ + (t₄ + 3) ≤ 6t₄ + t₂ ≤ t₂ + 3t₃ + 6t₄ = C(n, 2),

so 7t₄ ≤ C(n, 2) − 3.

**General k** (no k + 1 collinear, n ≥ k + 1). Fact B gives t₂ ≥ 3 + (k − 3)t_k, and Σ_j C(j, 2)t_j = C(n, 2) gives C(k, 2)t_k + t₂ ≤ C(n, 2). Hence (C(k, 2) + k − 3)t_k ≤ C(n, 2) − 3. ∎

**Equality analysis.** Equality in the case k = 4 forces t₃ = 0, t₂ = t₄ + 3 and M_s = 0 for s ≥ 4. Then the dual arrangement is simplicial with only double and quadruple points. This is Open question 1 in the README.

## Theorem 4

Let P ⊂ ℂ², n ≥ 6 points with no five collinear. The dual arrangement in ℂP² has n lines, and its points of multiplicity k correspond to the k-point lines of P. Since every line of P has at most 4 < n − 1 points, t_n = t_{n−1} = 0. Fact C, with no terms for k ≥ 5, gives t₂ + (3/4)t₃ ≥ n. Therefore

  6t₄ = C(n, 2) − t₂ − 3t₃ ≤ C(n, 2) − (t₂ + (3/4)t₃) ≤ C(n, 2) − n,

so t₄ ≤ n(n − 3)/12. ∎

## Remark 5

The companion package FourRichLinesOverFiniteFields proves that, over F_q with q odd, the n = q points of the quartic curve y = x⁴ have no five collinear and carry n²/24 + O(n) four-point lines. That contradicts the finite-field analogue of Theorem 1 and Corollary 2 (with D = 4). The same package proves that in characteristics 2 and 3 all pairs lie on four-point lines, which contradicts the analogue of Theorem 3. In characteristic 0, Fact A (Elekes–Szabó theory) and Fact B (topology of ℝP²) exclude these phenomena.

## Remark 6

Projective duality ℝP² → (ℝP²)* sends points to lines, preserves incidence, sends k-point lines to k-fold points, and sends a point set on a curve Γ to a set of lines tangent to the dual curve Γ*. Each statement above therefore translates verbatim. ∎
