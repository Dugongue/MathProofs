# Finite-dimensional algebras over every number field have undecidable equations exactly when the product is nonzero: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field. An *algebra* over K is a finite-dimensional K-vector space A with a K-bilinear product A × A → A. No associativity, commutativity, Jacobi identity or unit is assumed; Lie, Jordan, associative, alternative (octonion) algebras are all special cases. A is given by a structure-constant table in a K-basis, so it is a computable structure.

D(A) is the Diophantine problem with constants: given a finite system of equations t = t′ between terms built from variables, constants from A, +, − and the product, decide whether it has a solution in A. For a Lie algebra the product is the bracket. D_cf(A) (constant-free) allows only the constants 0 and, when A is unital, the integers n·1.

Inputs.

- **(★)** For every number field M, ℤ is Diophantine in M (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4).
- **(RW)** ManinConjectureHoldsOverEveryNumberField, Lemma 1.1, Theorem 1.2 and Corollary 1.3: from (★), for every number field M there is an integer-coefficient system χ_M(x; U) defining ℤ in M such that every integer has a rational witness. Consequently, for every ℚ-algebra C (commutative or not) with a unital ring homomorphism π: C → M, H10(ℤ) ≤_m D_cf(C), the instances being integer-coefficient systems. In particular this holds for every nonzero finite-dimensional commutative unital K-algebra C.
- **(GMO)** A. Garreta, A. Miasnikov, D. Ovchinnikov, arXiv 1805.02573, Theorem 3.10 (with Theorem 3.6 and Lemma 4.1). Let Λ be a Noetherian commutative unital ring and f: A × B → C a Λ-bilinear map of finitely generated Λ-modules. Then there is a commutative, associative, unital Λ-algebra Ω, finitely generated as a Λ-module, that is e-interpretable (interpretable by systems of equations, with constants) in the three-sorted structure (A, B, C; f). When Λ is a field the interpretation uses only the group operations and f, not multiplication by scalars (item 1). Ω is infinite if and only if both ⟨f(A, B)⟩ and A/Ann_l(f) ⊗_Λ B/Ann_r(f) are infinite (item 2). We read the statements and the proof outline in the arXiv text; Section 3 of that paper allows Λ to be any Noetherian ring, finitely generated or not.

## 1. The dichotomy

**Theorem 1.1.** Let K be a number field and A a finite-dimensional K-algebra.
(a) If A·A = 0, D(A) is decidable.
(b) If A·A ≠ 0, D(A) is Σ⁰₁-complete under many-one reductions. More precisely, there is a nonzero finite-dimensional commutative unital K-algebra Ω, e-interpretable in A with constants, and H10(ℤ) ≤_m D(Ω) ≤_m D(A).

*Proof.* (a) With zero product every term equals a ℤ-linear combination of variables and constants. A system is then M x = c, with M an integer matrix and c ∈ A^r. Since A ≅ ℚ^N as an abelian group, this is a rational linear system in coordinates, decided by Gaussian elimination.

(b) Membership in Σ⁰₁: enumerate tuples of A, which is computable. Hardness. The product μ: A × A → A is a K-bilinear map of finite-dimensional K-spaces, and the three-sorted structure (A, A, A; μ) is e-interpretable in (A; +, ·) with no work (each sort is A itself). Apply (GMO) with Λ = K. This gives a commutative unital K-algebra Ω, finite-dimensional over K, e-interpretable in (A, A, A; μ) and hence in A. Since μ ≠ 0, ⟨μ(A, A)⟩ is a nonzero K-space and A/Ann_l ⊗_K A/Ann_r is a nonzero K-space. Both are infinite because K is infinite, so Ω is infinite by (GMO) item 2. In particular Ω ≠ 0. By (RW) (Corollary 1.3 there), H10(ℤ) ≤_m D_cf(Ω). Composing e-interpretations gives H10(ℤ) ≤_m D(Ω) ≤_m D(A). H10(ℤ) is Σ⁰₁-complete (Matiyasevich). ∎

**Where (★) enters.** The residue fields of Ω are finite extensions Γ of K, and nothing controls Γ. Even for K = ℚ: the ℚ-algebra A = ℚ(i) has Ω ⊇ ℚ(i), and D(A) is H10(ℚ(i)). Before (★), Theorem 1.1(b) was known only as the reduction D(Γ-integers or Γ) ≤ D(A) (Garreta–Miasnikov–Ovchinnikov proved the analogous reduction from a ring of integers O over finitely generated base rings). Undecidability needed ℤ Diophantine in the residue field Γ. With Bhargava–Burungale 2611.16130 alone this was available only when Γ = ℚ. With 2612.08971 it was available when Γ is totally real. (★) supplies every Γ.

