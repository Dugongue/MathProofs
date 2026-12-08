# Polynomial isomorphism of Manin bilinear problems

Written proof, not independently audited.

## 0. Setting

For a nonzero bilinear map B: Z^m × Z^n → Z^p, QBLIN(B) is the set of B-systems Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q (integer coefficients and right sides in binary; rows given as lists of terms (coefficient, i, j)) that have an integer solution. BQBLIN(B) is the set of pairs (S, 1^N) such that S has a solution with all coordinates in [−N, N], and BQBLIN_N(B) fixes N. HALT is the set of triples ⟨M, x, w⟩ such that the Turing machine M halts on x (w is ignored); it is Σ⁰₁-complete and trivially paddable.

Inputs used.
- (BH) Berman–Hartmanis (1977): if A ≤_p B and B ≤_p A and both have polynomial-time padding functions with polynomial-time inverses, then A and B are p-isomorphic (there is a polynomial-time bijection h with polynomial-time inverse and x ∈ A ⟺ h(x) ∈ B). The proof does not use membership in NP.
- (KB) ManinBilinearManuscript, Theorem A and Lemma "layered arithmetic predicates": for every c.e. set K there is a polynomial-time map from binary inputs to B-systems with two terms ±B(u_i, v_j) per row and right sides in a fixed finite set F_B, solvable exactly on K. (Project result, unaudited; it uses Koymans–Pagano.)
- FeasibleManinBilinearSystems (companion package): the map φ ↦ S_φ, NP-complete constant-box problems.
- (Ag) Agrawal's first-order isomorphism theorem: sets complete for NP under first-order reductions are first-order isomorphic.

## 1. The unbounded problem is p-isomorphic to the halting set

**Lemma 1.1 (padding).** QBLIN(B) has a polynomial-time padding function with polynomial-time inverse, which moreover preserves the solution set.

*Proof.* If S has no unknowns, first add one pair (u_1, v_1) appearing in no row; this changes neither solvability nor, up to the free new pair, anything used later. Let T_k be the row (k, 1, 1), (−k, 1, 1) = 0, that is, k·B(u_1, v_1) − k·B(u_1, v_1) = 0, which every assignment satisfies. Put pad(S, w) = S followed by T_{1+w_1}, …, T_{1+w_ℓ} (w = w_1…w_ℓ ∈ {0,1}^ℓ) and a final row T_{ℓ+3}. Decoding: if the last row is T_k with k ≥ 3 and the k − 3 rows before it are of the form T_1 or T_2, strip them and read w. The input format lists terms literally, so these rows are not merged with anything. The solution set of pad(S, w) equals that of S. ∎

**Theorem 1.2 (PROVED, given KB).** For every nonzero B, QBLIN(B) ≅_p HALT. Consequently all the problems QBLIN(B), for all nonzero B of all dimensions, are pairwise p-isomorphic, and p-isomorphic to Hilbert's tenth problem over Z.

*Proof.* HALT ≤_p QBLIN(B) by (KB) applied to K = HALT. QBLIN(B) ≤_p HALT: S ↦ ⟨M_B, S, ε⟩ where M_B enumerates integer assignments and halts when one satisfies S. Both sets are paddable (Lemma 1.1, and the third component of HALT). Apply (BH). For Hilbert's tenth problem: HALT ≤_p H10(Z) by the Jones–Matiyasevich register-machine construction, which is polynomial-time; H10(Z) ≤_p HALT as above; H10(Z) is paddable by appending equations 0·z_1 = 0 encoded literally. ∎

*Remark.* By Myhill's theorem these sets are recursively isomorphic, which was implicit in the source theorem. The content here is that the isomorphism can be taken polynomial-time in both directions, for every B at once.

## 2. The bounded problem is isomorphic to SAT

**Theorem 2.1 (PROVED).** For every nonzero B:
(a) BQBLIN(B) ≅_p SAT, and BQBLIN_N(B) ≅_p SAT for every fixed N ≥ N_B.
(b) Given (Ag): these sets are first-order isomorphic to SAT.

*Proof.* (a) Both are NP-complete (companion package, Theorem 2.1). Padding as in Lemma 1.1 preserves the box condition (the padding rows add no unknowns once S has one pair), so both are paddable; SAT is paddable. Apply (BH). (b) The reduction φ ↦ S_φ is first-order: each output row is determined by one variable or one clause of φ, with fixed coefficients and unknown indices that are affine in the variable and clause indices, and N_B is a constant. NP-hardness under first-order reductions plus (Ag) gives the first-order isomorphism. ∎

*Remark (what fails for parsimony).* A p-isomorphism is a bijection on instances, not on solutions. The companion package shows that a solution-count-preserving reduction from #SAT to box counts on a symmetric box is impossible unless NP ⊆ RP, while counts up to an explicit polynomial-time factor are possible; on the box [0, 1] for B = d·uv exact parsimony holds.

## 3. Witness growth

