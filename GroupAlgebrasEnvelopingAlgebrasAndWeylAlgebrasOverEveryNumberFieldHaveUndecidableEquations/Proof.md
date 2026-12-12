# Group algebras, enveloping algebras and Weyl algebras over every number field have undecidable equations: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field. Algebras are associative and unital, but not necessarily finite-dimensional. D(A) is the Diophantine problem with constants from A: finite systems of non-commutative polynomial equations. D_cf(A) allows only integer coefficients. For a commutative polynomial P, "P over A" means P read as a non-commutative polynomial with a fixed order of the factors in each monomial.

Inputs.

- **(★)** ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). So H10(Γ) is Σ⁰₁-complete for every number field Γ.
- **(RW)** ManinConjectureHoldsOverEveryNumberField, Lemma 1.1. For every number field Γ there is a system χ_Γ(x; U) with integer coefficients such that, for x ∈ Γ, x ∈ ℤ ⟺ ∃U ∈ Γ^N χ_Γ(x, U) = 0, and each integer has a witness U ∈ ℚ^N.
- **(Ret)** ManinThresholdCompanions/NoncommutativeRings, Lemma 2.1. If σ: S → R and π: R → S are ring homomorphisms with πσ = id, then D(S) ≤_m D(R): keep the equations and replace each constant w by σ(w).
- **(DF)** The same file, Theorem 1.2. If R is directly finite (ab = 1 ⇒ ba = 1), then BL(R) ≡_m D(R).
- **(PF)** PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy. ℤ has a constant-free existential definition with integer coefficients in every number field.

## 1. A general criterion

**Lemma 1.1 (central detection).** Let A be a ℚ-algebra and X ⊆ A a subset that is positive-existentially definable with constants and contains ℚ·1. Let σ: A → B be a ring homomorphism such that σ(X) lies in a commutative subring C of B, and let τ: C → Γ be a ring homomorphism onto or into a number field Γ. Then H10(ℤ) ≤_m D(A). If X is definable without constants, H10(ℤ) ≤_m D_cf(A).

*Proof.* Given P ∈ ℤ[x_1, …, x_r], output the system over A

  P(x) = 0,  χ_Γ(x_j, U_j) = 0 (j ≤ r),  every x_j and every entry of U_j in X.

If P has a root z ∈ ℤ^r, take x_j = z_j and rational witnesses U_j from (RW). These are elements of ℚ·1 ⊆ X, they commute, and every equation has integer coefficients, so the system holds in A. Conversely, apply τσ to a solution. The images lie in Γ, where the non-commutative evaluation equals the commutative one. So χ_Γ(τσ x_j, τσ U_j) = 0, hence τσ x_j ∈ ℤ, and P(τσ x) = τσ P(x) = 0. ∎

## 2. Augmented algebras: group algebras and enveloping algebras

**Theorem 2.1.** Let A be a K-algebra with an augmentation, that is, a K-algebra homomorphism ε: A → K. Then D(K) ≤_m D(A) and H10(ℤ) ≤_m D_cf(A). So D(A) and D_cf(A) are Σ⁰₁-hard, and Σ⁰₁-complete when A is computably presented.

*Proof.* The structure map σ: K → A and ε satisfy εσ = id. Apply (Ret), and (★) for K. For D_cf, apply Lemma 1.1 with X = A, σ = ε, C = Γ = K. ∎

**Corollary 2.2.** For every number field K:
(a) D(K[G]) is Σ⁰₁-hard for every group G, and Σ⁰₁-complete when G has solvable word problem. So does D_cf(K[G]).
(b) D(U(g)) is Σ⁰₁-complete for every Lie algebra g over K of countable dimension with computable bracket. This includes infinite-dimensional g, Kac–Moody algebras, and the Witt and Virasoro algebras.
(c) The same holds for free algebras K⟨X⟩, polynomial rings, every Hopf algebra over K (counit), the quantised enveloping algebras U_q(g) with q ∈ K^×, and the path algebra of any finite quiver.
(d) BL(K[G]) is Σ⁰₁-hard for every group G, and BL(U(g)) is Σ⁰₁-hard for every Lie algebra g.

*Proof.* (a)–(c): each has an augmentation. For K[G] it is g ↦ 1; for U(g) it is g ↦ 0; for Hopf algebras it is the counit; for a path algebra it is e_v ↦ 1, other idempotents and arrows ↦ 0, for a fixed vertex v. (d): K[G] is directly finite in characteristic 0 (Kaplansky; quoted, not reread). U(g) is a domain, hence directly finite. Apply (DF). ∎

**Relation to the literature.** Kharlampovich–Myasnikov (Equations in algebras, arXiv 1606.03617) proved D(k[G]) undecidable for many torsion-free G and every field k, by reduction to polynomial rings. They conjecture it for every torsion-free G. NoncommutativeRings, Theorem 2.3(a), already observed D(k) ≤ D(k[G]) for every G and k. With (★), the conclusion "undecidable" now holds for every group G, torsion allowed, over every number field. Their conjecture asks for every field, which is untouched for fields like ℂ.