**Corollary 1.2 (Lie algebras).** For every number field K and every finite-dimensional Lie algebra g over K: DP(g) with constants is decidable if g is abelian and Σ⁰₁-complete otherwise. This covers sl_n(K), gl_n(K), every simple, semisimple, solvable and nilpotent non-abelian Lie algebra over K, including anisotropic forms (for example the compact form so(3) over ℚ, the cross product algebra on ℚ³).

**Corollary 1.3 (associative and other classes).** For every number field K, D(A) is Σ⁰₁-complete for: M_n(K) (n ≥ 1); every central simple algebra over K, in particular every quaternion and every cyclic division algebra over K; every nonzero unital finite-dimensional K-algebra; the octonion algebras and every nonzero Jordan algebra over K; every finite-dimensional nilpotent associative algebra with A² ≠ 0, for example strictly upper triangular matrices of size n ≥ 3.

*Proof of 1.2 and 1.3.* g is abelian iff [g, g] = 0. A unital nonzero algebra has 1·1 = 1 ≠ 0. Apply Theorem 1.1. ∎

## 2. Explicit interpretations

Theorem 1.1 goes through the ring of scalars of a bilinear map. For the commonest cases short explicit interpretations exist, and we record them because they use one or two constants and give the field K itself (not only an extension).

**Proposition 2.1 (a one-dimensional non-central ideal).** Let g be a Lie algebra over a field k of characteristic 0 and e ∈ g with [g, e] = k e ≠ 0. Then (k, +, ·) is e-interpretable in g with the single constant e: domain D = {x : ∃u x = [u, e]} = k e, addition +, and

  z = x ⊙ y ⟺ ∃u ([u, e] = x ∧ [u, y] = z)  (x, y, z ∈ D),

with 0 ↦ 0 and 1 ↦ e.

*Proof.* D = [g, e] = k e by hypothesis. Let x = a e, y = b e. Any u with [u, e] = a e satisfies [u, b e] = b[u, e] = a b e, so z = a b e; and such u exists because a e ∈ [g, e]. ∎

Example: the two-dimensional non-abelian Lie algebra aff(k) = ⟨h, e⟩, [h, e] = e.

**Proposition 2.2 (sl_2).** In sl_2(k), with the constant e of a standard triple (e, h, f), the set D = {x : ∃u (x = [u, e] ∧ [x, e] = 0)} equals k e, and the formula of Proposition 2.1 interprets (k, +, ·) on D.

*Proof.* For u = αh + βe + γf, [u, e] = 2αe − γh and [[u, e], e] = −2γe. So [u, e] ∈ D iff γ = 0, and then [u, e] = 2αe ranges over k e. Multiplication: as in 2.1, any u with [u, e] = a e gives [u, b e] = a b e. ∎

**Proposition 2.3 (Heisenberg).** In the Heisenberg Lie algebra h_3(k) = ⟨X, Y, Z⟩, [X, Y] = Z, with constants X, Y: the domain D = {z : [z, X] = 0 ∧ [z, Y] = 0} = k Z, and

  z_3 = z_1 ⊙ z_2 ⟺ ∃u, v ([u, X] = 0 ∧ [v, Y] = 0 ∧ [u, Y] = z_1 ∧ [X, v] = z_2 ∧ [u, v] = z_3)

interprets multiplication (Z ↦ 1).

*Proof.* For w = aX + bY + cZ: [w, X] = −bZ and [w, Y] = aZ, so D = kZ. u ∈ C(X) means u = aX + cZ, and then [u, Y] = aZ, so a is the Z-coordinate of z_1. Similarly v = a′Y + c′Z with [X, v] = a′Z, and [u, v] = a a′ Z. ∎

This is the Lie counterpart of the commutator interpretation in U_3(R) (TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot, Theorem 1.3).

## 3. Constant-free equations in central simple algebras

**Theorem 3.1.** Let K be a number field and A a central simple K-algebra of degree n. Then D_cf(A), with integer coefficients and no other constants, is Σ⁰₁-complete. The reduction from H10(ℤ) depends only on n and K.

*Proof.* Let f_n(x_1, …, x_k) be a multilinear central polynomial for n × n matrices with integer coefficients (Formanek 1972, Razmyslov 1973; multilinearise and clear denominators, which keeps centrality and non-vanishing in characteristic 0). Then [f_n, y] is a polynomial identity of M_n(ℤ), hence, being multilinear, of M_n(L) for every commutative ring L and of every form of M_n. A ⊗_K K̄ ≅ M_n(K̄), so f_n(A, …, A) ⊆ Z(A) = K. f_n is not an identity of M_n(K̄); since it is multilinear and A spans A ⊗ K̄, it is not an identity of A. Pick (a_i) with f_n(a) = c_0 ≠ 0. For λ ∈ K, f_n(λc_0^{-1} a_1, a_2, …) = λ. So

  K = { f_n(x_1, …, x_k) : x_i ∈ A },

