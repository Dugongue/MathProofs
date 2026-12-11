# Proofs

Throughout, K is a number field, S a finite set of places containing the archimedean ones, O = O_{K,S}, and O^× = μ_O × ⟨η_1, …, η_r⟩ with μ_O finite cyclic and η_j free generators (Dirichlet–Chevalley–Hasse, by name). For x ∈ O^× write x = ζ(x)·η^{e(x)} with ζ(x) ∈ μ_O and e(x) ∈ ℤ^r. For x ∈ (O^×)^k the *exponent matrix* E(x) ∈ ℤ^{k×r} has rows e(x_1), …, e(x_k).

**ELE(O)** (from ExponentialUnitEquationsInsideRankTwoCompletion): finite systems in unknowns ranging over O^× with constraints ε_iε_j = ε_k, ε_i = κ (κ ∈ O^×), and Σ c_kε_{i_k} = c_0 (c_k ∈ O). A set X ⊆ (O^×)^k is *ELE-definable* if it is the projection to k coordinates of the solution set of an ELE system.

## 0. Recheck of the premise

*Rank one (Theorem B of the earlier package).* The gap lemma says: if Σ_k b_kη^{n_k} = 0 is a minimal vanishing sum, consecutive distinct exponents differ by at most B. Its proof splits the sum into a low part L and a high part H at a gap. It bounds the low part at the place where |η| > 1 and the high part at the place where |η| < 1, uses δγ ∈ O at all other places, and applies the product formula to γ = Σ_L ≠ 0. We checked each inequality: the factor r² for complex places, the bound ∏_{v∉S}|δ|_v^{−1} = |δ|_{v_1}|δ|_{v_2}, and nonvanishing of γ by minimality. It is correct. So ELE(ℤ[1/p]) and ELE(O_K) for K real quadratic are decidable. The open completion cells at unit rank one are therefore **not** blocked by unit equations of any length. The proved but unresolved ingredients there are the mixed order constraints and the product gates (OrderRelationsAndClosedRoutesForSIntegerCompletion, table).

*Rank ≥ 2 (Theorem C).* The single-equation ELE system δb_1ε_1 + δb_2ε_2 + δb_3ε_3 = δ is solvable iff b_1x_1 + b_2x_2 + b_3x_3 = 1 has a solution in O^×. Correct as stated.

## 1. Theorem 1: structure of ELE-definable sets

A subgroup H ≤ (O^×)^N is of *character type* if H = H_L := {x : x^a = 1 for all a ∈ L} for some L ⊆ ℤ^N, where x^a = ∏ x_i^{a_i}.

**Lemma 1.1 (linear equations).** Let a_0, a_1, …, a_N ∈ K, not all of a_1, …, a_N zero. The set of x ∈ (O^×)^N with a_1x_1 + ⋯ + a_Nx_N = a_0 is a finite union of cosets of character-type subgroups.

*Proof.* Put I = {i ≥ 1 : a_i ≠ 0}, together with 0 if a_0 ≠ 0. Set x_0 := 1, a′_0 := −a_0, a′_i := a_i for i ≥ 1, and t_i := a′_ix_i. A solution means Σ_{i∈I} t_i = 0. Coordinates outside I are unconstrained. (Below, a_i stands for a′_i.)

Fix a solution x. Partition I into blocks such that each block sums to zero and no nonempty proper subset of a block sums to zero. Such a partition exists: remove a minimal nonempty vanishing subsum, note that the rest still sums to zero, and induct. Each block has at least two elements, since t_i ≠ 0. In each block B choose i_B ∈ B, taking i_B = 0 if 0 ∈ B. For i ∈ B ∖ {i_B} put z_i = x_i/x_{i_B} ∈ O^× and b_i = −a_i/a_{i_B}. Then Σ_{i∈B∖{i_B}} b_iz_i = 1. This solution is non-degenerate: a vanishing subsum over J ⊆ B ∖ {i_B} with J ≠ ∅ would give Σ_J t_i = 0, and J is a proper nonempty subset of B. The z_i lie in (O^×)^{|B|−1}, a group of finite rank. By Evertse–Schlickewei–Schmidt (arXiv math/0409604, Theorem 1.1) there are finitely many non-degenerate solutions of Σ b_iz_i = 1 in this group. There are finitely many partitions and choices of i_B. Hence every solution lies in one of finitely many sets

  C = {x : x_i = c_i·x_{i_B} for every block B and i ∈ B ∖ {i_B}}  (with x_0 = 1),

