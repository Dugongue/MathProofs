# Bounded bilinear systems as structured multivariate quadratic systems: dictionary and field attacks

Written proof, not independently audited.

## 0. Setting

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map with structure tensor (B^t_{kl}), B(u, v)_t = Σ_{k,l} B^t_{kl} u_k v_l. A B-system (FeasibleManinBilinearSystems, §0) has left unknowns u_1..u_r ∈ Z^m, right unknowns v_1..v_r ∈ Z^n, a coefficient array a = (a^{(q)}_{ij}) ∈ Z^{s×r×r} and right sides c_q ∈ Z^p:

  (S)  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q,  1 ≤ q ≤ s.

Over a field F (for instance F_q, reducing B and a) the same definition applies. Write f_a(U, V) for the left side. A_q denotes the r × r matrix (a^{(q)}_{ij}).

## 1. Dictionary

**Proposition 1.1 (Kronecker form; PROVED).** Order the left unknowns as U = Σ_i e_i ⊗ u_i ∈ Z^r ⊗ Z^m and the right ones as V ∈ Z^r ⊗ Z^n. Then (S) is the bilinear system with s·p scalar equations

  U^T (A_q ⊗ B^t) V = c_{q,t},  1 ≤ q ≤ s, 1 ≤ t ≤ p,

so its coefficient 3-tensor is the Kronecker product a ⊗ B ∈ Z^{sp} ⊗ Z^{rm} ⊗ Z^{rn}. Conversely a bilinear system in X ∈ Z^{rm}, Y ∈ Z^{rn} is a B-system for this B exactly when its coefficient tensor lies in Z^s ⊗ Z^r ⊗ Z^r ⊗ (B) after the identifications above, i.e. its coefficient matrices are A_q ⊗ B^t.

*Proof.* B(u_i, v_j)_t = u_i^T B^t v_j; sum with weights a^{(q)}_{ij}. ∎

**Corollary 1.2 (PROVED).** For B(u, v) = d·uv on Z × Z (d ≠ 0) the B-systems are exactly the bipartite bilinear systems Σ_{i,j} a^{(q)}_{ij} x_i y_j = c_q (right sides divisible by d), with no restriction on the coefficient matrices. Over a field, with d invertible, they are exactly all bilinear systems in two blocks of r unknowns.

**Proposition 1.3 (bipartite = two public isotropic subspaces; PROVED).** Let P = (P_1, …, P_t) be quadratic forms on F^{a+b} = L ⊕ R (char F ≠ 2 not needed: quadratic forms as polynomials). P is a bilinear system in the split (L, R) (every monomial is one L-coordinate times one R-coordinate) if and only if every P_k vanishes identically on L and on R.

*Proof.* P_k(ℓ + ρ) = P_k(ℓ) + P_k(ρ) + P̃_k(ℓ, ρ) with P̃_k the polar form; the monomials inside L are exactly P_k|_L, inside R exactly P_k|_R. ∎

*Dictionary with oil-and-vinegar.* A UOV public key (Kipnis–Patarin–Goubin 1999) is a quadratic map F^{o+v} → F^o vanishing on one hidden subspace O of dimension o; the trapdoor is: fix the vinegar part, then the equations are linear in the oil part. Proposition 1.3 says a B-system is a quadratic map with two complementary isotropic subspaces, both public. So a B-system over a field is an oil-and-vinegar system whose oil space is public, on both sides, and the UOV inversion is available to everyone: fix U, the system is linear in V. Section 2 makes this into an attack. Over Z with a box the linear system in V is a bounded integer linear system, which is where the box carries all hardness (Section 4).

**Proposition 1.4 (bilinear systems are Kipnis–Shamir MinRank models; PROVED).** For scalar B over F, put M(x) = (Σ_i a^{(q)}_{ij} x_i)_{q, j}, an s × r matrix linear in x. Then:
(a) (homogeneous) (x, y) with y ≠ 0 solves all rows with c = 0 ⟺ y ∈ ker M(x) ⟺ rank M(x) < r (for some y);
(b) (inhomogeneous) x is the left part of a solution ⟺ the s × (r + 1) matrix [M(x) | −c] has a kernel vector with last coordinate 1; when M(x) has rank r this is ⟺ rank [M(x) | −c] ≤ r.
So solving a scalar B-system is the MinRank problem for the affine matrix family x ↦ [M(x) | −c] (r variables, s × (r + 1) matrices, target rank r), and the bilinear system itself is exactly the Kipnis–Shamir modelling of that MinRank instance (kernel vector y as the second block).

