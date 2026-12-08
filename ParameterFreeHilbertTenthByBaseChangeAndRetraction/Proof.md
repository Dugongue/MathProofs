# Parameter-free Hilbert's tenth problem by base change and retraction: proofs

**Status: written proof, not independently audited.**

Notation. For a commutative ring A, H10_ℤ(A) is the set of polynomial systems with **integer** coefficients that have a solution in A. No parameters from A are allowed. For a finitely generated A this set is c.e. Z̄ is the ring of all algebraic integers. O_F is the ring of integers of a number field F, and ω₁, …, ω_d is an integral basis of it.

## 1. Two lemmas

**Lemma 1.1 (Weil restriction).** Let B be a ring that is free of rank d over A, with a basis whose structure constants are integers. Then H10_ℤ(B) ≤_m H10_ℤ(A). In particular this holds for B = A ⊗_ℤ O_F, with basis 1 ⊗ ω_j.

*Proof.* Write each B-unknown as Σ_j a_j(1 ⊗ ω_j) with a_j ∈ A. Expand with ω_iω_j = Σ_k c_{ijk}ω_k, where c_{ijk} ∈ ℤ, and collect the coefficient of each basis element. The result is a system with integer coefficients over A, whose A-solutions correspond bijectively to the B-solutions of the original system. ∎

**Lemma 1.2 (retraction).** Let C ⊆ B be a subring and ρ: B → C a ring homomorphism with ρ|_C = id. Then H10_ℤ(B) = H10_ℤ(C) as sets of systems.

*Proof.* A C-solution is a B-solution. If x is a B-solution of an integer system S, then ρ(x) is a C-solution, because ρ fixes integer coefficients. ∎

**Lemma 1.3 (parameter-free hardness over O_F).** H10_ℤ(O_F) is 1-complete for every number field F.

*Proof.* By Koymans–Pagano (and independently Alpöge–Bhargava–Ho–Shnidman), ℤ is Diophantine over O_F, possibly using a parameter θ ∈ O_F. We may take θ to be a primitive element with minimal polynomial f ∈ ℤ[T]. Replace θ by a new unknown θ′ subject to f(θ′) = 0. Each root θ′ ∈ O_F of f defines an embedding σ: F → F with σ(θ) = θ′, and σ is an automorphism because F has finite degree. The formula with θ′ therefore defines σ(ℤ) = ℤ. So ℤ = {t : ∃θ′ ∃w, f(θ′) = 0 ∧ Δ(t, w; θ′) = 0} with integer coefficients. For an integer system G, the system "G(t) = 0 and every t_i satisfies the formula" is solvable in O_F if and only if G is solvable in ℤ. This is a many-one reduction from H10(ℤ). A c.e. set that is m-complete is creative, hence 1-complete (Myhill). ∎

## 2. Main theorem

**Theorem 2.1.** Let A be a commutative ring with a ring homomorphism φ: A → O_F for some number field F. Equivalently, if A is finitely generated: Spec A has a Z̄-point. Then H10_ℤ(O_F) ≤_m H10_ℤ(A). If A is finitely generated (or just computable), H10_ℤ(A) is 1-complete.

*Proof.* Put B = A ⊗_ℤ O_F. Then C = 1 ⊗ O_F ≅ O_F is a subring of B: since O_F is free over ℤ, the map O_F → B is injective whenever A ≠ 0, and A ≠ 0 because it maps to O_F. The map ρ = φ ⊗ id: B → O_F, a ⊗ c ↦ φ(a)c, is a ring homomorphism with ρ(1 ⊗ c) = c. By Lemma 1.2, H10_ℤ(B) = H10_ℤ(O_F). By Lemma 1.1, H10_ℤ(B) ≤_m H10_ℤ(A). Combine with Lemma 1.3. Membership in Σ₁ holds because A is computable. ∎

**Corollary 2.2.** Let R = ℤ[x, y]/(x² + y² + 1). Then H10_ℤ(R) is 1-complete.

*Proof.* The map x ↦ i, y ↦ 0 is a homomorphism R → ℤ[i]. Concretely, B = R[i] = R ⊕ Ri. An integer system G is solvable in ℤ[i] if and only if the system of real and imaginary parts of G(a + bi), in unknowns a, b ∈ R, is solvable in R. ∎

