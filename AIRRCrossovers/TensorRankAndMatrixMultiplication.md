# Asymptotic rank of Coppersmith–Winograd tensors, spin factors, and the matrix-multiplication slice of the asymptotic spectrum

**Summary.** Assume the exact rectangular matrix-multiplication exponent announced by OpenAI. Then the small Coppersmith–Winograd tensor cw_q has asymptotic rank strictly larger than q+1 for every q ≥ 2, over every field. The earlier argument (included below) uses only the square exponent ω = 9/4 and reaches only q ≤ 7. The proof runs the laser method in reverse with an unbalanced distribution and prices the resulting rectangular blocks exactly. The strict gain comes from the curvature of the rectangular exponent: ω(1,s,s) = (1+s/2)² > 1+s.

The same exponent determines the "matrix-multiplication slice" of Strassen's asymptotic spectrum, with explicit exposed points. It also gives the exact asymptotic rank of every direct sum of matrix-multiplication tensors. Spin-factor Jordan algebras, studied in a recent AIRR record, are a cube plus cw_{D−1}. Hence their border rank is D+1 by the Coppersmith–Winograd construction, and their asymptotic rank exceeds their dimension. Finally, the classical Lie and Jordan matrix algebras have asymptotic-rank exponent exactly 9/4.

**Status.** Written proofs, not independently audited.

---

## Notation and inputs

- ⟨a,b,c⟩ is the matrix multiplication tensor of an a×b by a b×c product. Its three legs have dimensions ab, bc and ca, and each pair of legs shares one "edge" of the triangle.
- R̃ is asymptotic rank and Q̃ is asymptotic subrank. Δ_F is Strassen's asymptotic spectrum of 3-tensors over a field F.
- **Strassen duality** [Strassen 1988, valid over every field]: R̃(X) = max_{f∈Δ_F} f(X). Every f ∈ Δ_F is additive under ⊕, multiplicative under ⊗, monotone under restriction and degeneration, and normalized by f(⟨1⟩) = 1.
- **Rectangular exponent.** For weights x ≥ y ≥ z > 0, write ω(x,y,z) for the exponent of ⟨n^x, n^y, n^z⟩ (ω is symmetric in its arguments). Throughout we assume Theorem `rectangular_exponent` of [OAI-9/4]:

  ω(x,y,z) = x + y + [max(0, (x+y)z − xy)]² / (4xyz),

  for every field F. This includes ω(1,1,1) = 9/4 and dual exponent α = 1/2. By homogeneity, R̃(⟨a,b,c⟩) = exp ω(ln a, ln b, ln c).
- The small Coppersmith–Winograd tensor is cw_q = Σ_{i=1}^q (e0⊗ei⊗ei + ei⊗e0⊗ei + ei⊗ei⊗e0) ∈ (F^{q+1})^{⊗3}. It has flattening rank q+1 and border rank q+2 for q ≥ 2.
- h denotes binary entropy.

---

## Result 1. R̃(cw_q) > q+1 for every q ≥ 2

**Theorem 1.** Assume Theorem `rectangular_exponent` of [OAI-9/4]. Then for every field F and every q ≥ 2,

  R̃_F(cw_q) ≥ (q+1) · q^{1/(4(q²−1))} > q+1.

More precisely, for every ε ∈ (0, 1/3],

  R̃(cw_q) ≥ 2^{h(ε)} · q^{(2−3ε)²/(4(1−2ε))}.  (★)

Since the border rank is q+2, we get q+1 < R̃(cw_q) ≤ q+2.

**Proof.**

1. *Block structure.* Split each leg as ⟨e0⟩ ⊕ ⟨e1,…,eq⟩ and label the two parts 0 and 1. The support of cw_q uses three label patterns:
   - type 1 = (0,1,1),
   - type 2 = (1,0,1),
   - type 3 = (1,1,0).

   A type-ℓ piece is a rank-q matrix on the two legs other than ℓ, that is, a matrix-multiplication tensor with one edge of size q.
