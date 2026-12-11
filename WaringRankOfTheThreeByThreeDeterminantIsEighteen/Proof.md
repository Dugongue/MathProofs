# The Waring rank of the 3×3 determinant is 18: a readable proof

This is a complete pen-and-paper version of the argument that Lean accepted in lefttosolve2/open-math-agents PR #255760 (lower bound, file `proofs/opg-waring-rank-of-determinant.R1.H2.lean`, which copies the merged root proof of PR #189286) and PR #159417 (upper bound). The mathematics below was reconstructed by reading that Lean file line by line. Every step was re-derived by hand. Section 3, Lemma K, is our own shorter proof of the two kernel lemmas that take the Lean file about 500 lines of coordinate work (`N_three_nf`, `N2_two_nf`).

## 0. Setting and notation

Work over ℂ. Let V = M₃(ℂ) ≅ ℂ⁹ with the bilinear pairing ⟨X, Y⟩ = Σ_{ij} X_{ij} Y_{ij}. Every linear form on V is ℓ_c(X) = ⟨c, X⟩ for a unique c ∈ V.

**Waring rank.** WR(det₃) is the least r such that det X = Σ_{k=1}^r ℓ_{c_k}(X)³ for some c_1, …, c_r ∈ V. Over ℂ, coefficients in front of the cubes can be absorbed. This is exactly `IsLeast {r | HasPowerSum r} 18` of the Lean statement `statements/opg-waring-rank-of-determinant.lean`.

**The polarized determinant.** Index the entries of V by pairs e = (e₁, e₂) ∈ {0,1,2}². Let ε be the Levi-Civita symbol on {0,1,2}. Put

  T(e, f, g) = ε(e₁, f₁, g₁) · ε(e₂, f₂, g₂),  D(X, Y, Z) = Σ_{e,f,g} T(e,f,g) X_e Y_f Z_g.

D is the full polarization of the determinant: it is symmetric and trilinear, and D(X, X, X) = 6 det X. Two standard facts follow.

* (D1) D(AXB, AYB, AZB) = det A · det B · D(X, Y, Z) for all A, B ∈ GL₃. This is the polarization of det(AXB) = det A det B det X.
* (D2) D(X, X, Y) = 2⟨adj(X)ᵀ, Y⟩, the derivative of det at X in direction Y. If rank X = 1 then adj X = 0, so D(X, X, ·) ≡ 0.

For X ∈ V let Q_X be the symmetric 9×9 matrix of the bilinear form (Y, Z) ↦ D(X, Y, Z). Write ρ(X) = rank Q_X.

**Mixed minors.** The coefficient of Z_{ij} in D(X, Y, Z) is, up to sign, the *mixed minor* of X and Y on the complementary rows {p < q} and columns {u < v}:

  m_{pq,uv}(X, Y) = X_{pu}Y_{qv} + Y_{pu}X_{qv} − X_{pv}Y_{qu} − Y_{pv}X_{qu}.

So Q_X Y = 0 if and only if all nine mixed minors of (X, Y) vanish. Also Q_X Y = Q_Y X, because D is symmetric.

**Normal forms and ranks.** By (D1), Q_{AXB} is congruent to det A det B · Q_X under the linear isomorphism Y ↦ AYB. Hence ρ(X) depends only on rank X. Let E_{ij} be the matrix units. The kernels are as follows.

* X = E₀₀: every mixed minor of (E₀₀, Y) is 0, except the four on rows {0, q} and columns {0, v}, which equal Y_{qv} (q, v ∈ {1,2}). So ker Q_{E₀₀} = C := {Y : Y_{qv} = 0 for q, v ∈ {1,2}}, the matrices supported on row 0 and column 0. dim C = 5, so ρ = 4.
* X = E₀₀ + E₁₁: direct expansion gives ker Q_X = {Y : Y₀₂ = Y₂₀ = Y₁₂ = Y₂₁ = Y₂₂ = 0, Y₁₁ = −Y₀₀}, the traceless 2×2 upper-left blocks. Its dimension is 3, so ρ = 6.
* X = I: Q_I(Y, Z) is proportional to tr Y tr Z − tr(YZ). This form is nondegenerate: it is −tr(YZ) on traceless matrices, which is nondegenerate, it pairs I with traceless matrices to 0, and its value at (I, I) is nonzero. So ρ = 9.

