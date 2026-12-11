# Partial Plücker coordinates of integral Grassmannian cones

Status: informal, not independently audited. Lemmas A, B, C and Theorems 1–4 are proved in `Proof.md`. The proofs use these inputs:
- the fixed cross pattern for the standard pairing on ℤ^k, k ≥ 3, and the decidability of rank-2 one-family systems, both from RankLawForIntegralBilinearForms (3c0fe10), Theorems 2.1 and 1.2. The rank-2 decidability is modulo Diekert–Elder, arXiv 1701.03297.
- for k = 3, the rank-3 completion theorem of Shitov (arXiv 1611.01559, Theorem 7), as used there.

The decidability of full representation for indefinite forms in Theorem 4 is classical: Siegel; Grunewald–Segal, "Some general algorithms I". It is cited by name, not reproved. The definite case is proved here.

## 1. The question

Let N vectors in ℤ^k be the columns of a k × N integer matrix M. The *brackets* [S] = det M_S, for k-subsets S ⊆ {1, …, N}, are its Plücker coordinates. Up to the zero vector, the vectors of all brackets of integer matrices are exactly the integral points of the affine cone over the Grassmannian Gr(k, N) (Lemma A).

**Partial Plücker problem PP(k, N).** Given a set 𝒮 of k-subsets and integers c_S (S ∈ 𝒮), is there M ∈ ℤ^{k×N} with [S] = c_S for all S ∈ 𝒮?

This problem lies outside the sources. It belongs to combinatorics, as integral bracket or chirotope realisation, and to arithmetic geometry, as Hilbert's tenth problem for the coordinate projections of one fixed homogeneous variety. The full-gate law predicts the answer. For k = 2 a bracket is a rank-2 alternating value and no third coordinate exists. For k ≥ 3 the remaining k − 1 columns of a bracket fill the dual lattice and act as the third unknown (move 2).

## 2. Results

**Lemma A (integral cone = brackets).** A vector ξ ∈ Λ^k ℤ^N is the bracket vector of an integer matrix iff ξ is decomposable over ℚ (it satisfies the Plücker relations), or ξ = 0.

**Lemma B (duality).** The map ⋆ : Λ^k ℤ^N → Λ^{N−k} ℤ^N, e_S ↦ ε(S) e_{S^c}, restricts to a bijection between the integral cones of Gr(k, N) and Gr(N − k, N). Here ε(S) is the sign of the shuffle (S, S^c). Hence PP(k, N) and PP(N − k, N) are the same problem, with 𝒮 replaced by complements and the values by ε(S)·c_S.

**Lemma C (generalised cross products).** Every v ∈ ℤ^k is the vector ×(p_1, …, p_{k−1}) of signed maximal minors of some integer k × (k − 1) matrix. This is proved in TopDegreeProductsOfDegreeOneClassesOnClosedManifolds, Lemma 1.

**Theorem 1 (universality).** For every k ≥ 3 there are N_k and one fixed set 𝒮_k of k-subsets of {1, …, N_k} with prescribed values that are fixed integers, except two that are linear in parameters (e, n), such that the instance is solvable iff n ∈ W_e. The same holds in PP(k, N) for every N ≥ N_k (extra columns are left free).

**Theorem 2 (decidable side).** PP(1, N) is trivial: every instance is solvable. PP(2, N) is decidable, uniformly in N. By Lemma B the same holds for PP(N − 1, N) and PP(N − 2, N).

**Theorem 3 (exact threshold for large N).** Put m = min(k, N − k).
- If m ≤ 2, PP(k, N) is decidable.
- If m ≥ 3 and N ≥ N_m, PP(k, N) is universal: Σ⁰₁-complete, with a fixed universal instance.

Arithmetic-geometric form: for every k and N with m ≥ 3 and N ≥ N_m, there is one coordinate projection π_𝒮 of the integral Plücker cone whose image π_𝒮(Ĝr(k, N)(ℤ)) ⊆ ℤ^𝒮 is an undecidable set. Membership in the full cone (all coordinates given) is decidable: just check the Plücker relations. For m ≤ 2 every coordinate projection has decidable image.