## 3. Finite-dimensional representations and finitely generated centres

**Theorem 3.1.** Let A be a finitely generated K-algebra that has a nonzero finite-dimensional representation over some field of characteristic 0. Then H10(ℤ) ≤_m D(A).

*Proof.* Let a_1, …, a_g generate A and n be the dimension. The representation variety Rep_n(A) ⊆ M_n^g is cut out over K by the relations of A. By the Hilbert basis theorem, finitely many relations suffice. Since it has a point over a field of characteristic 0, it has a point over K̄, hence over a number field L. This gives a K-algebra map ρ: A → M_n(L) with ρ(1) = 1.

B := ρ(A) is a nonzero K-subalgebra of M_n(L), finite-dimensional over K. B/rad(B) is semisimple and nonzero, so it has a simple factor S. The composite σ: A → S is onto. Z(S) =: Γ is a finite extension of K, a number field. Choose a_1, …, a_g as constants and let X := C_A(a_1, …, a_g) = {x : x a_i = a_i x ∀i}, which contains ℚ·1. Then σ(X) ⊆ C_S(S) = Γ. Apply Lemma 1.1 with C = Γ and τ = id. ∎

**Theorem 3.2.** Let A be a K-algebra generated by a finite set Σ, and let Z(A) be its centre. If Z(A) has a ring homomorphism to a number field, then H10(ℤ) ≤_m D(A). This holds in particular if Z(A) = K, or if Z(A) is a nonzero finitely generated commutative K-algebra (for example when A is a finitely generated module over a finitely generated central subalgebra).

*Proof.* Z(A) = C_A(Σ) is defined by equations with the constants Σ. Apply Lemma 1.1 with X = Z(A), σ = id, C = Z(A). A nonzero finitely generated commutative K-algebra has a maximal ideal 𝔪, and Z(A)/𝔪 is a number field by the Nullstellensatz. If A is module-finite over a finitely generated central subalgebra C_0, then Z(A) is a C_0-submodule of a Noetherian C_0-module, so it is finitely generated. ∎

**Corollary 3.3.** For every number field K, D(A) is Σ⁰₁-complete for:
- the Weyl algebras A_n(K), whose centre is K;
- the quantum tori K_q[x^{±1}, y^{±1}] with q ∈ K^× not a root of unity, whose centre is K;
- every finitely generated simple K-algebra with centre K;
- every affine PI algebra that is module-finite over its centre.

The Weyl algebras have no augmentation and no finite-dimensional representations, since tr[x, y] = 0 ≠ tr 1. So Theorem 3.2 is needed for them.

**Theorem 3.4 (constant-free first Weyl algebra).** D_cf(A_1(K)) is Σ⁰₁-complete for every number field K.

*Proof.* We use Amitsur's theorem (1958; Burchnall–Chaundy for the polynomial case; quoted): in A_1(k), k of characteristic 0, the centraliser of every non-scalar element is commutative. Claim:

  K = { z : ∃x, y (x y − y x = 1 ∧ z x = x z ∧ z y = y z) }.

⊆: take the standard generators. ⊇: if z commutes with x and y where x y − y x = 1, and z is not a scalar, then C(z) is commutative and contains x and y, which do not commute. So z ∈ K. With (PF), translate an integer polynomial system as in the proof of Lemma 1.1. Every variable, including the parameter-free witnesses, is constrained to K by fresh copies of (x, y). ∎

## 4. Cross with the threshold companions

- **NoncommutativeRings §7** asked whether some finitely generated infinite ring has a decidable bilinear problem. Its candidates were in positive characteristic. In characteristic 0 the picture over number fields is now:
  - the bilinear problem is undecidable for every group algebra K[G] (Corollary 2.2(d));
  - it is undecidable for every enveloping algebra;
  - by Theorems 3.1 and 3.2, D is undecidable for every finitely generated K-algebra with a finite-dimensional representation, or with a centre mapping to a number field.

  A finitely generated K-algebra with decidable D would need to have no finite-dimensional representations and a centre with no number-field point. For example, its centre could be a field of infinite transcendence degree or an algebraic field without ℤ-definability. We know no example.
- **GroupEquations** (virtually nilpotent groups): the group algebra K[G] of any group has undecidable D over a number field, even when G is virtually abelian and DP(G) is decidable. The algebra is always harder than the group.

## 5. Witt rings and Brauer groups

**Proposition 5.1.** If K has a real place, then D(W(K)) is Σ⁰₁-complete. This holds already for the reduced Witt ring.

