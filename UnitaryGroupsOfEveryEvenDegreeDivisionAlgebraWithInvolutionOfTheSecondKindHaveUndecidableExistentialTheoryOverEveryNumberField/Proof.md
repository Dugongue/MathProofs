# Unitary groups of every even-degree division algebra with involution of the second kind have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited. It removes the hypothesis of UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField (cited as [U1]). Odd degree is not treated.

## 0. Setting and inputs

K is a number field, L/K a quadratic extension with nontrivial automorphism ι, and A a central simple L-algebra of degree N with an involution τ of the second kind, τ|_L = ι (so K = L^τ). Write n = ind(A), so A ≅ M_m(D) with D a division algebra of degree n and N = mn. Put

  U(A, τ)(K) = { g ∈ A^× : τ(g)g = 1 },  SU(A, τ)(K) = { g ∈ U(A, τ)(K) : Nrd_A(g) = 1 }.

∃Th(Γ) is the existential theory of the group Γ with constants (equations and inequations), as in [AU] = AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField.

Inputs.
- (★) H10(F) is Σ⁰₁-complete for every number field F (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- (SW) The quaternion sandwich lemma, [AU] Theorem 1.3, in the form used in [U1] §1: number fields F₀ ⊆ F with [F : F₀] = 2, a quaternion division algebra Q₀ over F₀, B = Q₀ ⊗_{F₀} F, a group Γ′ ≤ B^× and Γ₀ ≤ Γ′ with (S1) Γ₀ = SL_1(Q₀)(F₀), (S2) Γ′ normalises Q₀, (S3) the inclusion detects commuting. Then H10(F₀) ≤_m ∃Th(Γ′).
- (KMRT) Knus–Merkurjev–Rost–Tignol, *The Book of Involutions*: Prop. 2.22 (a quaternion algebra B over F with unitary involution over F/F₀ is Q₀ ⊗_{F₀} F with τ_B = γ_{Q₀} ⊗ conjugation); Thm. 3.1 (A carries an involution of the second kind over L/K iff cor_{L/K}[A] = 0); Prop. 4.2 (involutions of the second kind on M_N(L) are adjoint to hermitian forms).
- (PR) G. Prasad, A. S. Rapinchuk, Comment. Math. Helv. 85 (2010), Theorem 4.1: if E/L is a field extension of degree N with an involutive automorphism σ, σ|_L = ι, and for every place v of K there is an embedding of algebras with involution (E ⊗_K K_v, σ ⊗ 1) → (A ⊗_K K_v, τ ⊗ 1), then there is an L-embedding (E, σ) → (A, τ).
- Local class field theory (norm limitation); classification of hermitian forms over local fields (Landherr; Jacobowitz 1962: over a nonarchimedean quadratic extension L_v/K_v, by rank and determinant in K_v^×/N(L_v^×); over ℂ/ℝ, by signature); Albert–Brauer–Hasse–Noether (ind = lcm of local indices for central simple algebras over number fields).

## 1. Main theorem

**Theorem 1.1.** Suppose n = ind(A) is even and m = N/n is odd (equivalently v₂(ind A) = v₂(deg A) ≥ 1). Then for every group Γ with SU(A, τ)(K) ≤ Γ ≤ U(A, τ)(K), ∃Th(Γ) is Σ⁰₁-complete. More precisely there is a number field M₀ ⊇ K of degree N/2 with H10(M₀) ≤_m ∃Th(Γ).

In particular this holds for every central division algebra D of even degree over L with every involution of the second kind (m = 1). This is the general even-degree case left open in [U1] §3.

The proof has two parts: §2 builds a τ-stable subfield M of A of degree N/2 over L whose centraliser is a quaternion division algebra (this is the only new ingredient), and §3 runs the argument of [U1] Theorem 1.1 with D replaced by A.

## 2. A stable subfield of half degree

**Proposition 2.1.** Under the hypotheses of Theorem 1.1 there is a field F ⊇ K of degree N, with a subfield F₁ of degree N/2, and an L-embedding j: (E, σ) → (A, τ), where E = F ⊗_K L is a field and σ = 1 ⊗ ι. Moreover B := C_A(j(F₁ ⊗_K L)) is a quaternion division algebra.

We first record the local embedding conditions.

**Lemma 2.2 (split places).** Let v be a place of K split in L, w, w̄ the places of L above v. Then L ⊗_K K_v = L_w × L_w̄, A ⊗_K K_v = A_w × A_w̄ with τ exchanging the factors, and an embedding of algebras with involution (E ⊗_K K_v, σ ⊗ 1) → (A ⊗_K K_v, τ ⊗ 1) exists iff there is an L_w-algebra embedding E_w := E ⊗_L L_w → A_w. This holds iff ind(A_w) divides [E_i : L_w] for every field factor E_i of E_w.

*Proof.* τ identifies A_w̄ with A_w^{op} and σ identifies E_w̄ with E_w^{op}, compatibly, so an algebra embedding φ: E_w → A_w extends uniquely to (φ, φ^{op}), which commutes with the involutions; conversely restrict to the first factor. The last sentence is the standard criterion for embedding an étale algebra of degree N into a central simple algebra of degree N over a local field (each factor must split A_w). ∎

**Lemma 2.3 (nonsplit places).** Let v be a place of K not split in L, so L_v := L ⊗_K K_v is a field.
- (a) If v is nonarchimedean, A ⊗_K K_v ≅ M_N(L_v), and τ ⊗ 1 = ad_h for a hermitian form h on L_v^N.
- (b) An embedding (E ⊗_K K_v, σ ⊗ 1) → (M_N(L_v), ad_h) exists iff h ≅ h_λ for some λ ∈ (F ⊗_K K_v)^×, where h_λ(x, y) = Tr_{E_v/L_v}(λ x σ(y)) on E_v := E ⊗_K K_v.
- (c) If F ⊗_K K_v ≅ K_v^N, such an embedding exists for every h (nonarchimedean v) and for every hermitian form over ℂ/ℝ (real v).
- (d) For nonarchimedean v at which h is hyperbolic, such an embedding exists for every étale F ⊗_K K_v.

*Proof.* (a) cor_{L/K}[A] = 0 (KMRT 3.1), and for nonarchimedean v the corestriction Br(L_v) → Br(K_v) is injective (it preserves invariants), so A ⊗ L_v is split; then KMRT 4.2.
(b) If Φ: (E_v, h_λ) ≅ (L_v^N, h) is an isometry, transport multiplication e ↦ (x ↦ ex) through Φ. Since h_λ(ex, y) = Tr(λ e x σ(y)) = h_λ(x, σ(e)y), the adjoint of multiplication by e is multiplication by σ(e), so the transported map commutes with the involutions. Conversely an embedding makes L_v^N a free rank-one E_v-module on which h is an E_v-sesquilinear trace form, which is h_λ for some λ ∈ (F ⊗ K_v)^× (λ is σ-symmetric).
(c) Then E_v = L_v^N with σ = ι on each factor, and h_λ = ⟨λ₁, …, λ_N⟩ with λ_i ∈ K_v^× arbitrary. Every hermitian form diagonalises with entries in K_v^×, so h ≅ h_λ for a suitable λ.
(d) Write F ⊗ K_v = ∏ F_i (fields). If L_v ⊆ F_i, then F_i ⊗_{K_v} L_v ≅ F_i × F_i with σ exchanging the factors, and every h_{λ_i} on it is hyperbolic. If L_v ⊄ F_i, then N_{F_i/K_v}(F_i^×) ⊄ N_{L_v/K_v}(L_v^×) by norm limitation (N(F_i^×) equals the norm group of the maximal abelian subextension, which contains the norm group of L_v only if it contains L_v); since det h_{λ_i} = N_{F_i/K_v}(λ_i)·det h_1 modulo N(L_v^×), both determinant classes occur. If some factor is of the second kind, choose λ to make det h_λ = det h; otherwise h_λ is hyperbolic, as is h. In either case h ≅ h_λ by Jacobowitz's classification (rank and determinant). ∎

*Proof of Proposition 2.1.* Define finite sets of places of K:
- V_s: places v split in L (nonarchimedean or real) with A_w not split (w | v). It is finite.
- V_n: nonsplit places v that are real, or nonarchimedean with h_v not hyperbolic. It is finite: choose a τ-stable O_K-order Λ ⊂ A. For all but finitely many nonsplit v, L_v/K_v is unramified and Λ ⊗ O_{K_v} ≅ M_N(O_{L_v}) with τ the adjoint involution of a unimodular hermitian form h_v. Then det h_v is a unit, hence a norm from the unramified L_v, and so is (−1)^{N/2}; by Jacobowitz's classification h_v is hyperbolic (rank N even, determinant (−1)^{N/2} modulo norms).

Pick two nonarchimedean places v₁, v₂ ∉ V_s ∪ V_n with v₁ inert in L (Chebotarev).

*Prescriptions.* For each v ∈ V_s ∪ V_n ∪ {v₁, v₂} prescribe an étale K_v-algebra F₁^{(v)} of degree N/2 and a class β_v:
- v ∈ (V_s nonarchimedean) ∪ {v₂}: F₁^{(v)} = the unramified field extension k_v of degree N/2; β_v a nonsquare unit of k_v, so k_v(√β_v) is the unramified field of degree N.
- v ∈ V_s real: F₁^{(v)} = ℝ^{N/2}; β_v negative in every factor, so F₁^{(v)}(√β_v) = ℂ^{N/2}.
- v ∈ V_n ∪ {v₁}: F₁^{(v)} = K_v^{N/2}; β_v = 1 in every factor (for real v, positive).

*Construction.* Choose monic separable g_v ∈ K_v[x] of degree N/2 with K_v[x]/(g_v) ≅ F₁^{(v)}. By weak approximation choose monic g ∈ K[x] whose coefficients are close to those of every g_v; by Krasner's lemma (continuity of roots at real places) K[x]/(g) ⊗ K_v ≅ F₁^{(v)}. g is irreducible because it is irreducible over K_{v₂}. Put F₁ = K[x]/(g) (if N = 2, F₁ = K). By weak approximation in F₁ at the finitely many places above the prescribed v, choose β ∈ F₁^× close to β_v in each completion (squares and nonsquares are open conditions). Put F = F₁(√β).

Then F ⊗ K_v ≅ F₁^{(v)}(√β_v): a field of degree N at v₂ (so F is a field of degree N with the subfield F₁ of degree N/2); the unramified field of degree N at nonarchimedean v ∈ V_s; ℂ^{N/2} at real v ∈ V_s; K_v^N at v ∈ V_n ∪ {v₁}.

*L ⊄ F.* Otherwise L ⊗ K_{v₁} = L_{v₁} (a field of degree 2) would embed in F ⊗ K_{v₁} = K_{v₁}^N. Hence E = F ⊗_K L is a field of degree N over L, and σ = 1 ⊗ ι is an involutive automorphism with σ|_L = ι and E^σ = F.

*Local embeddings at every place.* Split v ∉ V_s: A_w is split, so Lemma 2.2 holds for any E_w. Split nonarchimedean v ∈ V_s: E_w = F ⊗ K_v is a field of degree N, which splits A_w. Split real v ∈ V_s: A_w ≅ M_{N/2}(ℍ) and E_w = ℂ^{N/2}, each factor of degree 2 splits ℍ. Complex v: split in L, A_w split. Nonsplit v ∈ V_n: Lemma 2.3(c). Nonsplit nonarchimedean v ∉ V_n: Lemma 2.3(d). By (PR) there is an L-embedding j: (E, σ) → (A, τ).

*The centraliser.* Put M = j(F₁ ⊗_K L), a τ-stable subfield with [M : L] = N/2 and τ|_M = 1 ⊗ ι, nontrivial on M. B := C_A(M) is central simple of degree 2 over M, with class [A ⊗_L M]. By Albert–Brauer–Hasse–Noether, n = ind A = lcm_w ind(A_w), so some place w of L has v₂(ind A_w) = v₂(n) =: a ≥ 1. Then A_w is not split, so w lies over some v ∈ V_s.
- If v is real, A_w ≅ M_{N/2}(ℍ) and M ⊗_L L_w = F₁ ⊗ K_v = ℝ^{N/2}, so B is not split at the places above w.
- If v is nonarchimedean, M ⊗_L L_w = F₁ ⊗ K_v = k_v is a field of degree N/2, and ind(A_w ⊗ k_v) = n_w / gcd(n_w, N/2) with n_w = ind A_w. Since m is odd, v₂(N/2) = a − 1 < a = v₂(n_w), so 2 divides ind(A_w ⊗ k_v).

In both cases B is not split; being of degree 2, it is a quaternion division algebra. ∎

**Remark 2.4.** The hypothesis "m odd" is used only to make B nonsplit. When v₂(ind A) < v₂(deg A) (for example A = M_2(D) with D of odd degree, or A split), every subfield of degree N/2 has split centraliser, B ≅ M_2(M), and the sandwich lemma (which needs Q₀ division in the form used here) does not apply directly. Those groups contain unipotent elements over M₀ when Q₀ splits, and are not treated here.

## 3. Proof of Theorem 1.1

Let M be as in Proposition 2.1, M₀ = M^τ = j(F₁) (a number field of degree N/2 over K), k = N/2, and B = C_A(M), a quaternion division algebra over M stable under τ. τ_B := τ|_B is an involution of the second kind over M/M₀, so by (KMRT 2.22) B = Q₀ ⊗_{M₀} M with τ_B = γ_{Q₀} ⊗ (conjugation), Q₀ a quaternion division algebra over M₀.

*Reduced norms.* For m ∈ M, Nrd_A(m) = N_{M/L}(m)^{N/k} = N_{M/L}(m)²; for g ∈ B, Nrd_A(g) = N_{M/L}(Nrd_B(g)).

*A constant generating M.* If k = 1 then M = L, B = A, and take m₀ = 1. If k ≥ 2, let T be the identity component of the K-torus { m ∈ R_{M/K}𝔾_m : τ(m)m = 1, N_{M/L}(m) = 1 }, of dimension k − 1 ≥ 1. T(K) ⊆ SU(A, τ)(K) and T(K) is Zariski dense in T (Borel 18.3). Elements of T(K) lying in a proper subfield L ⊆ M′ ⊊ M lie in the analogous torus for the τ-stable field L(m) = M′, of smaller dimension, and there are finitely many such M′. So some m₀ ∈ T(K) satisfies L(m₀) = M, and C_A(m₀) = C_A(M) = B.

*The centraliser group.* Put Γ′ = C_Γ(m₀) = Γ ∩ B^×, defined from Γ by the equation x m₀ = m₀ x with the constant m₀ ∈ SU(A, τ)(K) ≤ Γ.
- (S1) For g ∈ SL_1(Q₀)(M₀): τ(g)g = γ_{Q₀}(g)g = Nrd_{Q₀}(g) = 1 and Nrd_A(g) = N_{M/L}(Nrd_B(g)) = 1. So SL_1(Q₀)(M₀) ⊆ SU(A, τ)(K) ∩ B ⊆ Γ′.
- (S2) For g ∈ Γ′, conjugation κ_g on B is M-linear and commutes with the canonical involution γ_B; as τ(g) = g^{-1}, κ_g also commutes with τ_B. Hence it commutes with τ_B ∘ γ_B = 1 ⊗ conjugation, whose fixed algebra is Q₀, and gQ₀g^{-1} = Q₀.
- (S3) Γ′ ⊆ B^× is an inclusion.

By (SW) with F₀ = M₀, F = M: H10(M₀) ≤_m ∃Th(Γ′) ≤_m ∃Th(Γ) (relativise every variable by x m₀ = m₀ x). H10(M₀) is Σ⁰₁-complete by (★). Γ is a computable group (membership in U(A, τ)(K) is decidable, and Γ is given with a computable membership test, as in [U1]), so ∃Th(Γ) ∈ Σ⁰₁. ∎

## 4. Consequences and what remains

**Corollary 4.1.** For every number field K, every quadratic L/K, every central division L-algebra D of even degree and every involution τ of the second kind on D, every group between SU(D, τ)(K) and U(D, τ)(K) has Σ⁰₁-complete existential theory with constants. The same holds for SU(h), U(h) of every hermitian form h of odd rank over (D, τ) (A = M_m(D), m odd), isotropic or not.

This closes item 2 of H10EveryNumberFieldOpenProblemsAfterSevenRounds ("SU(D, τ) for every even-degree (D, τ)"): the Prasad–Rapinchuk local-global principle applies because E = F ⊗ L is a field, and no Brauer–Manin type obstruction (Bayer-Fluckiger–Lee–Parimala) arises for fields; the freedom in choosing F at finitely many places is enough to give F a subfield of index 2.

**Still open.**
1. Odd degree: SU(D, τ) and SL_1(D) with deg D odd. No subfield of index 2 exists, so the quaternion sandwich cannot be used.
2. v₂(ind A) < v₂(deg A) (Remark 2.4): centralisers of half-degree subfields are split.

## References

[U1] UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField. [AU] AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField. L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. G. Prasad, A. S. Rapinchuk, Local-global principles for embedding of fields with involution into simple algebras with involution, Comment. Math. Helv. 85 (2010), Theorem 4.1 (arXiv 0806.0596). E. Bayer-Fluckiger, T.-Y. Lee, R. Parimala, J. Eur. Math. Soc. 21 (2019). M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, *The Book of Involutions* (1998). R. Jacobowitz, Hermitian forms over local fields, Amer. J. Math. 84 (1962). A. Borel, *Linear Algebraic Groups*, 18.3.
