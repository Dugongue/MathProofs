# One positive operator, transitive on every separable rearrangement-invariant space: proofs

Status: written proof, not independently audited.

The construction is P. Tradacete's (Hexagon 2612.00658), carried out with two changes.

1. Every norm estimate is made in the norm ‖·‖_* = max{‖·‖_{L¹→L¹}, ‖·‖_{L^∞→L^∞}} of the *function operator*. The estimates are not made in the ℓ² norm of the coefficient matrix.
2. The lengths of the new intervals are chosen so that this norm behaves like the ℓ² norm in the original: block-diagonal operators have norm equal to the largest block norm, and the transfer to the next level is exact.

The cyclicity argument is the L¹-averaging version from the package *PositiveTransitiveOperatorsOnLp*. Here it is run against an arbitrary rearrangement-invariant norm.

Throughout, (Ω, μ) is either [0,1) or [0,∞) with Lebesgue measure. A *cell* is a bounded interval [a, b) with a < b.

## 0. Function operators on cells and the norm ‖·‖_*

Let 𝒫 be a finite family of pairwise disjoint cells. Let V(𝒫) be the span of the indicators 1_I, I ∈ 𝒫. A complex matrix a = (a_{IJ})_{I,J∈𝒫} defines the *function operator* on V(𝒫)

  a(Σ_J c_J 1_J) = Σ_I (Σ_J a_{IJ}c_J) 1_I.

**Lemma 0.1.** For f ∈ V(𝒫) we have ‖af‖₁ ≤ ‖a‖₁‖f‖₁ and ‖af‖_∞ ≤ ‖a‖_∞‖f‖_∞, where

  ‖a‖₁ = max_J Σ_I |a_{IJ}|·|I|/|J|,  ‖a‖_∞ = max_I Σ_J |a_{IJ}|,

and both constants are attained. Put ‖a‖_* = max{‖a‖₁, ‖a‖_∞}. Then ‖·‖_* is submultiplicative. If 𝒫 = 𝒫₁ ⊔ 𝒫₂ and a = a₁ ⊕ a₂ is block diagonal, then ‖a‖_* = max{‖a₁‖_*, ‖a₂‖_*}.

*Proof.* We have ‖af‖₁ = Σ_I |I|·|Σ_J a_{IJ}c_J| ≤ Σ_J |c_J||J| Σ_I |a_{IJ}||I|/|J|, with equality for f = 1_J. The L^∞ bound is the row-sum bound, attained by choosing phases. Both quantities are operator norms, so they are submultiplicative. Block-diagonal operators on disjoint supports have L¹ and L^∞ norms equal to the larger of the block norms. ∎

*Rescaling.* Suppose every cell of 𝒫 is replaced by a cell of λ times its length (λ > 0) and the same matrix is kept. Then ‖a‖_* is unchanged, since only ratios of lengths enter. Suppose instead each I ∈ 𝒫 is bisected into I₋, I₊, and a is made to act on each family of halves {I₋} and {I₊} with the same matrix. Call the resulting operator ι(a). Its restriction to V(𝒫) ⊂ V(𝒫₋ ⊔ 𝒫₊) is a itself, because 1_J = 1_{J₋} + 1_{J₊}. Its norm is ‖ι(a)‖_* = ‖a‖_*.

## 1. Algebra (norm-free; from 2612.00658, §2)

**Lemma 1.1** (2612.00658, Lemma 2.1). Let t be a d × d matrix with tᵈ = 0, let m = max{2, d} and ε > 0. Define B on (ℂᵈ)ᵐ by B(v₀,…,v_{m−1}) = (tv₀ + εtv_{m−1}, εv₀, …, εv_{m−2}). There is a polynomial h, divisible by zᵐ, with h(t) = 0 and h(B) = X := diag(t,…,t).

*Proof.* The block entries of B lie in the commutative ring ℂ[t]. The characteristic polynomial of B over that ring is z^{m−1}(z − t) − εᵐt. Cayley–Hamilton gives Bᵐ = X(B^{m−1} + εᵐI). Since X commutes with B and Xᵈ = 0, we get B^{md} = 0. So B^{m−1} + εᵐI = εᵐ(I + ε^{−m}B^{m−1}) has the polynomial inverse g(B) given by a finite geometric series. Then h(z) = zᵐg(z) satisfies h(B) = X. Also h(t) = 0, because tᵐ = 0. ∎