So **ρ(X) = 4, 6, 9 for rank X = 1, 2, 3.**

* (D3) If Q_X Y = 0 and X ≠ 0, then rank Y ≤ 2. Indeed, if Y were invertible, Q_Y would be nondegenerate and Q_Y X = Q_X Y = 0 would force X = 0.

## 1. The upper bound WR(det₃) ≤ 18

Let ω be a primitive cube root of unity. Expanding,

  Σ_{j=0}^{2} (a + ω^j b + ω^{2j} c)³ = 3(a³ + b³ + c³) + 18abc.

A monomial a^p b^q c^r survives the sum over j exactly when q + 2r ≡ 0 (mod 3). Write det X = Σ_{σ∈S₃} sgn σ · x_{0σ0} x_{1σ1} x_{2σ2}. Substitute abc = (1/18)Σ_j(…)³ − (1/6)(a³ + b³ + c³). The pure cubes cancel: for fixed (i, j), the two permutations with σ(i) = j have opposite signs. This leaves det X = (1/18) Σ_σ sgn σ Σ_j (x_{0σ0} + ω^j x_{1σ1} + ω^{2j} x_{2σ2})³, a sum of 6 · 3 = 18 cubes. The constants are absorbed into the linear forms by taking cube roots. The identity is the one in Conner–Gesmundo–Landsberg–Ventura (arXiv 1909.04785) and Johns–Teitler (arXiv 2004.06158). It is `hasPowerSum_eighteen` in the Lean file.

## 2. The decomposition calculus

Suppose det X = Σ_{k=1}^r ℓ_k(X)³ with ℓ_k = ⟨c_k, ·⟩. Taking third derivatives gives Σ_k c_k ⊗ c_k ⊗ c_k = T/6. Contracting the third slot with X:

  **(★)** Q_X = 6 Σ_k ℓ_k(X) c_k c_kᵀ.

Fix such a decomposition. For X ∈ V define:

* α(X) = {k : ℓ_k(X) ≠ 0}, the forms *alive* at X, and t(X) = |α(X)|;
* U(X) = span{c_k : k ∈ α(X)}, with δ(X) = dim U(X);
* U(X)^⊥ = {Y : ⟨u, Y⟩ = 0 for all u ∈ U(X)}, with d(X) = dim U(X)^⊥ = 9 − δ(X).

**Lemma 1 (rank inequality).** Let v_1, …, v_t span a space of dimension δ, and let w_k ≠ 0. Then rank Σ w_k v_k v_kᵀ ≥ 2δ − t.

*Proof.* The matrix is C W Cᵀ, where C has columns v_k and W = diag(w_k) is invertible. By Sylvester's inequality, rank(C·WCᵀ) ≥ rank C + rank(WCᵀ) − t = 2δ − t. ∎

**Lemma 2 (basic facts).** For all X, Y ∈ V:

1. t(X) + ρ(X) ≥ 2δ(X).
2. Im Q_X ⊆ U(X). Hence ρ(X) ≤ δ(X) and U(X)^⊥ ⊆ ker Q_X.
3. If X ≠ 0 then α(X) ≠ ∅ and X ∉ U(X)^⊥.
4. Y ∈ U(X)^⊥ ⇔ α(X) ∩ α(Y) = ∅. In particular the relation is symmetric, and then t(X) + t(Y) ≤ r.
5. If rank X = 1 then δ(X) ≥ 5 and t(X) ≥ 6. If rank X = 2 then δ(X) ≥ 6 and t(X) ≥ 6.

*Proof.* (1) Apply Lemma 1 to (★), restricted to the alive forms. (2) is immediate from (★). (3) If α(X) = ∅ then Q_X = 0, but ρ(X) ≥ 4 for X ≠ 0. Any alive k has ⟨c_k, X⟩ ≠ 0. (4) Y ∈ U(X)^⊥ means ℓ_k(Y) = 0 for every k ∈ α(X). (5) Let rank X = 1. By (D2), ⟨Q_X Y, X⟩ = D(X, Y, X) = 0, so Im Q_X ⊆ U(X) ∩ X^⊥. An alive c_k is not in X^⊥, so U(X) ⊋ Im Q_X and δ ≥ ρ + 1 = 5. Then t ≥ 2·5 − 4 = 6 by (1). For rank 2, δ ≥ ρ = 6 and t ≥ 12 − 6 = 6. ∎

