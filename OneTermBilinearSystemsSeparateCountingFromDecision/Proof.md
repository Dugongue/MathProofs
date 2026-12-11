# Proofs

Informal, not independently audited.

## 0. Setting

B: ℤ^m × ℤ^n → ℤ^p is a fixed nonzero bilinear map. A **B-system** has left unknowns u_1, …, u_s ∈ ℤ^m, right unknowns v_1, …, v_t ∈ ℤ^n and rows Σ_{(i,j)} a_{qij} B(u_i, v_j) = c_q ∈ ℤ^p. It is **one-term** if every row has the form B(u_i, v_j) = c_ij, and it has **at most k terms** if every row has at most k nonzero a_{qij}. A **value box** is [−N, N] or [0, N] for every coordinate, N in unary. For Theorem 4 we allow arbitrary finite regions X ⊆ ℤ^m, Y ⊆ ℤ^n (left unknowns in X, right unknowns in Y).

A binary relation R ⊆ P × Q is rectangular if (a, c), (a, d), (b, d) ∈ R imply (b, c) ∈ R.

**Cited (opened): Dyer–Richerby, arXiv 1003.3879, Lemma 24** (Bulatov–Dalmau). For a finite domain D and a relation R ⊆ D^r that is not rectangular as a binary relation on D^k × D^{r−k}, #CSP({R}) is #P-complete. The proof counts graph homomorphisms G → G_R for bipartite G = (V₁ ∪ V₂, E) as the sum of the counts of two instances: "R(x̄_i, x̄_j) for ij ∈ E, i ∈ V₁, j ∈ V₂" and the same with V₁ and V₂ exchanged; x̄_i is a k-tuple of variables for i on the first side and an (r − k)-tuple on the second.

## 1. Counting one-term systems

**Theorem 1.** For every nonzero B and every N ≥ 1, counting solutions in [−N, N] (or in [0, N]) of homogeneous one-term systems is #P-complete (Turing reductions, two oracle calls). Every such system is solvable.

*Proof.* Let D = [−N, N] (or [0, N]) and R₀ = {(x, y) ∈ D^m × D^n : B(x, y) = 0} ⊆ D^{m+n}. Since B ≠ 0 there are standard basis vectors e_k ∈ ℤ^m, f_l ∈ ℤ^n with B(e_k, f_l) ≠ 0; both lie in the box because N ≥ 1. Then (0, f_l), (0, 0), (e_k, 0) ∈ R₀ and (e_k, f_l) ∉ R₀, so R₀ is not rectangular on D^m × D^n. By Lemma 24, #CSP({R₀}) is #P-complete, and the instances in its proof are exactly homogeneous one-term B-systems: the tuples x̄_i of the first side are the coordinate tuples of left unknowns u_i, those of the second side are right unknowns v_j, and every constraint reads B(u_i, v_j) = 0. (In the exchanged instance the vertices of V₂ carry left unknowns; it is again a one-term B-system.) Membership in #P is clear. The all-zero assignment solves every homogeneous system. ∎

## 2. Deciding one-term systems of rank one

An integral bilinear map of rank 1 has the form B(u, v) = λ(u) μ(v) w with λ: ℤ^m → ℤ, μ: ℤ^n → ℤ nonzero linear forms and w ∈ ℤ^p ∖ {0} (a rank-one integer matrix is a column times a row; absorb the content into w).

**Theorem 2.** For rank-one B and a value box, one-term systems are decidable in polynomial time.

*Proof.* Let Λ = λ(box) and M = μ(box); they are finite sets of integers of size O(N), they contain 0, and every value in Λ (resp. M) is attained by a box vector computable in polynomial time. A row B(u_i, v_j) = c_ij is solvable only if c_ij ∈ ℤw; write c_ij = γ_ij w (otherwise answer NO). The system is then equivalent to the value system α_i β_j = γ_ij with α_i ∈ Λ, β_j ∈ M: any solution of the value system lifts to the box by choosing preimages.

Let E≠ be the rows with γ ≠ 0 and E₀ those with γ = 0, and F the set of value unknowns occurring in E≠; they must be nonzero. If a row of E₀ has both unknowns in F, answer NO. Otherwise set every unknown outside F to 0 (allowed, 0 ∈ Λ ∩ M); this satisfies E₀. For each connected component of the bipartite graph of E≠ pick a root, try each of its O(N) nonzero values, propagate β_j = γ_ij / α_i and α_i = γ_ij / β_j along a spanning tree (failing if a quotient is not an integer of the right set), and check all rows of the component. The total time is polynomial in the input and N. ∎

Remark. With N in binary (bit box), the same value system becomes "a divisor of γ in an interval", which is the rank-one cell of FeasibleShadowOfUndecidabilityThresholds, Theorem 5; its complexity is open.

## 3. Two terms per row: NP-completeness for d·uv

**Theorem 3.** Let B(u, v) = d·uv on ℤ × ℤ (d ≠ 0) and the box [0, 1]. Systems whose rows are B(u_i, v_j) = c or B(u_i, v_j) + B(u_k, v_l) = c are NP-complete, and there is a parsimonious reduction from CSP({S}) below.