A matrix t is *admissible* if it is entrywise nonnegative, strictly lower triangular in some ordering of the coordinates, and has positive first subdiagonal in that ordering. The 1 × 1 zero matrix is admissible. If r is the position of the first nonzero coordinate of v, then t^{j}v has its first nonzero coordinate at position r + j. Hence

  t²ℂ[t]v = span{e_{r+2}, …, e_d}.  (1.1)

Let I₁(t) be the unit ball of t²ℂ[t] in ‖·‖_*. It is compact, because it lies in a finite-dimensional space. Each A ∈ I₁(t) is q_A(t) for a unique q_A of degree < d divisible by z². Write q_A = z²p_A. The coefficients of p_A depend linearly on A, so they are bounded on I₁(t). In any Banach algebra, if ‖U‖, ‖V‖ ≤ 1 then ‖Uʲ − Vʲ‖ ≤ j‖U − V‖. Hence there is a constant L(t) ≥ 1, depending only on t and on the norm ‖·‖_* at that level, with

  ‖p_A(U)‖ ≤ L(t),  ‖p_A(U) − p_A(V)‖ + ‖q_A(U) − q_A(V)‖ ≤ L(t)‖U − V‖  (A ∈ I₁(t))  (1.2)

for all U, V of norm ≤ 1 in any unital Banach algebra.

## 2. The inductive step with cell lengths

A *level* is a finite family 𝒫 of disjoint cells together with an admissible matrix t on V(𝒫) such that ‖t‖_* < 1. For disjoint families 𝒫₋, 𝒫₊ that are copies of 𝒫, J₋ and J₊ denote the corresponding coordinate inclusions. D(A₋, A₊) is the operator acting as A₋ on V(𝒫₋), as A₊ on V(𝒫₊), and as 0 on the other cells. By Lemma 0.1 its norm is max ‖A±‖_*.

**Proposition 2.1.** Let (𝒫, t) be a level with d = #𝒫, and let ε, η, κ > 0 and c > 0. There is a new level (𝒫′, S) with the following properties.

(a) 𝒫′ consists of the halves I₋, I₊ (I ∈ 𝒫), one *scalar cell* of length c, and further *copy cells* of total length at most κ.
(b) S is admissible on V(𝒫′), ‖S‖_* < 1 and ‖S − ι(t)‖_* ≤ ε.
(c) For all A₋, A₊ ∈ I₁(t) there is G ∈ I₁(S) with ‖G − D(A₋, A₊)‖_* ≤ η.
(d) If v, w ∈ V(𝒫′) satisfy v1_{∪I₋} ≠ 0 and w1_{∪I₊} ≠ 0, then some A ∈ I₁(S) has Re∫(Av)w > 0.

The new cells (scalar and copies) can be placed anywhere disjoint from ∪𝒫.

*Proof.* Let m = max{2, d}. Choose 0 < θ ≤ 1/2 with θ·Σ_{I}|I| ≤ κ. The cells of 𝒫′ are:

- copy −: the halves I₋;
- the scalar cell σ, of length c;
- copy 0: the halves I₊;
- copy j for 1 ≤ j ≤ m − 1: for each I ∈ 𝒫, a new cell (I, j) of length θʲ|I|/2.

The copy cells have total length Σ_{j≥1} θʲ Σ|I|/2 ≤ θΣ|I| ≤ κ. Identify V(𝒫′) with ℂᵈ ⊕ ℂ ⊕ (ℂᵈ)ᵐ in this order. Then J₋ is the first summand and J₊ is copy 0. Let x = ι(t), which acts as t on copies − and 0 and as 0 elsewhere.

Choose ε′ > 0 with 2ε′ < min{ε, 1 − ‖t‖_*} and 28L(t)ε′ ≤ η. Apply Lemma 1.1 with parameter ε₁ = ε′θ^{m−1} to get B and h. Put U = t ⊕ 0 ⊕ B and Y = 0 ⊕ 0 ⊕ X. Then h(U) = Y, since h(t) = 0 and h(0) = 0.

*Norm of U − x.* We have U − x = 0 ⊕ 0 ⊕ ε₁C, where C(v₀,…,v_{m−1}) = (tv_{m−1}, v₀, …, v_{m−2}). Read C as a function operator.

- The block from copy j − 1 to copy j has entries 1 from (I, j−1) to (I, j). The length ratio is θ, so it contributes column sums θ and row sums 1.
- The block from copy m − 1 to copy 0 has entries t_{IJ}. The length ratio is |I₊|/|(J, m−1)| = θ^{−(m−1)}|I|/|J|, so its column sums are at most θ^{−(m−1)}‖t‖₁ and its row sums at most ‖t‖_∞.