2. *Outer support.* The outer support S = {(0,1,1), (1,0,1), (1,1,0)} is tight: take weight −2 on label 0 and +1 on label 1 in every leg. A distribution P = (α1, α2, α3) on S is determined by its marginals, since leg ℓ has label 0 with probability α_ℓ. So the laser method incurs no penalty term.
3. *Laser restriction* [CW90; Strassen's combinatorial degeneration; valid over every field]. Restrict cw_q^{⊗k} to the type class with α_ℓ·k positions of type ℓ, then zero out using Salem–Spencer hashing. This gives a restriction

   cw_q^{⊗k} ≥ ⊕_{N_k} B_k,  N_k = 2^{k·min_ℓ h(α_ℓ) − o(k)},

   where each block B_k is isomorphic to the matrix-multiplication tensor with edge sizes q^{α1 k}, q^{α2 k}, q^{α3 k}.
4. *Sums of equal blocks.* By Strassen duality and additivity of spectral points, R̃(⊕_N B) = N·R̃(B). Since R̃ is monotone, R̃(cw_q)^k ≥ N_k · R̃(B_k).
5. *Block value.* By homogeneity, R̃(B_k) = q^{k·ω(α1, α2, α3)}. Taking k-th roots gives

   R̃(cw_q) ≥ 2^{min_ℓ h(α_ℓ)} · q^{ω(α)}.
6. *Choice of distribution.* Take α = (1−2ε, ε, ε) with ε ≤ 1/3.
   - Since h(1−2ε) = h(2ε) ≥ h(ε), the minimum entropy is h(ε).
   - Sorted, the weights are x = 1−2ε and y = z = ε. Then (x+y)z − xy = ε², so

     ω(α) = 1 − ε + ε²/(4(1−2ε)) = (2−3ε)²/(4(1−2ε)).

   This proves (★).
7. *Closed form.* Put ε = 1/(q+1). Then h(ε) + (1−ε)·log₂ q = log₂(q+1). The correction term ε²/(4(1−2ε)) equals 1/(4(q²−1)). Hence log₂ R̃ ≥ log₂(q+1) + log₂ q / (4(q²−1)). ∎

**Where the gain comes from.** If ω(1−2ε, ε, ε) were 1−ε (the flattening value), the maximum of (★) would be exactly q+1, attained at ε = 1/(q+1). The strict improvement is the term ε²/(4(1−2ε)). Equivalently, ω(1,s,s) = (1+s/2)² > 1+s for every s > 0. The square exponent alone gives only ω(1,s,s) ≥ (3/4)(1+2s), which exceeds 1+s only for s > 1/2. That is why the following earlier argument stops at q = 7.

**The earlier ω = 9/4 argument (q ≤ 7).** Take the uniform distribution α = (1/3, 1/3, 1/3) in step 5. Then every block is square, of the form ⟨m,m,m⟩ with m = q^{k/3}, and there are (27/4)^{k/3 − o(k)} blocks. Assuming only ω = 9/4 (Theorem 1.1 of [OAI-9/4]) and the asymptotic sum inequality, this gives

  R̃(cw_q)³ ≥ (27/4) · q^{9/4},  i.e.  R̃(cw_q) ≥ (27/4)^{1/3} q^{3/4}.

This exceeds q+1 exactly for 2 ≤ q ≤ 7. At q = 8 it gives 8.99 < 9.

**Corollaries.**
- (a) *Skew version.* For even q, the skew Coppersmith–Winograd tensor has three block types that are nondegenerate skew matrices of rank q, with the same outer support. So it satisfies the same bound. For q = 2 this tensor is the Levi-Civita tensor ε, the structure tensor of so_3.
- (b) *Irreversibility.* Since Q̃(cw_q) ≤ q+1 < R̃(cw_q), every cw_q with q ≥ 2 is irreversible.
- (c) *Spin factors.* See Result 4.

**Numerical checks (C++).**
- The closed form agrees with (★) at ε = 1/(q+1) for q = 2,…,64.
- Optimizing over all ε gives slightly larger values, for example 9.0928 at q = 8, 13.0653 at q = 12 and 65.0171 at q = 64. For q ≤ 7 the optimum is the uniform distribution.
- Sanity checks against tensors whose asymptotic rank is known:
  - On Strassen's tensor (minimal border rank) the same recipe gives at most q, below its value q+1.
  - On the big Coppersmith–Winograd tensor CW_q (asymptotic rank q+2) we searched penalty-free four-type distributions on a grid, for q = 1,…,40. The reverse-laser value never exceeded q+2; it reached q+2 for q ≥ 8. This is consistent with the assumed formula.

**Rating.** Proved, assuming Theorem `rectangular_exponent` of [OAI-9/4]. Confidence 85%. The main external dependency is the rectangular exponent formula; the laser step is standard. For 2 ≤ q ≤ 7 only ω = 9/4 is needed (confidence 90%).

**Context.** The value of R̃(cw_q) has been open since [CW90]. It is known that R̃(cw_2) = 3 would imply ω = 2 [CVZ, CHNVZ]. We are not aware of an earlier proof that R̃(cw_q) > q+1 for all q.

---

## Result 2. The matrix-multiplication slice of the asymptotic spectrum

For f ∈ Δ_F, the function a ↦ f(⟨a,1,1⟩) is multiplicative and monotone, so it equals a^{θ_1(f)} with θ_1 ∈ [0,1]. Define θ_2 and θ_3 similarly. Since ⟨a,b,c⟩ = ⟨a,1,1⟩ ⊗ ⟨1,b,1⟩ ⊗ ⟨1,1,c⟩,

  f(⟨a,b,c⟩) = a^{θ_1} b^{θ_2} c^{θ_3}.

Let Θ_F = {θ(f) : f ∈ Δ_F} ⊂ [0,1]³. This is the asymptotic spectrum of three-party graph tensors. It is compact, because evaluation is continuous on Δ_F.

**Theorem 2.** Assume Theorem `rectangular_exponent` of [OAI-9/4].

1. On the open positive orthant, the support function of conv Θ_F equals ω.
2. ω is C¹ there. Hence for each u > 0 the exposed face of conv Θ_F in direction u is the single point ∇ω(u), and this point lies in Θ_F.
3. *Explicit exposed points.* Sort u as x ≥ y ≥ z and put α = z/x, β = z/y.
   - If α + β ≤ 1, then θ = (1,1,0) on the coordinates (x,y,z).
   - If α + β > 1, then
     - θ_x = 1 − (α+β−1)(1+α−β)/(4β),
     - θ_y = 1 − (α+β−1)(1+β−α)/(4α),
     - θ_z = ((α+β)² − 1)/(4αβ).
4. max_f (θ_1+θ_2+θ_3) = 9/4, attained only at θ = (3/4, 3/4, 3/4). Hence every spectral point with f(⟨2,2,2⟩) = 2^{9/4} satisfies f(⟨a,b,c⟩) = (abc)^{3/4} for all a, b, c.
5. *A curve of new points.* The curve θ(z) = ((2z+1)/(4z), (2z+1)/(4z), 1 − 1/(4z²)), for z ∈ (1/2, 1], consists of pairwise distinct spectral exponents with θ-sum 2 + (2z−1)/(4z²) > 2. Quantum functionals have θ-sum exactly 2 on matrix multiplication, so these points are not quantum functionals. The same holds for the Euclidean spectral points of [OAI-Eucl]: they give n² on ⟨n,n,n⟩, so their θ-sum is also 2.

**Proof.**
1. Strassen duality gives log R̃(⟨e^{w_1}, e^{w_2}, e^{w_3}⟩) = max_f θ(f)·w. The left side is ω(w), by homogeneity.
2. ω is smooth inside each sorted chamber. Across the surface (x+y)z = xy it is C¹, because the correction term is quadratic in (x+y)z − xy. On the walls x = y and y = z the one-sided gradients agree: at y = z both chambers give (2+α)/4 for the y and z coordinates. The support function of conv Θ_F is convex and equals ω on an open set, so it is differentiable there, with subdifferential {∇ω(u)}. Exposed points of the convex hull of a compact set lie in that set.
3. Write ω = s + D²/(4pz) with s = x+y, p = xy and D = sz − p = xy(α+β−1), and differentiate.
4. Apply part 2 at u = (1,1,1).
5. Restrict part 3 to x = y = 1. ∎

**Numerical check (C++).**
- Midpoint convexity of ω: 2·10⁷ random tests; the minimum gap was −4·10⁻¹⁶ (round-off).
- Numerical gradients agree with part 3 at test points. For example, at (1, 0.8, 0.6) the gradient is (0.90083, 0.83229, 0.45694).

**Rating.** Proved, assuming Theorem `rectangular_exponent` of [OAI-9/4]. Confidence 90%. Novelty is modest: the existence of a point with θ-sum 9/4 is equivalent to R̃(⟨n,n,n⟩) = n^{9/4}. The new content is the explicit exposed-point map and the uniqueness statement.

---

## Result 3. Exact asymptotic rank of direct sums of matrix-multiplication tensors

**Theorem 3.** Assume Theorem `rectangular_exponent` of [OAI-9/4]. Let T_i = ⟨a_i, b_i, c_i⟩ and w_i = (ln a_i, ln b_i, ln c_i). Then

  R̃_F(⊕_i T_i) = sup_{u ∈ ℝ³_{>0}} Σ_i exp(∇ω(u) · w_i).

Every element of the semiring generated under ⊕ and ⊗ by matrix-multiplication tensors and unit tensors is such a direct sum. So R̃ is explicitly computable on that semiring.

**Proof.**
1. By duality, R̃(⊕ T_i) = max_{θ ∈ Θ_F} g(θ) with g(θ) = Σ_i e^{θ·w_i}.
2. g is convex, so its maximum over Θ_F equals its maximum over K = conv Θ_F.
3. g is nondecreasing in each coordinate, since every w_i ≥ 0. So some maximizer is Pareto-maximal in K.
4. By the Arrow–Barankin–Blackwell theorem, points exposed by strictly positive directions are dense among the Pareto-maximal points. By Theorem 2 these are the points ∇ω(u), and they lie in Θ_F.
5. Continuity of g finishes the proof. ∎

**Example (C++).** R̃(⟨4,4,4⟩ ⊕ ⟨16,1,1⟩) = 34.296. Two cruder estimates bracket it:
- the symmetric choice θ = (3/4)³ gives 4^{9/4} + 16^{3/4} = 30.627;
- subadditivity gives the upper bound 4^{9/4} + 16 = 38.627.

**Rating.** Proved, assuming the same theorem. Confidence 85%.

**Use.** Suppose a laser-type degeneration gives T^{⊗k} ≥ ⊕ (matrix-multiplication blocks of mixed shapes). Then Theorem 3 gives the sharp lower bound R̃(T)^k ≥ sup_u Σ exp(∇ω(u)·w_i). Theorem 1 is the special case in which all blocks have the same shape.

---

## Result 4. Spin-factor Jordan algebras are Coppersmith–Winograd tensors plus a cube

Let J_D = F e0 ⊕ F^{D−1} with product (x0, x)(y0, y) = (x0 y0 + x·y, x0 y + y0 x), the spin factor of [AIRR-0HED]. With respect to its invariant form, its structure trilinear form is

  T_{J_D} = e0^{⊗3} + cw_{D−1}

over every field.

**Theorem 4.**
- (a) J_D degenerates to cw_{D−1}. Apply g_t = diag(t², t^{−1}, …, t^{−1}) on all three legs: this multiplies e0^{⊗3} by t⁶ and fixes cw_{D−1}.
- (b) The border rank of J_D is D+1 for D ≥ 3. The lower bound follows from (a) and border rank(cw_q) = q+2. The upper bound is the Coppersmith–Winograd identity

  J_D = lim_{t→0} t^{−3} [ Σ_{i=1}^{D−1} t·(e0 + t e_i)^{⊗3} − (e0 + t² Σ_i e_i)^{⊗3} + (1 − (D−1)t + t³)·e0^{⊗3} ],

  which has D+1 terms and needs no division.
- (c) Assume Theorem `rectangular_exponent` of [OAI-9/4]. Then R̃(J_D) ≥ D·(D−1)^{1/(4D(D−2))} > D for every D ≥ 3. For 3 ≤ D ≤ 8 this follows already from ω = 9/4 alone, via the earlier argument. In particular, over ℂ:
  - the Jordan algebra Sym_2^+ ≅ J_3 has R̃ ≥ 3.178;
  - M_2(ℂ)^+ ≅ J_4 has R̃ ≥ 4.308.

  More generally, the same bound holds for every cubic L·Q with Q a nondegenerate quadric and L not tangent to Q (algebraically closed field, characteristic ≠ 2): such a cubic is J_D up to linear change of variables.

**Proof.** (a) and (b) are given in the statement. (c) follows from (a), Theorem 1 and monotonicity of R̃. ∎

**Rating.** (a) and (b): proved, confidence 97%. They reprove the border-rank claim of [AIRR-0HED] by a classical identity. (c): proved under the stated assumption, confidence 85% (90% for D ≤ 8).

---

## Result 5. Lie and Jordan matrix algebras have asymptotic-rank exponent 9/4

**Theorem 5.** Assume Theorem 1.1 of [OAI-9/4]. Over every field, using the unnormalized Jordan product AB + BA:

1. ⟨n,n,n⟩ is a restriction of the structure tensors of gl_{2n}, sl_{2n} and M_{2n}^+.
   - Take A = [[0, X], [0, 0]] and B = [[0, 0], [Y, 0]]. Then [A,B] = diag(XY, −YX) and AB + BA = diag(XY, YX). Project the output onto the top-left block.
2. ⟨n,n,n⟩ is a restriction of the structure tensor of Sym_{3n}^+.
   - Take A = [[0, X, 0], [Xᵀ, 0, 0], [0, 0, 0]] and B = [[0, 0, 0], [0, 0, Y], [0, Yᵀ, 0]]. The (1,3) block of AB + BA is XY.
3. Via A ↦ diag(A, −Aᵀ), we have gl_{2n} ⊂ so_{4n} and gl_{2n} ⊂ sp_{4n}.

Consequently:
- all of these structure tensors have geometric border rank at least n^{9/4};
- (m/2)^{9/4} ≤ R̃(sl_m) ≤ 2m^{9/4}, and the same holds for M_m^+ (m even). The upper bound uses subadditivity of R̃ under sums and restriction from gl_m;
- every formal circuit computing [X,Y] on sl_{2n} needs at least ⌈n^{9/4}/2⌉ nonscalar gates.

**Rating.** Proved under the stated assumption, confidence 95%. Novelty is low: the embeddings are standard, and only the exponent is new.

---

## Dependencies

- **[OAI-9/4]** OpenAI, *The matrix multiplication exponent is nine fourths*, preprint, 24 November 2026, https://github.com/openai/math (folder `preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026`).
  - Theorem 1.1: ω = 9/4 over every field; asymptotic rank of ⟨n,n,n⟩ equals n^{9/4}; geometric border rank ≥ n^{9/4}.
  - Lean theorem `rectangular_exponent` (`OAI/LinearAlgebra/SpectralBooks/ExactExponent.lean`): the exact rectangular exponent. Results 1 (for q ≥ 8), 2, 3 and 4(c) (for D ≥ 9) assume this theorem. We did not independently audit its axiom footprint.
- **[OAI-Eucl]** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, 24 November 2026, same repository.
- **[CW90]** D. Coppersmith, S. Winograd, *Matrix multiplication via arithmetic progressions*, J. Symbolic Comput. 9 (1990).
- **[Strassen 1988]** V. Strassen, *The asymptotic spectrum of tensors*, J. Reine Angew. Math. 384 (1988); and *Degeneration and complexity of bilinear maps*, J. Reine Angew. Math. 413 (1991).
- **[CVZ]** M. Christandl, P. Vrana, J. Zuiddam, *Barriers for fast matrix multiplication from irreversibility*, arXiv:1812.06952.
- **[CHNVZ]** M. Christandl, V. Hoeberechts, H. Nieuwboer, P. Vrana, J. Zuiddam, arXiv:2411.15789.
- **AIRR records** (all by L. Eriksson, airr.science):
  - [AIRR-0HED] ARR-2026-0HEDT32KXD9S3S0N, https://airr.science/papers/ARR-2026-0HEDT32KXD9S3S0N/, source of the spin-factor family J_D and its cubic form.
  - [AIRR-4HZ8] ARR-2026-4HZ8AEZJQJ9S3BHV, https://airr.science/papers/ARR-2026-4HZ8AEZJQJ9S3BHV/, the harmonic form of the rectangular exponent: ω = x + y + (xyz/4)·[max(0, 1/x + 1/y − 1/z)]².

---

## Triage of the AIRR records read

The records are written as TeX papers with accompanying Lean files. The Lean files cover arithmetic side conditions rather than the headline theorems, so the statements below were checked by hand or by independent computation where indicated.

| Record | Main claims | Assessment |
|---|---|---|
| [ARR-2026-70GZWAHVTB8FKB8C](https://airr.science/papers/ARR-2026-70GZWAHVTB8FKB8C/) | Analytic, geometric, partition and slice rank separations: the complete triple tensor, det_3, M_n, alternating 3-forms over F_2, T_d^(2m) | Correct where checked: bias(det_3) = p^−2 + p^−3 − p^−5; bias(M_2) = (p⁴ + 3p³ − 2p² − 2p + 1)/p⁷. The bias of the Fano (G2) 3-form over F_2 was recomputed independently as 928/16384 = 29/512; its contraction kernels have dimension 1, 3, 5, 7 for 64, 56, 7, 1 vectors respectively. Exact slice and partition ranks of the complete triple tensor in every characteristic sharpen its lower bound n−3. |
| [ARR-2026-0HEDT32KXD9S3S0N](https://airr.science/papers/ARR-2026-0HEDT32KXD9S3S0N/) | Spin factor J_D: border rank D+1, rank 2D−2; a Strassen-commutator cap for commutative algebras with an invariant form; Koszul bounds for Sym_3, so_3, so_4, so_5, sl_3 | Correct where checked. The Koszul p = 1 flattening of so_3 (the Levi-Civita tensor) has rank 9, giving border rank ≥ 5. The commutator identity follows from commutativity and self-adjointness of L_B. The paper does not note that J_D = e0^{⊗3} + cw_{D−1}, from which the border rank D+1 follows by [CW90] (Result 4). |
| [ARR-2026-3777A0KH3T81X8ZP](https://airr.science/papers/ARR-2026-3777A0KH3T81X8ZP/) | Certificates: flattening laws, border rank 2 of W_3, Lovász-theta brackets for C_5, C_7 | Correct on spot checks: ϑ(C_7) ≈ 3.3177 lies in the stated interval. These are certificates of known facts. |
| [ARR-2026-2W2SW9PSE996XVPC](https://airr.science/papers/ARR-2026-2W2SW9PSE996XVPC/) | Subspace-translate bound; polynomial-multiplication log-star-convexity in characteristic p > m+n−2, with spectrum interval [min(m,n), m+n−1]; non-crossing B-goodness failures | The first item is correct and elementary. In the second, Q̃(P_{m,n}) ≥ min(m,n) was checked by Lagrange-interpolation restriction, and R̃ = m+n−1 holds by flattening and border rank. The third item was not checked. |
| [ARR-2026-0VPEJJKSCG9RK9NN](https://airr.science/papers/ARR-2026-0VPEJJKSCG9RK9NN/) | Sharpening of a verification-to-border-rank reduction attributed to X. Chen, from 30s to 4q_ns | Not verifiable here: the cited source was unavailable. The squaring-tensor statement (border rank 2 < rank 3) is correct. |
| [ARR-2026-4M59J8XSTN81VSWP](https://airr.science/papers/ARR-2026-4M59J8XSTN81VSWP/) | Certificates for Strassen's algorithm, Schönhage sums and Freivalds constants | Correct; known facts. |
| [ARR-2026-4VF6YDGTVZ9F3TSX](https://airr.science/papers/ARR-2026-4VF6YDGTVZ9F3TSX/) | Certificates accompanying [OAI-9/4]; quotes α ≤ 2/3 | Arithmetic correct. α ≤ 2/3 is the corollary stated in the paper; the Lean statements of [OAI-9/4] give α = 1/2. |
| [ARR-2026-5JHSRFTNKG8Z49RC](https://airr.science/papers/ARR-2026-5JHSRFTNKG8Z49RC/) | Certificates for the ω ≤ 9/4 upper-bound paper; a tighter degeneration degree | Not checked. |
| [ARR-2026-4HZ8AEZJQJ9S3BHV](https://airr.science/papers/ARR-2026-4HZ8AEZJQJ9S3BHV/) | Consequences of the rectangular formula: zero-penalty criterion 1/x + 1/y ≤ 1/z; attention, APSP, clique, sparse-triangle and dominance-product exponents | Formula manipulations correct (harmonic form; clique exponents 2k+1 + k²/(4(k+1)) and 2k+2 + (k−1)²/(4k); APSP at μ = 1/2). The algorithmic exponents are upper bounds; no matching lower bounds are claimed or proved, so the label "exact" should be read as "upper bound". |
| [ARR-2026-33WGXHVSNW9TRRGK](https://airr.science/papers/ARR-2026-33WGXHVSNW9TRRGK/) | Rectangular Kronecker coefficients k(m×δ, m×δ, m×δ): exponent m³ − 3m² + 2, c_3 = 1/48, k_3 = A005044(δ+3), positivity set for m = 4 | Correct. The exponent is the Krull dimension of the SL_m³ invariant ring minus one, and the m = 3 values follow from the known invariant ring of 3×3×3 tensors (generators in degrees 6, 9, 12). |
| [ARR-2026-5V1FCNJVCD9N2SQZ](https://airr.science/papers/ARR-2026-5V1FCNJVCD9N2SQZ/) | Optimal constants for motifs in [OAI-Eucl]; an F_2 audit of the shifted-crossing matrices | Not checked in detail. The shifted-crossing identity of [OAI-Eucl] is stated over ℤ, so it holds over every field without a separate F_2 check. |

---

## No-gos

- **Reverse laser without the rectangular formula.** For q ≥ 8, the reverse laser method on cw_q cannot exceed q+1 using only ω = 9/4: at ε = 1/(q+1) the flattening value q+1 is reproduced exactly. The curvature of ω(1,s,s) is essential.
- **Analytic/geometric rank of the determinant.** The determinant d-tensor has geometric rank 2 and bias 1 − ∏_{k=2}^d (1 − q^{−k}). Its slice rank is d (Lampert–Moshkovitz). None of the AIRR rank separations gives a new lower bound on its partition rank.
- **Iterated matrix multiplication.** For tr(X_1 ⋯ X_d), the geometric rank equals min over 0 = u_1 ≤ ⋯ ≤ u_d = n of Σ_i (n − u_i)(u_{i+1} − u_i). This is n(n+1)/2 once d − 1 ≥ n, so geometric rank cannot certify partition rank n².
- **Restriction to rank-one matrices.** In a Chern-class approach to the same tensor, restricting to rank-one matrices caps the lower bound at about 2n, because repeated partitions defeat the obstruction.
- **Non-crossing averages.** Families violating B-goodness of non-crossing flattening averages quantify the looseness of upper bounds. They give no lower bounds on Euclidean spectral prices.
- **Rectangular Kronecker coefficients.** The Hilbert-function asymptotics of the SL_m³ invariant ring give no bound on the circuit size of succinct generating sets.
- **Biases as invariants.** The bias of alternating 3-forms is an isomorphism invariant, but evaluating it costs q^n, so it is not an efficient invariant.

---

## Open questions

1. Is R̃(cw_q) = q+2? The bounds now are (q+1)·q^{1/(4(q²−1))} ≤ R̃(cw_q) ≤ q+2.
2. Determine R̃(ε) for the Levi-Civita tensor (so_3). Known: 3·2^{1/12} ≤ R̃(ε) ≤ 5. Does a non-uniform laser decomposition improve the lower bound?
3. Determine all of conv Θ_F, including support values in mixed-sign directions. Is Θ_F itself convex?
4. Apply the reverse laser method to other tight tensors with W-type outer support, for example the structure tensors of local algebras with Hilbert function (1, q, …). Which concise tight tensors in F^m ⊗ F^m ⊗ F^m have R̃ = m?
5. Determine the partition rank of the iterated matrix multiplication tensor tr(X_1 ⋯ X_d) for d ≥ 4.
