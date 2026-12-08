# Norm chains: proofs

Conventions follow the cyclic-algebra package (CyclicAlgebraReductionForSpecialLinearTI). K is a number field given by a power basis. Tensors are bilinear maps T : V × W → Z over K. A transporter T → S is a triple (f, g, h) of invertible K-linear maps with S(fx, gy) = h T(x, y). A *tensor system* is a finite list of K-spaces together with multilinear maps between them of arity ≤ 3 (bilinear maps, linear maps, and marked vectors). An isomorphism of two systems with the same signature is one invertible map per space, intertwining every map of the first system with the corresponding map of the second. The fixed-signature compiler (Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1) turns a pair of systems of a fixed signature into a pair of three-tensors of polynomial size that are isomorphic iff the systems are. A growing number of blocks is absorbed into a fixed signature by an ordered coordinate algebra, exactly as for geometric rank frames. We recall it in §1.3.

## 1. The norm-chain gadget

### 1.1 Statement

**Theorem 1.** Let L/K be a finite extension inside an explicit field M ⊇ L, given with n K-embeddings ρ_1, …, ρ_n : L → M as explicit K-linear maps such that N_{L/K}(y) = ∏_j ρ_j(y) for all y ∈ L. (For L/K Galois take M = L and {ρ_j} = G. In general take M a Galois closure.) Let c ∈ K^×. Let θ be a primitive element of M over K. Define the system 𝒩(c) by:

- spaces U = M, V = L, Z = Z_0 ⊕ Z_1 ⊕ ⋯ ⊕ Z_n with every Z_j = M, and C = K^{n+1};
- the multiplication μ_U : U × U → U and the marked vector θ ∈ U;
- the multiplication μ_C of C, the forward shift s : C → C (e_j ↦ e_{j+1}, e_n ↦ 0), and the marked vector e_0 ∈ C;
- the action κ : C × Z → Z, e_j · z = (projection of z to Z_j);
- the action α : U × Z → Z, slotwise multiplication of M on each Z_j;
- the action α_V : U' × V → V, where U' = L is a second algebra copy with mult μ_{U'} and a marked primitive element θ' of L, acting on V = L by multiplication;
- the bilinear map β : Z × V → Z, β(z, v)_j = z_{j−1} · ρ_j(v) for 1 ≤ j ≤ n and β(z, v)_0 = 0;
- the marked vectors m_0 = 1 ∈ Z_0 and m_n = c ∈ Z_n.

Then 𝒩(1) ≅ 𝒩(c) as systems if and only if c ∈ N_{L/K}(L^×).

### 1.2 Proof

Let (φ_U, φ_C, φ_Z, φ_V, φ_{U'}) be an isomorphism 𝒩(1) → 𝒩(c). All maps coincide in the two systems except the mark in Z_n, which is 1 in the source and c in the target.

*Pinning.* φ_U preserves μ_U, so it is a K-algebra automorphism of M. It also fixes θ, which generates M, so φ_U = id. Likewise φ_{U'} = id. φ_C is an algebra automorphism of K^{n+1}, so it permutes the primitive idempotents. It commutes with s and fixes e_0, hence fixes e_j = s^j e_0 for all j, so φ_C = id.

*Slots.* κ is intertwined: φ_Z(e_j · z) = e_j · φ_Z(z). Hence φ_Z preserves each Z_j; write φ_j for its restriction. α is intertwined with φ_U = id: φ_j(x z) = x φ_j(z) for x ∈ M. So φ_j is M-linear on the one-dimensional M-space Z_j, i.e. φ_j = multiplication by some w_j ∈ M^×. Similarly φ_V = multiplication by some y ∈ L^×.

*Chain.* For 1 ≤ j ≤ n, intertwining β in slot j gives, for all z ∈ Z_{j−1}, v ∈ V,

  w_j · z · ρ_j(v) = (w_{j−1} z) · ρ_j(y v) = w_{j−1} ρ_j(y) · z · ρ_j(v),

using that ρ_j is multiplicative. Taking z = v = 1 gives w_j = w_{j−1} ρ_j(y).

*Marks.* φ_Z(m_0) = m_0 gives w_0 = 1. φ_Z(m_n) = c · 1 gives w_n = c. Therefore c = ∏_j ρ_j(y) = N_{L/K}(y) with y ∈ L^×.

*Converse.* If c = N(y), set all pinned maps to the identity, φ_V = mult by y, w_0 = 1, w_j = w_{j−1}ρ_j(y). The displayed identity shows that β is intertwined, and w_n = N(y) = c. The other maps are intertwined trivially. ∎

*Size.* dim_K Z = (n + 1)[M : K], and all structure constants are explicit from the multiplication table of M and the matrices of ρ_j. For L/K Galois, [M : K] = n and the total size is O(n^5) field entries.

### 1.3 Fixed signature

The signature of 𝒩(c) is fixed: five spaces and a fixed list of maps of arity ≤ 3. The number of slots enters only through the dimensions of Z and C. This is the device of the geometric-rank-frame construction: an ordered coordinate algebra, its shift and its first idempotent pin the idempotents, which act as projections onto the blocks. The compiler therefore produces a single pair of three-tensors (Q(1), Q(c)) over K of polynomial size with Q(1) ≅ Q(c) iff 𝒩(1) ≅ 𝒩(c).

Several conditions are conjoined by placing several chains in one system: disjoint slot ranges of one coordinate algebra, one V-space per chain, and marks 1 at each chain's first slot. The system is then isomorphic to its copy with the last marks replaced by c_1, c_2, … iff every c_i is a norm. The chains share the pinned algebra, so no direct-sum cancellation issue arises.

## 2. Every Galois group

**Theorem 2.** Let 𝒢(K) be the class of tensors isotopic over K to the multiplication of a Galois extension L/K. Given T ∈ 𝒢(K), S, and δ ∈ (K^×)^3, deciding whether a transporter T → S with determinant triple δ exists reduces by a deterministic polynomial-time many-one reduction to one TI query over K. Membership in 𝒢(K) is decidable in deterministic polynomial time.

*Proof.* Recognition, normal form, computation of G = Aut_K(L), the ordinary transporter g_0 = (α_S^{-1}φα_T, β_S^{-1}φβ_T, φ), and the reduction of the determinant condition are exactly §2 of the cyclic-algebra package. Its Lemmas U and S and the derivation of conditions (i)–(ii) use only that L is a field and L/K is Galois; cyclicity of Sylow subgroups is used only in building the query. With c = δ/det g_0 and ε = c_3/(c_1c_2), a transporter with determinants δ exists iff

  (i) ε ∈ {ε_σ : σ ∈ G} ⊆ {±1}, and (ii) c_1ε, c_2ε ∈ N_{L/K}(L^×).

Condition (i) is computed directly; if it fails, output a fixed pair of non-isomorphic tensors. Otherwise output the compiled pair for two chains (Theorem 1, §1.3) with M = L, ρ_j = g_j, and last marks c_1ε and c_2ε. By Theorem 1 this pair is TI-isomorphic iff (ii) holds. All steps are deterministic polynomial: G is computed by factoring over number fields, and n = [L : K] is at most the input dimension. ∎

**Corollary.** For multiquadratic L = K(√a_1, …, √a_k), with k up to log_2 of the input dimension, and for every other Galois group, TI_SL ≤ TI holds on the class by one many-one query. The bounded-arity volume marker and the Sylow localization of the cyclic-algebra package are no longer needed. For Tate's example L = Q(√13, √17), c = 25, the chain system has a solution iff 25 ∈ N(L^×), which fails. That is, the gadget sees the class that every cyclic-subextension test misses.

## 3. Étale algebras

**Theorem 3.** Let A = L_1 × ⋯ × L_r be an étale K-algebra and suppose each L_i has a Galois closure M_i over K of degree ≤ poly(N). On tensors isotopic to the multiplication of A, TI_SL with prescribed determinants reduces to TI over K by a deterministic polynomial-time many-one reduction with one query.

*Proof.* (a) *Normal form.* Lemma U of the cyclic-algebra package needs u_0, v_0 for which α = T(·, v_0) and β = T(u_0, ·) are invertible. For a field every nonzero vector works. For A, write T(x, y) = h(f^{-1}x · g^{-1}y). Over K̄, A ⊗ K̄ = K̄^n, and the norm is the product of n nonzero coordinate forms λ_k. On the moment curve v(t) = Σ_i t^{i−1} e_i in the raw basis, each λ_k(g^{-1}v(t)) is a nonzero polynomial in t of degree < n. So det T(·, v(t)) vanishes for at most n(n − 1) values of t, and one of t = 0, 1, …, n(n − 1) works. Similarly for u_0. Then Lemma U gives (Z, ⋄) ≅ A with T(x, y) = α(x) ⋄ β(y). Its proof only uses that a and b are units. Étaleness is tested by the discriminant of the trace form. The factors are found by factoring the minimal polynomial of a primitive element (Lenstra, Landau). The Galois closures M_i are built by repeated factoring, which is polynomial because their degrees are bounded by assumption.

(b) *Self-transporters.* As in Lemma S, the self-transporters of the multiplication of A are (aσ, bσ, abσ) with a, b ∈ A^× and σ ∈ Aut_K(A). Here a = f(1) and b = g(1) are units because h = L_a ∘ g is bijective. Over K̄, σ permutes the n primitive idempotents of K̄^n, so ε_σ = det σ = ±1 is the sign of that permutation. Aut_K(A) is generated by automorphisms of single factors and by swaps of isomorphic factors through explicit isomorphisms, and the set {ε_σ} is the image of these generators under a homomorphism to {±1}. N_A(a) = ∏_i N_{L_i}(a_i). Hence conditions (i)–(ii) hold with N(L^×) replaced by the subgroup N_A(A^×) = ∏_i N_{L_i}(L_i^×) of K^×.

(c) *Chain.* Pin each M_i by a marked primitive element and let V = A, pinned through the action of a marked copy of A, so φ_V = multiplication by y = (y_i). For factor i use slots that are copies of M_i and bilinear maps Z^{(i)}_{j−1} × V → Z^{(i)}_j, (z, v) ↦ z · ρ_{i,j}(pr_i v), with ρ_{i,j} the n_i embeddings L_i → M_i. As in Theorem 1, the last slot of chain i carries the multiplier w^{(i−1)}_{start} · N_{L_i}(y_i). Link chain i − 1 to chain i by the K-linear map λ_i : Z^{(i−1)}_{last} → Z^{(i)}_0, z ↦ ℓ(z) · 1, where ℓ is the coordinate of 1 in a K-basis of M_{i−1} containing 1. Intertwining λ_i gives w^{(i)}_0 · ℓ(z) = ℓ(w z) for the last multiplier w of chain i − 1. That multiplier lies in K, being a product of norms, so w^{(i)}_0 = w. Marks are 1 at the first slot of chain 1, and 1 versus c at the last slot of chain r. Thus the system is solvable iff c = ∏_i N_{L_i}(y_i) for some y ∈ A^×. Two such chain families give the two conditions in (ii). Compile as in §1.3. ∎

## 4. Transfer to finite fields

**Proposition 4.** (a) Let F = F_q and let H be a linear algebraic group over F with a character χ : H → G_m^3 and image torus S = χ(H). Then coker(H(F) → (F^×)^3) is an extension of a subgroup of ker(H^1(F, π_0(ker χ)) → H^1(F, π_0 H)) by (F^×)^3 / S(F). In particular no group of the form H^1(F, H') with H' connected occurs. (b) For field multiplication tensors over F, condition (ii) is vacuous and TI_SL reduces to the sign test (i). (c) Over a number field K and a connected K-torus, H^1(K, T) can be nontrivial; for T = R^1_{L/K} G_m it is K^×/N_{L/K}(L^×). This group is the entire content of Theorems 2–3 and of the cyclic-algebra theorem.

*Proof.* (a) From 1 → ker χ → H → S → 1 one gets the exact sequence H(F) → S(F) → H^1(F, ker χ) → H^1(F, H). By Lang's theorem, H^1(F, G) → H^1(F, π_0 G) is bijective for every linear algebraic group G over a finite field. Apply this to ker χ and to H. The decomposition is the one in DeterminantChargeLangDescent, and we do not re-derive more of it. (b) N_{F_{q^n}/F_q} is surjective. (c) This is Hilbert 90 applied to 1 → R^1 G_m → R_{L/K} G_m → G_m → 1. ∎

*Consequence for lifting.* Let 𝔭 be a prime of an order in K with residue field F_q, and let a transfer send an F_q-instance (T, S) to K-instances (T̃, S̃) with T̃, S̃ ≡ T, S mod 𝔭. If T̃ and S̃ are computed separately, then correctness on all pairs with T ≅ S forces T̃ ≅_K S̃ whenever T ≅ S. In other words, the lift must be an isomorphism-invariant up to K-isomorphism, which is at least as hard as TI over F_q. If instead the lift of S is computed from an ordinary F_q-transporter, then the determinant coset of Aut_K(T̃) bears no fixed relation to that of Aut_{F_q}(T). A generic integral lift has automorphism group consisting of the scalar torus only, while T may have a large automorphism group. Points of Aut(T) lift by Hensel only along smooth stabilisers, and then only to the completion K_𝔭, not to K. By (a) and (c), what number-field reductions compute (norm groups of connected tori) is in any case trivial over F_q, while the F_q-charge (component groups, geometric part) is not an H^1 of a connected group. The route is blocked in this form. This is a structural statement and not a lower bound: it does not exclude a reduction that uses characteristic zero in some other way.

## 5. Self-check

- *Is the chain forced?* Slot multipliers are M-scalars only because the coordinate idempotents and the pinned algebra act on Z. Without pinning, φ_U could be a nontrivial automorphism τ of M. Then φ_j would be τ-semilinear, and the chain would read w_j = w_{j−1} · (τρ_jτ'^{-1})(y) up to the pinned copy for V. The marks θ, θ' exclude this. With M = L Galois, a twist by τ ∈ G would in any case only permute the factors of the product, because τ ∘ G = G.
- *Multiplicativity.* The identity w_j z ρ_j(v) = w_{j−1} z ρ_j(y)ρ_j(v) uses that ρ_j is a ring homomorphism. Our ρ_j are field embeddings. A general K-linear map would not work.
- *Units.* y is invertible because φ_V is. w_j ≠ 0 because φ_j is invertible.
- *Sign condition and two conditions.* These are as in the cyclic-algebra package, re-checked: the third determinant equation reduces to ε_σ = c_3/(c_1c_2) because ε_σ^2 = 1.
- *That package's own weakest step* (one query on a direct sum = conjunction of splitting conditions) was re-checked independently and holds. The summands for a prime p are simple K-algebras of K-dimension m_p·n with m_p ≥ 2 a power of p, so summands for distinct primes never match. Within one prime, Wedderburn multiset matching and the fact that every Galois twist of M_m(F_p) is split give the conjunction. Albert's lemma applies because both sides are unital associative. Theorem 2 here makes that construction unnecessary but does not contradict it.
- **Weakest step:** the field-independence of the fixed-signature compiler and of the ordered-coordinate-algebra device over number fields (§1.3). They were used in the same way by the earlier number-field packages, and we did not re-derive them.