**Lemma 3 (generic points).** Every subspace W ⊆ V contains a point Y₀ with α(Y₀) = ∪_{Y∈W} α(Y).

*Proof.* W is not a finite union of the proper subspaces W ∩ ker ℓ_k. ∎

For a subspace W put N(W) = {Z : Q_Y Z = 0 for all Y ∈ W}.

**Lemma 4.** If Y₀ is generic in W, then U(Y₀)^⊥ ⊆ N(W). Consequently

  t(Y₀) ≥ 2δ(Y₀) − ρ(Y₀) ≥ 2(9 − dim N(W)) − ρ(Y₀).

*Proof.* Let Z ∈ U(Y₀)^⊥ and Y ∈ W. Every k ∈ α(Y) lies in α(Y₀), so ℓ_k(Z) = 0. By (★), Q_Y Z = 6 Σ_{k∈α(Y)} ℓ_k(Y) ℓ_k(Z) c_k = 0. The inequality follows from Lemma 2(1). ∎

## 3. The kernel lemma

**Lemma K.** Let X have rank 1. Let W ⊆ ker Q_X be a subspace with X ∉ W.

* (a) If dim W = 3, then N(W) = ℂX.
* (b) If dim W = 2, then dim N(W) ≤ 2, or dim N(W) = 3 and every Y ∈ W has rank ≤ 1.

*Proof.* By (D1) we may take X = E₀₀. The map Y ↦ AYB carries ker Q_X, N(W) and ranks to the corresponding objects for AXB. So W ⊆ C, the matrices supported on row 0 and column 0. Write Y ∈ C as

  Y = [[a, b₁, b₂], [c₁, 0, 0], [c₂, 0, 0]], with b, c ∈ ℂ².

Since E₀₀ ∉ W, the projection W → ℂ⁴, Y ↦ (b, c), is injective. Let W̄ be its image, and a = α(b, c) the induced linear function. Let Z ∈ V, write Z' = (Z_{ij})_{i,j∈{1,2}}, p = (Z₁₀, Z₂₀) and q = (Z₀₁, Z₀₂). The nine mixed minors of (Y, Z) give the following conditions for Q_Y Z = 0:

* (i) c₁ Z_{2j} = c₂ Z_{1j} for j = 1, 2: every column of Z' is parallel to c;
* (ii) b₁ Z_{i2} = b₂ Z_{i1} for i = 1, 2: every row of Z' is parallel to b;
* (iii) a Z' = p bᵀ + c qᵀ;
* the minor on rows {1,2}, columns {1,2} vanishes identically, and Z₀₀ is unconstrained.

So E₀₀ ∈ N(W) always. The conditions are linear in Y, so it suffices to impose them on a basis of W.

(a) dim W̄ = 3 in ℂ⁴ = ℂ²_b ⊕ ℂ²_c. If both projections of W̄ to ℂ²_b and to ℂ²_c had rank ≤ 1, then dim W̄ ≤ 2. So one of them is onto, and (i) or (ii) at two independent vectors gives Z' = 0. Also W̄ ∩ (ℂ²_b ⊕ 0) and W̄ ∩ (0 ⊕ ℂ²_c) are nonzero, by dimension count. A point (b, 0) with b ≠ 0 in (iii) gives p bᵀ = 0, so p = 0. A point (0, c) with c ≠ 0 gives c qᵀ = 0, so q = 0. Hence N(W) = ℂE₀₀.

(b) dim W̄ = 2. Let r_b and r_c be the ranks of the two projections.

* r_b = r_c = 2. Then W̄ = {(b, Mb)} with M invertible, and Z' = 0. Condition (iii) reads p bᵀ + Mb qᵀ = 0 for all b. If p ≠ 0, choose b ≠ 0 with Mb not parallel to p. The two rank-≤1 terms have different column spaces, so both vanish, which forces p = 0, a contradiction. Hence p = 0, and then Mb qᵀ = 0 gives q = 0. So N(W) = ℂE₀₀.
* r_c = 2, r_b ≤ 1. Then W̄ = {(Lc, c)} with rank L ≤ 1, and Z' = 0. Condition (iii) reads p (Lc)ᵀ + c qᵀ = 0 for all c. The same argument gives q = 0, and also p = 0 unless L = 0. If L ≠ 0 then N(W) = ℂE₀₀. If L = 0, then q = 0 and p is free, so dim N(W) = 3. In that case every Y ∈ W is supported on column 0, so rank Y ≤ 1.
* r_b = 2, r_c ≤ 1. This is the transpose of the previous case.
* r_b = r_c = 1. Then W̄ = span{(b⁰, 0), (0, c⁰)}. By (i) and (ii), Z' = λ c⁰ b⁰ᵀ. Condition (iii) at the two basis vectors gives p = a₁λ c⁰ and q = a₂λ b⁰, where a₁, a₂ are the values of α. So N(W) = span{E₀₀, Z_λ} and dim N(W) = 2. ∎