Hence ‖C‖_* ≤ θ^{−(m−1)}, and ‖U − x‖_* ≤ ε₁θ^{−(m−1)} = ε′.

*Norm of Y.* On copy j, X acts as t on cells whose lengths are a common multiple of those of 𝒫, so ‖Y‖_* = ‖t‖_* ≤ 1 by Lemma 0.1 and rescaling.

*Triangularity.* Order the coordinates as in 2612.00658: first copy −, then σ, then the copies 0, …, m−1 in lexicographic order of (index of I in the triangular order of t, copy index). Every nonzero entry of U is nonnegative and strictly below the diagonal: t raises the first index, the ε₁-steps raise the copy index at fixed first index, and the return block applies t. Let F be the forward shift in this order. It is a function operator with ‖F‖_∞ = 1 and ‖F‖₁ = R_F, the largest ratio of lengths of consecutive cells. Choose 0 < ϱ ≤ ε′/R_F with ϱ ≤ ε′, and with ‖h(U + ϱF) − Y‖_* ≤ ε′; the last condition is possible because h is now fixed and continuous. Put S = U + ϱF. Then S is admissible, ‖S − x‖_* ≤ 2ε′ ≤ ε, and ‖S‖_* ≤ ‖x‖_* + 2ε′ < 1. This proves (a) and (b).

(c) We have xY = D(0, t²) and x² − xY = D(t², 0), since x acts as t on copy 0 and as 0 on copies j ≥ 1. Put W₊ = Sh(S) and W₋ = S² − W₊. Both lie in S²ℂ[S], because z^m | h and m ≥ 2. Then

  ‖W₊ − D(0,t²)‖_* ≤ ‖S‖_*‖h(S) − Y‖_* + ‖S − x‖_*‖Y‖_* ≤ 3ε′,
  ‖W₋ − D(t²,0)‖_* ≤ ‖S² − x²‖_* + 3ε′ ≤ 7ε′.

Put G₀ = p_{A₋}(S)W₋ + p_{A₊}(S)W₊. By (1.2), replacing W∓ by D(t²,0) and D(0,t²) costs at most 10L(t)ε′. Replacing p_{A±}(S) by p_{A±}(x) then costs at most 4L(t)ε′. The result is D(p_{A₋}(t)t², p_{A₊}(t)t²) = D(A₋, A₊), of norm ≤ 1. So ‖G₀ − D(A₋, A₊)‖_* ≤ 14L(t)ε′, and G = G₀/max{1, ‖G₀‖_*} ∈ I₁(S) satisfies ‖G − D(A₋,A₊)‖_* ≤ 28L(t)ε′ ≤ η.

(d) In the order above, v1_{∪I₋} ≠ 0 places the first nonzero coordinate r of v among the first d positions. Copy 0 occupies positions ≥ d + 2. By (1.1) for S, there is A₀ ∈ S²ℂ[S] with A₀v = u, where u is the step function on the cells I₊ with values conj(w(I₊))/|I₊|. Then ∫(A₀v)w = Σ_I |w(I₊)|² > 0. Normalise A₀ into I₁(S). ∎

## 3. The operator

*Recursion.* Fix (Ω, μ) and a bounded weight w > 0 that is integrable and constant on each cell ever introduced. On [0,1) take w ≡ 1. On [0,∞) take w = 2^{−k} on the scalar cell introduced at step k and on everything that descends from it, and w = 1 on [0, 1/2) and on its descendants. Copy cells inherit the weight of the cell they copy; their total weighted mass is at most their total length, which is summable by the choice κ_{n+1} = 2^{−n−3} below.

Level 0 is 𝒫₀ = {[0, 1/2)} with t₀ = 0, δ₀ = 1 and ε₀ = 1/2. Given the level (𝒫_n, t_n) with d_n = #𝒫_n, and δ₀, …, δ_n, put L_n = L(t_n) and

  η_{n+1} = 2^{−2n−4} min_{0≤j≤n} δ_j.

Choose 0 < ε_{n+1} ≤ ε_n/2 with 2L_nε_{n+1} ≤ η_{n+1} and 2d_nε_{n+1} ≤ 2^{−(n+1)d_n}. Apply Proposition 2.1 with (ε_{n+1}, η_{n+1}) and κ_{n+1} = 2^{−n−3}. Place the new cells consecutively to the right of Ω_n = ∪𝒫_n, which is an interval [0, R_n). Take the scalar cell length as follows.