where each C is defined from a solution x* of the equation (c_i = x*_i/x*_{i_B}). Conversely every x ∈ C is a solution: the block sum is Σ_{i∈B} a_ic_ix_{i_B} = (x_{i_B}/x*_{i_B})·Σ_{i∈B} a_ix*_i = 0. Each C is the coset x*·H, where H = {x : x_i = x_{i_B} for i ∈ B, and x_i = 1 for i in the block containing 0} is of character type (relations x_ix_{i_B}^{−1} = 1 and x_i = 1). ∎

**Lemma 1.2.** The constraint ε_iε_j = ε_k defines H_L with L = {e_i + e_j − e_k}. The constraint ε_i = κ defines a coset of H_{\{e_i\}}. A nonempty intersection of cosets of H_{L_1} and H_{L_2} is a coset of H_{L_1} ∩ H_{L_2} = H_{L_1 ∪ L_2}. Hence the solution set of an ELE system in N unknowns is a finite union of cosets of character-type subgroups of (O^×)^N (Lemma 1.1, and distributivity of ∩ over finite ∪).

**Lemma 1.3 (exponent coordinates).** H_L = {x : (ζ(x_i))_i ∈ T_L and every column of E(x) lies in L^⊥}, where L^⊥ = {v ∈ ℤ^N : a·v = 0 for all a ∈ L} and T_L = {ζ ∈ μ_O^N : ζ^a = 1 for all a ∈ L}.

*Proof.* x^a = ∏ζ(x_i)^{a_i}·∏_j η_j^{Σ_i a_iE_{ij}}. This is 1 iff the torsion part ∏ζ(x_i)^{a_i} = 1 and Σ_i a_iE_{ij} = 0 for every j, because η_1, …, η_r are free modulo μ_O. ∎

**Definition.** For a sublattice M ⊆ ℤ^k and a subgroup T ⊆ μ_O^k, put G(T, M) = {x ∈ (O^×)^k : (ζ(x_i))_i ∈ T and every column of E(x) lies in M}. Call these subgroups *column-uniform*.

**Theorem 1.** Every ELE-definable subset of (O^×)^k is a finite union of cosets of column-uniform subgroups.

*Proof.* By Lemma 1.2 the solution set is a finite union of cosets γ·H_L ⊆ (O^×)^N. Projection is a homomorphism, so it maps a coset γH_L to the coset π(γ)π(H_L). By Lemma 1.3, π(H_L) = G(π(T_L), π(L^⊥)): projecting rows of E acts on each column separately, and the torsion and free parts are independent. ∎

**Remark.** Column-uniform subgroups are exactly those whose free part is invariant under every endomorphism of ⟨η_1, …, η_r⟩ applied in all coordinates simultaneously (right multiplication of E by integer matrices). ELE constraints cannot tell different units apart except through named constants and coincidences. Theorem 1 makes this precise.

## 2. Theorem 2: no common exponents

**Theorem 2.** Let λ, μ ∈ O^× be multiplicatively independent (λ^aμ^b = 1 only for a = b = 0). Then G_+ = {(λ^n, μ^n) : n ∈ ℕ} and G = {(λ^n, μ^n) : n ∈ ℤ} are not ELE-definable.

*Proof.* Suppose G_+ (the same argument works for G) is a finite union of cosets γ_iG(T_i, M_i). Some coset γ·G(T, M) contains (λ^n, μ^n) for infinitely many n. Take two of them, n_1 ≠ n_2, and put d = n_1 − n_2. The quotient h = (λ^d, μ^d) lies in G(T, M), so the columns of E(h) = d·[e(λ); e(μ)] lie in M. Independence of λ, μ implies that e(λ), e(μ) are linearly independent: if ae(λ) + be(μ) = 0 then λ^aμ^b ∈ μ_O, so λ^{aw}μ^{bw} = 1 with w = |μ_O|, hence a = b = 0. So the 2 × r matrix [e(λ); e(μ)] has rank 2, its columns span a sublattice of ℤ² of rank 2, and so does M. A rank-2 sublattice of ℤ² has finite index m, so (m, 0) ∈ M. The element g = (η_1^m, 1) has torsion part (1, 1) ∈ T and exponent matrix with columns (m, 0), (0, 0), …, so g ∈ G(T, M). Therefore (λ^{n_1}η_1^{mt}, μ^{n_1}) ∈ γG(T, M) ⊆ G_+ for every t ∈ ℤ. Membership in G_+ means λ^{n_1}η_1^{mt} = λ^n and μ^{n_1} = μ^n for some n. The second equation forces n = n_1, since μ has infinite order. Then η_1^{mt} = 1, which is false for t ≠ 0. ∎