## 4. Rank-one points force 18 forms

**Lemma 5.** If rank X = 1 and 1 ≤ d(X) ≤ 3, then r ≥ 18.

*Proof.* Let W = U(X)^⊥. By Lemma 2, W ⊆ ker Q_X, X ∉ W and dim W = d := d(X). By Lemma 2(1), t(X) ≥ 2(9 − d) − 4 = 14 − 2d. Take Y₀ generic in W (Lemma 3). Since W ≠ 0 and every nonzero point has an alive form, Y₀ ≠ 0. By (D3), rank Y₀ ≤ 2, so ρ(Y₀) ≤ 6. By Lemma 2(4), t(X) + t(Y₀) ≤ r.

* d = 1: t(X) ≥ 12 and t(Y₀) ≥ 6 (Lemma 2(5)), so r ≥ 18.
* d = 2: t(X) ≥ 10. By Lemma K(b), either dim N(W) ≤ 2, and then Lemma 4 gives t(Y₀) ≥ 2·7 − 6 = 8; or dim N(W) = 3 and rank Y₀ = 1, so ρ(Y₀) = 4 and t(Y₀) ≥ 2·6 − 4 = 8. Either way r ≥ 18.
* d = 3: t(X) ≥ 8. By Lemma K(a), dim N(W) = 1, so t(Y₀) ≥ 2·8 − 6 = 10 and r ≥ 18. ∎

**Lemma 6.** If rank X = 1 and d(X) = 4, then r ≥ 18.

*Proof.* Suppose r ≤ 17. Write X = abᵀ and P = {ab'ᵀ : b' ∈ ℂ³}, so dim P = 3. Every 2×2 submatrix of a(b + sb')ᵀ is singular for all s, so all mixed minors of (X, ab'ᵀ) vanish and P ⊆ ker Q_X. Now dim ker Q_X = 5 and U(X)^⊥ ⊆ ker Q_X has dimension 4, so W₀ = P ∩ U(X)^⊥ has dimension ≥ 2. Let Y₀ = ab₀ᵀ be generic in W₀. As before, Y₀ ≠ 0, so rank Y₀ = 1.

By Lemma 2(4), X ∈ U(Y₀)^⊥, so d(Y₀) ≥ 1. Also d(Y₀) ≤ 4, because δ ≥ 5. Lemma 5 excludes 1 ≤ d(Y₀) ≤ 3, so d(Y₀) = 4. By the same count, W₁ = P ∩ U(Y₀)^⊥ has dimension ≥ 2.

