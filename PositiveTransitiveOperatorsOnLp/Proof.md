# Positive quasinilpotent operators on Lᵖ[0,1] with every nonzero vector cyclic: proofs

Status: written proof, not independently audited.

This is an adaptation of P. Tradacete's construction on L²[0,1] (Hexagon 2612.00658) to Lᵖ[0,1], 1 ≤ p < ∞. We re-derive every step in the Lᵖ setting. The algebra (Lemma 1, the triangular-basis fact) is copied from that paper. The norm estimates are the paper's estimates with ℓᵖ in place of ℓ². The cyclicity argument is changed in one place: the averaging step is carried out in L¹ and the error tolerances are made to decay faster. This makes the same argument work for every p, including p = 1, where the dual is L^∞.

Notation. Fix 1 ≤ p < ∞ and let p′ be the conjugate exponent (p′ = ∞ when p = 1). On ℂᵈ we use the ℓᵖ norm, the coordinate order and the bilinear pairing ⟨v, w⟩ = Σ vᵢwᵢ, which identifies the dual with ℓ^{p′}. "Contraction" means operator norm at most 1 in the relevant ℓᵖ or Lᵖ norm. The real case is identical, or follows from the complex one as in the paper.

## 1. Algebra (norm-free)

**Lemma 1** (2612.00658, Lemma 2.1). Let t act on ℂᵈ with tᵈ = 0, let m = max{2, d} and ε > 0. Define B on (ℂᵈ)ᵐ by B(v₀,…,v_{m−1}) = (tv₀ + εtv_{m−1}, εv₀, …, εv_{m−2}). There is a polynomial h, divisible by zᵐ, with h(t) = 0 and h(B) = X := diag(t,…,t).

*Proof.* The block matrix of B has entries in the commutative ring ℂ[t]. Its characteristic polynomial is z^{m−1}(z − t) − εᵐt. Cayley–Hamilton over a commutative ring gives Bᵐ = X(B^{m−1} + εᵐI). X commutes with B and Xᵈ = 0, so B^{md} = 0. Hence B^{m−1} + εᵐI has an inverse g(B) that is a polynomial in B (finite geometric series). With h(z) = zᵐg(z) we get h(B) = X. Since m ≥ d we have tᵐ = 0, so h(t) = 0. ∎

*Triangular matrices.* Call t *admissible* if it is entrywise nonnegative, strictly lower triangular in some ordering of the coordinates, and has strictly positive first subdiagonal. The 1×1 zero matrix is admissible. If r is the first nonzero coordinate of v, then t²v, t³v, … have their first nonzero coordinates in positions r+2, r+3, …. Hence

  t²ℂ[t]v = span{e_{r+2}, …, e_d}.  (1)

Applied to e₁, this shows that the minimal polynomial of t is zᵈ.

Let I₁(t) be the unit ball of t²ℂ[t] in the ℓᵖ operator norm. Each A ∈ I₁(t) is q_A(t) for a unique q_A of degree < d divisible by z². Write q_A = z²p_A. The coefficients depend linearly on A, and I₁(t) is compact. For contractions U, V on any Banach space, ‖Uʲ − Vʲ‖ ≤ j‖U − V‖. Hence there is L(t) ≥ 1 with

  ‖p_A(U)‖ ≤ L(t), max{‖p_A(U) − p_A(V)‖, ‖q_A(U) − q_A(V)‖} ≤ L(t)‖U − V‖  (A ∈ I₁(t)).  (2)

For two disjoint sets of d coordinates in ℂ^{d′}, let J₋, J₊ : ℂᵈ → ℂ^{d′} be the coordinate inclusions. J±* denotes the coordinate restriction. Put D(A₋, A₊) = J₋A₋J₋* + J₊A₊J₊* and ι(A) = D(A, A). Because the two blocks are disjoint, in ℓᵖ we have ‖D(A₋, A₊)‖ = max{‖A₋‖, ‖A₊‖}.

## 2. The inductive step in ℓᵖ

**Proposition 2.** Let t be admissible on ℂᵈ with ‖t‖ < 1, and let ε, η > 0. There are d′, disjoint coordinate inclusions J± : ℂᵈ → ℂ^{d′}, an admissible S on ℂ^{d′} and δ > 0 such that:
1. ‖S‖ < 1 and ‖S − ι(t)‖ ≤ ε.
2. For all A₋, A₊ ∈ I₁(t) there is G ∈ I₁(S) with ‖G − D(A₋, A₊)‖ ≤ η.
3. If v, w ∈ ℂ^{d′} satisfy J₋*v ≠ 0 and J₊*w ≠ 0, then some A ∈ I₁(S) has Re⟨Av, w⟩ > 0.

