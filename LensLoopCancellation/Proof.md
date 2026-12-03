# Free-loop cancellation at every prime for twisted infinite loop targets

**Status:** written proof, not independently audited. No Lean formalization. Priority has not been systematically checked.

Notation. A space is π-finite if it has finitely many components and finitely many nonzero homotopy groups, all finite. h(S) is homotopy cardinality. LS = Map(S¹,S), Tʲ = (S¹)ʲ, and F_S(j) = h(Map(Tʲ,S)) = h(LʲS) for j ≥ 0. So F_S(0) = h(S), and F_S(j+1) = |[Tʲ,S]| because h(LS) = |π₀S|. Yanovski's function is 𝔣_S(n) = |[Tⁿ,S]| = F_S(n+1) ([arXiv:2303.02603](https://arxiv.org/abs/2303.02603)).

## Results

**The class 𝒜.** A space is in 𝒜 if it is of the form P_hG, where G is a finite group, E is a spectrum with finitely many nonzero homotopy groups, all finite, with a G-action, and P is a G-equivariant torsor under Ω^∞E. Equivalently, the space is a torsor over BG under a bundle of infinite loop spaces. 𝒜^⊔ denotes finite disjoint unions. Members of 𝒜^⊔:

1. every π-finite 1-type (E = 0);
2. every connected π-finite space with one nonzero higher homotopy group, with any π₁, action and k-invariant, since Aut K(M,n) ≃ K(M,n) ⋊ Aut M;
3. every connected π-finite space whose universal cover is (k−1)-connected and (2k−2)-truncated for some k ≥ 2, with arbitrary π₁ and arbitrary action. No condition on primes.

**Theorem A (cancellation).** If Y, Z ∈ 𝒜^⊔ and LY ≃ LZ as bare spaces, then Y ≃ Z. Equivalently, the ordinary counts |[X,Y]| over finite CW complexes X determine Y within 𝒜^⊔.

This includes the prime 2 at every height, mixed orders, non-nilpotent actions and several components. It contains the earlier connected two-type and single-higher-group theorem ([free-loop reconstruction](../LensFourFrontiers/LensFourFrontiers20261203.lean)) and does not use ℓ-adic extrapolation.

**Theorem B (exponential-polynomial form).** Let 𝒫 be the ℚ-span of the functions ℤ → ℚ, j ↦ ∏_{r=1}^{R} n_r^{binom(j,r)}, with n_r positive rationals. For every S ∈ 𝒜^⊔ there is f_S ∈ 𝒫 with F_S(j) = f_S(j) for all j ≥ 0. For S = P_hG,

  F_S(j) = (1/|G|) Σ_{A ≤ G abelian} gen_j(A) · g_A(j − d(A)),

where d(A) is the minimal number of generators, gen_j(A) = Σ_{B ≤ A} μ(B,A)|B|ʲ counts surjections ℤʲ ↠ A, and g_A is 0 or the monomial

  g_A(m) = ∏_{i ≥ 0} ∏_{r ≥ 0} |π_{i+r}(F_A)|^{(−1)^i binom(m,r)},  F_A = E^{hℤ^{d(A)}} (action through any surjection onto A).

This answers the question in Yanovski's remark labelled "Expolynomiality" (left there to the reader) positively on 𝒜^⊔, without restriction to p-spaces.

**Theorem C (reduction).** If F_S ∈ 𝒫 for every connected π-finite p-space S and every prime p, then F_S ∈ 𝒫 for every π-finite S, and LY ≃ LZ ⇒ Y ≃ Z for all π-finite Y, Z. So Yanovski's expolynomiality question for p-spaces implies unrestricted free-loop cancellation, including p = 2.

**Proposition D (components).** Let 𝒞 be a class of connected π-finite spaces with L₀Y ≃ L₀Z ⇒ Y ≃ Z on 𝒞 (L₀ = component of null loops). Then LY ≃ LZ ⇒ Y ≃ Z for finite disjoint unions of members of 𝒞.

## Proofs

