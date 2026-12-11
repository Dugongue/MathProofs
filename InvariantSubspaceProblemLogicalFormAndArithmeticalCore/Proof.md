# Proofs

H is a complex Hilbert space. "Invariant subspace" means a closed subspace M with TM ⊆ M, and it is nontrivial if {0} ≠ M ≠ H. Ball is the closed unit ball, (e_i) the standard basis of ℓ², B₁ the contractions. SOT* is the topology of T ↦ (Tx, T*x) pointwise in norm. On B₁ it is Polish, and T ↦ T* is an SOT*-homeomorphism of B₁.

## 1. Logical form

**Lemma 1.1.** T ∈ B(H) has a nontrivial invariant subspace iff there are x, y ∈ H ∖ {0} with ⟨Tⁿx, y⟩ = 0 for all n ≥ 0.

*Proof.* (⇐) M = closed span{Tⁿx : n ≥ 0} is closed and invariant, contains x ≠ 0, and is orthogonal to y ≠ 0, so M ≠ H. (⇒) Take x ∈ M ∖ {0} and y ∈ M^⊥ ∖ {0}. ∎

**Lemma 1.2.** If H is not separable, every T ∈ B(H) has a nontrivial invariant subspace.

*Proof.* For x ≠ 0, the closed span of {Tⁿx} is separable, hence ≠ H, and it is invariant and nonzero. ∎

**Theorem 1.** (a) ISP for all separable infinite-dimensional H is equivalent to ISP on ℓ². (b) Code T ∈ B(ℓ²) by its matrix (t_{ij}) = (⟨Te_j, e_i⟩) together with a norm bound, and code vectors by their coordinate sequences. Then NonTrans(T) := "T has a nontrivial invariant subspace" is Σ¹₁ in the code of T, and ISP is the Π¹₂ sentence ∀T (code valid → NonTrans(T)). (c) ISP is absolute between V and L and between V and any forcing extension.

*Proof.* (a) Any two separable infinite-dimensional Hilbert spaces are unitarily isomorphic, and a unitary U carries Lat(T) bijectively onto Lat(UTU*). (b) "The matrix defines an operator of norm ≤ k" says that all finite truncations have norm ≤ k, which is arithmetical in the code. For valid codes, ⟨Tⁿx, y⟩ is an arithmetically definable function of the codes of T, x and y: it is a limit of finite truncation sums, convergent because ‖T‖ is bounded and x, y ∈ ℓ². So by Lemma 1.1, NonTrans(T) ⇔ ∃(x, y) ∈ ℓ² × ℓ² [x ≠ 0 ∧ y ≠ 0 ∧ ∀n ⟨Tⁿx, y⟩ = 0]. That is ∃(real) [arithmetical], i.e. Σ¹₁. (c) Shoenfield's absoluteness theorem applies to every Σ¹₂ and Π¹₂ sentence. ∎

So the statement in the pasted list ("Π¹₂ as written") is right as a syntactic bound. Lemma 1.2 shows that separability is not a restriction: the non-separable case is trivial.

## 2. The finite-dimensional or finite-codimensional core

**Lemma 2.1.** Let dim H = ∞. T has a nontrivial invariant subspace of finite dimension or finite codimension iff σ_p(T) ≠ ∅ or σ_p(T*) ≠ ∅.

*Proof.* A nonzero finite-dimensional invariant M contains an eigenvector of T|_M, because ℂ is algebraically closed. A proper invariant M of finite codimension has nonzero finite-dimensional M^⊥ invariant under T*, so T* has an eigenvector. Conversely, Tx = λx with x ≠ 0 gives the nontrivial invariant line ℂx. T*y = μy with y ≠ 0 gives y^⊥, which is T-invariant of codimension 1. ∎

**Theorem 2.** E = {T ∈ B₁ : σ_p(T) ≠ ∅} is F_σ in (B₁, SOT*). Hence E ∪ {T : σ_p(T*) ≠ ∅} is F_σ. Effectively: for codes of operators the property is Σ⁰₂, uniformly.

*Proof.* For j, m ≥ 1 let Z_{j,m} = {(T, λ, x) ∈ B₁ × D̄ × Ball : Tx = λx, |⟨x, e_j⟩| ≥ 1/m}, with Ball in the weak topology (compact metrizable). Then σ_p(T) ≠ ∅ iff (T, λ, x) ∈ Z_{j,m} for some j, m, λ, x, because a nonzero x has some coordinate ≠ 0, and after scaling we may take ‖x‖ ≤ 1. Eigenvalues of a contraction lie in D̄.