*Proof.* Take d′ = d + 1 + md and ℂ^{d′} = ℂᵈ ⊕ ℂ ⊕ (ℂᵈ)ᵐ. J₋ is the first summand and J₊ is copy 0 of (ℂᵈ)ᵐ. Let x = ι(t). Choose ε′ > 0 with 2ε′ < min{ε, 1 − ‖t‖} and 28L(t)ε′ ≤ η. Take B from Lemma 1 with parameter ε′ and put U = t ⊕ 0 ⊕ B and Y = 0 ⊕ 0 ⊕ X. Then h(U) = Y, since h(t) = 0 and h(0) = 0. Also U − x = 0 ⊕ 0 ⊕ ε′C, where C(v₀,…,v_{m−1}) = (tv_{m−1}, v₀, …, v_{m−2}). C is a cyclic block shift with one block t, so ‖C‖ ≤ 1 in ℓᵖ, and ‖U − x‖ ≤ ε′.

Order the coordinates as in 2612.00658: first those of the first summand, then the scalar, then those of (ℂᵈ)ᵐ in lexicographic order of (coordinate of ℂᵈ, copy index). Every nonzero entry of U is nonnegative and strictly below the diagonal. Let F be the forward shift in this order, which has ℓᵖ norm 1. For 0 < ϱ ≤ ε′ put S = U + ϱF. Then S is admissible and ‖S − x‖ ≤ 2ε′ ≤ ε. Since ‖x‖ = ‖t‖, we get ‖S‖ ≤ ‖t‖ + 2ε′ < 1. Fix ε′ (and hence h) first. By continuity of h at U, then choose ϱ so small that ‖h(S) − Y‖ ≤ ε′. This proves (1).

(2) We have xY = D(0, t²) and x² − xY = D(t², 0). Put W₊ = S h(S) and W₋ = S² − W₊; both lie in S²ℂ[S] because z^m | h and m ≥ 2. Since ‖Y‖ ≤ 1,
‖W₊ − D(0,t²)‖ ≤ ‖S‖‖h(S) − Y‖ + ‖S − x‖‖Y‖ ≤ 3ε′, and ‖W₋ − D(t²,0)‖ ≤ ‖S² − x²‖ + 3ε′ ≤ 7ε′.
Put G₀ = p_{A₋}(S)W₋ + p_{A₊}(S)W₊. By (2), replacing W∓ by D(t²,0), D(0,t²) costs at most 10L(t)ε′. Replacing p_{A±}(S) by p_{A±}(x) costs at most 2·2L(t)ε′. The result is D(p_{A₋}(t)t², p_{A₊}(t)t²) = D(A₋, A₊), a contraction. So ‖G₀ − D(A₋,A₊)‖ ≤ 14L(t)ε′, and G = G₀/max{1, ‖G₀‖} ∈ I₁(S) satisfies ‖G − D(A₋,A₊)‖ ≤ 28L(t)ε′ ≤ η.

(3) J₋*v ≠ 0 puts the first nonzero coordinate r of v among the first d. The range of J₊ consists of coordinates of index ≥ d + 2. By (1) for S, there is A₀ ∈ S²ℂ[S] with A₀v = J₊z, where z = conj(J₊*w). Then ⟨A₀v, w⟩ = Σ|(J₊*w)ᵢ|² > 0. Normalise A₀ into I₁(S). ∎

(The number δ of the original statement is produced in Section 4 by a compactness argument. It is stated there because it is measured in a different norm.)

## 3. The operator on Lᵖ[0,1]

