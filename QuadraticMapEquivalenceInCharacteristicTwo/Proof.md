# Quadratic map equivalence in characteristic two: proofs

Status: informal, not independently audited.
- Theorems 1–4 are unconditional.
- Theorem 5 is proved modulo Qiao–Zhang Theorem 9.1 (unrefereed manuscript, 3 Nov 2026). It is applied to 2-groups, so it also depends on that manuscript's characteristic-2 steps that have been flagged as fragile:
  - Lemma 4.6;
  - Thm 6.3, via Lemmas C.17 and C.27–C.30;
  - Lemma E.22.

## 0. Notation

K is a field of any characteristic and V = K^n.

- **Quadratic forms.** Q(n) is the space of formal quadratic forms q = Σ_{i≤j} q_{ij} x_i x_j.
  - A *representative* of q is any matrix M with q(x) = xᵀMx as polynomials. The upper-triangular one is U_q.
  - Two representatives differ by a matrix N with N_ii = 0 and N_ij + N_ji = 0.
  - A quadratic form is determined by its values: q_ii = q(e_i) and q_ij = q(e_i+e_j) − q(e_i) − q(e_j). This holds over every field, including F_2.
- **Symmetric matrices.** S(n) is the space of symmetric n × n matrices.
- **Actions.** GL_n acts on Q(n) by q ↦ q∘A, where (q∘A)(x) = q(Ax); a representative of q∘A is AᵀMA. It acts on S(n) by A·C = ACAᵀ.
- **Quadratic maps.** A quadratic map Q: V → W is an element of Q(n) ⊗ W, that is, an m-tuple of forms once a basis of W is fixed.
  - Q is *full* if its values span W; equivalently, λ∘Q ≠ 0 for every nonzero λ ∈ W*.
  - Two quadratic maps are *equivalent* if Q′ = C∘Q∘A with A ∈ GL(V) and C ∈ GL(W).
- **Problems.**
  - QME_K is equivalence of quadratic maps.
  - QFSI_K is: given subspaces 𝒬, 𝒬′ ⊆ Q(n) by bases, is there A with 𝒬∘A = 𝒬′?
  - SymMSI_K is: given subspaces 𝒮, 𝒮′ ⊆ S(n), is there A with A·𝒮′ = 𝒮? Grochow–Qiao write P^t𝒜P; put P = Aᵀ.

## 1. The duality (every field)

**Lemma 1.1.** For C ∈ S(n) and q ∈ Q(n), put ⟨C, q⟩ = tr(C M) for a representative M of q.
- (a) This does not depend on M.
- (b) In coordinates, ⟨C, q⟩ = Σ_i c_ii q_ii + Σ_{i<j} c_ij q_ij. Hence the pairing is perfect.
- (c) ⟨A·C, q⟩ = ⟨C, q∘A⟩ for every A ∈ GL_n.

*Proof.* (a) If N_ii = 0 and N_ij = −N_ji, then tr(CN) = Σ_{i<j} c_ij (N_ji + N_ij) = 0, because C is symmetric. (b) Expand tr(C U_q) = Σ_{i,j} c_ij (U_q)_{ji} and use that U_q is upper triangular. (c) tr(ACAᵀM) = tr(C AᵀMA), and AᵀMA represents q∘A. ∎

For 𝒬 ⊆ Q(n), write 𝒬^⊥ = {C ∈ S(n) : ⟨C, 𝒬⟩ = 0}. For 𝒮 ⊆ S(n), define 𝒮^⊥ ⊆ Q(n) in the same way. By perfectness, 𝒬^{⊥⊥} = 𝒬 and dim 𝒬^⊥ = n(n+1)/2 − dim 𝒬.

**Lemma 1.2.** For subspaces 𝒬, 𝒬′ ⊆ Q(n) and A ∈ GL_n: 𝒬∘A = 𝒬′ ⟺ A·(𝒬′^⊥) = 𝒬^⊥.

*Proof.* (⟹) For C′ ∈ 𝒬′^⊥ and q ∈ 𝒬, Lemma 1.1(c) gives ⟨A·C′, q⟩ = ⟨C′, q∘A⟩ = 0. So A·𝒬′^⊥ ⊆ 𝒬^⊥, and the dimensions are equal. (⟸) (𝒬∘A)^⊥ = {C : A·C ∈ 𝒬^⊥} = A^{-1}·𝒬^⊥ = 𝒬′^⊥. Take annihilators. ∎

