# Proofs: slice-determinant value sets of three-tensors

Informal, not independently audited.

## 0. Setting and conventions
- F = F_q. Tensors are T ∈ F^n ⊗ F^n ⊗ F^n, given densely.
- g = (g1, g2, g3) ∈ GL_n(F)^3 acts by g·T = (g1 ⊗ g2 ⊗ g3)T. Write d(g) = (det g1, det g2, det g3) = (d1, d2, d3).
- T ≅ T′ means T′ = gT for some g ∈ GL_n^3. T ≅_SL T′ means the same with d(g) = (1,1,1).
- Aut T is the stabiliser of T in GL_n^3, and det Aut T = d(Aut T) ⊆ (F^*)^3.
- If T′ = g0 T, then T ≅_SL T′ ⟺ d(g0) ∈ det Aut T. Indeed the transporter set is g0·Aut T.
- Put γ = gcd(n, q−1) and P = (F^*)^n. Since F^* is cyclic of order q−1, P = (F^*)^γ and [F^* : P] = γ.

**Slices.** For ξ ∈ (F^n)^* the mode-1 slice is T_ξ = (ξ ⊗ 1 ⊗ 1)T ∈ F^n ⊗ F^n. We regard it as an n×n matrix in the standard bases. Mode-2 and mode-3 slices are defined in the same way.

**Definition (value sets).** Val_i(T) = { det M : M an invertible mode-i slice of T } ⊆ F^*. Let H_i(T) = { c ∈ F^* : c·Val_i(T) = Val_i(T) }. This is a subgroup, and H_i(T) = F^* if Val_i(T) = ∅.

## 1. Transformation law

**Lemma 1.**
- (a) For mode 1, Val_1(gT) = d2 d3 · Val_1(T). Mode 2 gives the factor d1d3 and mode 3 the factor d1d2.
- (b) Val_i(T) is a union of cosets of P, so P ⊆ H_i(T).
- (c) H_i(gT) = H_i(T).

*Proof.*
- (a) Compute (ξ ⊗ 1 ⊗ 1)(g1 ⊗ g2 ⊗ g3)T = (g2 ⊗ g3)(ξg1 ⊗ 1 ⊗ 1)T. As matrices, (gT)_ξ = g2 · T_{ξ g1} · g3^t, so det (gT)_ξ = d2 d3 det T_{ξ g1}. As ξ runs over (F^n)^* \ 0, so does ξg1.
- (b) T_{sξ} = s T_ξ, so det T_{sξ} = s^n det T_ξ.
- (c) Translation of a set by a scalar does not change its stabiliser. ∎

**Remark 1 (Val sees only the Kummer part).** By (b), if γ = 1 then Val_i(T) is either F^* or ∅ for every T. In general Val_i(T)/P ⊆ F^*/P ≅ Z/γ. So the readings below only ever give information modulo n-th powers.

This is the opposite of what algebraic covariants of degree < q can see: by Theorem M5 of TensorStructureQueriesSeeOnlyDeterminants they are blind to the Kummer part when γ > 1. Val escapes that theorem because the predicate "c ∈ Val_1(T)", namely ∃ξ: det T_ξ = c, is existential and not algebraic in T.

## 2. What the value sets read

For T′ ≅ T, write Val_i(T′) = c_i Val_i(T). By Lemma 1 the class c_i H_i ∈ F^*/H_i is well defined: if c Val = c′ Val then c/c′ ∈ H_i. Call ρ_i(T, T′) = c_i H_i the i-th reading.

Define the homomorphism ψ_T : (F^*)^3 → ∏_i F^*/H_i(T) by ψ_T(d) = (d2d3 H1, d1d3 H2, d1d2 H3). Let D(T) = ker ψ_T.

**Lemma 2.**
- (a) If T′ = g0 T then (ρ_1, ρ_2, ρ_3) = ψ_T(d(g0)).
- (b) det Aut T ⊆ D(T).
- (c) The readings determine exactly the coset d(g0)·D(T), and nothing finer. If d, d′ ∈ (F^*)^3 satisfy d′ ∈ d·D(T), then the diagonal transporters with these determinant triples give targets with identical readings.