*Proof.* The signature at a real place is a ring homomorphism sgn: W(K) → ℤ. The map n ↦ n⟨1⟩ is a ring homomorphism ℤ → W(K) with sgn(n⟨1⟩) = n. Apply (Ret) with S = ℤ, and Matiyasevich. W(K) is computable: hyperbolicity of a form over a number field is decided by its rank, discriminant, Hasse invariants and signatures. ∎

This does not use (★). It is recorded so that the table is complete.

**Proposition 5.2.** For every number field K, the existential theory with constants of the abelian group (Br(K), +) is decidable.

*Proof.* By Albert–Brauer–Hasse–Noether, Br(K) = {(x_v) ∈ ⊕_v Br(K_v) : Σ_v inv_v x_v = 0}, with Br(K_v) = ℚ/ℤ for finite v, ½ℤ/ℤ for real v, and 0 for complex v. Consider one disjunct: equations Σ_j n_{ij} x_j = c_i and inequations Σ_j m_{kj} x_j ≠ d_k. Let S be the real places together with the finite places in the supports of the constants. Let H ⊆ (ℚ/ℤ)^J be the solutions of the homogeneous system.

(i) A global solution restricts to local solutions at S, and its components outside S lie in H.
(ii) Conversely, given local solutions (x_{j,v})_{v∈S}, put s_j = Σ_{v∈S} inv_v x_{j,v}. Then Σ_j n_{ij} s_j = Σ_v inv_v c_i = 0, so −s ∈ H. Place −s at one fresh finite place v_0 ∉ S. This gives a global solution of the equations.
(iii) For each inequation k not already satisfied at some place of S: if the functional m_k is nonzero on H, choose h ∈ H with m_k(h) ≠ 0 and place h, −h at two fresh places. This satisfies inequation k without disturbing anything else. If m_k vanishes on H, then inequation k can only hold inside S.

So the disjunct is satisfiable iff there are local solutions at S such that every inequation either holds at some place of S or has m_k|_H ≠ 0. The last condition is linear algebra over ℤ: H is the kernel of an integer matrix on (ℚ/ℤ)^J, and m_k|_H = 0 iff m_k lies in the ℚ-row space of that matrix. This is decidable.

The local problem is the existential theory of a finite product of copies of ℚ/ℤ and ℤ/2 with constants. Its solution set for the equations is a coset y^0 + G with G ≅ (ℚ/ℤ)^a ⊕ F, F finite, computable by Smith normal form. Each bad set {ℓ_k = d_k} meets it in a coset of ker(ℓ_k|_G) or in the empty set. By B. H. Neumann's lemma, the coset y^0 + G is covered by finitely many such cosets iff it is covered by those of finite index. ker(ℓ_k|_G) has finite index iff ℓ_k vanishes on the divisible part (ℚ/ℤ)^a. So the question reduces to a computable finite quotient of G and is decidable. ∎

**Remark 5.3 (totally imaginary K).** For K totally imaginary, I³ = 0 in W(K), I/I² ≅ K^×/K^{×2} and I² ≅ ₂Br(K). Every element is uniquely ε·1 + ⟨⟨a⟩⟩ + b with ε ∈ {0, 1}, a ∈ K^×/K^{×2} and b ∈ I². The ring operations in these coordinates use only F₂-linear maps and Hilbert symbols (a, a′). So D(W(K)) reduces to the solvability of systems of Hilbert-symbol equations Σ α_{kl}(t_k, t_l) + Σ (t_k, γ_k) = β in ₂Br(K) with unknown square classes t_k. We expect this to be decidable by a Chebotarev construction of auxiliary primes. But Hilbert reciprocity couples the auxiliary places, and we have not completed the argument. OPEN: is D(W(K)) decidable for totally imaginary K? If so, the Witt ring is undecidable exactly when K has a real place.

## 6. Open questions

1. A finitely generated K-algebra (K a number field) with decidable D.
2. Constant-free D for A_n(K), n ≥ 2: does every copy of A_n(K) inside A_n(K) have centraliser K?
3. Decidability of D(W(K)) for totally imaginary K (Remark 5.3).
4. The first-order theory of Br(K) with constants, and Br(K) with restriction maps to finitely many extensions.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. O. Kharlampovich, A. Myasnikov, Equations in algebras, arXiv 1606.03617. S. A. Amitsur, Commutative linear differential operators, Pacific J. Math. 8 (1958). J. L. Burchnall, T. W. Chaundy (1923). I. Kaplansky, Fields and Rings (direct finiteness of group algebras in characteristic 0). B. H. Neumann, Groups covered by finitely many cosets (1954). A. A. Albert, R. Brauer, H. Hasse, E. Noether (1932). J. Milnor, D. Husemoller, Symmetric Bilinear Forms; T. Y. Lam, Introduction to Quadratic Forms over Fields. Yu. Matiyasevich (1970). Companion packages: ManinConjectureHoldsOverEveryNumberField, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, ManinThresholdCompanions (NoncommutativeRings, GroupEquations), FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero.