*Proof.* Row q reads Σ_j M(x)_{qj} y_j = c_q. ∎

The Kipnis–Shamir modelling of MinRank (Kipnis–Shamir 1999) is KNOWN; Proposition 1.4 only records that it is literally the scalar case of (S). For general B the same holds with M(x) replaced by the sp × rn matrix of V ↦ f_a(U, V).

**Proposition 1.5 (equivalence of B-systems is matrix code equivalence; PROVED).** For (k, g, h) ∈ GL_s(F) × GL_r(F) × GL_r(F) put A'_q = Σ_{q'} k_{qq'} g^T A_{q'} h and c' = kc. Then (U, V) ↦ (U', V') with u_{i'} = Σ_i g_{i'i} u'_i, v_{j'} = Σ_j h_{j'j} v'_j is a bijection from solutions of (a', c') to solutions of (a, c). Every such change of unknowns that keeps the B-system shape (left unknowns combined among themselves by a matrix acting only on the index i, right ones on the index j) is of this form. For c = 0 and linearly independent A_q, "equivalent by such a change" is exactly matrix code equivalence of the matrix codes span(A_q) and span(A'_q): MCE, which is polynomial-time equivalent to alternating trilinear form equivalence and complete for the class TI of Grochow and Qiao (KNOWN: Grochow–Qiao; see also the MEDS signature scheme, which bases security on MCE). The map B plays no role.