*Intervals.* Exactly as in 2612.00658, Section 3: level 0 is the interval [0, 1/2). At step k ≥ 1 each old interval is bisected, and the new coordinates of step k are realised by a partition of [1 − 2^{−k}, 1 − 2^{−k−1}) into equal intervals. For an interval I put e_I = |I|^{−1/p}1_I (a unit vector of Lᵖ) and e′_I = |I|^{−1/p′}1_I (a unit vector of L^{p′}), so ∫e_I e′_J = δ_{IJ}. Let V_n be the span of the level-n indicators, identified with ℂ^{d_n} through the basis (e_I). This identification is a lattice isometry for the Lᵖ norm, and the integral pairing becomes the coordinate pairing when L^{p′} functions are expanded in (e′_I). If I₋, I₊ are the halves of I, then e_I = 2^{−1/p}(e_{I₋} + e_{I₊}). So V_n ⊂ V_{n+1} corresponds to b ↦ 2^{−1/p}(J₋b + J₊b), and on this copy ι(A) acts as A.

Let P_n f be the function that equals the average of f on each level-n interval and vanishes off their union Ω_n. P_n is a positive contraction on every Lʳ, 1 ≤ r ≤ ∞, and ∫(P_n f)g = ∫(P_n f)(P_n g) = ∫f P_n g. Every interval introduced is bisected at all later steps and the union of all intervals is [0,1). So the union of the V_n is dense in Lʳ for r < ∞, and P_n → I strongly on Lʳ, 1 ≤ r < ∞.

*Extensions.* For A on V_n, let A act at level n+1 as ι(A) (A on the two copies, 0 on the new coordinates), and iterate. The level-N operators have norm ‖A‖ and agree on the nested spaces, so they define Ã on Lᵖ with ‖Ã‖ = ‖A‖. If A ≥ 0 then ÃP_Kf ≥ 0 for f ≥ 0, so Ã ≥ 0. Each ι is multiplicative, so q(Ã) = q(A)~ for polynomials with q(0) = 0. Ã maps V_K into V_K for K ≥ n, and for A on V_N the restriction of Ã to V_N is A itself, so ÃP_Nf = A(P_Nf).

*Recursion.* Start with d₀ = 1, t₀ = 0, ε₀ = 1/2 and δ₀ = 1. Given t_n on V_n (admissible, ‖t_n‖ < 1) and δ₀,…,δ_n, put L_n = L(t_n) and

  η_{n+1} = 2^{−2n−4} min_{0≤j≤n} δ_j,

and choose 0 < ε_{n+1} ≤ ε_n/2 with 2L_nε_{n+1} ≤ η_{n+1} and 2d_nε_{n+1} ≤ 2^{−(n+1)d_n}. Apply Proposition 2 with (ε_{n+1}, η_{n+1}) to get t_{n+1} = S on V_{n+1} with the two inclusions J_{n+1,±}. Then define δ_{n+1} as in Section 4, (5). (δ_{n+1} is determined by t_{n+1} alone.)

Since ‖t̃_{n+1} − t̃_n‖ = ‖t_{n+1} − ι(t_n)‖ ≤ ε_{n+1}, the t̃_n converge in norm to a positive contraction T with ‖T − t̃_n‖ ≤ 2ε_{n+1}. For A ∈ I₁(t_n), q_A(t̃_n) = Ã, so by (2)

  ‖q_A(T) − Ã‖ ≤ L_n‖T − t̃_n‖ ≤ η_{n+1}.  (3)

Since t_n^{d_n} = 0, ‖T^{d_n}‖ ≤ d_n‖T − t̃_n‖ ≤ 2^{−(n+1)d_n}, so r(T) ≤ 2^{−(n+1)} for every n, and r(T) = 0.

The sum of the later tolerances satisfies

  Σ_{j>n} η_j ≤ δ_n Σ_{j≥n} 2^{−2j−4} ≤ δ_n 4^{−n}/8.  (4)

## 4. Cyclicity

*Words.* For n ≤ N and s ∈ {−,+}^{N−n}, let J_s = J_{N,s_N}⋯J_{n+1,s_{n+1}} : ℂ^{d_n} → ℂ^{d_N}. J_s e_I is the normalised indicator of the descendant I_s of I along s. Distinct words have disjoint descendants, each of measure 2^{−(N−n)}|I|.

**Lemma 3** (2612.00658, Lemma 4.1). If A_s ∈ I₁(t_n) for each word s of length N − n, there is A ∈ I₁(t_N) with ‖A − Σ_s J_sA_sJ_s*‖ ≤ Σ_{j=n+1}^{N} η_j.

*Proof.* Induction on N. Group the words by their last letter: the sum is D(C₋, C₊) at level N, where C± are sums of the same form at level N−1. In ℓᵖ, ‖D(C₋,C₊) − D(A₋,A₊)‖ = max ‖C± − A±‖. Proposition 2(2) at step N adds η_N. ∎