For a B-system S let μ(S) be the least L such that S has a solution all of whose coordinates have bit length ≤ L (μ(S) = ∞ if S is unsolvable), and w_B(n) = max{μ(S) : S solvable, |S| ≤ n}.

**Theorem 3.1 (PROVED, given KB).** For every computable f: N → N there is n_0 with w_B(n) > f(n) for all n ≥ n_0.

*Proof.* Assume f nondecreasing (replace f by n ↦ max_{m ≤ n} f(m)). By Theorem 1.2 fix a p-isomorphism h: HALT → QBLIN(B); composing with padding we may assume h is length-increasing, |y| ≤ |h(y)| ≤ c(|y| + 1)^c. By the recursion theorem there is a machine M_* that knows its own code and acts on input 1^k as follows. Compute T_k = h(⟨M_*, 1^k, ε⟩) and n_k = |T_k|, and put q(m) = c(m + |M_*| + 8)^c. Search exhaustively for a solution of T_k with all coordinates of bit length ≤ f(q(n_k)). If one is found, loop forever; otherwise halt.

If M_* did not halt on 1^k, the search would have found a solution, so T_k ∈ QBLIN(B), so ⟨M_*, 1^k, ε⟩ ∈ HALT, a contradiction. So M_* halts on every 1^k, T_k is solvable, and μ(T_k) > f(q(n_k)). Since h is length-increasing and polynomially bounded, n_k ≤ n_{k+1} ≤ q(n_k) for a suitable choice of the constant in q, and n_k → ∞. For n_k ≤ n < n_{k+1}: w_B(n) ≥ w_B(n_k) ≥ μ(T_k) > f(q(n_k)) ≥ f(n_{k+1}) ≥ f(n). ∎

So on the full Manin problem the least witness size eventually exceeds every computable bound, while on the instances S_φ every solvable system has a constant-size solution. The NP layer and the Σ⁰₁ layer are separated by the witness size alone, not by the shape of the equations.

## 4. The topological end of the compiler (CONDITIONAL)

Let Y be a fixed simply connected finite simplicial complex that is not a rational H-space, and EXT(Y) the set of finite simplicial pairs (X, A) with a simplicial map A → Y that extends to X up to homotopy.

**Proposition 4.1 (CONDITIONAL).** Suppose the sphere-and-cell construction of Manin's Theorem 8.1, as written out in UniformTargetCompiler/Geometry.md, produces from a B-system with coefficients ±1 and right sides in a fixed finite set a simplicial pair of size linear in the number of terms (each term and each right side handled by a fixed triangulated gadget). Then HALT ≤_p EXT(Y), and EXT(Y) ≅_p HALT.

*Proof.* By (KB) HALT reduces in polynomial time to such systems, and by the hypothesis the topological stage is linear. EXT(Y) ≤_p HALT by enumerating simplicial maps on subdivisions together with homotopies (the c.e. upper bound of the source). Padding: add to X and A a disjoint family of paths whose lengths encode the padding string and a delimiter component, all mapped to a vertex of Y; extension is unchanged and the string is recovered from the components. Apply (BH). ∎

The hypothesis is about triangulation sizes: degree-k maps realised directly need at least |k| simplices, which is why the coefficients must first be reduced to ±1 (which (KB) does) and the right sides to a fixed finite set. We did not re-check the per-gadget sizes of the fat-wedge construction.

## 5. Self-check

- (BH) needs paddability with invertible padding on both sides; HALT as triples is paddable by construction, and the isomorphism transfers to the usual halting set by one more application of (BH).
- Theorem 3.1 uses that h is computable and length-increasing; the recursion theorem makes M_* depend on its own image under h, which is legitimate because h is a fixed total computable function.
- Theorem 2.1(b) needs NP-hardness under first-order reductions; the output of φ ↦ S_φ is a fixed template per variable and per clause, which is first-order definable from the clause list. The binary encodings of the fixed coefficients are constants.
- Weakest step: the polynomial-time bound in (KB), a project result that was not re-audited here; Theorem 1.2 and Theorem 3.1 depend on it, Theorem 2.1 does not.

## References

L. Berman, J. Hartmanis, On isomorphisms and density of NP and other complete sets, SIAM J. Comput. 6 (1977). M. Agrawal, The first-order isomorphism theorem, FSTTCS 2001. J. P. Jones, Yu. V. Matiyasevich, Register machine proof of the theorem on exponential Diophantine representation of enumerable sets, J. Symbolic Logic 49 (1984). J. Myhill, Creative sets (1955). F. Manin, Rational homotopy type and computability, arXiv:2007.10632. B. Koymans, C. Pagano (Hilbert's tenth problem over finitely generated rings). Repository packages: BilinearDiophantineUndecidability, ManinBilinearManuscript, UniformTargetCompiler, FeasibleManinBilinearSystems, PolynomialIsomorphismOfDiophantineEncodingsOfNP.