Note that R itself has no homomorphism to ℤ or to any formally real ring, since x² + y² + 1 = 0. Also R ∩ ℚ̄ = ℤ, because the conic is geometrically integral over ℚ. So R contains no copy of ℤ[i], and a retraction of R itself onto a ring of algebraic numbers does not exist. That was the obstacle recorded in the background package. Base change to ℤ[i] removes it at the cost of one Weil restriction.

**Remark 2.3 (S-integers).** Suppose 1/N ∈ A and φ: A → O_F[1/N]. Then B = A ⊗ O_F contains O_F[1/N] and retracts onto it, and the same argument gives H10_ℤ(O_F[1/N]) ≤_m H10_ℤ(A). Hence H10_ℤ(A) is 1-complete as soon as ℤ is Diophantine in O_F[1/N]. That holds by Koymans–Pagano together with the classical fact that integrality at a prime is Diophantine over a number field, applied at the finitely many primes dividing N. We use that fact as cited. It covers, for example, ℤ[1/2][x, y]/(x² + y² + 1).

**Remark 2.4 (which f.g. rings are covered).** By Rumely's local-global principle for algebraic integers (used as cited), a variety over ℤ has a Z̄-point if and only if it has points over the completed algebraic closures at every place. So Theorem 2.1 covers a large and decidable class of finitely generated ℤ-algebras.

The characteristic-0 rings left open by this method have no Z̄-point and no O_F[1/N]-point with 1/N ∈ A. We did not determine whether this class is non-empty among finitely generated domains.

## 3. Characteristic p: the method gives nothing

Let A be finitely generated over 𝔽_p. Choose an 𝔽_q-point φ: A → 𝔽_q. The same construction gives B = A ⊗_{𝔽_p} 𝔽_q, which retracts onto 𝔽_q, so H10_ℤ(B) = H10(𝔽_q). That problem is decidable, so the reduction yields no hardness.

**Proposition 3.1 (reformulation).** Let U = Spec A be a geometrically integral affine curve over 𝔽_p, for example one without 𝔽_p-points. An integer system G lies in H10_ℤ(A) if and only if either V_G(𝔽_p) ≠ ∅, or there is a non-constant 𝔽_p-morphism U → V_G.

*Proof.* An A-point of V_G is an 𝔽_p-morphism U → V_G. If it is constant, its image is a closed point whose residue field embeds in A. Since 𝔽_p is algebraically closed in Frac(A) by geometric integrality, that residue field is 𝔽_p. ∎

So decidability of H10_ℤ(A) is equivalent to deciding the existence of non-constant maps from a fixed curve without 𝔽_p-points into varieties defined over 𝔽_p. When U has 𝔽_p-points, A retracts onto 𝔽_p and the problem is decidable (background package). For U without 𝔽_p-points: **OPEN**.

## 4. Function fields ℚ(C), genus ≥ 2

For a curve C/ℚ and a number field F′ with C(F′) ≠ ∅, the residue-core results give H10(F′) ≤ H10(F′(C)) ≤ H10(ℚ(C)). The first step uses the residue place; the second is Weil restriction. Base change and retraction add nothing beyond this. If C(ℚ) ≠ ∅, H10(ℚ(C)) is Σ₁-complete assuming Bhargava–Burungale (background). If C(ℚ) = ∅, hardness reduces to H10(F′) for number fields F′ ≠ ℚ. That is open, even assuming Bhargava–Burungale (see the package on number fields). **OPEN**, with no new information.

## References

- P. Koymans, C. Pagano, Hilbert's tenth problem via additive combinatorics, J. Amer. Math. Soc. 40 (2027); expository arXiv 2602.04468.
- L. Alpöge, M. Bhargava, W. Ho, A. Shnidman, Invent. Math. 243 (2026).
- J. Myhill, Creative sets (1955).
- R. Rumely, Arithmetic over the ring of all algebraic integers, J. reine angew. Math. 368 (1986).
- M. Bhargava, A. Burungale, arXiv 2611.16130.