*Proof.*
- (a) This is Lemma 1(a).
- (b) Apply (a) with T′ = T and g0 ∈ Aut T.
- (c) The readings are a function of ψ_T(d(g0)), which depends only on the coset modulo D(T). Conversely, two determinant triples in one coset have the same ψ_T. ∎

**Theorem A (Val-faithful tensors).** Call T Val-faithful if det Aut T = D(T).
- (i) If T is Val-faithful, then for every T′: T ≅_SL T′ ⟺ [T ≅ T′ and Val_i(T′) = Val_i(T) for i = 1, 2, 3].
- (ii) If T is not Val-faithful, there is T′ ≅ T with Val_i(T′) = Val_i(T) for all i and T ≇_SL T′. Such a T′ is obtained by a diagonal transporter.

*Proof.*
- (i), direction ⇒: take g with d(g) = (1,1,1). Then ψ_T(d(g)) is trivial.
- (i), direction ⇐: let T′ = g0 T. The equalities Val_i(T′) = Val_i(T) say that the readings are trivial, so d(g0) ∈ D(T) = det Aut T. Pick a ∈ Aut T with d(a) = d(g0). Then g = g0 a^{-1} has g T = T′ and d(g) = (1,1,1).
- (ii) Pick d ∈ D(T) \ det Aut T and let g0 = (diag(d1,1,…,1), diag(d2,1,…), diag(d3,1,…)). By Lemma 2(a) the readings are trivial, and d(g0) ∉ det Aut T. ∎

**Algorithmic reading.** Suppose C is a class of Val-faithful tensors on which the predicate Val_i(T′) = Val_i(T) is decidable in polynomial time (under the promise T ≅ T′). Then TI_SL restricted to pairs with T ∈ C reduces to one TI query. Without computability, Theorem A is only a structural statement: deciding c ∈ Val_1(T) is an existential question of degree n in n variables. Its complexity for general T is not settled here.

## 3. Instance: isotopes of unital associative algebras
This section re-derives prior results as an instance of Theorem A; credit is given in the README.
- Let R be a unital associative F-algebra of dimension n with multiplication tensor m_R. View a bilinear map μ: U × V → W as a tensor in U^* ⊗ V^* ⊗ W.
- A bimap transformation μ ↦ γ∘μ∘(α^{-1} × β^{-1}) is the tensor action of (α^{-t}, β^{-t}, γ) with determinant triple (1/det α, 1/det β, det γ). The mode-1 slices at u are the maps μ(u, ·).
- Write N_L = {det L_a : a ∈ R^×}, N_R = {det R_b : b ∈ R^×} and Δ = det Aut_alg(R).
- For a ∈ R, L_a is invertible iff a is a unit (finite dimension). Hence Val_1(m_R) = N_L and Val_2(m_R) = N_R. Both are subgroups containing P (take a = s·1), so H_1 = N_L and H_2 = N_R.

**Autotopies.** Suppose γ(xy) = α(x)β(y) for all x, y. Put a = α(1) and b = β(1).
- y = 1 gives γ = R_b α, and x = 1 gives γ = L_a β. Since γ is invertible, so are L_a and R_b, and therefore a and b are units.
- Put φ = L_a^{-1} α. Then β = L_a^{-1}γ = L_a^{-1}R_b α = R_b φ.
- Also γ(xy) = aφ(x)·φ(y)b and γ(xy) = R_b α(xy) = aφ(xy)b, so φ is multiplicative. Moreover φ(1) = a^{-1}a = 1.
- So every autotopy is (L_aφ, R_bφ, L_aR_bφ) with φ ∈ Aut_alg R, and conversely every such triple is an autotopy.
- With x = det L_a, y = det R_b and δ = det φ, its tensor determinant triple is (1/(xδ), 1/(yδ), xyδ).

**Proposition 3.**
- det Aut(m_R) = { d : d2d3 ∈ N_L, d1d3 ∈ N_R, d1d2d3 ∈ Δ }.
- In particular, if Δ = F^* then m_R is Val-faithful, and so is every tensor in its orbit, since D and det Aut are orbit invariants.