a positive-existential, constant-free definition of the centre.

By (★) and the parameter-free form (PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy: ∃t (μ(t) = 0 ∧ φ(x, t)), μ the minimal polynomial of a primitive element, coefficients cleared to integers), ℤ has a constant-free integer-coefficient existential definition ψ_K(x) in K. Translate an integer polynomial P(x_1, …, x_r) into the system over A: every variable of P and of the ψ_K-witnesses (including t) is replaced by f_n(w^{(·)}) with fresh variables w. All these values are central, so the noncommutative evaluation agrees with the commutative one, and solutions in A correspond to solutions in K with every x_j ∈ ℤ. ∎

Examples: M_n(K) for every n; Hamilton's quaternions over ℚ; every quaternion algebra over every number field. Constant-free equations in a non-unital algebra are trivial (the zero tuple solves every system), so unitality is used.

## 4. Subrings, orders and the Manin bilinear problem

**Corollary 4.1.** For every number field K, every subring R ⊆ K and every n ≥ 1, D(M_n(R)) is Σ⁰₁-hard, and Σ⁰₁-complete when R is computable.

*Proof.* With the matrix units E_{12}, E_{21}, …, E_{n−1,n}, E_{n,n−1} as constants, the centraliser of these constants is R·1. So H10(R) ≤_m D(M_n(R)). H10(R) is Σ⁰₁-hard for every subring R of every number field (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField). ∎

For an order O in a central simple K-algebra over O_{K,S}, the centraliser of a finite generating set is Z(O) = O_{K,S}. So D(O) is Σ⁰₁-complete for every S. For S = ∅ this already followed from Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman.

**Corollary 4.2 (Manin's bilinear problem for multiplication).** For every number field K and every nonzero unital associative finite-dimensional K-algebra A, the bilinear problem BL(A) of NoncommutativeRings (raw systems Σ c_k x_{a_k} y_{b_k} = w with integer c_k and w ∈ A) is Σ⁰₁-complete.

*Proof.* A is Artinian, hence directly finite. ManinThresholdCompanions/NoncommutativeRings, Theorem 1.2, gives BL(A) ≡_m D(A). Apply Theorem 1.1. ∎

So the frame-rigidity criterion of NoncommutativeRings (BL = D iff directly finite) now meets an undecidable D on the field side for every number field. For ℤ-orders, that package used the commutative finite-image theorem.

## 5. Relation to earlier work

- Garreta–Miasnikov–Ovchinnikov (arXiv 1805.02573) interpret a ring of integers of a number field or global function field in every algebra over a finitely generated base ring with infinite square. They list ℚ and its finite extensions as the open case. Over a field base their Theorem 3.10 interprets a finite-dimensional commutative algebra Ω. Theorem 1.1 is the combination of their interpretation with (★): every residue field of Ω is a number field, and (★) makes it undecidable.
- Kharlampovich–Myasnikov (arXiv 1606.03617) prove undecidability for free associative algebras, free Lie algebras of rank ≥ 3 and many group algebras over any field. These are infinite-dimensional and not covered here.
- UnitDilationLawOverEveryNumberField treats the groups SL_2(K) etc., not their Lie algebras. The Lie side is Corollary 1.2.

## 6. Open questions

1. Constant-free D_cf(A) for unital non-associative algebras (octonions, Jordan algebras), via central-type polynomials.
2. Uniformity in K: a single reduction H10(ℤ) ≤ D(M_n(K)) for all K of bounded degree. It would follow from a formula defining ℤ uniformly in all such K, which is open (UniformDiophantineIntegersAcrossNumberFields).
3. Infinite-dimensional algebras without augmentation, finite-dimensional representations or finitely generated centre (see the companion package on group algebras, enveloping algebras and Weyl algebras).

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. A. Garreta, A. Miasnikov, D. Ovchinnikov, Diophantine problems in rings and algebras: undecidability and reductions to rings of algebraic integers, arXiv 1805.02573. O. Kharlampovich, A. Myasnikov, Equations in algebras, arXiv 1606.03617. E. Formanek, Central polynomials for matrix rings, J. Algebra 23 (1972). Yu. Razmyslov, On a problem of Kaplansky, Izv. Akad. Nauk SSSR 37 (1973). P. Koymans, C. Pagano (2025); L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (2025). Yu. Matiyasevich (1970). Companion packages: ManinConjectureHoldsOverEveryNumberField, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, ManinThresholdCompanions (NoncommutativeRings).