**Theorem 1.** For every field K, QFSI_K and SymMSI_K are polynomial-time many-one equivalent. A space of dimension m in Q(n) corresponds to a space of dimension n(n+1)/2 − m in S(n).

*Proof.*
- QFSI ≤ SymMSI: map (𝒬, 𝒬′) ↦ (𝒬^⊥, 𝒬′^⊥), computed by Gaussian elimination in the coordinates of Lemma 1.1(b). Correctness is Lemma 1.2.
- SymMSI ≤ QFSI: map (𝒮, 𝒮′) ↦ (𝒮^⊥, 𝒮′^⊥). Then (𝒮^⊥)^⊥ = 𝒮, so Lemma 1.2 applied to 𝒬 = 𝒮^⊥ gives the claim. ∎

*Remark.* In characteristic ≠ 2, Q(n) ≅ S(n) as GL_n-modules (q ↦ its symmetric representative), and QFSI is SymMSI directly, with the same dimension m. In characteristic 2 the two modules are not isomorphic. Q(n) contains the submodule of squares Σ λ_i x_i². S(n) contains the alternating matrices, whose quotient is the diagonal. So the annihilator step, and its change of dimension, cannot simply be dropped.

**Lemma 1.3 (tuples and spaces).** Let Q, Q′ be m-tuples of forms. Q is equivalent to Q′ under GL_n × GL_m if and only if span(Q) and span(Q′) have the same dimension and are isometric.

*Proof.* The tuple Q is the linear map ι_Q: K^m → Q(n), e_k ↦ Q_k. The action of C ∈ GL_m is precomposition with a transpose. Two linear maps from K^m with the same image differ by an automorphism of K^m: choose bases adapted to their kernels, which have equal dimension. Now apply this to ι_{Q∘A} and ι_{Q′}. ∎

## 2. TI-completeness (every field)

**Theorem 2.** For every field K, QME_K and QFSI_K are TI_K-complete. Here TI_K is the class of Grochow–Qiao, arXiv 1907.00309, Definition 3.1.

*Proof.*
- Hardness: 3-TI ≤ SymMSI is Grochow–Qiao Corollary 7.4. It is stated without a field restriction, and the convention of their Definition 3.1 makes such statements hold for every field. Then SymMSI ≤ QFSI by Theorem 1, and QFSI ≤ QME by taking bases (Lemma 1.3).
- Membership: QME ≤ QFSI by Lemma 1.3; the dimension check is linear algebra. Then QFSI ≤ SymMSI by Theorem 1, and SymMSI ∈ TI_K by Grochow–Qiao Corollary B. Their membership rests on Futorny–Grochow–Sergeichuk, quoted as their Theorem 10.3: a basis-explicit linear model with relations of arity ≤ 3. A symmetric matrix space is one arity-2 relation. ∎

In characteristic 2 the reduction QFSI → 3-TI has third dimension Θ(n²) whenever m = o(n²).

## 3. Constants (every field)

QSC_K: an instance is a quadratic map Q: K^n → K^m together with constants c_1, …, c_p ∈ K^m, with p part of the input. (Q, c) ~ (Q′, c′) if there are A, C with Q′ = C∘Q∘A and c′_k = C c_k for every k. These are the systems Q(y) = c_k, up to the substitution y = Ax and recombination by C.

PinSym_K, normalised form (PinnedSystemEquivalenceIsTensorIsomorphism, §1):
- An instance is a subspace 𝓕 ⊆ S(n) and marks M_1, …, M_d ∈ S(n), linearly independent modulo 𝓕.
- (𝓕, M) ~ (𝓕′, M′) if ∃ P ∈ GL_n with P·𝓕 = 𝓕′ and P·M_l − M′_l ∈ 𝓕′ for all l.
- That package's Theorem 2, proved in its §2 and §4, shows that this problem is ≡ 3-TI over every field. The odd block sizes force the common scalar to be a square in any characteristic.

**Theorem 3.** For every field K, QSC_K ≡ 3-TI under polynomial-time many-one reductions.

*Proof.* Hardness is the case p = 0 (Theorem 2). For membership:

*Step 1 (make Q full).*
- Let W_0 = span of the values of Q. Every equivalence has C W_0 = W′_0, since C carries values to values.
- Reject if dim W_0 ≠ dim W′_0.
- Let c̄_k be the image of c_k in W/W_0. Reject unless (c̄_k) and (c̄′_k) satisfy the same linear relations.
- Choose J ⊆ [p] with (c̄_j)_{j∈J} a basis of span(c̄_k). For k ∉ J write c_k = Σ_{j∈J} α_{kj} c_j + w_k with w_k ∈ W_0, and likewise with the same α for the primed side; reject if the α differ.
- Claim: (Q, c) ~ (Q′, c′) iff (Q_0, (w_k)_{k∉J}) ~ (Q′_0, (w′_k)_{k∉J}), where Q_0 is Q with codomain W_0.
  - (⟹) Restrict C to W_0.
  - (⟸) Define C on W = W_0 ⊕ span(c_j : j ∈ J) ⊕ R as follows: C_0 on W_0, c_j ↦ c′_j, and any isomorphism from R onto a complement R′ of the same dimension. Then C c_k = c′_k for all k, and C Q A = C_0 Q_0 A = Q′.
- So we may assume Q full. Keeping a maximal subfamily of constants that is linearly independent, and checking that the relations agree, we may also assume that the c_k (k ∈ I) are linearly independent.

*Step 2 (dualise).*
- For full Q, λ ↦ λ∘Q is an isomorphism W* → 𝒬 := span(Q). Each c ∈ W defines the functional f_c(λ∘Q) = λ(c) on 𝒬.
- By perfectness, choose s_c ∈ S(n) with ⟨s_c, φ⟩ = f_c(φ) for all φ ∈ 𝒬. It is unique modulo 𝒬^⊥.
- Output the normalised PinSym instance 𝓕 = 𝒬^⊥, M_k = s_{c_k} (k ∈ I). The marks are independent modulo 𝓕, because the c_k are independent, hence so are the f_{c_k}.
- Claim: (Q, c) ~ (Q′, c′) iff ∃ P ∈ GL_n with P·𝒬′^⊥ = 𝒬^⊥ and P·s′_k − s_k ∈ 𝒬^⊥ for all k. This is a PinSym equivalence from the primed instance to the unprimed one.

(⟹) Let Q′ = C∘Q∘A and c′ = Cc, and put P = A.
- 𝒬′ = {λ′∘C∘Q∘A} = 𝒬∘A, so P·𝒬′^⊥ = 𝒬^⊥ by Lemma 1.2.
- For φ = μ∘Q ∈ 𝒬, Lemma 1.1(c) gives ⟨A·s′_k, φ⟩ = ⟨s′_k, φ∘A⟩.
- Here φ∘A = (μ∘C^{-1})∘Q′, so ⟨s′_k, φ∘A⟩ = (μ∘C^{-1})(c′_k) = μ(c_k) = ⟨s_k, φ⟩.

(⟸) Suppose P is given.
- Lemma 1.2 gives 𝒬∘P = 𝒬′.
- For μ ∈ W* let Θ(μ) ∈ W′* be the unique μ′ with μ′∘Q′ = μ∘Q∘P. It exists because 𝒬∘P = 𝒬′, and it is unique because Q′ is full.
- Define C: W → W′ by μ′(Cw) = (Θ^{-1}μ′)(w).
- Then μ′(C Q(Px)) = (Θ^{-1}μ′)(Q(Px)) = μ′(Q′(x)) for all μ′, so C∘Q∘P = Q′.
- Constants: put μ = Θ^{-1}μ′. Then
  μ′(Cc_k) = μ(c_k) = ⟨s_k, μ∘Q⟩ = ⟨P·s′_k, μ∘Q⟩ = ⟨s′_k, μ∘Q∘P⟩ = ⟨s′_k, μ′∘Q′⟩ = μ′(c′_k).
  The third equality uses P·s′_k − s_k ∈ 𝒬^⊥. So Cc_k = c′_k.

*Step 3.* Apply the PinSym ≤ 3-TI reduction of the companion package (§2 gadget with odd block sizes, §4 proof) to the normalised instances. Its Step 3 restriction to the sum U_0 of column spaces is part of that reduction. ∎

## 4. 2-groups of Frattini class 2 (K = F_2)