**Corollary 2.1.** Let u_n = Σ_{i=1}^k c_iλ_i^n with λ_i ∈ O^×, and suppose ⟨λ_1, …, λ_k⟩ has rank ≥ 2. Then the orbit {(λ_1^n, …, λ_k^n)} is not ELE-definable. *Proof.* Pick two multiplicatively independent roots λ_i, λ_j (they exist because the rank is ≥ 2). If the orbit were definable, its projection to the coordinates i, j, which is G_+ for (λ_i, λ_j), would be definable. ∎

So the natural encoding of a Skolem instance ("∃ ε ∈ orbit with Σ c_iε_i = 0") is not an ELE system once the roots have rank ≥ 2.

## 3. Propositions 3 and 4: what ELE can see is Skolem-trivial or Skolem-free

Bacik–Ouaknine–Worrell (2507.11234, §1) record that every recurrence can be effectively split into finitely many interleaved subsequences u_{Ln+j}, each identically zero or non-degenerate (no ratio of distinct roots is a root of unity). The roots of u_{Ln+j} are L-th powers of roots of u. Below, "Skolem-trivial" means: after this splitting, each non-degenerate piece has a dominant root at some place v. Then its zeros are computable by Bilu, Proposition 1.3.

**Proposition 3.** If the roots of u generate a group of rank ≤ 1, then u is Skolem-trivial.

*Proof.* The roots lie in μ'·⟨θ⟩ for a finite group μ' of roots of unity and some θ of infinite order (structure of finitely generated abelian groups; for rank 0 all roots are roots of unity and the non-degenerate pieces have one root). So the roots of a non-degenerate piece are λ_i = ζ_iθ^{k_i} with the k_i pairwise distinct, since λ_i/λ_j = (ζ_i/ζ_j)θ^{k_i−k_j} is not a root of unity. θ is not a root of unity, so by Kronecker (Bilu, Proposition 2.1) there is a place v with |θ|_v ≠ 1. The root with the largest k_i (if |θ|_v > 1) or the smallest (if |θ|_v < 1) is the unique dominant root at v. ∎

**Proposition 4.** If the roots of u lie in a number field K that has a real embedding σ, then u is Skolem-trivial.

*Proof.* Use the place v given by σ. In a non-degenerate piece, two roots with |σ(λ_i)| = |σ(λ_j)| would have σ(λ_i/λ_j) = ±1, hence λ_i/λ_j = ±1, a root of unity, unless i = j. So the moduli are distinct and the dominant root at v is unique. ∎

**Theorem 5 (separation).** Let O be a ring of S-integers in a number field with a real place and with unit rank ≥ 2. Examples: ℤ[1/6], ℤ[1/pq], ℤ[√2, 1/p], the integers of a totally real cubic field. Then:
- (a) the Skolem problem restricted to recurrences with roots in O^× and coefficients in K is decidable (Proposition 4);
- (b) ELE(O), and therefore COMPL₂(O) (Theorem A of the earlier package), contains the problem "does b_1x_1 + b_2x_2 + b_3x_3 = 1 have a solution in O^×?" (Theorem C there). To our knowledge no decision procedure is known; the finiteness theorems for non-degenerate solutions (Evertse; van der Poorten–Schlickewei; Evertse–Schlickewei–Schmidt) are ineffective.

So the multiplicative data that ELE(O) can use produces only Skolem-trivial recurrences, while the unit equations themselves remain open. The barrier of the open completion cells at unit rank ≥ 2 is not the Skolem barrier.

## 4. Theorem 6: three terms are decidable at every rank

**Theorem 6.** For every ring of S-integers O, the subproblem ELE₃(O) (every linear equation has at most three nonzero terms after merging repeated unknowns, the constant counting as a term) is decidable, modulo the effective solution of two-unknown S-unit equations ax + by = 1 (Baker; Győry; by name, not opened).

