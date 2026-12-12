# Anisotropic unitary groups and norm-one groups of even-degree division algebras have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

All fields are number fields. The *existential theory with constants* ∃Th(Γ) of a group Γ is the set of true sentences ∃x̄ Φ, Φ quantifier-free in words with constants from Γ. For a quaternion algebra B over a field M (division or split), tr, Nrd are the reduced trace and norm, B_0 the pure part, x ↦ x̄ the canonical involution.

Inputs.
- **(★)** ℤ is Diophantine in every number field, so H10(F) is Σ⁰₁-complete for every number field F (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(Seg)** AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, §2 (segment arithmetic in the plane of an anisotropic ternary form, incidence = orthogonality, one inequation "x ≠ X∞" per field variable, no degenerate join or meet on affine inputs).
- **(Perp)** NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 2.1, completeness half, in the form recorded in RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField, §0: for a quaternion division algebra Q_0 over a number field K and orthogonal nonzero pure v, p, there are norm-one g ∈ K(v), h ∈ K(p) of nonzero trace, noncentral, and z ∈ SL_1(Q_0)(K) with z(gh)z^{-1} = gh^{-1}.
- **(KMRT)** Knus–Merkurjev–Rost–Tignol, *The Book of Involutions*, Prop. 2.22: if L/K is a quadratic extension and τ is a unitary (second-kind) involution on a quaternion algebra B over L with τ|_L the nontrivial automorphism ι, there is a unique quaternion K-subalgebra Q_0 ⊂ B with B = Q_0 ⊗_K L and τ = γ_{Q_0} ⊗ ι (γ the canonical involution).

## 1. The quaternion sandwich lemma

**Setting.** K ⊆ M number fields; Q_0 a quaternion **division** algebra over K; B := Q_0 ⊗_K M (a quaternion algebra over M, possibly split). Γ is a group with a homomorphism π: Γ → B^× and a subgroup Γ_0 ≤ Γ such that:
- (S1) π restricts to an isomorphism Γ_0 → SL_1(Q_0)(K);
- (S2) every π(g) normalises Q_0: π(g) Q_0 π(g)^{-1} = Q_0;
- (S3) commuting is detected by π: gh = hg iff π(g)π(h) = π(h)π(g).

(S3) holds, for example, when Γ ≤ Γ_1 × A with A abelian, π = π_1 ∘ pr_1 and π_1 injective, because [(g, a), (h, b)] = ([g, h], 1).

Fix constants c_1 = γ_{f_1}, c_2 = γ_{f_2} ∈ Γ_0 (via (S1)), where f_1, f_2 ∈ (Q_0)_0 are non-proportional and γ_f denotes the norm-one element (1 + f)²/(1 + q_0(f)), or (1 + 2f)²/(1 + 4q_0(f)) if q_0(f) = 1, which has nonzero trace. Here q_0 = Nrd|_{(Q_0)_0}, an anisotropic ternary form over K, with polar form b_0.

Call x ∈ Γ **good** if [x², c_1] ≠ 1 or [x², c_2] ≠ 1.

**Lemma 1.1.** (a) x is good iff π(x) = s + w with s ∈ M^×, w ∈ B_0 ∖ {0}.
(b) If x is good, then w ∈ M·w_0 for some w_0 ∈ (Q_0)_0 ∖ {0}, unique up to K^×. Write [x] := [w_0] ∈ Π := ℙ((Q_0)_0)(K).
(c) For good x, the elements of Γ commuting with x are those g with π(g) ∈ M + M w_0.
(d) For good x, y: xy = yx iff [x] = [y].
(e) Every point of Π equals [x] for some good x ∈ Γ_0.

*Proof.* (a) By (S3), [x², c_i] = 1 iff π(x)² commutes with γ_{f_i}, i.e. lies in M + Mf_i (the centraliser in B of a non-scalar element is the M-algebra it generates). Both hold iff π(x)² ∈ M. With π(x) = s + w, π(x)² = s² − Nrd(w) + 2sw, which lies in M iff sw = 0.
(b) By (S2) conjugation by X := π(x) restricts to a K-automorphism of Q_0, i.e. (Skolem–Noether) to a rotation ρ ∈ SO(q_0)(K) of (Q_0)_0. If ρ = 1, conjugation by X is trivial on Q_0 and hence on B = Q_0 ⊗ M, so X ∈ M, contradicting w ≠ 0. A nontrivial rotation of a 3-dimensional space fixes exactly a line Kw_0. Conjugation by X fixes w, and its fixed space on B_0 = (Q_0)_0 ⊗_K M is Kw_0 ⊗ M = Mw_0. So w ∈ Mw_0.
(c) The centraliser in B of the non-scalar X = s + βw_0 is M + Mw_0. Apply (S3) in the form "g commutes with x iff π(g) commutes with X".
(d) By (S3) and (c): π(y) ∈ M + Mw_0 iff its pure part is in Mw_0 iff [y] = [x] (two K-rational pure vectors that are M-proportional are K-proportional).
(e) γ_{w_0} ∈ SL_1(Q_0)(K) has nonzero trace and nonzero pure part. ∎

**Orthogonality.** Perp(x, y) :⟺ ∃ g, h, z ∈ Γ: gx = xg ∧ hy = yh ∧ g, h good ∧ z(gh)z^{-1} = gh^{-1}.

**Theorem 1.2.** For good x, y: Perp(x, y) iff b_0(w_0(x), w_0(y)) = 0.

*Soundness.* Write v = w_0(x), p = w_0(y). By Lemma 1.1(c) and (a), G := π(g) = a + bv and H := π(h) = c + dp with a, b, c, d ∈ M all nonzero. Applying π, Z(GH)Z^{-1} = GH^{-1} in B^×. Reduced norms give Nrd(H)² = 1, so Nrd H = ±1 and GH^{-1} = ±GH̄. Reduced traces are conjugation invariant, so tr(GH) = ±tr(GH̄). In any quaternion algebra, for pure v, p, tr(vp) = −b_0(v, p) (extended M-bilinearly), so

tr(GH) = 2ac − bd·b_0(v, p), tr(GH̄) = 2ac + bd·b_0(v, p).

The sign + gives b_0(v, p) = 0; the sign − gives ac = 0, which is excluded. ∎

*Completeness.* If b_0(v, p) = 0, (Perp) for Q_0 over K gives g, h, z ∈ SL_1(Q_0)(K) with the required properties; pull them back to Γ_0 by (S1). They are good (nonzero trace, noncentral), commute with x, y by Lemma 1.1(c) (their images lie in K + Kv ⊂ M + Mv, resp. M + Mp), and satisfy the conjugacy equation in Γ_0. ∎

**Theorem 1.3 (sandwich lemma).** Under (S1)–(S3), H10(K) ≤_m ∃Th(Γ) with constants from Γ_0. In particular, if Γ is a computable group, ∃Th(Γ) is Σ⁰₁-complete.

*Proof.* Transcribe (Seg) for (Q_0)_0 over K exactly as in the SL_1 package: points and poles are good elements, equality is commuting (Lemma 1.1(d)), incidence is Perp (Theorem 1.2), constants are the images under (S1)^{-1} of the γ's of the explicit points and poles, and "x ≠ X∞" is [x, γ_{X∞}] ≠ 1. Every point of Π is represented (Lemma 1.1(e)), so solutions in K give true sentences; conversely every good element represents a K-point of Π (Lemma 1.1(b)), so true sentences give solutions in K. (★) makes H10(K) Σ⁰₁-complete. ∎

The sandwich lemma reproves the D^×, SL_1(D) results (Γ = any group between SL_1(Q_0)(K) and Q_0^×, M = K, π the inclusion), and extends to every Γ with SL_1(Q_0)(K) ≤ Γ ≤ Q_0^×, e.g. the groups {x : Nrd x ∈ N} for any subgroup N ≤ K^×.

## 2. Norm-one groups of division algebras of even degree

**Theorem 2.1.** Let D be a central division algebra over a number field K of even degree n = 2k. For every group Γ with SL_1(D)(K) ≤ Γ ≤ D^×, in particular for SL_1(D)(K) and D^×, ∃Th(Γ) is Σ⁰₁-complete.

*Proof.* Over a number field every central division algebra is cyclic, so D contains a cyclic maximal subfield E of degree n; let M ⊂ E be its subfield of degree k over K.

*Step 1: a norm-one generator of M.* If k = 1, M = K and D is a quaternion algebra; take Γ itself in Step 2 (with Γ_0 = SL_1(D)(K)). If k ≥ 2, the norm-one torus T = R^1_{M/K} G_m (dimension k − 1 ≥ 1) is K-unirational (for cyclic M/K by Hilbert 90, T is the image of R_{M/K}G_m under x ↦ x/σ(x)), so T(K) is Zariski dense in T. For each proper subfield M′ ⊊ M, T ∩ R_{M′/K}G_m has dimension ≤ [M′:K] − 1 < k − 1. So some m_0 ∈ T(K) generates M. Since Nrd_D(m) = N_{M/K}(m)^{n/k} = N_{M/K}(m)² for m ∈ M, m_0 ∈ SL_1(D)(K) ≤ Γ.

*Step 2: the centraliser.* By the double centraliser theorem, B := C_D(M) = C_D(m_0) is central simple of degree 2 over M, and a division algebra because it lies in D. Put Γ′ := C_Γ(m_0) = Γ ∩ B^×, an existentially (indeed equationally) definable subgroup of Γ with the constant m_0. For x ∈ B, Nrd_D(x) = N_{M/K}(Nrd_B(x)), so SL_1(B)(M) ⊆ SL_1(D)(K) ∩ B^× ⊆ Γ′ ⊆ B^×.

*Step 3.* Apply Theorem 1.3 to Γ′ with base field M in place of K, Q_0 = B, B = B, π the inclusion, Γ_0 = SL_1(B)(M). (S1) and (S2) are clear and (S3) holds since π is injective. So H10(M) ≤_m ∃Th(Γ′) ≤_m ∃Th(Γ) (relativise variables to Γ′ by the equation x m_0 = m_0 x). H10(M) is Σ⁰₁-complete by (★); Γ is computable. ∎

## 3. Anisotropic unitary groups

Let L/K be a quadratic extension of number fields with nontrivial automorphism ι, V an L-vector space of dimension n ≥ 2, and h a nondegenerate **anisotropic** hermitian form on V. U(h)(K) = {g ∈ GL_L(V) : h(gx, gy) = h(x, y)} and SU(h)(K) = U(h)(K) ∩ SL_L(V).

**Lemma 3.1 (dimension 2).** Let dim V = 2 and B = End_L(V) ≅ M_2(L) with the adjoint involution τ_h. Let Q_0 be the quaternion K-algebra of (KMRT). Then:
(a) SU(h)(K) = SL_1(Q_0)(K), and Q_0 is a division algebra;
(b) every g ∈ U(h)(K) normalises Q_0.

*Proof.* (a) For g ∈ SL_1(B), γ(g) = g^{-1} where γ = γ_{Q_0} ⊗ 1 is the canonical involution of B over L, and τ_h(g) = (1 ⊗ ι)(γ(g)) = (1 ⊗ ι)(g^{-1}). So τ_h(g)g = 1 iff (1 ⊗ ι)(g) = g iff g ∈ Q_0. Hence SU(h)(K) = SL_1(Q_0)(K). SU(h) is a K-form of SL_2 of K-rank equal to the Witt index of h, which is 0; so SL_1(Q_0) is anisotropic and Q_0 is a division algebra.
(b) Conjugation κ_g by g ∈ U(h) satisfies τ_h ∘ κ_g = κ_{τ_h(g)^{-1}} ∘ τ_h = κ_g ∘ τ_h, and κ_g is L-linear, so it commutes with γ (the canonical involution commutes with every L-algebra automorphism). Hence κ_g commutes with τ_h ∘ γ = 1 ⊗ ι, whose fixed algebra is Q_0. ∎

**Theorem 3.2.** For every quadratic extension L/K of number fields and every anisotropic hermitian form h over L/K of dimension n ≥ 2, the existential theories with constants of U(h)(K) and of SU(h)(K) are Σ⁰₁-complete.

*Proof.* Choose an orthogonal decomposition V = V_2 ⊥ V′ with dim V_2 = 2 (h is diagonalisable). h|_{V_2} is anisotropic; let Q_0 be its quaternion K-algebra (Lemma 3.1).

*n = 2.* For U(h)(K) apply Theorem 1.3 with M = L, B = End_L(V_2), π the inclusion, Γ_0 = SU(h)(K) = SL_1(Q_0)(K): (S1) by Lemma 3.1(a), (S2) by Lemma 3.1(b), (S3) since π is injective. SU(h)(K) = SL_1(Q_0)(K) is the SL_1 package (or Theorem 1.3 with Γ = Γ_0).

*n ≥ 3.* Let t = −1_{V_2} ⊕ 1_{V′}. Then t ∈ SU(h)(K) (determinant (−1)² = 1). Its centraliser in U(h)(K) is U(V_2) × U(V′), and in SU(h)(K) it is S(U(V_2) × U(V′)).

The K-algebra generated by SU(V′)(K) is finitely generated, so there are finitely many c′_1, …, c′_r ∈ SU(V′)(K) whose common centraliser in End_L(V′) equals the commutant of SU(V′)(K). That commutant is L: SU(V′)(K) is Zariski dense in SU(V′) (connected reductive over an infinite perfect field; Borel, *Linear Algebraic Groups*, 18.3), and over K̄, V′ ⊗_K K̄ = V′_1 ⊕ V′_2 with SU(V′)_{K̄} ≅ SL(V′_1) acting by the standard representation on V′_1 and its dual on V′_2, both irreducible (for dim V′ = 1 the commutant is trivially L), so the L-linear commutant is L.

Put c_i = 1_{V_2} ⊕ c′_i ∈ SU(h)(K). Then
- Γ^U := C_{U(h)}(t, c_1, …, c_r) = U(V_2) × R^1_{L/K}(K) (scalars on V′ of norm one),
- Γ^{SU} := C_{SU(h)}(t, c_1, …, c_r) = {(g, μ) ∈ U(V_2) × R^1_{L/K}(K) : det g · μ^{n−2} = 1}.

Both are defined by equations with constants and are of the form Γ ≤ Γ_1 × A with Γ_1 = U(V_2)(K), A = R^1_{L/K}(K) abelian, π = projection to U(V_2) ⊂ B^×, B = End_L(V_2). Both contain Γ_0 = SU(V_2)(K) × {1} = SL_1(Q_0)(K) × {1}. (S1) Lemma 3.1(a); (S2) Lemma 3.1(b); (S3) the remark after the setting of §1. Theorem 1.3 gives H10(K) ≤_m ∃Th(Γ^U) ≤_m ∃Th(U(h)(K)) and likewise for SU. ∎

**Corollary 3.3 (quaternionic unitary groups, type C).** Let Q be a quaternion division algebra over a number field K and h an anisotropic hermitian form of dimension n ≥ 1 on a right Q-vector space V with respect to the canonical involution. Then ∃Th(U(h)(K)) is Σ⁰₁-complete.

*Proof.* Diagonalise h = ⟨a_1, …, a_n⟩, a_i ∈ K^×. For n = 1, U(h) = {x ∈ Q : x̄ a_1 x = a_1} = SL_1(Q)(K). For n ≥ 2, t = diag(−1, 1, …, 1) ∈ U(h)(K) has centraliser U(⟨a_1⟩) × U(V′) = SL_1(Q)(K) × U(V′). U(V′) is a K-form of Sp_{2(n−1)}, Zariski dense K-points, absolutely irreducible on V′ ⊗ K̄, so its commutant in End_Q(V′) is the centre K of End_Q(V′), and the commutant meets U(V′) in {±1}. Centralising finitely many constants of U(V′) as above leaves SL_1(Q)(K) × {±1}, to which Theorem 1.3 applies (M = K, Γ_1 = SL_1(Q)(K), A = {±1}). ∎

## 4. Summary of the anisotropic classical groups

Over number fields, the absolutely almost simple anisotropic groups of classical type are (up to isogeny): SL_1(D) (inner A), SU(h) for hermitian forms over division algebras with unitary involution (outer A), SO(q) (B, D), quaternionic unitary groups for hermitian (C) and skew-hermitian (D) forms. After this package and the companion packages:

| Group (K any number field) | ∃Th with constants |
|---|---|
| SL_1(D), D^×, deg D even | Σ⁰₁-complete (Theorem 2.1) |
| SL_1(D), D^×, deg D odd ≥ 3 | OPEN |
| U(h), SU(h), h anisotropic over L/K quadratic (commutative), dim ≥ 2 | Σ⁰₁-complete (Theorem 3.2) |
| SU(D, τ), D division of degree ≥ 3 over L with unitary involution | OPEN (even degree: a τ-stable quaternion centraliser would give it by §2; not carried out) |
| SO(q), dim ≥ 3 | Σ⁰₁-complete (companion package) |
| Quaternionic hermitian (type C) | Σ⁰₁-complete (Corollary 3.3) |
| Quaternionic skew-hermitian (type D) | not treated |

## 5. Open questions

1. SL_1(D) and D^× for D of odd degree ≥ 3, and SU(D, τ) for D of odd prime degree. These groups have no reductive K-subgroup of semisimple rank one (every noncentral element of D generates a maximal subfield, so every proper centraliser is a torus), so a quaternion sandwich is impossible and a genuinely new incidence test on ℙ(D) is needed. This is the same obstruction as for the upstairs special-point theory of second-type unitary division data (TrapFieldLawIsUnconditionalForEveryUniformization, §6): both lack quaternionic sub-data.
2. DP (no inequations) for all groups above.
3. Skew-hermitian quaternionic unitary groups (type D), and the remaining exceptional anisotropic groups at real places.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, *The Book of Involutions* (1998), §2.B (Prop. 2.22), §§1, 23. A. Borel, *Linear Algebraic Groups*, 18.3. R. S. Pierce, *Associative Algebras*, §12 (double centraliser), §18 (cyclicity over number fields: Albert–Brauer–Hasse–Noether). J. Voight, *Quaternion Algebras*. Companion packages: AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField, TrapFieldLawIsUnconditionalForEveryUniformization.