- On [0,1): c_{n+1} = 2^{−n−2} minus the copy mass, so that R_{n+1} = 1 − 2^{−n−2}. This is positive because the copy mass is ≤ 2^{−n−3}.
- On [0,∞): c_{n+1} = 1.

Either way ∪_n Ω_n = Ω. Every cell is bisected at every later step, so the cells generate the Borel σ-algebra of Ω modulo null sets. Let V_n = V(𝒫_n) and t_{n+1} = S. Then define δ_{n+1} by (4.1) below, which depends only on level n + 1.

*Extensions and the limit.* For A on V_n, define A at level n + 1 as ι(A) (A on both halves, 0 on new cells), and iterate. By Lemma 0.1 the resulting operators on V_K, K ≥ n, have ‖·‖_* equal to ‖A‖_*, and they are compatible. Hence they define an operator Ã on the dense subspace ∪V_K of L¹(Ω) with ‖Ã‖_{L¹} ≤ ‖A‖₁. Let P_K be the averaging projection: P_Kf equals the average of f on each level-K cell and vanishes off Ω_K. It is a positive contraction on L¹ and on L^∞. For f ∈ L¹ ∩ L^∞ we have P_Kf → f in L¹ and ‖ÃP_Kf‖_∞ ≤ ‖A‖_∞‖f‖_∞, so ‖Ãf‖_∞ ≤ ‖A‖_∞‖f‖_∞. If A ≥ 0 entrywise, Ã is positive. Each ι is multiplicative, so q(Ã) = q(A)~ whenever q(0) = 0.

Write ‖R‖_* = max{‖R‖_{L¹→L¹}, sup{‖Rf‖_∞ : f ∈ L¹∩L^∞, ‖f‖_∞ ≤ 1}} for operators R on L¹. This is a submultiplicative norm on the algebra where it is finite, and ‖Ã‖_* = ‖A‖_*. By Proposition 2.1(b), ‖t̃_{n+1} − t̃_n‖_* ≤ ε_{n+1}. So the t̃_n converge in ‖·‖_* to an operator T with:

- T is positive and ‖T‖_* ≤ 1;
- ‖T − t̃_n‖_* ≤ 2ε_{n+1};
- for A ∈ I₁(t_n), q_A(t̃_n) = Ã, so by (1.2)

  ‖q_A(T) − Ã‖_* ≤ L_n‖T − t̃_n‖_* ≤ η_{n+1};  (3.1)

- t_n^{d_n} = 0 gives ‖T^{d_n}‖_* ≤ d_n‖T − t̃_n‖_* ≤ 2^{−(n+1)d_n}.

Finally,

  Σ_{j>n} η_j ≤ δ_n 4^{−n}/8.  (3.2)

*Transfer to other norms.* Let X be a rearrangement-invariant Banach function space on Ω in the sense of Bennett–Sharpley (Fatou property included). Ω is a resonant measure space, so Calderón's theorem applies (Bennett–Sharpley, *Interpolation of Operators*, Ch. III, Thm 2.12): every linear R that is bounded on L¹ and on L^∞ satisfies ‖R‖_{X→X} ≤ max{‖R‖_{L¹}, ‖R‖_{L^∞}}. On [0,∞), R is first extended to L¹ + L^∞; for positive R this extension is by monotone limits on L^∞₊.

Hence every estimate above holds in X with ‖·‖_X in place of ‖·‖_*. For X = Lᵖ, Riesz–Thorin applied to simple functions suffices, with no extension to L^∞ needed. The same holds for the associate space X′, which is also rearrangement-invariant with the Fatou property. In particular:

- ‖T‖_X ≤ 1;
- ‖T^{d_n}‖_X ≤ 2^{−(n+1)d_n}, so r_X(T) = 0;
- (3.1) holds in X;
- P_K is a contraction on X and on X′.

## 4. Cyclicity

*Words.* For n ≤ N and s ∈ {−,+}^{N−n}, each level-n cell I has the descendant I_s, obtained by taking successive halves as prescribed by s. It has length 2^{−(N−n)}|I| and the same weight as I. For a level-N step function φ, let φ_s ∈ V_n be the step function whose value on I is the value of φ on I_s. For operators A_s on V_n, let C = Σ_s J_sA_sJ_s* denote the operator acting as A_s transported to the cells {I_s}, and as 0 on cells new after level n. Since |I_s| = 2^{−k}|I| with k = N − n,

  ∫(Cφ)ψ = 2^{−k}Σ_s ∫(A_sφ_s)ψ_s,  2^{−k}Σ_s‖φ_s − χ‖_{1,w} = ‖(φ − χ)1_{Ω_n}‖_{1,w}  (χ ∈ V_n),