*Proof.* Treat each linear equation. With one term (cε = c_0) the unknown is fixed. With two terms: c_1ε_1 + c_2ε_2 = 0 forces ε_1/ε_2 = −c_2/c_1, which must be a unit; c_1ε_1 = c_0 fixes ε_1. With three terms: c_1ε_1 + c_2ε_2 = c_0 (c_0 ≠ 0) has finitely many effectively computable solutions by Baker–Győry; c_1ε_1 + c_2ε_2 + c_3ε_3 = 0 becomes (−c_1/c_3)(ε_1/ε_3) + (−c_2/c_3)(ε_2/ε_3) = 1, again with finitely many effectively computable values of (ε_1/ε_3, ε_2/ε_3). So each equation is equivalent to a finite effective disjunction of conditions of the form ε_i = ρε_j or ε_i = ρ with ρ ∈ O^×. Guess one disjunct per equation. What remains is a system of monomial equations over O^× ≅ μ_O × ℤ^r: a finite check on the torsion parts and a system of integer linear equations in the exponent vectors, decidable by Smith normal form. Discrete logarithms in O^× are computable (standard algorithmic number theory, by name). ∎

Together with Theorem C of the earlier package, the effective/ineffective threshold inside ELE is therefore exactly four terms in one equation, at unit rank ≥ 2.

## 5. Theorem 7: the common upper bound

Let **EffESS** be the statement: there is an algorithm that, given a finitely generated Γ ≤ (K^×)^n and b ∈ (K^×)^n, lists all non-degenerate solutions of b_1x_1 + ⋯ + b_nx_n = 1 in Γ (by ESS Theorem 1.1 there are finitely many). This is an unproved effective strengthening.

**Theorem 7.** EffESS implies that ELE(O) is decidable for every O.

*Proof.* As in Theorem B of the earlier package, with EffESS replacing the gap lemma. Guess the torsion parts. For each linear equation guess the partition of its terms into minimal vanishing blocks and the representative of each block. EffESS lists the finitely many values of the ratios ε_i/ε_{i_B} in each block. The rest is a monomial system, as in Theorem 6. Soundness and completeness are as in Lemma 1.1. ∎

EffESS also implies decidability of Skolem: split a minimal vanishing subsum of Σc_iλ_i^n by its minimal blocks; the ratios (λ_i/λ_j)^n are then among finitely many listed values, and they determine n unless λ_i/λ_j is a root of unity. We regard this as folklore; it is recorded in AnnouncedSkolemAndPositivityStatementsConsistency, Proposition 4.1. This common hypothesis is the only connection we found between the two problems.

## 6. Item 8: why no reduction, and which reductions would mean anything

- Both COMPL₂(ℤ[1/p]) and Skolem are Σ⁰₁ (search for a completion; search for a zero). So if COMPL₂(ℤ[1/p]) is c.e.-complete, as the unit law predicts, then Skolem ≤_m COMPL₂(ℤ[1/p]) holds for trivial reasons, and conversely if Skolem were c.e.-complete. A reduction says something only if it is structural, for example through definable relations of the kind excluded by Theorem 2, or uniform in a way that survives decidability.
- Inside the proved fragments of COMPL₂(ℤ[1/p]): the unit fragment ELE has rank one, so every recurrence it can see is Skolem-trivial (Proposition 3, or Proposition 4 since ℚ has a real place). Exponent divisibility (θ^m − 1) | (θ^n − 1) and the order gadget a | κp^n − μ involve the single generator p. SL₂(ℤ)-type product gates link a fixed, bounded number of matrices, because the partial matrix is finite, so they cannot produce a power M^n with variable n of a fixed non-diagonal matrix. None of these produces a recurrence of order ≥ 5 with linked independent roots.
- Positivity needs order relations. Completion constraints are equations, and the embedding ℤ[1/p] ⊂ ℝ is not visible in them.

Neither direction is excluded by these remarks; they say only that the existing gadgets do not give a reduction.

## 7. What would make the verdict wrong

- A gadget in COMPL₂(O) for totally complex O of unit rank ≥ 2 that defines common exponents through product gates (open question 4). That would bring complex dominant roots of equal modulus into play, and possibly Skolem hardness.
- If three-unknown S-unit equations turn out to be decidable by a method special to existence (not listing all solutions), Theorem 5(b) loses its force, but the separation in (a) stands.