**Lemma U (tail uniqueness).** If f ∈ 𝒫 and f(j) = 0 for all j ≥ j₀, then f = 0 on ℤ.

Write f = Σ c_i χ_i with distinct monomials χ_i. Then log χ_i = p_i is a real polynomial in j with p_i(0) = 0, and distinct monomials have distinct p_i. Two distinct polynomials with equal constant term differ by a nonconstant polynomial, so p_i − p_k → ±∞ as j → +∞. Hence the χ_i are strictly ordered by eventual growth. If χ₁ is the largest, f/χ₁ → c₁, so c₁ = 0. Induct.

**Lemma T (transitivity).** If A is a finite abelian group and j > d(A), then GL_j(ℤ) acts transitively on surjections ℤʲ ↠ A.

Two kernels have the same Smith invariants, so some element of GL_j(ℤ) carries one to the other. It remains to lift any θ ∈ Aut(A) to an element of GL_j(ℤ) preserving K = ker ρ. Let e be the exponent of A, so K ⊇ eℤʲ. Work over ℤ/e, one prime p at a time. Over the local ring R_p = ℤ/p^v split R_pʲ = M ⊕ N with M → A_p a projective cover and N ⊆ ker; N ≠ 0 because j > d(A) ≥ d(A_p). Lift θ on M to Θ_M; it is invertible by Nakayama. Put Θ = Θ_M ⊕ D with det D = (det Θ_M)⁻¹. This gives an element of SL_j(ℤ/e) inducing θ. It lifts to SL_j(ℤ) because SL_j(ℤ) → SL_j(ℤ/e) is surjective, and any lift preserves K.

**Proof of Theorem B.** Let S = P_hG. The map Map(Tʲ,S) → Map(Tʲ,BG) = Hom(ℤʲ,G)_hG has fibre P^{h_ρℤʲ} over ρ, so F_S(j) = (1/|G|) Σ_ρ h(P^{h_ρℤʲ}).

Fix ρ with image A and d = d(A). By Smith normal form ℤʲ = Λ₁ ⊕ Λ₂ with Λ₂ ⊆ ker ρ of rank j − d and ρ₁ = ρ|Λ₁ : ℤᵈ ↠ A. The bundle over Tʲ = Tᵈ × T^{j−d} is pulled back from Tᵈ, so

  P^{h_ρℤʲ} ≃ L^{j−d}(Γ),  Γ = P^{h_{ρ₁}ℤᵈ}.

Γ is empty or a torsor under Ω^∞F, F = E^{h_{ρ₁}ℤᵈ}, a spectrum with finitely many nonzero homotopy groups, all finite. In the second case LᵐΓ ≃ Ω^∞(F^{Tᵐ₊}), and Σ^∞₊Tᵐ ≃ ⊕_r (S^r)^{binom(m,r)} gives π_i(F^{Tᵐ₊}) = ⊕_r π_{i+r}(F)^{binom(m,r)}. So h(LᵐΓ) is the stated monomial, call it g_{ρ₁}(m), valid for all m ≥ 0; set g_{ρ₁} = 0 if Γ = ∅.

For m ≥ 1 all surjections ℤ^{d+m} ↠ A are GL-equivalent (Lemma T) and h(P^{h_ρ}) is GL_j(ℤ)-invariant, so g_σ(m) is independent of the surjection σ : ℤᵈ ↠ A for m ≥ 1. By Lemma U it is independent for all m. Call it g_A. Then Σ_{ρ ↠ A} h(P^{h_ρℤʲ}) = gen_j(A) g_A(j − d) for j ≥ d, and both sides vanish for 0 ≤ j < d. The shift is harmless: binom(j−d,r) = Σ_s binom(j,s) binom(−d,r−s). At j = 0 only A = 1 contributes and the formula reads h(P)/|G|. Sums over components stay in 𝒫.

