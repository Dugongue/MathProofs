# Proofs — the torsor law for orbit and isomorphism problems

Status: informal, not independently audited. Notation as in README §2. Actions are left actions.

## 1. Theorem 1 (torsor lemma)

**Claim.** T(x, y) is empty or equal to g₀·Stab(x) for any g₀ ∈ T(x, y); it equals Stab(y)·g₀; it is closed under (g, h, k) ↦ g h⁻¹ k; and for fixed x, the sets T(x, y) (y ∈ X) are pairwise disjoint.

*Proof.* If g₀x = y then gx = y ⟺ g₀⁻¹g ∈ Stab x ⟺ g ∈ g₀ Stab x; also g₀ Stab(x) g₀⁻¹ = Stab(y), so g₀ Stab x = Stab(y) g₀. If g, h, k ∈ T(x, y) then g h⁻¹ k x = g h⁻¹ y = g x = y. If g ∈ T(x, y) ∩ T(x, y′) then y = gx = y′. ∎

**Exponent sets.** Let T(x, y) = aH with H = Stab x, and g ∈ G. Put S = {n ∈ ℤ : gⁿ ∈ aH} and D = {m : g^m ∈ H}, a subgroup dℤ of ℤ (d ≥ 0). If n₁, n₂ ∈ S, write g^{n₁} = ah₁, g^{n₂} = ah₂; then g^{n₂ − n₁} = g^{−n₁}g^{n₂} = h₁⁻¹h₂ ∈ H, so n₂ − n₁ ∈ D. If n ∈ S and m ∈ D then g^{n+m} = gⁿg^m ∈ aH·H = aH. Hence S is empty or n₁ + D: a singleton (d = 0) or an infinite arithmetic progression (d ≥ 1). A two-element set such as {0, 2} is neither. ∎

**Scope.** The claim concerns the transporter formula read along a cyclic coding of the free variable (the coding n ↦ n·p used in the definition of programmability, with Q = ⟨g⟩). The family of all transporter sets with x varying is a family of cosets of *different* subgroups, and the relation W(x, y, g) :⇔ g·x = y is not rectangular in general; whether a *structure* containing W is programmable depends on its other relations (a non-abelian multiplication graph breaks rectangularity, Law IV Theorem 2). The coset structure (G; left cosets of subgroups) is rectangular (the heap operation g h⁻¹ k preserves every left coset), which is the round-1 clause of Law IV.

## 2. Theorem 2 (counting collapse)

**(a) Exact count.** For finite G, by Theorem 1 #T(x, y) = |g₀ Stab x| = |Stab x| if x ∼ y and 0 otherwise.

**(b) Character sums.** If χ : G → ℂ^× is a homomorphism and x ∼ y, then Σ_{g ∈ T(x,y)} χ(g) = Σ_{s ∈ Stab x} χ(g₀ s) = χ(g₀) Σ_{s ∈ Stab x} χ(s), and the last sum is |Stab x| if χ is trivial on Stab x and 0 otherwise (orthogonality of characters of the finite group Stab x). ∎

**(c) Algorithm on pinning-closed families.** Let Ω = {ω₁, …, ω_k}, G ≤ Sym(Ω) faithful. Write x[ω̄] for x pinned successively at ω̄ = (ω_{i_1}, …, ω_{i_j}), and similarly y[ω̄′]; by the definition (iterated), T(x[ω̄], y[ω̄′]) = {g ∈ T(x, y) : g ω_{i_l} = ω′_l for all l}.

Put H₀ = Stab x and H_i = H_{i−1} ∩ Stab(ω_i). Then |H_{i−1}| = |H_{i−1}·ω_i|·|H_i|, and

ω′ ∈ H_{i−1}·ω_i ⟺ ∃g ∈ Stab x with g ω_j = ω_j (j < i), g ω_i = ω′ ⟺ (x[ω₁, …, ω_{i−1}, ω_i], x[ω₁, …, ω_{i−1}, ω′]) ∈ ORB.