where ‖f‖_{1,w} = ∫|f|w.

**Lemma 4.1** (2612.00658, Lemma 4.1). If A_s ∈ I₁(t_n) for every word s of length N − n, there is A ∈ I₁(t_N) with ‖A − Σ_sJ_sA_sJ_s*‖_* ≤ Σ_{j=n+1}^{N} η_j.

*Proof.* Induction on N. Grouping the words by their last letter writes the sum as D(C₋, C₊) at level N. By Lemma 0.1, ‖D(C₋,C₊) − D(A₋,A₊)‖_* = max ‖C± − A±‖_*, and Proposition 2.1(c) at step N adds η_N. ∎

*The constants δ_n.* For n ≥ 1 let L_n and R_n be the unions of the left and right halves of the level-(n−1) cells. Let

  K_n = {(v, u) ∈ V_n × V_n : ‖v‖_{1,w} ≤ 2, ‖u‖_{1,w} ≤ 2, ‖v1_{L_n}‖_{1,w} ≥ 7/32, ‖u1_{R_n}‖_{1,w} ≥ 7/32}.

This set is compact. The function Δ(v,u) = max_{A∈I₁(t_n)} Re∫(Av)u is continuous, and it is positive on K_n by Proposition 2.1(d). Put

  δ_n = min_{K_n} Δ > 0.  (4.1)

Note that Δ(λv, μu) = λμΔ(v,u) for λ, μ > 0. The constants δ_n, and hence T, do not depend on X.

**Theorem 4.2.** Let X be a rearrangement-invariant Banach function space on Ω with absolutely continuous norm. Then every nonzero f ∈ X is cyclic for T.

*Proof.* Absolute continuity of the norm gives X* = X′ (Bennett–Sharpley Ch. I, Cor. 4.3). So it suffices to show that for f ∈ X and g ∈ X′ with ‖f‖_X = ‖g‖_{X′} = 1 there is a polynomial q with Re∫q(T)f·g > 0.

Since w ∈ L¹ ∩ L^∞ ⊂ X ∩ X′, Hölder's inequality for the pair (X, X′) gives f, g ∈ L¹(w). Since w > 0, α = ‖f‖_{1,w} and β = ‖g‖_{1,w} are positive.

*Step functions are dense in X, and P_N → I strongly on X.* Simple functions with supports of finite measure are dense (absolute continuity). For |E| < ∞ and a finite union E′ of cells, ‖1_E − 1_{E′}‖_X = φ_X(|E △ E′|). Here φ_X(t) → 0 as t → 0 by absolute continuity, and |E △ E′| can be made small because the cells generate the σ-algebra. Since P_Nh = h for h ∈ V_K, N ≥ K, and ‖P_N‖_X ≤ 1, we get P_Nf → f in X. On L¹(w), P_N is the conditional expectation with respect to w dx on Ω_N (w is constant on cells), so P_N → I strongly on L¹(w) as well.

*Choice of n.* Choose n ≥ 1 with 4^{−n} ≤ αβ, and such that a = P_{n−1}f and b = P_{n−1}g satisfy ‖f − a‖_{1,w} ≤ α/16 and ‖g − b‖_{1,w} ≤ β/16. Keep n fixed.

*Words at level N.* For N ≥ n put k = N − n, v = P_Nf and u = P_Ng. Since a ∈ V_N,

  2^{−k}Σ_s‖v_s − a‖_{1,w} = ‖P_N(f − a)1_{Ω_n}‖_{1,w} ≤ ‖f − a‖_{1,w} ≤ α/16.

So ‖v_s − a‖_{1,w} > α/4 for at most a quarter of the words, and likewise ‖u_s − b‖_{1,w} > β/4 for at most a quarter. Call a word *good* if neither happens; at least half the words are good.