W₀ and W₁ are subspaces of dimension ≥ 2 in the 3-dimensional P, so they share some Y' ≠ 0. Pick k ∈ α(Y'). Since Y' ∈ W₀ and Y₀ is generic in W₀, k ∈ α(Y₀). But Y' ∈ U(Y₀)^⊥ forces ℓ_k(Y') = 0, a contradiction. ∎

**Corollary 7.** If r ≤ 17, then U(X)^⊥ = 0 for every X of rank 1.

*Proof.* d(X) ≤ 4 by Lemma 2(5). Lemmas 5 and 6 exclude d(X) ∈ {1, …, 4}. ∎

## 5. The lower bound WR(det₃) ≥ 18

**Lemma 8.** Let rank X = 2. Every subspace W ⊆ ker Q_X with dim W ≥ 2 contains a matrix of rank 1.

*Proof.* Bring X to E₀₀ + E₁₁. Then ker Q_X = {[[z, u, 0], [v, −z, 0], [0, 0, 0]]}. A nonzero element has rank 1 exactly when z² + uv = 0. A quadratic form on a plane in ℂ³ has a nontrivial zero. ∎

**Theorem.** WR(det₃) = 18.

*Proof.* The upper bound is Section 1. Suppose det₃ is a sum of r ≤ 17 cubes. Pad with zero forms to get r = 17. Consider seven of the forms. Their common zero set has dimension ≥ 2, so it contains two independent matrices X₁ and X₂. If X₁ is singular, take X₁ itself. Otherwise take μX₁ − X₂ with μ an eigenvalue of X₁⁻¹X₂. It is nonzero by independence, and det(μX₁ − X₂) = det X₁ · det(μI − X₁⁻¹X₂) = 0. Either way we get a nonzero singular X on which those seven forms vanish, so t(X) ≤ 10.

* rank X = 1: Corollary 7 gives δ(X) = 9, so t(X) ≥ 18 − 4 = 14 > 10. Contradiction.
* rank X = 2: t(X) ≥ 2δ(X) − 6, so δ(X) ≤ 8 and d(X) ≥ 1.
  * If d(X) ≥ 2, Lemma 8 gives Y ∈ U(X)^⊥ of rank 1. By symmetry, X ∈ U(Y)^⊥ = 0 (Corollary 7). Contradiction.
  * If d(X) = 1, let Y span U(X)^⊥. By (D3), rank Y ≤ 2, and rank 1 is excluded as before. So rank Y = 2. Now δ(X) = 8 gives t(X) ≥ 10, hence t(Y) ≤ 7. Then 2δ(Y) ≤ t(Y) + 6 ≤ 13, so δ(Y) ≤ 6 and d(Y) ≥ 3. Lemma 8 gives Z ∈ U(Y)^⊥ of rank 1, and then Y ∈ U(Z)^⊥ = 0. Contradiction. ∎

## 6. Consequences

**C1 (rank above border rank).** Conner–Harper–Landsberg (arXiv 1911.07981) prove that the border rank of det₃, viewed as a tensor in ℂ⁹⊗ℂ⁹⊗ℂ⁹, is at least 17. This bounds the Waring border rank from below, since a border Waring decomposition is in particular a border tensor decomposition. Conner–Gesmundo–Landsberg–Ventura (arXiv 1909.04785) give Waring border rank ≤ 17. So R̲_S(det₃) = 17 < 18 = WR(det₃): the determinant is a strict rank/border-rank gap example in the symmetric setting.

**C2 (det₃ is harder than perm₃).** Glynn's formula writes perm₃ = ¼ Σ_{δ∈{±1}³, δ₁=1} (Πδ) Π_j (Σ_i δ_i x_{ij}), four products of three linear forms. Each product has Waring rank ≤ 4, by 24xyz = (x+y+z)³ − (x+y−z)³ − (x−y+z)³ + (x−y−z)³. So WR(perm₃) ≤ 16 < 18 = WR(det₃). At n = 3, the determinant is strictly harder than the permanent for depth-3 powering (ΣΛΣ) circuits. This matches the inversion of product ranks (4 for perm₃ against 5 for det₃) found by Ilten–Teitler (arXiv 1503.00822), and it is the opposite of the asymptotic picture VP ≠ VNP.

**C3 (ΣΛΣ size).** The minimal top fan-in of a homogeneous ΣΛΣ formula (a sum of cubes of linear forms) for the 3×3 determinant over ℂ is exactly 18.

**C4 (skew Coppersmith–Winograd square).** CGLV identify det₃ with the Kronecker square of the skew Coppersmith–Winograd tensor T_{skewcw,2}. So that square has Waring rank exactly 18, while its Waring border rank is 17.

## 7. What the proof does not give

* The **tensor rank** R(det₃) lies in {17, 18}: the lower bound is CHL's border rank, the upper bound CGLV. Comon's question asks whether R = WR here. It is equivalent to R(det₃) = 18. The argument above uses the symmetric slices Σ ℓ_k(X) c_k c_kᵀ in Lemma 1. A non-symmetric decomposition Σ a_k ⊗ b_k ⊗ c_k gives slices Σ ⟨c_k, X⟩ a_k b_kᵀ, where the alive span and the image span live in different spaces. The method does not transfer directly.
* Fields other than ℂ: the proof uses algebraic closure three times: the cube roots, the singular member of a pencil, and the isotropic vector in Lemma 8.