*The constants δ_n.* For n ≥ 1, let L_n (resp. R_n) be the union of the left (resp. right) halves of the level-(n−1) intervals. In V_n these are the coordinate blocks of J_{n,−} and J_{n,+}. Let

  K_n = {(v, w) ∈ V_n × V_n : ‖v‖₁ ≤ 2, ‖w‖₁ ≤ 2, ‖v1_{L_n}‖₁ ≥ 7/32, ‖w1_{R_n}‖₁ ≥ 7/32},

where ‖·‖₁ is the L¹[0,1] norm of the step function. Here v is read in Lᵖ and w in L^{p′}, but both are step functions in the same finite-dimensional space. K_n is compact. The function Δ(v,w) = max_{A∈I₁(t_n)} Re∫(Av)w is continuous, because I₁(t_n) is compact. By Proposition 2(3) it is positive on K_n: v1_{L_n} ≠ 0 means J_{n,−}*v ≠ 0, and similarly for w. Set

  δ_n = min_{K_n} Δ > 0.  (5)

(Δ is bilinear-homogeneous: Δ(λv, μw) = λμΔ(v,w) for λ, μ > 0.)

**Theorem P.** For 1 ≤ p < ∞, T is a positive contraction on Lᵖ[0,1] with r(T) = 0, and every nonzero f ∈ Lᵖ is cyclic for T.

*Proof.* Let 0 ≠ f ∈ Lᵖ and 0 ≠ g ∈ L^{p′}, normalised so that ‖f‖_p = ‖g‖_{p′} = 1. It suffices to find a polynomial q with Re∫q(T)f·g > 0: if the closure of {q(T)f} were proper, the Hahn–Banach theorem would give such a g annihilating it. Put α = ‖f‖₁ and β = ‖g‖₁. Both are positive and at most 1 (on [0,1], ‖·‖₁ ≤ ‖·‖_r).

*Choice of n.* Since P_k → I strongly on L¹ and f, g ∈ L¹, choose n ≥ 1 with 4^{−n} ≤ αβ and with a = P_{n−1}f and b = P_{n−1}g satisfying ‖f − a‖₁ ≤ α/16 and ‖g − b‖₁ ≤ β/16. Keep n fixed.

*Words at level N.* For N ≥ n, put k = N − n, v = P_Nf and w = P_Ng. For each word s let v_s ∈ V_n be the level-n step function whose value on each level-n interval I is the value of v on I_s, and define w_s likewise from w. (In coordinates, v_s = 2^{k/p}J_s*v and w_s = 2^{k/p′}J_s*w, with 2^{k/∞} = 1.) The descendants of a level-n interval along the 2ᵏ words have equal measure, so for every step function φ at level N and every ψ ∈ V_n,

  2^{−k} Σ_s ‖φ_s − ψ‖₁ = ‖(φ − ψ)1_{Ω_n}‖₁,

and the pairing identity

  ∫(Σ_s J_sA_sJ_s* v) w = 2^{−k} Σ_s ∫(A_sv_s)w_s  (6)

holds, since the factor 2^{−k/p}2^{−k/p′} is 2^{−k}. Since a ∈ V_{n−1} ⊂ V_N, we have P_Na = a, and so 2^{−k}Σ_s‖v_s − a‖₁ ≤ ‖P_N(f − a)‖₁ ≤ α/16. Thus ‖v_s − a‖₁ > α/4 for at most a quarter of the words. Likewise ‖w_s − b‖₁ > β/4 for at most a quarter. Call a word *good* if neither happens; at least half the words are good.

For a good word: ‖v_s‖₁ ≤ ‖a‖₁ + α/4 ≤ 5α/4. Also a is constant on each level-(n−1) interval and vanishes on the intervals new at level n, so ‖a1_{L_n}‖₁ = ‖a‖₁/2 ≥ (α − α/16)/2. Hence ‖v_s1_{L_n}‖₁ ≥ 15α/32 − α/4 = 7α/32. Likewise ‖w_s‖₁ ≤ 5β/4 and ‖w_s1_{R_n}‖₁ ≥ 7β/32. So (v_s/α, w_s/β) ∈ K_n, and by (5) and homogeneity there is A_s ∈ I₁(t_n) with Re∫(A_sv_s)w_s ≥ αβδ_n. Put A_s = 0 on the other words. By (6), C_N = Σ_sJ_sA_sJ_s* satisfies Re∫(C_Nv)w ≥ αβδ_n/2.

