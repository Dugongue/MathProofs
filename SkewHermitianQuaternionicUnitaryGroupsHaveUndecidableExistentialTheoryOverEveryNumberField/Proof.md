# Skew-hermitian quaternionic unitary groups have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

K is a number field, Q a quaternion algebra over K with canonical involution γ (x ↦ x̄), V a right Q-module of rank n, and h: V × V → Q a nondegenerate **skew-hermitian** form (h(y, x) = −h(x, y)‾, h Q-sesquilinear). Put A = End_Q(V), a central simple K-algebra of degree 2n, and σ = σ_h, the adjoint involution; σ is orthogonal (KMRT Prop. 4.2). Then

U(h)(K) = O(A, σ)(K) = {a ∈ A : σ(a)a = 1}, SU(h)(K) := O⁺(A, σ)(K) = {a ∈ U(h)(K) : Nrd_A(a) = 1}.

SU(h) is the connected group of type D_n attached to h. ∃Th(G) denotes the existential theory with constants (equations and inequations).

Inputs.
- **(★)** ℤ is Diophantine in every number field F, so H10(F) is Σ⁰₁-complete (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(Rot)** RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField: §1 (Theorem 1.5, anisotropic) and §2 (Theorem 2.3, isotropic) for SO(q) with dim q = 4 and non-square discriminant.
- **(Sand)** AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 1.3 (quaternion sandwich lemma), including the remark that (S3) holds for Γ ≤ Γ_1 × A with A abelian.
- **(Tor)** TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField, Theorems 2.1 and 3.1.
- **(Cl)** Clifford algebra and Clifford group of an algebra with orthogonal involution (Knus–Merkurjev–Rost–Tignol, *The Book of Involutions* (KMRT), §8, §13.B, §15.B, §23.B). For (A, σ) of degree 4:
  - (Cl1) C := C(A, σ) is a quaternion algebra over its centre Z, an étale quadratic K-algebra (Z = K(√δ), δ = disc σ); the canonical involution σ̲ of C is the canonical involution of the quaternion Z-algebra (KMRT Prop. 8.4: degree 2m with m = 2 even gives a symplectic involution of the first kind);
  - (Cl2) the Clifford group Γ(A, σ) ⊆ C^× and its vector representation give an exact sequence of algebraic groups 1 → G_m → Γ(A, σ) → O⁺(A, σ) → 1; by Hilbert 90 it is exact on K-points;
  - (Cl3) for c ∈ Γ(A, σ)(K), the spinor norm σ̲(c)c = Nrd_{C/Z}(c) lies in K^×;
  - (Cl4) Spin(A, σ) = R_{Z/K} SL_1(C), so SL_1(C)(Z) ⊆ Γ(A, σ)(K) (KMRT §15.B, the equivalence D_2 = A_1 × A_1).
- **(Iso)** A central isogeny preserves K-rank; the K-rank of O⁺(A, σ) is the Witt index of h (in Q-dimension), and the K-rank of R_{Z/K}SL_1(C) is the Z-rank of SL_1(C).

**Lemma 0.1.** If Q is split, then SU(h)(K) ≅ SO(q)(K) for a nondegenerate quadratic form q of dimension 2n over K.

*Proof.* Morita: (M_2(K), γ) is the adjoint of the hyperbolic plane, and skew-hermitian forms over (M_2(K), γ) correspond to symmetric bilinear forms of twice the rank (KMRT §4.A). ∎

So for Q split everything is covered by (Rot) (dimension 2n ≥ 4 for n ≥ 2) and by (Tor) (n = 1). **From now on Q is a division algebra.**

## 1. Rank two

Let n = 2, so A = End_Q(V) ≅ M_2(Q) has degree 4, and put G := SU(h)(K) = O⁺(A, σ)(K) = Γ(K)/K^× with Γ := Γ(A, σ) ⊆ C^× (Cl2).

**Lemma 1.1.** K-rank(SU(h)) ≤ 1. Hence if Z ≅ K × K and C = C_+ × C_−, at least one of C_± is a division algebra.

*Proof.* The Witt index of a rank-2 form over a division algebra is ≤ 1. If Z is split, Spin = SL_1(C_+) × SL_1(C_−) and its K-rank is the sum of the two ranks, so not both are split (Iso). ∎

**Theorem 1.2.** Let F := Z if Z is a field and F := K if Z ≅ K × K. Then H10(F) ≤_m ∃Th(G). The same holds for every group Γ′ with G_0 × {1} ≤ Γ′ ≤ G × A_0, A_0 abelian, where G_0 is the image of Spin(K) in G, with constants taken from G_0 × {1}.

*Proof.* Case (a): Z a field, C division. The proof of (Rot), §1 uses about SO(q)(K) = Γ⁺(K)/K^× exactly these facts: Γ⁺(K) ⊆ B′^× for a quaternion division algebra B′ over the field L; every element of Γ⁺(K) has Nrd_{B′/L} in K^× (used in Lemma 1.1 there to force λ = ±1); SL_1(B′)(L) ⊆ Γ⁺(K) (all completeness witnesses and constants). By (Cl1)–(Cl4) the same facts hold with B′ = C, L = Z, Γ⁺ = Γ(A, σ). So Theorem 1.5 of (Rot) holds verbatim and gives H10(Z) ≤_m ∃Th(G).

Case (b): Z a field, C ≅ M_2(Z). The proof of (Rot), §2 uses Γ⁺(K) ⊆ {b ∈ GL_2(L) : det b ∈ K^×} and SL_2(L) ⊆ Γ⁺(K); both hold for Γ(A, σ) with L = Z by (Cl3), (Cl4). So Theorem 2.3 of (Rot) gives H10(Z) ≤_m ∃Th(G).

Case (c): Z = K × K. Then C = C_+ × C_−, Γ(K) ⊆ {(c_+, c_−) : Nrd c_+ = Nrd c_− ∈ K^×} by (Cl3), and SL_1(C_+)(K) × SL_1(C_−)(K) ⊆ Γ(K) by (Cl4). By Lemma 1.1, after renaming, C_+ is a division algebra. Choose non-commuting d_1, d_2 ∈ SL_1(C_−)(K) (SL_1(C_−) is non-commutative with Zariski dense K-points); they generate C_− as a K-algebra, so their common centraliser in C_− is K. Put e_i := class of (1, d_i) and

H := {x ∈ G : x e_1 = e_1 x, x e_2 = e_2 x}.

If x is the class of (c_+, c_−), then x e_i = e_i x means (c_+, c_− d_i) = λ_i(c_+, d_i c_−) with λ_i ∈ K^×; the first coordinate forces λ_i = 1, so c_− commutes with d_1, d_2 and c_− = μ ∈ K^×, whence Nrd c_+ = μ². The map x ↦ c_+ μ^{-1} is well defined on classes (scaling by K^× cancels), is an injective homomorphism H → SL_1(C_+)(K), and is onto (take (c, 1)). So H ≅ SL_1(C_+)(K) is defined in G by equations with constants. By (Sand) (with Γ = Γ_0 = SL_1(C_+)(K)), H10(K) ≤_m ∃Th(H) ≤_m ∃Th(G), relativising each variable to H by the two equations.

The abelian factor. Let G_0 × {1} ≤ Γ′ ≤ G × A_0, A_0 abelian, constants in G_0 × {1}. Two elements of Γ′ commute iff their first coordinates commute. We check that each case survives.

(a) Every relation in (Rot) §1 is a commuting relation, a commuting relation applied to x² and the constants, an inequation of the form [x, γ] ≠ 1, or the conjugacy equation z(gh)z^{-1} = gh^{-1}. All of these hold in Γ′ only if they hold for the first coordinates, so soundness transfers. In the conjugacy equation the second coordinates give a_h² = 1, which is an extra condition, harmless for soundness. Completeness uses witnesses from G_0 × {1}.

(b) In (Rot) §2 the unipotent subgroup is defined there as the set of squares of the centraliser of ē. In Γ′ that set picks up the A_0-components. Replace it by U := {[d̄, y] : y ∈ C_{Γ′}(ē)}, where d̄ is the constant class of diag(2, 1/2) ∈ SL_2(Z). For y with first coordinate the class of μe_{12}(x) (μ ∈ Z^×, μ² ∈ K^×), the commutator is ([e_{12}(4x)e_{12}(−x)], 1) = ([e_{12}(3x)], 1). So U = {([e_{12}(x)], 1) : x ∈ Z}. The same works for U^−. The squaring lemma of (Rot) §2 (Lemma 2.2) then involves only elements of G_0 × {1} and the variables in U, U^−, so it holds verbatim.

(c) The subgroup H ⊆ Γ′ defined by the same two equations is H_0 × A_0′ with H_0 ≅ SL_1(C_+)(K) and A_0′ ≤ A_0 abelian. (Sand) applies to subgroups of Γ_1 × A with A abelian. ∎

## 2. Rank at least three

**Theorem 2.1.** Let n ≥ 3. Every nondegenerate skew-hermitian h over (Q, γ) decomposes as h = h_2 ⊥ h′ with rank h_2 = 2. Let Z_2 be the discriminant algebra of h_2 and F := Z_2 if Z_2 is a field, F := K otherwise. Then H10(F) ≤_m ∃Th(SU(h)(K)). In particular ∃Th(SU(h)(K)) is Σ⁰₁-complete.

*Proof.* ε-hermitian forms over a division algebra with involution are diagonalisable, except alternating forms over (K, id) (Scharlau, *Quadratic and Hermitian Forms*, Ch. 7, Thm. 6.3). So h = ⟨p_1, …, p_n⟩ with p_i pure quaternions; take V_2 = span of the first two basis vectors and V′ its orthogonal complement (rank m = n − 2 ≥ 1).

Let t := −1_{V_2} ⊕ 1_{V′}. Then σ(t)t = 1 and Nrd_A(t) = Nrd_{End_Q(V_2)}(−1) = (−1)^4 = 1, so t ∈ SU(h)(K). Its centraliser in U(h)(K) is U(V_2) × U(V′).

*Killing the second factor.* We claim there are finitely many c′_1, …, c′_r ∈ SU(V′)(K) whose common centraliser A_0 in U(V′)(K) is abelian, with Nrd = 1 on A_0.
- m ≥ 2. SU(V′) is a K-form of SO_{2m} with 2m ≥ 4. It is connected reductive, so SU(V′)(K) is Zariski dense (Borel 18.3). Over K̄, End_Q(V′) ⊗ K̄ = M_{2m}(K̄) acts on K̄^{2m} through the standard representation of SO_{2m}, which is absolutely irreducible. So the K-algebra spanned by SU(V′)(K) is End_Q(V′), and finitely many elements already span it. Their common centraliser in End_Q(V′) is its centre K, and A_0 = {λ ∈ K : λ² = 1} = {±1}, with Nrd(−1) = (−1)^{2m} = 1.
- m = 1. V′ = ⟨p⟩ and SU(V′)(K) = K(p)^1 (TorusGroups…, §4). Take a single c′ ∈ K(p)^1 ∖ {±1}; it exists because K(p)^1 is infinite. An element x ∈ U(⟨p⟩) commuting with c′ lies in K(p) (the centraliser in Q of a noncentral element), and then x̄px = Nrd(x)p forces Nrd x = 1. So A_0 = K(p)^1, which is abelian with Nrd = 1.

Put c_i := 1_{V_2} ⊕ c′_i ∈ SU(h)(K) and

Γ′ := {x ∈ SU(h)(K) : xt = tx, xc_i = c_ix for all i} = {(g, a) ∈ U(V_2)(K) × A_0 : Nrd g · Nrd a = 1} = SU(V_2)(K) × A_0.

Γ′ is defined in SU(h)(K) by equations with constants. It contains Spin(V_2)-image × {1} = G_0 × {1} with G = SU(h_2)(K). Theorem 1.2 (abelian-factor clause) gives H10(F) ≤_m ∃Th(Γ′) ≤_m ∃Th(SU(h)(K)). (★) makes H10(F) Σ⁰₁-complete. SU(h)(K) is a computable group, so the theory is Σ⁰₁. ∎

## 3. The classification

**Corollary 3.1.** For every number field K, every quaternion algebra Q over K and every nondegenerate skew-hermitian form h over (Q, γ) of rank n:
- n = 1: ∃Th(SU(h)(K)) and ∃Th(U(h)(K)) are decidable (Tor, §4);
- n ≥ 2: ∃Th(SU(h)(K)) is Σ⁰₁-complete.

*Proof.* Q split: Lemma 0.1, (Rot) and the dimension-4 and higher results cited there; for n = 1, SO(2) by (Tor). Q division: n = 1 by (Tor); n = 2 by Theorem 1.2 (with A_0 trivial) together with (★) for F; n ≥ 3 by Theorem 2.1. ∎

**Corollary 3.2 (all degree-4 orthogonal involutions).** For every central simple K-algebra A of degree 4 with orthogonal involution σ, ∃Th(O⁺(A, σ)(K)) is Σ⁰₁-complete.

*Proof.* A ≅ M_4(K) (quadratic forms of dimension 4, (Rot)), or A ≅ M_2(Q) with Q division (Theorem 1.2: σ is adjoint to a skew-hermitian form over (Q, γ), KMRT §4.A), or A is a division algebra of degree 4. In the last case Theorem 1.2 still applies: its proof used only (Cl1)–(Cl4) and Lemma 1.1, and in case (c) at least one of C_± is a division algebra (if both were split, Spin would be K-split of rank 2, but Spin is anisotropic since A is division). ∎

So the anisotropic classical groups of type D are now settled in every form over every number field: SO(q) (Rot) and quaternionic skew-hermitian SU(h) (this package).

## 4. What is not covered

1. The full unitary group U(h)(K) = O(A, σ)(K) for n ≥ 2. Its non-identity component is not visible in the Clifford-group model. The centraliser argument of §2 reduces this to O(V_2) × A_0, which is not treated here.
2. Spin(h) and PGO(h), the other isogeny types. Spin(h)(K) contains SL_1(C)(Z) or SL_1(C_±)(K) as a direct factor or as the whole group in rank 2, but the general rank is not written out.
3. DP (equations only). The anisotropic cases use the inequations of (Rot) and (Sand).

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, *The Book of Involutions* (1998): Prop. 4.2, §4.A, Prop. 8.4, §13.B, §15.B, §23.B. W. Scharlau, *Quadratic and Hermitian Forms* (1985), Ch. 7 (diagonalisation, Thm. 6.3). A. Borel, *Linear Algebraic Groups*, 18.3. Companion packages: RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField, AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField, NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField.