**Closure.** If Y ∈ 𝒜^⊔ and X is a finite CW complex then Map(X,Y) ∈ 𝒜^⊔. For Y = P_hG and X connected, Map(X,Y) → Map(X,BG) = ⊔_{[ρ]} BC_G(ρ) is a pseudo-torsor under Ω^∞ of the local system ρ ↦ Γ(X; ρ*E), because Map(X,−) preserves limits. Over each BC_G(ρ) the fibre is empty or a torsor. For disconnected X use products, and (P_hG) × (P′_hG′) = (P × P′)_h(G×G′).

**Proof of Theorem A.** Let X be finite and S_Y = Map(X,Y), S_Z = Map(X,Z). Then LS_Y = Map(X,LY) ≃ LS_Z, so F_{S_Y}(j) = F_{S_Z}(j) for all j ≥ 1. Both lie in 𝒫 by closure and Theorem B. Lemma U gives equality at j = 0: h Map(X,Y) = h Map(X,Z). This holds for all finite X, and weighted reconstruction ([weighted reconstruction](../HomotopyBindingLaws/HomotopyBinding.lean), absolute case; compare [Reutter–Schommer-Pries](https://arxiv.org/abs/2206.10031)) gives Y ≃ Z.

**Membership (3).** Let F = Ω^∞E with π_*E in degrees [k, 2k−2]. The fibre of Σ^∞F → E is (2k−1)-connective and E is (2k−2)-truncated, so Map_*(F,F) ≃ Map(E,E) and Aut_*(F) ≃ Aut(E). Comparing the fibrations over F shows Ω^∞E ⋊ Aut(E) ≃ Aut(F). So every F-bundle is a torsor under a bundle of infinite loop spaces.

**Proof of Theorem C.** Let S be connected with G = π₁ and universal cover S̃. The proof of Theorem B applies with P = S̃ up to the point Γ = S̃^{h_{ρ₁}ℤᵈ}. Components of Γ are nilpotent π-finite spaces (section spaces of a bundle with simply connected fibre over a finite complex; Møller), hence finite products of connected p-spaces. Under the hypothesis F_Γ ∈ 𝒫, and the independence step and the formula go through with g_A = F_Γ. Cancellation follows as in Theorem A, since Map(X,Y) is π-finite.

**Proof of Proposition D.** Order connected π-finite spaces T first by |π₁T|, then lexicographically by the weighted profile (h Map(X_i,T))_i over a fixed enumeration of finite complexes. For T = L_gY_c one has |π₁T| ≤ |C(g)||π₂Y_c| ≤ |π₁L₀Y_c|, with equality only for central g. For central g, L_gY_c is a torsor under L₀Y_c over Y_c, so its profile is pointwise at most that of L₀Y_c ([free-loop reconstruction](../LensFourFrontiers/LensFourFrontiers20261203.lean)). Hence a maximal component T of LY is equivalent to L₀Y_c for some c, by reconstruction applied to equal profiles. The same T is maximal in LZ, so L₀Y_c ≃ L₀Z_{c′} and Y_c ≃ Z_{c′}. Remove L(Y_c) and L(Z_{c′}) from both sides and induct on the number of components.

## Status

- Established (written): Lemmas U, T; Theorems A, B, C; Proposition D.
- External inputs: weighted reconstruction for π-finite spaces; surjectivity of SL_j(ℤ) → SL_j(ℤ/e); nilpotency of section-space components; the central-torsor inequality from [free-loop reconstruction](../LensFourFrontiers/LensFourFrontiers20261203.lean).
- Not established: expolynomiality for general p-spaces (the cup-power fibres X_{d,m}, d > 2, of Yanovski are the first open case); cancellation for simply connected targets outside the stable range and outside the principal-bottom-stage class; marked and fibrewise versions of Theorem A.
- Remark: wedge probes give exact exponential polynomials Σ_c |G_c|⁻¹ Σ_{g∈G_c} ∏_i |[W_i,S_c]_*^g|^{j_i}, and extrapolating to j_m = (−1)^m recovers h(S) only when every component is simple. The g ≠ 1 Burnside terms carry the same information as LS, so this adds nothing beyond H-space targets.
