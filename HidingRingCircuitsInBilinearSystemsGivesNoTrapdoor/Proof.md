# Hiding ring circuits in bilinear systems: the masking is matrix code equivalence, and compiled circuits are low-rank in every direction

Written proof, not independently audited.

## 0. The proposed trapdoor

The centre compiler of FeasibleManinBilinearSystems (§0, "Centre compiler") turns a ring circuit Γ over the centre C of the adjoint ring of B into a B-system with coefficient array a_Γ (rows: frame, adjointness (adj), commutation (comm), addition, multiplication and constant gates). The proposal: choose Γ so that its equations are easy to solve for the owner (for instance triangular: each gate output determines the next inputs, as in the central maps of multivariate signature schemes), publish a masked system, keep Γ and the mask secret. This mirrors the multivariate paradigm public = T ∘ F ∘ S.

Throughout, F is a field (F_q, or Q for the integer version) and A_q is the r × r coefficient matrix of row q (row components t ≤ p are handled together because every row is a sum of terms B(x, y)).

## 1. The only masks are matrix code equivalences

**Proposition 1.1 (PROVED).** Changes of unknowns of the form u ↦ (g ⊗ 1)u, v ↦ (h ⊗ 1)v together with row recombination by k ∈ GL_s keep the B-system shape and transform A_q into Σ_{q'} k_{qq'} g^T A_{q'} h. The left/right bipartition is public, so no shape-preserving change mixes left with right unknowns. With masks of this form the public key is (k, g, h)·a_Γ, a matrix code equivalent of a_Γ, and recovering the mask is an instance of matrix code equivalence with a structured source code.

*Proof.* The transformation formula is Proposition 1.5 of BoundedBilinearSystemsAsStructuredQuadraticSystems. The bipartition is visible because the left and right coordinate subspaces are the two isotropic subspaces of every row (Proposition 1.3 there). ∎

We do not claim that every shape-preserving change is of this form: changes acting on the B-factor (g ⊗ A', h ⊗ D') keep the shape when (A', D') ∈ Aut(β), but such maps act on solutions only and leave a unchanged. Whether more exotic shape-preserving changes exist is part of Question 1.6 of the companion package.

In particular the defining feature of oil-and-vinegar, a hidden isotropic subspace, is unavailable: the isotropic subspaces of a B-system are public. Whatever is hidden must be hidden by (k, g, h).

## 2. Compiled circuits are low-rank in all three directions

**Proposition 2.1 (PROVED).** Every row of the centre compiler has a coefficient matrix A_q of rank at most 2. Frame rows, addition rows and constant rows have rank 1.

*Proof.* A term B(Σ_i λ_i u_i, Σ_j μ_j v_j) has coefficient matrix λ μ^T, of rank ≤ 1. Each row is a sum of at most two such terms: frame β(a_i, b_j) = const (one term); adj β(x^X_i, b_j) − β(a_i, y^X_j); comm β(x^X_i, R_E b_j) − β(L_E a_i, y^X_j), where R_E b_j and L_E a_i are fixed combinations of frame unknowns (two terms); addition β(x^X_i + x^Y_i − x^Z_i, b_j) (one term); multiplication β(x^Y_i, y^X_j) − β(x^Z_i, b_j) (two terms); constant β(x^X_i − L_K a_i, b_j) (one term); dummy rows β(d, b_j) or β(a_i, d) (one term). ∎

For the third direction, let N(w) ∈ F^{s × r} be the matrix with rows w-contracted slices, N(w)_{q, i} = Σ_j (A_q)_{ij} w_j, for w ∈ F^r on the right-unknown index (and similarly on the left index).

**Proposition 2.2 (PROVED).** If e_c is the basis vector of a right unknown that is not a frame unknown, then rank N(e_c) is at most the number of rows in which v_c occurs, which is m' + m'·dim_Z 𝒜 (its adj and comm rows) plus m' times the number of multiplication gates in which the ring variable of v_c is the left factor X. For circuits of bounded fan-out this is a constant depending only on B and the fan-out bound.

*Proof.* N(e_c) has a nonzero row only for rows q mentioning v_c. ∎

**Proposition 2.3 (masks preserve all three rank profiles; PROVED).** For the masked array A'_q = Σ k_{qq'} g^T A_{q'} h: the span of the A'_q equals g^T (span A_q) h, so it is spanned by matrices of rank ≤ 2; and N'(h^{−1} w) = k N(w) g, so the public flattening has the same rank at the masked basis vectors h^{−1} e_c.

*Proof.* Direct substitution. ∎

**Proposition 2.4 (random codes have no such structure; PROVED).** Over F_q, a uniformly random s-dimensional subspace of F_q^{r×r} contains a nonzero matrix of rank ≤ 2 with probability at most (number of nonzero matrices of rank ≤ 2) · (q^s − 1)/(q^{r²} − 1) ≤ q^{4r} · q^{s − r²}. So for s ≤ r² − 4r − k the probability is at most q^{−k}, while a compiled code is spanned by such matrices.

*Proof.* There are at most q^{2(2r)} = q^{4r} matrices of rank ≤ 2 (each is u_1 v_1^T + u_2 v_2^T). A fixed nonzero matrix lies in a uniform s-dimensional subspace with probability (q^s − 1)/(q^{r²} − 1) ≤ q^{s − r²}. Union bound. ∎

So the masked compiled system is far from a random matrix code, information-theoretically. Proposition 2.4 by itself is not an efficient distinguisher.

## 3. The MinRank attack

The secret right directions h^{−1} e_c of non-frame unknowns are solutions w of the MinRank instance "rank N'(w) ≤ R" with r unknowns, s × r matrices N'(e_1), …, N'(e_r), and a constant target rank R (Proposition 2.2). This is exactly the small-target-rank regime of MinRank.

**Attack 3.1 (kernel search, after Goubin–Courtois).** Pick v ∈ F_q^r uniformly and compute W_v = {w : N'(w) v = 0} (s linear equations in r unknowns). If rank N'(w*) ≤ R then Pr_v[v ∈ ker N'(w*)] ≥ q^{−R}, and then w* ∈ W_v. Intersecting the spaces W_v over several random v isolates single secret directions; doing the same on the left index and on the row index recovers g, h, k up to scaling and permutation of the secret coordinates, after which the system is again in compiled form and the owner's inversion procedure is available to the attacker.

**Proposition 3.2 (PROVED part).** w* ∈ W_v whenever v ∈ ker N'(w*), which happens with probability ≥ q^{−R} per trial. The expected number of trials to place a given low-rank direction in W_v is ≤ q^R.

**Heuristic 3.3 (genericity, standard in MinRank cryptanalysis).** In secret coordinates, W_v is the coordinate subspace spanned by those e_c with v ∈ ker N(e_c); that is, the vectors N(e_c) v for the remaining c are linearly independent. This requires s ≥ r and no accidental linear relations in the compiled tensor beyond the forced ones.

**Corollary 3.4 (KILLED, conditional on Heuristic 3.3).** Under Heuristic 3.3, the masking of a bounded-fan-out compiled circuit over F_q is removed in time q^{O(R)} · poly(r, s), polynomial for q bounded by a polynomial. So the centre compiler with a matrix-code-equivalence mask does not give a secure trapdoor in that regime.

Over Z the same structure holds over Q (ranks of integer matrices) and modulo every prime; running the attack modulo small primes recovers the mask modulo each prime. Lifting to Z (by rational reconstruction or by the integrality of the compiled coefficients) is not worked out here.

## 4. Relation to known cryptanalysis

- The rank structure of Section 2 is the bilinear analogue of the low-rank central maps that MinRank attacks exploit in multivariate schemes: Goubin and Courtois broke TTM this way (ASIACRYPT 2000), Kipnis and Shamir broke balanced oil-and-vinegar by recovering the oil space from the characteristic polynomial structure (CRYPTO 1998), and Beullens' rectangular MinRank attack broke the Rainbow parameter sets (CRYPTO 2022). KNOWN techniques; their application to compiled B-systems is Corollary 3.4.
- Matrix code equivalence for random codes is the MEDS assumption; Proposition 2.4 shows compiled codes are not random, so MEDS-type hardness says nothing about recovering the mask here.

## 5. What a bilinear trapdoor would need

From Sections 1–3 and the companion packages: (i) a public bipartition, so one-sided underdetermination (ρ r ≥ s p') must be avoided, otherwise anyone inverts by linear algebra; (ii) a mask in GL_s × GL_r × GL_r only; (iii) a central code whose slices, and whose two flattenings, have no small-rank elements, which rules out every circuit of local gates. Whether any trapdoor-invertible family satisfies (iii) is OPEN.

## 6. Self-check

- Proposition 2.1: comm rows have the right side β(L_E a_i, y^X_j) with L_E a_i a combination of left frame unknowns, still a single term. Checked against the compiler description.
- Proposition 2.4: the count q^{4r} over-counts (pairs (u_1v_1^T, u_2v_2^T) give the same matrix many times); an upper bound is all that is used.
- Attack 3.1: if v is chosen in the kernels of several low-rank N(e_c) simultaneously, W_v contains their span; intersections across different v separate them, under Heuristic 3.3.
- Weakest step: Heuristic 3.3. Without it only Propositions 2.1–2.4 and 3.2 are proved, and the kill is not rigorous.

## References

L. Goubin, N. T. Courtois, Cryptanalysis of the TTM cryptosystem, ASIACRYPT 2000. A. Kipnis, A. Shamir, Cryptanalysis of the oil and vinegar signature scheme, CRYPTO 1998. A. Kipnis, J. Patarin, L. Goubin, Unbalanced oil and vinegar signature schemes, EUROCRYPT 1999. W. Beullens, Breaking Rainbow takes a weekend on a laptop, CRYPTO 2022. T. Chou et al., Take your MEDS: digital signatures from matrix code equivalence, AFRICACRYPT 2023. J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309. Repository packages: FeasibleManinBilinearSystems, BoundedBilinearSystemsAsStructuredQuadraticSystems, PlantedBilinearSystemsOneWaynessAndAttacks.