Z_{j,m} is closed. Suppose (T_k, λ_k, x_k) → (T, λ, x) with T_k → T in SOT*, λ_k → λ, and x_k ⇀ x. For each i,
⟨T_k x_k − λ_k x_k, e_i⟩ = ⟨x_k, T_k* e_i⟩ − λ_k⟨x_k, e_i⟩ → ⟨x, T* e_i⟩ − λ⟨x, e_i⟩ = ⟨Tx − λx, e_i⟩,
because T_k* e_i → T* e_i in norm and x_k ⇀ x boundedly. So Tx = λx. Also |⟨x, e_j⟩| = lim |⟨x_k, e_j⟩| ≥ 1/m.

The projection of a closed set along the compact metrizable factor D̄ × Ball is closed. So E = ⋃_{j,m} π(Z_{j,m}) is F_σ. For the T* part, compose with the homeomorphism T ↦ T*.

Effective form. Use codes that present each T*e_i as a point of ℓ² with a modulus of convergence, uniformly in i. These are the usual codes for computable operators, and they cover the weighted shifts of §3. For a fixed such code of T, the set of (λ, x) in the effectively compact space D̄ × (Ball, weak) satisfying "⟨Tx − λx, e_i⟩ = 0 for all i, and |x_j| ≥ 1/m" is a Π⁰₁ class relative to the code. The functions x ↦ ⟨x, T*e_i⟩ are uniformly computable from the code on (Ball, weak) up to the norm approximation of T*e_i, since only finitely many coordinates of T*e_i matter up to any ε for x ∈ Ball. Nonemptiness of a Π⁰₁ class in an effectively compact space is Π⁰₁ (König's lemma). So σ_p(T) ≠ ∅ is ∃j, m [Π⁰₁], i.e. Σ⁰₂. ∎

## 3. Sharpness: Σ⁰₂-completeness

Identify ℓ²(ℤ) with ℓ² computably. For a bounded weight sequence w = (w_k)_{k∈ℤ} with w_k > 0, let W_w e_k = w_k e_{k+1}.

**Lemma 3.1.** Let w_k = 1 for k < 0 and w_k ∈ {½, 1} for k ≥ 0, and put Π_k = ∏_{0≤j<k} w_j. Then:
(a) σ_p(W_w*) = ∅;
(b) σ_p(W_w) ≠ ∅ iff limsup_k Π_k^{1/k} < 1;
(c) if w_k = ½ for all large k, then σ_p(W_w) ⊇ {½ < |λ| < 1}.

*Proof.* (b) W_w x = λx means λx_{k+1} = w_k x_k for all k. λ = 0 forces x = 0, since all w_k ≠ 0. For λ ≠ 0 and x₀ ≠ 0 (if x₀ = 0 then x = 0): x_k = x₀Π_k/λ^k for k > 0, and x_{−m} = x₀λ^m for m > 0. The negative side is square-summable iff |λ| < 1. The positive side needs Σ_k Π_k²|λ|^{−2k} < ∞, which requires Π_k/|λ|^k → 0. If limsup Π_k^{1/k} = 1, then for every |λ| < 1 there are infinitely many k with Π_k^{1/k} > |λ|, i.e. Π_k/|λ|^k > 1, so no eigenvector exists. If limsup Π_k^{1/k} = ρ < 1, any λ with ρ < |λ| < 1 works, by the root test. (c) is the case ρ = ½. (a) W_w* e_{k+1} = w_k e_k, so W_w* y = μy means w_k y_{k+1} = μ y_k. μ = 0 forces y = 0. For μ ≠ 0: y_{−m} = y₀μ^{−m}, which needs |μ| > 1, and y_k = y₀μ^k/Π_k with |y_k| ≥ |y₀||μ|^k, since Π_k ≤ 1. Both sides square-summable forces y₀ = 0. ∎

**Theorem 3.** There is a uniformly computable sequence of contractions T_e = W_{w(e)} with: T_e has a nontrivial invariant subspace of finite dimension or finite codimension ⇔ W_e (the e-th r.e. set) is finite. Hence, by Theorem 2, this property is Σ⁰₂-complete on codes of computable operators. Every T_e has the nontrivial invariant subspace closed span{e_k : k ≥ 0}.

*Proof.* Define w(e)_k for k ≥ 0 by a computable schedule. Keep a counter s (stretches served so far, initially 0) and fill positions in order. At a position k that is not inside a stretch, run the enumeration of W_e for k steps. If more than s elements have appeared, open a stretch: set w_j = 1 for k ≤ j < k + L with L = (s+1)·(k+1), then increase s. Otherwise set w_k = ½. This is computable uniformly in e.

If W_e is finite, only finitely many stretches open, so w_k = ½ eventually and σ_p(T_e) ≠ ∅ by Lemma 3.1(c).

If W_e is infinite, infinitely many stretches open. Let a stretch opened at k end at k′ = k + L, during the (s+1)-st opening. Among positions < k′ at most k carry weight ½. So Π_{k′} ≥ 2^{−k} and k′ ≥ (s+2)k, which gives Π_{k′}^{1/k′} ≥ 2^{−1/(s+2)} → 1. So limsup Π_k^{1/k} = 1 and σ_p(T_e) = ∅ by Lemma 3.1(b). σ_p(T_e*) = ∅ always, by Lemma 3.1(a).

By Lemma 2.1, the property holds iff W_e is finite. Fin is Σ⁰₂-complete, and the upper bound is Theorem 2. The subspace spanned by e_k, k ≥ 0, is invariant under a forward shift, and it is neither {0} nor everything. ∎

## 4. The compactness barrier

**Lemma 4.1.** Let H be separable and infinite-dimensional and S ∈ B(H). Then (x, y) ↦ ⟨Sx, y⟩ is sequentially continuous on Ball × Ball, both factors weak, iff S is compact.

*Proof.* If S is compact and x_k ⇀ x, y_k ⇀ y in Ball, then Sx_k → Sx in norm, and ⟨Sx_k, y_k⟩ − ⟨Sx, y⟩ = ⟨Sx_k − Sx, y_k⟩ + ⟨Sx, y_k − y⟩ → 0. If S is not compact, there are x_k ⇀ 0 in Ball with ‖Sx_k‖ ≥ δ > 0. (The image of Ball is not relatively compact, and on bounded sets compactness of S is equivalent to mapping weakly null sequences to norm null ones.) Put y_k = Sx_k/‖S‖. Passing to a subsequence, y_k ⇀ y. Then ⟨Sx_k, y_k⟩ = ‖Sx_k‖²/‖S‖ ≥ δ²/‖S‖, while ⟨S0, y⟩ = 0. ∎

**Proposition 4.2.** For every T on infinite-dimensional H and every N, there are unit vectors x, y with ⟨T^k x, y⟩ = 0 for 0 ≤ k ≤ N.

*Proof.* Take any unit x and a unit y orthogonal to the at most (N+1)-dimensional span of x, Tx, …, T^N x. ∎

**Theorem 4 (barrier).** The argument of Theorem 2 has three ingredients: a witness in the weakly compact Ball, nonvanishing expressed through finitely many weakly continuous coordinates, and constraints that are weakly closed. Apply it to the witness of Lemma 1.1, or to the variant x, y with ⟨Tⁿx, y⟩ = 0 for n ≥ n₀ (using the invariant subspace closed span{Tⁿx : n ≥ n₀}). The constraint set is weakly sequentially closed for all choices of operator data iff each Tⁿ with n ≥ n₀ is compact, i.e. iff T^{n₀} is compact (or T is compact, if n₀ = 0, which forces dim H < ∞ because I = T⁰). In that case ISP holds already (Aronszajn–Smith for compact T; Bernstein–Robinson for polynomially compact T, which covers T^{n₀} compact). Moreover, the finite truncations of the witness carry no information, by Proposition 4.2.

*Proof.* The constraint ⟨Tⁿx, y⟩ = 0 is a level set of the bilinear form of S = Tⁿ. By Lemma 4.1 this form is weakly sequentially continuous iff S is compact, and a non-compact S yields sequences along which the constraint holds while the limit pair violates it or degenerates. If T^{n₀} is compact, so is every higher power. ∎

This is the precise sense in which "weak compactness reduces ISP" fails. Weak compactness handles exactly the finite-dimensional or finite-codimensional core (Theorems 2–3) and the power-compact operators. Beyond that, the witness (x, y) is irreducibly an element of a non-compact Polish space. Whether NonTrans is nevertheless Borel (Open question 1) is not settled by this barrier, which only rules out the compactness route.