The function a is constant on level-(n−1) cells and vanishes on the cells new at level n, and w is constant on cells. Hence ‖a1_{L_n}‖_{1,w} = ‖a‖_{1,w}/2 ≥ 15α/32. For a good word, therefore, ‖v_s‖_{1,w} ≤ 5α/4 and ‖v_s1_{L_n}‖_{1,w} ≥ 15α/32 − α/4 = 7α/32. Likewise for u_s with β and R_n. So (v_s/α, u_s/β) ∈ K_n, and there is A_s ∈ I₁(t_n) with Re∫(A_sv_s)u_s ≥ αβδ_n. Put A_s = 0 on bad words. Then C_N = Σ_sJ_sA_sJ_s* satisfies Re∫(C_Nv)u ≥ αβδ_n/2.

*Assembling.* Lemma 4.1 and (3.2) give A_N ∈ I₁(t_N) with ‖A_N − C_N‖_* ≤ δ_n4^{−n}/8 ≤ αβδ_n/8. Since ‖v‖_X ≤ 1 and ‖u‖_{X′} ≤ 1, it follows that Re∫(A_Nv)u ≥ 3αβδ_n/8.

Let q_N = q_{A_N}. By (3.1) in X, ‖q_N(T) − Ã_N‖_X ≤ η_{N+1}. The operator Ã_N maps V_N into itself and agrees with A_N there. So Ã_NP_Nf = A_Nv ∈ V_N, and ∫(A_Nv)g = ∫(A_Nv)u, because P_N is symmetric for ∫ and fixes V_N. Hence

  Re∫q_N(T)f·g ≥ Re∫(A_Nv)u − ‖Ã_N‖_X‖f − P_Nf‖_X − η_{N+1} ≥ 3αβδ_n/8 − ‖f − P_Nf‖_X − η_{N+1}.

With n fixed and N → ∞ the last two terms tend to 0. So the pairing is positive for large N. ∎

## 5. Statements

**Theorem A.** There is one positive linear operator T on L¹[0,1], mapping L^∞ into itself, such that for every rearrangement-invariant Banach function space X on [0,1] with absolutely continuous norm (equivalently, X separable):

- T is a contraction on X;
- r_X(T) = 0;
- every nonzero vector of X is cyclic for T, so T has no nontrivial closed invariant subspace on X.

The same holds for the restriction of T to real-valued functions. Examples: Lᵖ (1 ≤ p < ∞), Lorentz L^{p,q} (1 < p < ∞, 1 ≤ q < ∞), Orlicz spaces L^Φ with Φ ∈ Δ₂, and Lᵖ ∩ L^r.

*Proof.* Sections 3–4 with Ω = [0,1) and w ≡ 1. For the real case, a real closed invariant subspace M would give the complex one M + iM, as in 2612.00658, §1. ∎

**Theorem B.** There is one positive linear operator T on L¹(0,∞) + L^∞(0,∞) such that for every rearrangement-invariant Banach function space X on (0,∞) with absolutely continuous norm:

- T is a quasinilpotent contraction on X;
- every nonzero vector of X is cyclic.

In particular this holds on every Lᵖ(0,∞), 1 ≤ p < ∞, with one and the same T.

**Corollary C.** Let (Ω, μ) be a σ-finite measure space whose measure algebra is separable and atomless. Then there is one positive operator that, on every Lᵖ(μ), 1 ≤ p < ∞, is a quasinilpotent contraction with every nonzero vector cyclic.

*Proof.* Carathéodory's theorem identifies the measure algebra of μ with that of [0,a) for some a ∈ (0,∞], with Lebesgue measure. The induced map on measurable functions is a lattice isometry for every Lᵖ at once. For finite a, conjugate the operator of Theorem A by the dilation x ↦ x/a. This similarity is by a scalar multiple of an isometry for each p, so norms and cyclicity are preserved. ∎

## Remarks

- *Why unequal cell lengths.* On [0,1], equal lengths at each level are impossible. Bisection forces ℓ_{n+1} = ℓ_n/2, while d_{n+1} ≥ 3d_n, so the total length d_nℓ_n would diverge. The geometric factor θ in Proposition 2.1 keeps the copy cells small. The price is the return block of C, whose L¹ column sums grow like θ^{−(m−1)}. It is absorbed by taking the Lemma 1.1 parameter ε₁ = ε′θ^{m−1}. The parameter ε₁ only affects h, which is fixed before ϱ.
- *What Calderón's theorem buys.* All quantitative choices (ε_n, η_n, δ_n) are made once, in ‖·‖_* and in weighted L¹, and never mention X. So a single operator serves every X.
- The construction does not cover lattices with an atom (ℓᵖ, sequence Orlicz and Lorentz spaces, L²[0,1] ⊕ ℂ). There, quasinilpotent examples are impossible (atom lemma), and existence is open.