**Theorem 4 (the Gram analogue, for comparison).** Let F be a nondegenerate integral quadratic form in r variables. Consider vectors x_1, …, x_N ∈ ℤ^r and a partial Gram table x_iᵀ F x_j = c_ij.
- (a) If rank F ≥ 3, there is a fixed universal partial table that prescribes no diagonal entries (RankLaw 2.3).
- (b) If F is definite and the table prescribes every diagonal entry, the problem is decidable: there are finitely many candidates.
- (c) If the full table is given, realisability is representation of a form by a form, which is decidable (classical).

So for definite forms the universality lives exactly in the *unprescribed norms*. For brackets there is no positivity, so no such cut-off exists.

## 3. Recovery and placement

| local law | reading here |
|---|---|
| move 2 of the full-gate law (third coordinate) | Lemma C: the k − 1 other columns of a bracket span every dual vector, so a bracket is a pairing with a free third unknown |
| RankLaw (rank ≥ 3 universal, ≤ 2 decidable) | Theorem 3 is its Grassmannian transport. The threshold is min(k, N − k) = 3 rather than k = 3, because of Lemma B |
| CupProductGates Thm A (T³ determinants) | the case k = 3 of Theorem 1 |
| AdelicCompactness / positivity laws | Theorem 4(b): bounded norms kill the gate |
| Law III (linear shadow) | the full cone is rigid (Plücker relations); the coordinate shadow is not |

## 4. Consequences

| consequence | field | status |
|---|---|---|
| Realising a partial table of integer brackets of N points in ℤ^k is Σ⁰₁-complete for k ≥ 3 and decidable for k ≤ 2 | combinatorics (integral chirotopes) | proved modulo the rank law |
| Duality: the threshold is symmetric, min(k, N − k) = 3 | combinatorics / Grassmannians | proved |
| One fixed coordinate projection of the integral Plücker cone of Gr(3, N) (N ≥ N_3) has undecidable image, although the cone itself is decidable | arithmetic geometry (H10 for a homogeneous variety) | proved |
| Definite Gram tables, rank ≥ 3: universal when no norm is prescribed, decidable when every norm is prescribed (intermediate cases open) | quadratic forms | proved ((a) from the rank law, (b) here) |

**Comparison with known realisability theorems.** Oriented-matroid realisability (signs of brackets over ℝ) is complete for the existential theory of the reals (Mnëv; Shor; Richter-Gebert), so it is decidable. Matroid realisability over ℚ (zero/nonzero pattern) is equivalent to H10(ℚ) (Sturmfels), so it is undecidable by Bhargava–Burungale. Theorem 3 differs from both: the data are the exact integer values of brackets, the field is replaced by ℤ, and there is a sharp, symmetric threshold min(k, N − k) = 3. No prior statement of the integral partial-Plücker problem was found.

## 5. Open questions

1. **Fixed small N.** Is PP(3, 6) decidable? The least N for which PP(3, N) is undecidable is unknown. N_3 is the size of the fixed pattern, which is explicit but large.
2. **Affine version: lattice simplex volumes.** Prescribe the signed areas of some triangles spanned by unknown points of ℤ². These are the brackets of the vectors (p, 1). The vectors are confined to an affine hyperplane, and Lemma C fails for them. A bracket of three such vectors is a sum of three rank-2 values, det(q, r) − det(p, r) + det(p, q). With constant points this gives multiplication with *constant* output, e.g. area((a, 0), (0, b), (1, 1)) = ab − a − b. It also gives three-point linear relations such as a + w = 2u + const. No pp-definition of the output addition was found. This is a clean test of Conjecture G and of the "rank 2 + one input addition" threshold.
3. **Unimodular tables.** If all prescribed brackets lie in {−1, 0, 1}, is PP(k, N) decidable? (The universal instance uses two unbounded entries.)
4. **Rational version.** Is PP(k, N) over ℚ undecidable for k ≥ 3? This is a concrete instance of round-one open question 5 (gates over ℚ-vector spaces).

## Credits

Y. Shitov (rank-3 completion); V. Diekert, M. Elder; B. Sturmfels; N. Mnëv, P. Shor, J. Richter-Gebert; C. L. Siegel; F. Grunewald, D. Segal; Bhargava, Burungale; F. Manin (Conjecture 7.2). Source packages: FullGateLawForExistentialUniversality, RankLawForIntegralBilinearForms, CupProductGatesOnThreeManifolds, TopDegreeProductsOfDegreeOneClassesOnClosedManifolds.