So |H_{i−1}·ω_i| costs at most k oracle queries, H_k = 1 by faithfulness, and |Stab x| = Π_i |H_{i−1}·ω_i| costs at most k² queries. One more query decides x ∼ y, and #T(x, y) = [x ∼ y]·|Stab x|. All pinned instances are computed in polynomial time by hypothesis. ∎

This is Mathon's argument for graphs; the only point here is that it needs nothing but pins.

**Corollary 2.2.** Suppose f is a polynomial-time reduction from one-term rank-one B-systems (as in OneTermBilinearSystemsSeparateCountingFromDecision, where counting is #P-complete for every B ≠ 0) to a pinning-closed orbit problem ORB(G, X) with polynomial-time decision, such that #solutions(I) = #T(f(I)) (parsimonious). Then by (c) every #P function is in FP.

*Proof.* Counting rank-one B-systems is #P-complete (4439f18) and would be in FP via f and (c). ∎

## 3. Theorem 3 (charge formula)

Let N ⊴ G, π : G → G/N, and y = g₀x. Then

y ∈ N·x ⟺ ∃n ∈ N: n x = g₀ x ⟺ N ∩ g₀ Stab(x) ≠ ∅ ⟺ ∃s ∈ Stab x: π(g₀ s) = 1 ⟺ π(g₀) ∈ π(Stab x)

(the last step because π(Stab x) is a subgroup, so π(s)⁻¹ ranges over it). The coset π(g₀)π(Stab x) ∈ (G/N)/π(Stab x) is independent of the choice of g₀ (Theorem 1), and it is 1 iff y ∈ N·x. ∎

**Algorithmic form.** If an algorithm for G-ORB returns, on a yes-instance, some g₀ ∈ T(x, y) and finitely many generators s₁, …, s_r of Stab x, then N-ORB is decided by computing π(g₀), π(s_j) and testing membership of π(g₀) in ⟨π(s_j)⟩. For G/N finitely generated abelian with computable π, this is integer linear algebra (Smith form). Example: G = GL_n(ℤ)^3, N = SL_n(ℤ)^3, G/N = {±1}^3 finite. This is the general form of Lemma 1 of NormalSubgroupOrbitLaw (stated there for abelian G/N); the difficulty in OQ 1.9 sits entirely in producing g₀ and π(Stab x) efficiently, which is how SpecialLinearTensorIsomorphismReductionTree splits it into GEO (the value π(g₀)) and KUM (the subgroup π(Stab x)).

## 4. Theorem 4 (two-mode line over a PID)

**Lemma A (DVR filtration count).** Let R be a discrete valuation ring with uniformiser π, residue field κ, and M ⊆ Rⁿ a submodule. By the stacked-bases theorem there are a basis e₁, …, e_n of Rⁿ, r = rank M, and integers 0 ≤ a₁ ≤ … ≤ a_r with M = ⊕_{i ≤ r} π^{a_i} R e_i. For k ≥ 0 put

ρ_k(M) = dim_κ ((M ∩ π^k Rⁿ) + π^{k+1} Rⁿ) / π^{k+1} Rⁿ.

Then ρ_k(M) = #{i ≤ r : a_i ≤ k}. If M′ ⊆ M then ρ_k(M′) ≤ ρ_k(M) for all k, hence rank M′ ≤ rank M and a_i(M) ≤ a_i(M′) for all i ≤ rank M′.

*Proof.* M ∩ π^k Rⁿ = ⊕_{i ≤ r} π^{max(a_i, k)} R e_i. In π^k Rⁿ / π^{k+1} Rⁿ ≅ κⁿ (basis π^k e_i) the image of this module is spanned by the π^k e_i with max(a_i, k) = k, i.e. a_i ≤ k, so ρ_k(M) = #{i : a_i ≤ k}. The quotient construction is monotone in M, so M′ ⊆ M gives ρ_k(M′) ≤ ρ_k(M). Finally a_i(M) = min{k : ρ_k(M) ≥ i} (and rank M = lim_k ρ_k(M)); a pointwise smaller counting function has larger thresholds. ∎

**Lemma B (divisibility).** Let R be a PID and A ∈ R^{m×n}. For any P ∈ R^{m′×m} and Q ∈ R^{n×n′}: rank PAQ ≤ rank A and d_i(A) | d_i(PAQ) for i ≤ rank PAQ.

*Proof.* The invariant factors of A are those of its row module Row(A) ⊆ Rⁿ: if A = UDV with U, V invertible and D = diag(d₁, …, d_r, 0, …) in Smith form, then Row(A) = Row(DV) = ⊕ d_i R·(e_i V), and the e_i V form a basis. Localisation at a prime p commutes with this, and the invariant factors over R_(p) are the p-parts of the d_i. Row(PA) ⊆ Row(A), so Lemma A over each R_(p) gives v_p(d_i(A)) ≤ v_p(d_i(PA)) for every p, i.e. d_i(A) | d_i(PA), and rank PA ≤ rank A. Apply the same to (PAQ)ᵀ = Qᵀ(PA)ᵀ (row module of a transpose = column module; the invariant factors of a matrix and its transpose agree) to get d_i(PA) | d_i(PAQ). ∎

**Proof of Theorem 4.**
(GG) is the Smith normal form theorem.
(MM) Necessity is Lemma B. Sufficiency: let r′ = rank B ≤ r = rank A with d_i(A) | d_i(B) =: d′_i. Write A = UDV, B = U′D′V′ (Smith forms, U ∈ GL_m, V ∈ GL_n, U′ ∈ GL_{m′}, V′ ∈ GL_{n′}). Let P₀ ∈ R^{m′×m} have (P₀)_{ii} = d′_i/d_i for i ≤ r′ and zeros elsewhere, and Q₀ ∈ R^{n×n′} have (Q₀)_{ii} = 1 for i ≤ r′ and zeros elsewhere. Then P₀DQ₀ = D′. Put P = U′P₀U⁻¹, Q = V⁻¹Q₀V′. Then PAQ = U′P₀DQ₀V′ = U′D′V′ = B.
(MG, n′ = n) Necessity: Lemma B. Sufficiency: as in (MM) but with Q₀ = I_n, which is legitimate because n′ = n and P₀D already equals D′ (its rows i ≤ r′ are d′_i e_i, the rest zero); Q = V⁻¹V′ is invertible.
(GM, m′ = m) is (MG) for transposes.
Over ℤ the Smith form, hence each criterion, is computable in polynomial time (Kannan–Bachem). ∎

**Remark (why two modes never ignite).** PAQ = B is a system of bilinear equations in the entries of (P, Q). By Law I such systems can be universal; here they are not, because the fixed matrix A is a single 2-tensor whose only invariant under the full monoid action is its Smith sequence. In the gate language, there is no third coordinate through which two outputs can be added.

## 5. Theorem 5 (three-mode line) — assembled

| cell | over ℤ, ℚ | over F_q | source as quoted |
|---|---|---|---|
| GGG (tensor isomorphism) | decidable | NP ∩ coAM | Sarkisyan (ℚ), Grunewald–Segal (ℤ); coAM by the graph-non-isomorphism protocol for group actions; all as quoted in TensorRestrictionDecidabilityLadder |
| GGM | Σ⁰₁-complete, fixed format | NP-complete | TensorRestrictionDecidabilityLadder, row 3 (proved there; uses Bhargava–Burungale over ℚ) |
| MMM (restriction) | Σ⁰₁-complete | NP-complete (tensor rank, Håstad) | Shitov arXiv 1611.01559 as quoted there |
| GMM | contains SPAN-R1; open | open | TensorRestrictionDecidabilityLadder, row 5 |

Counting on the GGG cell is Theorem 2(a): #{(A, B, C)} = [T ≅ T′]·|Aut T|.

## 6. Evidence for Conjecture V (partial reduction)

Permuting modes, GMM is MMG: given T, T′ with slice spaces 𝓜 = span of mode-3 slices of T, 𝓜′ likewise for T′, MMG holds iff there are matrices A, B such that M ↦ AMBᵀ maps 𝓜′ bijectively onto 𝓜 (the invertible third mode realises any basis change between the slice spaces). With T′ the unit tensor ⟨r⟩, 𝓜′ is spanned by r independent rank-one matrices, and MMG becomes SPAN-R1(𝓜): is 𝓜 spanned by its rank-one elements?

**Lemma 6.1 (homogenised bilinear systems).** Let B_k (k ≤ K) be bilinear forms on ℚ^p × ℚ^q and c ∈ ℚ^K with the linear system ⟨B_k, N⟩ = c_k consistent. Let 𝓛 ⊆ Mat_{(1+p)×(1+q)}(ℚ) consist of the block matrices [[t, rᵀ], [s, N]] with ⟨B_k, N⟩ = c_k t (border r, s free). Put 𝒩₀ = {N : ⟨B_k, N⟩ = 0}, R₀ = span{xyᵀ : B(x, y) = 0} and S = {xyᵀ : B(x, y) = c}. Then 𝓛 is spanned by rank-one matrices iff S ≠ ∅ and R₀ + span(S − S) = 𝒩₀.

*Proof.* A rank-one element is uvᵀ with u = (u₀, x), v = (v₀, y); it lies in 𝓛 iff B(x, y) = c·u₀v₀. The border matrices e₀(0, y)ᵀ and (0, x)e₀ᵀ are rank one and in 𝓛, so 𝓛 is spanned iff the projections (u₀v₀, xyᵀ) span L′ = {(t, N) : ⟨B_k, N⟩ = c_k t}. Those with u₀v₀ = 0 give (0, R₀); those with u₀v₀ ≠ 0 give, after scaling, (1, xyᵀ) with xyᵀ ∈ S. Since dim L′ = 1 + dim 𝒩₀ and L′ ∩ {t = 0} = 0 ⊕ 𝒩₀, the span is L′ iff some (1, N_s) occurs and (0, R₀) together with the differences (0, N_s − N_{s′}) span 0 ⊕ 𝒩₀. ∎

So if a Σ⁰₁-complete class of systems "B(x, y) = c over ℚ" (Manin's Conjecture 7.2, proved, gives such classes) can be chosen with **spanning homogeneous locus**, R₀ = 𝒩₀, then SPAN-R1 is Σ⁰₁-hard over ℚ and Conjecture V holds over ℚ.

**Lemma 6.2 (what fails in the standard encoding).** Encode a standard-form system (z_i z_j = z_l, z_i + z_j = z_l, z₁ = 1) by x₀y₀ = 1, x₀y_i − x_iy₀ = 0, x_iy_j − x_ly₀ = 0, (x_i + x_j − x_l)y₀ = 0, x₁y₀ = 1. Then every homogeneous rank-one solution has x₀ = y₀ = 0, so R₀ is the coordinate space of matrices supported off row 0, column 0 and the product positions, while 𝒩₀ has in addition one direction for each solution of the homogeneous linear part s₁ = 0, s_i + s_j = s_l. Hence R₀ = 𝒩₀ exactly when that homogeneous linear system has only the zero solution.

*Proof.* If y₀ ≠ 0 then x₀y₀ = 0 forces x₀ = 0 and x₀y_i = x_iy₀ forces x = 0. So y₀ = 0; then x₀y_i = 0 for all i, so x₀ ≠ 0 would force y = 0. Hence x₀ = y₀ = 0 and the remaining conditions are x_iy_j = 0 on product positions. The description of 𝒩₀ is read off from the linear conditions. ∎

The obstruction is therefore concrete: the additive part of the encoding leaves directions that only affine solutions can fill. An encoding in which additions are carried by bilinear terms away from the homogenising row and column would prove the conjecture; we have not found one.

## 7. Checks against known counterexamples

- Grunewald–Segal (orbit problems of arithmetic groups decidable): consistent; Law V never claims orbit problems are universal.
- Adian–Rabin (isomorphism of finitely presented groups undecidable), conjugacy problems in finitely presented groups: Σ⁰₁-complete orbit-type problems of non-linear, non-arithmetic groupoids; Theorem 1 says they are not programmable through the transporter formula, which is consistent with Law IV ((U1) without (U2)).
- RationalNilpotentEpimorphismUndecidable (isomorphism decidable, epimorphism Σ⁰₁-c): a freed map, consistent with clause (c).
- Kannan–Lipton orbit problem in P: a cyclic group orbit; consistent.
