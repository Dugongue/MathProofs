# Proofs

## Notation

B: F^m × F^n → F^p is bilinear, with B(u,v)_k = uᵀ B_k v for k = 1,…,p. The two groups/algebras are

- G_B = {(A,D) ∈ GL_m × GL_n : B(Au, Dv) = B(u,v)};
- Adj(B) = {(X,Y) ∈ M_m × M_n : B(Xu, v) = B(u, Yv) for all u, v} = {(X,Y) : Xᵀ B_k = B_k Y for all k}.

## 1. Adj(B) is a unital algebra; G_B ≅ Adj(B)^×

**Adj(B) is a unital algebra.** It is a linear subspace containing (I, I). It is closed under (X₁,Y₁)(X₂,Y₂) := (X₁X₂, Y₂Y₁), because

  B(X₁X₂u, v) = B(X₂u, Y₁v) = B(u, Y₂Y₁v).

So Adj(B) is a unital subalgebra of M_m × M_nᵒᵖ.

**Units.** An element of Adj(B) is a unit of Adj(B) iff both coordinates are invertible. If X and Y are invertible, the inverse of (X,Y) in the finite-dimensional algebra M_m × M_nᵒᵖ is a polynomial in (X,Y), by Cayley–Hamilton applied to the left-multiplication operator. Since Adj(B) is a unital subalgebra, that inverse lies in Adj(B).

**The isomorphism.** Let Φ(A,D) = (A, D⁻¹).
- *Into Adj(B)^×.* Substituting v = D⁻¹v′ shows that B(Au, Dv) = B(u,v) for all u,v iff B(Au, v′) = B(u, D⁻¹v′) for all u,v′. So Φ maps G_B into Adj(B)^×.
- *Bijective.* Φ is a bijection onto Adj(B)^×, with inverse (X,Y) ↦ (X, Y⁻¹).
- *Homomorphism.* Φ(A₁,D₁)Φ(A₂,D₂) = (A₁A₂, D₂⁻¹D₁⁻¹) = (A₁A₂, (D₁D₂)⁻¹) = Φ(A₁A₂, D₁D₂). ∎

## 2. Triviality criterion

Let 𝒜 be a finite-dimensional unital algebra over F_q with Jacobson radical J. We show that 𝒜^× = 1 iff q = 2 and 𝒜 ≅ F_2^r.

**(⇒)** Suppose 𝒜^× = 1.
- **q = 2.** The scalars F_q^×·1 ⊆ 𝒜^×, so q = 2.
- **J = 0.** 1 + J ⊆ 𝒜^×, and |1 + J| = |J|, so J = 0.
- **𝒜 ≅ F_2^r.** Now 𝒜 is semisimple, 𝒜 ≅ ∏ M_{n_i}(F_{2^{e_i}}) by Wedderburn (finite division rings are fields). Its unit group is ∏ GL_{n_i}(F_{2^{e_i}}), which is trivial only if every n_i = e_i = 1.

**(⇐)** F_2^r has unit group {1}. ∎

Apply this to 𝒜 = Adj(B) and use §1. This gives Result 2.

## 3. Orthogonal-sum form of the criterion

**(⇒)** Let Adj(B) ≅ F_2^r, with primitive orthogonal idempotents e_i = (X_i, Y_i) summing to 1.

- **Idempotent conditions.** In 𝒜, e_i e_j = (X_iX_j, Y_jY_i). So X_i² = X_i, Y_i² = Y_i, and X_iX_j = 0 = Y_jY_i for i ≠ j. Also Σ X_i = I and Σ Y_i = I.
- **Decomposition.** Put U_i = X_i F^m and V_i = Y_i F^n. Then F^m = ⊕U_i and F^n = ⊕V_i.
- **Orthogonality.** For i ≠ j: B(X_iu, Y_jv) = B(u, Y_iY_jv). Since F_2^r is commutative, Y_iY_j corresponds to e_j e_i = 0, so this vanishes. Hence B = ⊥ B_i with B_i = B|_{U_i×V_i}.
- **Pieces.** e_i 𝒜 e_i ≅ Adj(B_i), since an adjoint pair of B_i extended by zero is an adjoint pair of B. Here e_i 𝒜 e_i = F_2 e_i.
- **Cross terms.** e_i 𝒜 e_j = 0 for i ≠ j.

**(⇐)** Let B = ⊥ B_i with Adj(B_i) = F_2 and no nonzero element in any e_i 𝒜 e_j (i ≠ j). Here e_i = (P_i, Q_i) are the coordinate projections.
- **e_i ∈ 𝒜.** B(P_iu, v) = B(u_i, v_i) = B(u, Q_iv).
- **Peirce decomposition.** 𝒜 = ⊕_{i,j} e_i𝒜e_j = ⊕_i F_2 e_i ≅ F_2^r. ∎

**Example: the off-diagonal condition is needed.** Take B(u,v) = u₁v on F_2² × F_2. It splits as (uv on ⟨e₁⟩ × F_2) ⊥ (zero form on ⟨e₂⟩ × 0). But X = [[0,0],[1,0]], Y = 0 is a nonzero nilpotent adjoint pair from the first summand to the second. So Adj(B) is not Boolean. Indeed A = [[1,0],[1,1]], D = 1 lies in G_B.

## 4. Polynomial-time decision

1. **Compute a basis of Adj(B).** Solve the homogeneous linear system Xᵀ B_k = B_k Y (k ≤ p). It has m² + n² unknowns and p·m·n equations.
2. **Test the Boolean property.** Adj(B) is Boolean (≅ F_2^r) iff q = 2, the basis elements b_i commute pairwise, and b_i² = b_i for all i.
   - *Sufficiency.* Over F_2, with commutativity, (Σ c_i b_i)² = Σ c_i b_i² + Σ_{i<j} c_ic_j·2b_ib_j = Σ c_i b_i. So every element is idempotent, and a finite Boolean ring is ≅ F_2^r.
   - *Necessity.* Clear.

Cost: poly(m, n, p) field operations. Combined with §1–2, this decides G_B = 1. ∎

## 5. Order

**Formula.** |Adj^×| = |1 + J|·|(Adj/J)^×| = q^{dim J}·∏|GL_{n_i}(F_{q^{e_i}})|. For the first factor, a ∈ Adj is a unit iff its image in Adj/J is a unit, so Adj^× → (Adj/J)^× is surjective with kernel 1 + J.

**Computation.**
- J is computable deterministically in polynomial time over finite fields (Rónyai's radical algorithm; Cohen–Ivanyos–Wales). Not re-opened; standard.
- The Wedderburn decomposition of Adj/J needs polynomial factoring over F_q. This is randomised polynomial time, and deterministic poly(p, log q, dim) time.

## 6. Edge case

**The counterexample.** If B ≡ 0 and m = n = 1 over F_2, then G_B = GL_1(F_2)² = 1, although B is degenerate.

**Where the cited argument needs an extra hypothesis.** BilinearSystemsWithoutUniqueSolutions §1 builds (1+N, 1) ∈ G_B with N(F^m) ⊆ rad_L and N(rad_L) = 0. A nonzero such N exists iff 0 ≠ rad_L ≠ F^m.

**The remaining cases.** If rad_L = F^m, then B ≡ 0 and G_B = GL_m × GL_n. Over F_2 this is trivial iff m, n ≤ 1. So the only degenerate form over F_2 with G_B = 1 is the zero form with m = n = 1 (any p). Its B-systems are constant equations 0 = c. The parsimony statements of that package are unaffected. ∎