*Proof.* Expand f_{a'}(U', V')_q = Σ_{q'} k_{qq'} Σ_{i', j'} a^{(q')}_{i'j'} B(Σ_i g_{i'i} u'_i, Σ_j h_{j'j} v'_j) = (k f_a(U, V))_q. ∎

Consequences for the seed "random B-systems with the same solution count or the same centre give a hard isomorphism problem":
- the adjoint ring 𝒜 and its centre C depend on B only, so all B-systems share them; "same centre" carries no information (seed KILLED as stated);
- over F_q, solution counts are invariants of the action of Proposition 1.5; over Z with the box [−N, N] the action must preserve the box, which forces g and h to be signed permutation matrices (the linear maps of R^r preserving the cube are the signed permutations, for every N ≥ 1); box counts are invariants of that smaller action, and box equivalence becomes a monomial-equivalence problem for matrix codes, of the kind that is Graph-Isomorphism-hard and not expected NP-complete (as for permutation code equivalence, Petrank–Roth 1997). These two statements are elementary; the complexity placement of monomial matrix code equivalence is not checked here.

**Question 1.6 (OPEN).** Does a ⊗ B ≅ a' ⊗ B under the full group GL(F^{sp}) × GL(F^{rm}) × GL(F^{rn}) imply that a and a' are equivalent under Proposition 1.5? (The converse is clear.) If yes, hiding the Kronecker shape by a general linear change of all coordinates would not create new isomorphism classes.

## 2. One-sided underdetermination: easy over every finite field

Let P' ⊆ F_q^p be the span of the image of B, p' = dim P', and let ρ ≥ 1 be the least rank of a bilinear form λ∘B: F_q^m × F_q^n → F_q, λ ∈ (F_q^p)^* with λ|_{P'} ≠ 0. (ρ = 1 for scalar B.)

**Theorem 2.1 (PROVED).** Let r ≥ m and fix any U whose vectors u_1..u_r span F_q^m. For a uniform in F_q^{s×r×r},

  Pr_a[ V ↦ f_a(U, V) is not onto (P')^s ] < q^{s p' − ρ r}.

Hence if ρ r ≥ s p' + k, then with probability at least 1 − q^{−k} over a, every right side c ∈ (P')^s (in particular every c in the image of f_a) has a solution, computed by Gaussian elimination in O((rn + sp)^3) field operations. The same holds with left and right exchanged (with r ≥ n).

*Proof.* The linear map L_U: V ↦ f_a(U, V) is not onto (P')^s iff some nonzero Λ = (λ_1, …, λ_s) with λ_q ∈ (P')^* kills its image. Extend each λ_q to F_q^p. Then

  Λ(L_U V) = Σ_j Σ_q (λ_q∘B)(w^{(q)}_j, v_j),  w^{(q)}_j := Σ_i a^{(q)}_{ij} u_i,

and this vanishes for all V iff for every j, Ψ_Λ(w^{(1)}_j, …, w^{(s)}_j) = 0, where Ψ_Λ: (F_q^m)^s → (F_q^n)^*, (w^q)_q ↦ Σ_q (λ_q∘B)(w^q, ·), is linear of rank at least rank(λ_{q_0}∘B) ≥ ρ for any q_0 with λ_{q_0} ≠ 0. Since the u_i span F_q^m, the linear map (a^{(q)}_{1j}, …, a^{(q)}_{rj}) ↦ w^{(q)}_j is onto F_q^m, so the w^{(q)}_j are uniform and independent over (q, j) (they depend on disjoint coordinates of a). So for fixed Λ the probability is at most q^{−ρ r}. There are fewer than q^{sp'} choices of Λ. ∎

*Remark 2.2.* For scalar B the condition is r ≥ s + k: a bilinear system in two blocks of r unknowns with fewer than r equations is solvable by linear algebra for almost every coefficient array, whatever the right side. This is the "public oil" inversion of Proposition 1.3, and it is the reason the hard window for scalar bilinear systems starts at s ≈ r, not at s ≈ 2r as dimension counting alone suggests.

## 3. Overdetermination: linearisation

**Theorem 3.1 (PROVED).** Suppose the s × r² matrix of a (rows indexed by q, columns by pairs (i, j)) has rank r² (so s ≥ r²). Then from (a, c) one computes the Gram tensor G_{ij} = B(u_i, v_j) ∈ F^p of any solution, by solving a ⊗ id_p · G = c. Moreover:
(a) for scalar B, or more generally p' = 1, a solution is computed from G in polynomial time over every field;
(b) for fixed B over F_q, a solution is computed from G in time poly(r) · r^{n} · q^{O(mn + n²)}, polynomial for q bounded by a polynomial;
(c) over Z with the box [−N, N] and fixed B, N: the same enumeration (Package "PlantedBilinearSystemsOneWaynessAndAttacks", Theorem 2.1) gives a deterministic polynomial-time algorithm on all such systems.

*Proof.* The linear map G ↦ (Σ a^{(q)}_{ij} G_{ij})_q is a ⊗ id_{F^p}, injective iff a is. (a) Write B(u, v) = (u^T M v)·w for a fixed vector w spanning P'. Then G = g w with g = U^T M V an r × r matrix of rank ρ_g ≤ μ := rank M. Factor g = P Q (P: r × ρ_g, Q: ρ_g × r). Choose S (ρ_g × m) with S M of full row rank ρ_g (possible since ρ_g ≤ μ), put X = (P S)^T, and solve S M Y = Q for Y; then X^T M Y = P Q = g. (b) Enumerate a set J of at most n indices and values v_j ∈ F_q^n (j ∈ J); for each i enumerate u ∈ F_q^m with B(u, v_j) = G_{ij} for j ∈ J; then for each j enumerate v ∈ F_q^n with B(u'_i, v) = G_{ij} for all i. For the guess J = a basis of the span of the planted v_j, with their planted values, every u passing the first test satisfies B(u, v) = B(u_i, v) for all v in that span, hence B(u, v_j) = G_{ij} for all j; then each planted v_j passes the second test, and the output pair has Gram tensor G, hence solves (S). (c) is the box version of (b). ∎

Linearisation never determines the individual products u_{ik} v_{jl} when p' < mn: the kernel of a ⊗ B as a linear map contains F^{r²} ⊗ ker(B: F^m ⊗ F^n → F^p). Theorem 3.1 shows the Gram tensor is enough.

## 4. The middle window and known attack costs (KNOWN results, applied)

The regimes above leave, for scalar B over F_q, the window r ≤ s < r² (and for general B, ρ r < s p' and s < r²). Known tools there:
- Gröbner bases for generic bilinear systems. Faugère, Safey El Din and Spaenlehauer (J. Symbolic Comput. 2011, Theorem 6.1) prove that a generic affine bilinear system with n_x + n_y equations in n_x + n_y unknowns has degree of regularity at most min(n_x, n_y) + 1. For B-systems with fixed B both blocks have Θ(r) unknowns (rm and rn), so this bound is linear in r and the resulting Macaulay-matrix cost is 2^{Θ(r)}; it is polynomial only when one block has O(1) unknowns, which never happens for B-systems with r → ∞.
- MinRank attacks via Proposition 1.4 (Kipnis–Shamir modelling, minors and support-minors modellings, Goubin–Courtois kernel search). The Goubin–Courtois kernel search costs about q^{R·⌈K/c⌉} for target rank R, K matrices and c columns; it is cheap when the target rank is small. Here the target rank is r out of r + 1 columns (the kernel has dimension 1), the opposite extreme, and minors of size r + 1 have degree r + 1: no polynomial regime results.
- Exhaustive and hybrid: guessing all left unknowns and solving the linear system in V costs q^{rm}·poly. Guessing only some left unknowns does not help Theorem 2.1, which needs many free unknowns on one side, not few.

**Conjecture 4.1 (CONJECTURE).** For scalar B over F_q (q fixed or polynomial), planted instances (a uniform, U, V uniform, c = f_a(U, V)) with r + ω(log r) ≤ s ≤ r^{2−ε} cannot be solved in time 2^{o(r)}. Evidence: the companion package reduces planted MQ with n unknowns and s' equations to this distribution-shape (r = n + 1, s = s' + n + 1, structured coefficients), so a 2^{o(r)} algorithm for all such structured instances would give 2^{o(n)} for planted MQ with s' = Θ(n), against the best known MQ algorithms; the conjecture for uniform a is not implied by that reduction.

## 5. Self-check

- Theorem 2.1, adversarial pass: the w^{(q)}_j are uniform only because the attacker's U spans F_q^m; the planted U is irrelevant (any preimage is acceptable). The bound counts all nonzero Λ on (P')^s, including those with several nonzero λ_q; the rank bound uses only one of them, which is valid since a sum of linear maps of independent arguments has rank at least that of any summand.
- Theorem 3.1 (b): the enumeration over J ranges over all subsets of size at most n' ≤ n, so no spanning hypothesis on the planted solution is needed.
- Proposition 1.5: "every shape-preserving change is of this form" refers to changes acting by g ⊗ 1 and h ⊗ 1; changes mixing the coordinates inside u_i do not preserve the B-system shape in general and are not claimed.
- Weakest step: Section 4 is a survey of known attacks applied to this shape, not a proof of hardness; Conjecture 4.1 is only a conjecture.

## References

A. Kipnis, J. Patarin, L. Goubin, Unbalanced oil and vinegar signature schemes, EUROCRYPT 1999. A. Kipnis, A. Shamir, Cryptanalysis of the HFE public key cryptosystem by relinearization, CRYPTO 1999. L. Goubin, N. Courtois, Cryptanalysis of the TTM cryptosystem, ASIACRYPT 2000. J.-C. Faugère, M. Safey El Din, P.-J. Spaenlehauer, Gröbner bases of bihomogeneous ideals generated by polynomials of bidegree (1,1): algorithms and complexity, J. Symbolic Comput. 46 (2011), arXiv:1001.4004. J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv:1907.00309. T. Chou, R. Niederhagen, E. Persichetti, T. H. Randrianarisoa, K. Reijnders, S. Samardjiska, M. Trimoska, Take your MEDS: digital signatures from matrix code equivalence, AFRICACRYPT 2023. E. Petrank, R. M. Roth, Is code equivalence easy to decide?, IEEE Trans. Inf. Theory 1997. Repository: FeasibleManinBilinearSystems.