Let G be a finite 2-group of Frattini class 2: there is a central N with N and G/N elementary abelian.
- Then Φ(G) = G² ≤ N. Indeed G/G² has exponent 2, so it is elementary abelian; hence [G, G] ≤ G² = Φ(G).
- So W := Φ(G) is central and elementary abelian, and V := G/Φ(G) is elementary abelian.

**Squaring map.** Sq_G: V → W, gΦ ↦ g², is well defined: (gz)² = g²z² = g² for z ∈ Φ.
- From hg = gh[h, g] one gets (gh)² = g²h²[h, g].
- So Sq_G(x + y) = Sq_G(x) + Sq_G(y) + [y, x], and Sq_G is a quadratic map whose polar form is the commutator map.
- It is full, because Φ = G² is generated by squares.

**Construction.** Given a quadratic map q: V → W over F_2, let β(x, y) = Σ_{i≤j} q_ij x_i y_j.
- β is bilinear with β(x, x) = q(x).
- G_q is the set V × W with (v, w)(v′, w′) = (v + v′, w + w′ + β(v, v′)).
- A bilinear map is a 2-cocycle, so G_q is a group. Its squaring map is (v, w)² = (0, β(v, v)) = (0, q(v)).
- If q is full, Φ(G_q) = W and G_q/Φ = V, so G_q has Frattini class 2 with Sq = q.

**Lemma 4.1.** Two central extensions 1 → W → E → V → 1, with W elementary abelian and both identifications fixed, are equivalent if Sq_E = Sq_{E′}.

*Proof.* Central extensions of V by W, with trivial action, form a group under Baer sum. The squaring map is additive for it: in the Baer sum, an element is a class of pairs (e, e′) over the same v; its square is (e², e′²), which is identified with e² + e′² ∈ W. Hence E − E′ has squaring map 0. A group in which every square is 1 is elementary abelian. Then W, a subspace, has a complement, so the difference extension splits and E ~ E′. ∎

**Theorem 4.**
- (a) Frattini-class-2 2-groups G, H are isomorphic if and only if Sq_G and Sq_H are equivalent quadratic maps.
- (b) Every full quadratic map over F_2 is Sq_G for some such G, namely G_q.
- (c) Consider the presentation model: generators a_1, …, a_n, central involutions z_1, …, z_m generating an elementary abelian N, and relations a_i² = z^{u_i}, [a_i, a_j] = z^{v_ij}. In this model, isomorphism of such groups is polynomial-time equivalent to QME_{F_2} restricted to full maps. Hence it is TI_{F_2}-complete.

*Proof.*
- (a) (⟹) An isomorphism ψ maps Φ(G) onto Φ(H). It induces additive, hence F_2-linear, maps A on V and C = ψ|_Φ, and ψ(g²) = ψ(g)² gives C∘Sq_G = Sq_H∘A. (⟸) Relabel V and W of the extension G along A and C. The result is a central extension of V_H by W_H with squaring map C∘Sq_G∘A^{-1} = Sq_H. By Lemma 4.1 it is equivalent to H, so G ≅ H.
- (b) is the construction above.
- (c) From the presentation:
  - The data (u_i, v_ij) is the quadratic map q_N: F_2^n → N with q_N(e_i) = u_i and polar v_ij. Every such data is realised, by G_{q_N}.
  - Compute W_0 = span{u_i, v_ij} = Φ(G).
  - Since (gz)² = g² for z ∈ N, Sq_G on V = G/Φ ≅ F_2^n ⊕ N/W_0 is q_N ⊕ 0, with codomain W_0. All of this is linear algebra.
  - Conversely, a full map is a presentation with N = W.
  - Full maps given by m independent coordinate forms are exactly QFSI instances given by bases. Theorem 2 then gives TI_{F_2}-completeness; the hardness chain ends in QFSI with bases. ∎

The matrix-group model would also need a pc-presentation from generating matrices; that is not claimed here.

## 5. Time bound over F_{2^f} (modulo Qiao–Zhang Thm 9.1)

**Theorem 5.** Let q = 2^f. Given quadratic maps Q, Q′: F_q^n → F_q^m and constants c, c′ ∈ (F_q^m)^p, one can decide (Q, c) ~ (Q′, c′) in time q^{O(n+m)} · poly(p). On YES it outputs one equivalence and generators of the group of self-equivalences of (Q, c). This assumes Qiao–Zhang Theorem 9.1 (the coset Iso(G, H) of two table groups of order N in time poly(N); opened, unrefereed).