*Assembling.* Lemma 3 gives A_N ∈ I₁(t_N) with ‖A_N − C_N‖ ≤ Σ_{j>n}η_j ≤ δ_n4^{−n}/8 ≤ αβδ_n/8 by (4) and the choice of n. Let q_N = q_{A_N}. By (3), ‖q_N(T) − Ã_N‖ ≤ η_{N+1}. Now Ã_NP_Nf = A_Nv lies in V_N, so ∫(Ã_NP_Nf)g = ∫(A_Nv)w. With ‖v‖_p ≤ 1, ‖w‖_{p′} ≤ 1 and ‖Ã_N‖ ≤ 1:

Re∫q_N(T)f·g ≥ Re∫(Ã_Nf)g − η_{N+1}
 ≥ Re∫(A_Nv)w − ‖f − P_Nf‖_p − η_{N+1}
 ≥ αβδ_n/2 − αβδ_n/8 − ‖f − P_Nf‖_p − η_{N+1}.

The last two terms tend to 0 as N → ∞ with n fixed (p < ∞). For large N the pairing is positive. ∎

## 5. Abstract Lᵖ spaces

**Lemma 4.** Let 1 ≤ p < ∞. Every separable atomless abstract Lᵖ space E ≠ {0} is lattice isometric to Lᵖ[0,1].

*Proof.* By the Bohnenblust–Nakano–Kakutani theorem, E ≅ Lᵖ(Ω, Σ, μ). Take (fᵢ) dense, put w = Σ2^{−i}|fᵢ|/‖fᵢ‖, Ω₀ = {w > 0} (σ-finite, and every element of E vanishes off Ω₀) and ν = wᵖμ/‖w‖ᵖ. Then f ↦ ‖w‖f/w is a lattice isometry Lᵖ(Ω₀,μ) → Lᵖ(ν). An atom of ν would give a lattice atom 1_A. The measure algebra of ν embeds isometrically (‖1_A − 1_B‖_p = ν(A△B)^{1/p}) into a separable space. Carathéodory's theorem gives a measure-algebra isomorphism with [0,1], which induces a lattice isometry Lᵖ(ν) → Lᵖ[0,1]. ∎

**Theorem Q.** Let 1 ≤ p < ∞ and let E be an abstract Lᵖ space (equivalently Lᵖ(μ) for some measure μ) of dimension ≥ 2. Then E carries a positive quasinilpotent operator with no nontrivial closed invariant subspace if and only if E is separable and atomless. In that case there is one that is a contraction and for which every nonzero vector is cyclic.

*Proof.* If E is nonseparable, the closed span of an orbit {Tⁿx} is a nonzero proper invariant subspace. If E has an atom e, a positive operator that is locally quasinilpotent at e has the nontrivial closed invariant subspace span{Tʲe : j ≥ 1}‾ ⊂ ker e* (the atom lemma; see the companion package on atom obstructions, or the Hilbert-lattice package, Lemma 1). If E is separable and atomless, transport the operator of Theorem P by the lattice isometry of Lemma 4. ∎

**Corollary Q′.** For σ-finite μ with Lᵖ(μ) separable and 1 ≤ p < ∞, Lᵖ(μ) carries a positive quasinilpotent transitive operator iff μ is atomless. Examples: Lᵖ(ℝⁿ) and L¹(ℝⁿ).

## Remarks

- The only places where the Hilbert structure entered the L² proof are the choice of an orthogonal g and the ℓ²-averaging step. Hahn–Banach replaces the first. The L¹ averaging, with tolerances decaying like 4^{−n}·min δ_j, replaces the second. The extra factor 4^{−n} lets n be chosen after f and g, so the fixed scale αβ of the pair is eventually beaten.
- The operator depends on p, through the norms in I₁(t_n), L(t_n), δ_n and the normalisation e_I = |I|^{−1/p}1_I. We do not claim one operator that works for all p simultaneously.
- For p = 1 the result gives a positive operator on the AL-space L¹[0,1] without nontrivial closed invariant subspaces. The ℓ¹ question of Abramovich, Aliprantis and Burkinshaw concerns the atomic space and remains open.