*Proof.* Divide every row by d. Let S = {(x, y, z, w) ∈ {0, 1}^4 : xy + zw = 1} (integer sum). S is not 0-valid (0000), not 1-valid (1111 gives 2), not Horn ((1100) ∧ (0011) = 0000 ∉ S), not dual Horn ((1100) ∨ (0011) = 1111 ∉ S), not affine ((1100) ⊕ (0011) ⊕ (1011) = (0100) ∉ S, with (1011) ∈ S), and not bijunctive (the majority of (1100), (0111), (1011) ∈ S is 1111 ∉ S). By Schaefer's theorem CSP({S}) is NP-complete.

Reduction. Given an instance of CSP({S}) with Boolean variables t, introduce a left unknown t_U, a right unknown t_V and a right unknown s_t, and two pinned unknowns o_U, o_V with the row o_U o_V = 1 (in [0, 1] this forces o_U = o_V = 1). Add the rows

  t_U o_V + o_U s_t = 1,  o_U s_t + o_U t_V = 1,

which force s_t = 1 − t_U and t_V = 1 − s_t = t_U. Each constraint S(a, b, c, e) becomes the row a_U b_V + c_U e_V = 1 (the product is symmetric, so the left/right typing can always be chosen this way). Every row has at most two terms with coefficient 1. Solutions correspond bijectively to solutions of the CSP instance, since all auxiliary unknowns are determined. Membership in NP is clear. ∎

So for d·uv: one term per row gives P (Theorem 2) and two terms give NP-completeness, while counting is #P-complete already with one term (Theorem 1).

## 4. Free symmetries and modular counts

**Theorem 4.** Let U be a finite group acting on ℤ^m and on ℤ^n by linear maps u ↦ g·u, v ↦ g*·v with B(g·u, g*·v) = B(u, v), such that g·X = X and g*·Y = Y, and such that g ≠ 1 fixes no nonzero vector of ℤ^m and no nonzero vector of ℤ^n. Then for every B-system S,

  #{solutions of S with u_i ∈ X, v_j ∈ Y} ≡ [all c_q = 0] (mod |U|).

*Proof.* U acts on assignments by g·(u_i, v_j) = (g·u_i, g*·v_j). This preserves every term B(u_i, v_j), hence every row, and preserves the regions, so it permutes the solutions. If an assignment has some nonzero unknown, its stabiliser fixes that unknown and is therefore trivial, so its orbit has exactly |U| elements. The only remaining assignment is the all-zero one, which is a solution iff all c_q = 0. ∎

**Corollary 5 (instances).**
(a) Any B, symmetric box, U = {±1} acting by (−u, −v): mod 2. This is FeasibleManinBilinearSystems, Theorem 3.2.
(b) O = ℤ[i] and B an O-bilinear map O^m × O^n → O^p viewed over ℤ; X, Y products of squares [−N, N]² per O-coordinate; U = μ₄ acting by (ζu, ζ^{−1}v): B(ζu, ζ^{−1}v) = B(u, v) by O-bilinearity, multiplication by i maps a square to itself, and ζu = u with ζ ≠ 1 forces u = 0 since O is a domain. Counts are ≡ [c = 0] mod 4.
(c) O = ℤ[ω], regions {|x| ≤ R} per coordinate (stable under all units): mod 6. More generally O = ℤ[ζ_n] with unit-stable regions: mod |μ(O)|.
(d) The dot product on ℤ^{2k}, cube boxes, U generated by the rotation (x₁, x₂) ↦ (−x₂, x₁) on each coordinate pair acting on both sides: it is an isometry of order 4, maps cubes to cubes, and its non-trivial powers (rotation, −1, inverse rotation) fix no nonzero vector: mod 4.
(e) The E₈ lattice realised as the icosian ring (Conway–Sloane), with B its bilinear form and X = Y = {x : Q(x) ≤ R}. Left multiplication by the 120 unit icosians preserves the quaternion norm and hence the form and the balls, and gx = x with g ≠ 1 forces x = 0 in a division algebra: mod 120. The cyclic group generated by a Coxeter element of W(E₈) (order 30, eigenvalues e^{2πik/30} with k ∈ {1, 7, 11, 13, 17, 19, 23, 29}, all coprime to 30, so no non-trivial power has eigenvalue 1) gives mod 30 by itself.

Translated to topology (via the intersection form of a closed oriented 4-manifold; the E₈ manifold exists by Freedman), these are congruences for the number of tuples of homology classes in symmetric regions realising a prescribed linear combination of intersection numbers.

**Theorem 6 (no symmetry, no congruence).** For B = d·uv and the box [0, 1], counting solutions of B-systems is #P-complete under parsimonious reductions (FeasibleManinBilinearSystems, Theorem 3.3). Hence for every prime p, deciding whether the count is ≢ 0 (mod p) is Mod_pP-hard, and no congruence of the kind in Theorem 4 holds for any modulus > 1.

*Proof.* A parsimonious reduction from #SAT transfers Mod_pP-completeness of #SAT mod p. The instances of Theorem 3.3 have nonzero right sides (their frame rows) and realise every value of #SAT, including values ≢ 0 mod p, so no congruence count ≡ [c = 0] mod k with k > 1 can hold. ∎