*Proof.* Step 1 of Theorem 3 works verbatim over F_q, so assume Q full and the constants c_k (k ∈ I, |I| ≤ m) independent. Note that the F_2-span of the values equals their F_q-span, because Q(λv) = λ²Q(v) and squaring is onto F_q.

*Groups.*
- Choose β F_q-bilinear with β(v, v) = Q(v), namely the upper-triangular representative in an F_q-basis, and form G_Q as in §4.
- Fix a generator λ of F_q^× and set σ(v, w) = (λv, λ²w).
- σ is an automorphism: β(λv, λv′) = λ²β(v, v′). It has order q − 1.
- Let H = G_Q ⋊ ⟨σ⟩, of order q^{n+m}(q − 1). Its multiplication table has q^{O(n+m)} entries. Define H′ likewise, with the same λ.

*Marked isomorphisms.*
- Let ψ: H → H′ be an isomorphism with ψ(σ) = σ′ and ψ(0, c_k) = (0, c′_k).
- ψ maps the normal Sylow 2-subgroup G_Q onto G_{Q′}. It induces an additive A: V → V′ and C = ψ|_W, where W = Φ(G_Q) because Q is full.
- ψσ = σ′ψ gives A(λv) = λA(v) and C(λ²w) = λ²C(w).
- λ and λ² both generate F_q as an F_2-algebra (q − 1 is odd), so A and C are F_q-linear.
- Squaring gives C∘Q = Q′∘A, and the marks give Cc_k = c′_k.

*Conversely*, let (A, C) be an F_q-equivalence.
- γ(v, v′) := β′(Av, Av′) − Cβ(v, v′) is F_q-bilinear with γ(v, v) = Q′(Av) − CQ(v) = 0. So γ is alternating, and in characteristic 2 also symmetric.
- Put δ(v) = Σ_{i<j} γ(e_i, e_j) v_i v_j in an F_q-basis. Then δ(v + v′) − δ(v) − δ(v′) = γ(v, v′), and δ(λv) = λ²δ(v).
- Define ψ(v, w) = (Av, Cw + δ(v)) on G_Q, and ψ(σ) = σ′.
- ψ is multiplicative on G_Q: the cross terms are exactly γ.
- ψσ = σ′ψ, because δ(λv) = λ²δ(v).
- So ψ extends to H → H′ and satisfies the marks.

*Algorithm.*
- Run Qiao–Zhang 9.1 on H, H′ to get the coset Iso(H, H′) as a representative and permutation generators of Aut(H).
- Impose the marks σ ↦ σ′ and (0, c_k) ↦ (0, c′_k) with Zhang–Wang–Zhuang, arXiv 2611.18084, Lemma 2.6 (opened; elementary point-stabiliser computations). This takes time poly(|H|, m).
- Read off (A, C) from the representative.
- The map from marked self-isomorphisms to self-equivalences is a surjective homomorphism, by the converse above. So the images of the generators generate the self-equivalence group.

The input of size poly(n, m, p, f) is read once. ∎

For f = 1 take H = G_Q and omit σ; the time is poly(2^{n+m}).

## 6. Self-check and weak points

- Lemma 1.1(a) uses that representatives of the same *formal* form differ by an alternating (zero-diagonal, skew) matrix. Over F_2, "formal" and "as a function" agree for quadratic forms (§0), so no ambiguity arises.
- Theorem 2 imports two results of Grochow–Qiao and FGS (opened as statements): SymMSI hardness and membership for arbitrary fields. The rank arguments in their Prop. 7.3 are characteristic-free. Their symmetric variant (Cor. 7.4) replaces −A_iᵀ by A_iᵀ, which in characteristic 2 is the same.
- Theorem 4(a)(⟸) uses only Lemma 4.1. Its Baer-sum step was checked on pairs (e, e′) over the same v.
- Theorem 5 needs the marked isomorphism to send σ to σ′ exactly, not to a conjugate. The marks impose that; isomorphisms sending σ to a conjugate of σ′ differ from marked ones by an inner automorphism, so nothing is lost.
- Most likely to be questioned: novelty. Every step is short; the content is putting together GQ, GIQS and Qiao–Zhang in characteristic 2.