*Proof.*
- For the triple above, d2d3 = x, d1d3 = y and d1d2d3 = 1/δ.
- Conversely, given d with those three memberships, put x = d2d3, y = d1d3 and δ = 1/(d1d2d3). Choose a, b, φ with these determinants. Then 1/(xδ) = d1, 1/(yδ) = d2 and xyδ = d3.
- If Δ = F^*, the last condition is vacuous. Then det Aut ⊇ {d2d3 ∈ H1, d1d3 ∈ H2} ⊇ D(T) ⊇ det Aut by Lemma 2(b), so all three are equal. ∎

**Remarks on this instance.**
- For an isotope T = (A, B, C)·m_R, Val_1(T) is the coset (det of any one invertible mode-1 slice)·N_L.
- N_L and N_R are computable from composition multiplicities. So Theorem A gives one TI query whenever Δ = F^* is known on the class.
- When Δ ≠ F^*, the part of the charge that Val cannot see is F^*/Δ. This is exactly the "prescribed algebra determinant" coordinate of the earlier calibration.

## 4. Generic tensors: the value sets are full

**Theorem B.** Let T be uniform in F^n ⊗ F^n ⊗ F^n and let β_n = ∏_{i=1}^n (1 − q^{-i}). Then

  Pr[ Val_i(T) ≠ F^* for some i ] ≤ 3γ² / (β_n q^{n−1}) ≤ 10.4 γ² q^{1−n}.

On the complementary event, H_i(T) = F^* for all i, D(T) = (F^*)^3, and every reading ρ_i(T, T′) is trivial for every T′ ≅ T.

*Proof.*
1. **Setup.** Fix mode 1. Fix one representative ξ_ℓ for each of the N = (q^n − 1)/(q − 1) ≥ q^{n−1} lines ℓ in (F^n)^*.
2. **Membership is well defined.** For a coset C of P, membership of det T_{ξ_ℓ} in C does not depend on the representative, by Lemma 1(b). Let Y_C = Σ_ℓ 1[det T_{ξ_ℓ} ∈ C]. Then Val_1(T) = F^* iff Y_C > 0 for all γ cosets C.
3. **Uniformity.** The map T ↦ T_ξ is linear and surjective onto the n×n matrices, so T_ξ is uniform. A uniform matrix is invertible with probability β_n, and given invertibility its determinant is uniform on F^*, since det: GL_n → F^* is a surjective homomorphism. So p := Pr[det T_ξ ∈ C] = β_n |C|/(q−1) = β_n/γ.
4. **Pairwise independence.** For ℓ ≠ ℓ′ the vectors ξ_ℓ, ξ_{ℓ′} are linearly independent. Then T ↦ (T_{ξ_ℓ}, T_{ξ_{ℓ′}}) is linear and surjective onto pairs of matrices: complete ξ_ℓ, ξ_{ℓ′} to a dual basis, and the slices at a dual basis are independent coordinates of T. So the indicators are pairwise independent, and Var Y_C = N p(1−p) ≤ Np.
5. **Chebyshev.** Pr[Y_C = 0] ≤ Var Y_C/(E Y_C)² ≤ 1/(Np) ≤ γ/(β_n q^{n−1}).
6. **Union bound.** Take the union over the γ cosets and the 3 modes. Finally β_n ≥ ∏_{i≥1}(1 − 2^{-i}) > 0.288, which gives the constant 10.4.
7. **Consequences.** The last sentence of the statement follows from H_i = F^* and Lemma 2. ∎

**Corollary C (what slice-determinant reading can decide).** Call T Val-full if Val_i(T) = F^* for all i. This holds for all but a 10.4γ²q^{1−n} fraction of tensors.
- On a Val-full T, the Val test of Theorem A is correct on the orbit of T iff det Aut T = (F^*)^3.
- When det Aut T = (F^*)^3, every isomorphic pair is SL-isomorphic, and TI_SL coincides with TI on that orbit without any reading.

So on almost every orbit, slice-determinant readings decide TI_SL exactly where they are not needed. *Proof:* D(T) = (F^*)^3, and apply Theorem A. ∎

**Remark (scope).**
- Theorem B and Corollary C concern the full value sets. They do not cover *pointed* readings, i.e. determinants at slices selected by a covariant rule from T. Those fall under the model of covariant mark queries (CovariantMarkQueriesForTensorSearch).
- Earlier packages in this series argue that generic tensors carry no polynomial-size covariant point data, so no such rule is known on the generic core either.
- Corollary C is a statement about this one reading. It is not a lower bound against all reductions.
