# Proofs

Label: given the announced Alpöge statements (Dec 2026; proofs not public), used: 13 (EffectiveSubspace), through Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap; crossed with the ELE problem of ExponentialUnitEquationsInsideRankTwoCompletion and UnitEquationsAndTheSkolemProblem. Theorem 2 is unconditional. Derivations proved here.

## 0. The problem

O = O_{K,S} is a ring of S-integers of a number field K (S a finite set of finite places), so O^× = O_S^* ≅ μ_K × Z^ρ with ρ = |S| + r_1 + r_2 − 1 (Dirichlet–Chevalley–Hasse, cited by name). Fix generators: ζ of μ_K (order w) and η_1, …, η_ρ.

**ELE(O)** (as defined in ExponentialUnitEquationsInsideRankTwoCompletion): finite systems in unknowns ε_1, …, ε_N ∈ O^× with constraints
 (M1) ε_iε_j = ε_k, (M2) ε_i = κ with κ ∈ O^× named, (L) Σ_k c_kε_{i_k} = c_0 with c_k ∈ O.
After merging repeated unknowns in an (L) equation and deleting zero coefficients, its *length* is the number of nonzero terms, the constant counting as a term if c_0 ≠ 0. ELE_{≤m}(O) is the restriction to lengths ≤ m. Input: all constants as rational coordinate vectors in a fixed Q-basis of K, in binary; n is the input length; H := max of the heights of all constants, so H ≤ n.

Theorem A (statement 13): for x ∈ (O_S^*)^m solving Σ a_ix_i = 0 with no vanishing proper subsum and max h(a_i) ≤ H: h(x) ≤ U_m(d)(1 + H + Λ_S), with log₂ U_m(d) ≤ (32m)^{3m+68}(d+1)^7(1+⌊log₂(d+1)⌋)^7.

**Lemma 0.1 (exponents from heights).** There is C_O such that every u = ζ^aΠη_j^{e_j} ∈ O^× has max|e_j| ≤ C_O·h(u). Given u ∈ O^× (as an element of K), its exponent vector is computable in time polynomial in the bit size of u, and membership u ∈ O^× is decidable in that time.

*Proof.* Let ℓ(u) = (d_v log|u|_v)_{v∈S∪M_∞}. By the product formula Σ_v ℓ_v(u) = 0, so ‖ℓ(u)‖_1 = 2Σ_v ℓ_v(u)^+ = 2d·h(u). The vectors ℓ(η_j) are linearly independent (regulator ≠ 0), so e = R^+ℓ(u) for the fixed left inverse R^+ of the matrix R = (ℓ(η_j)). This gives the bound. To compute e: check that u is integral outside S and that its norm is an S-unit (both polynomial), compute ℓ(u) to precision 2^{−c n} (logs of conjugates: polynomial), round R^+ℓ(u) to the nearest integer vector, find a mod w by trying the w torsion values, and verify u = ζ^aΠη_j^{e_j} exactly. The candidate has height ≤ C'_O h(u), so the verification is polynomial. ∎

## 1. Theorem 1 (upper bounds, given 13)

**Theorem 1.** Fix O and m. Then ELE_{≤m}(O) ∈ NP. Over Q, ELE_{≤m}(Z[1/p_1⋯p_s]) ∈ NP even with the primes p_1, …, p_s part of the input. ELE(O) with unbounded lengths is decidable in time 2^{2^{O(n log n)}}.

*Certificate.* For every (L) equation E with terms T_E (plus the constant term 0 if c_0 ≠ 0):
(a) a partition of T_E ∪ {0} (or T_E) into blocks;
(b) for every block β ∌ 0 a base term b_β ∈ β and, for each k ∈ β, the exponent vector of an element ρ_k ∈ O^× with max|e| ≤ Y;
(c) for the block β_0 ∋ 0, the exponent vectors of elements σ_k ∈ O^× (k ∈ β_0 ∖ {0}) with max|e| ≤ Y.
Here Y := C_O·U_m(d)(1 + H + Λ_S) = O(n) for fixed O and m.

*Verification (deterministic polynomial time).* Compute every ρ_k, σ_k as an element of K: exponents are O(n), so heights are O(n) and repeated multiplication is polynomial. Check Σ_{k∈β} c_kρ_k = 0 for every β ∌ 0, and Σ_{k∈β_0∖0} c_kσ_k = c_0. Compute the exponent vectors of the named constants κ (Lemma 0.1). Write each unknown as ε_i = ζ^{a_i}Π_jη_j^{e_{ij}} with a_i ∈ Z/w, e_i ∈ Z^ρ. Then (M1), (M2), the block constraints ε_{i_k} = ρ_k·ε_{i_{b_β}}, and ε_{i_k} = σ_k are all linear: integer linear equations in the e_i, and linear congruences mod w in the a_i. The two systems are independent because O^× ≅ Z/w × Z^ρ. Accept iff both are solvable. Solvability of an integer linear system and of a linear system over Z/wZ is decided in polynomial time via Hermite or Smith normal form (Kannan–Bachem, cited by name).

*Soundness.* Let ε solve the linear-multiplicative system. For β ∌ 0: Σ_{k∈β} c_kε_{i_k} = ε_{i_{b_β}}Σ_{k∈β} c_kρ_k = 0. For β_0: Σ c_kε_{i_k} = Σ c_kσ_k = c_0. Adding the blocks gives E. The (M) constraints are part of the system.

*Completeness.* Let ε be a solution. In each equation E, write Σ c_kε_{i_k} + (−c_0)·1 = 0 and split the terms into minimal vanishing subsums (split off a minimal vanishing subsum repeatedly; the remainder still vanishes). A block β ∌ 0 is a non-degenerate equation Σ_{k∈β} c_kε_{i_k} = 0 with |β| ≤ m terms in O_S^*. By Theorem A and (F2), ρ_k := ε_{i_k}/ε_{i_{b_β}} has height ≤ U_m(d)(1 + H + Λ_S), and Lemma 0.1 bounds its exponents by Y. The block β_0 has unknowns ε_{i_k} (k ≠ 0) together with the unit 1 and coefficient −c_0. Theorem A bounds h(ε_{i_k}/1) the same way, and we put σ_k := ε_{i_k}. ε then satisfies the derived system, so the verifier accepts.

*Over Q with primes in the input.* O^× = {±Πp_j^{e_j}}, d = 1, Λ_S = Σ log p_j ≤ n, and exponent vectors are read off by trial division by the given primes; |e_j| ≤ 2h/log 2 (Proof §2 of the LinearHeight package). Same certificate and verifier.

*Unbounded lengths.* m ≤ n, so Y ≤ 2^{2^{O(n log n)}}. Enumerate all partitions and all exponent vectors bounded by Y: 2^{2^{O(n log n)}} candidates in total over the ≤ n equations, each verified in time polynomial in Y (elements of height O(Y)). Total time 2^{2^{O(n log n)}}. ∎

Remark (single equations). With no (M) constraints and one (L) equation, ELE_{≤m}(O) is in P for fixed O and m: there are polynomially many candidates (Y = O(n), fixed number ρ of exponents per term). This is Theorem B of the LinearHeight package, transported to O.

## 2. Theorem 2 (hardness, unconditional)

**Theorem 2.** For every integral domain O of characteristic 0 (in particular every ring of S-integers), ELE_{≤4}(O) is NP-hard. It uses only constraints of type (M1), one (M2) constraint, and (L) equations ε_x + ε_y + ε_z = −1 of length 4.

*Proof.* Reduce positive 1-in-3-SAT (NP-complete, Schaefer). Introduce ε_one with (M2) ε_one = 1, and for each variable x an unknown ε_x with (M1) ε_xε_x = ε_one. Then ε_x^2 = 1 forces ε_x ∈ {1, −1} in a domain. Read +1 as true. For each clause {x, y, z} impose ε_x + ε_y + ε_z = −1. With k of the three equal to +1 the sum is 2k − 3, which equals −1 iff k = 1 (characteristic 0). The construction is polynomial, and satisfying assignments correspond exactly to solutions. ∎

**Corollary 2.1.** Given 13, ELE_{≤m}(O) is NP-complete for every ring of S-integers O and every m ≥ 4. Unconditionally this holds when O^× is finite (O = Z, imaginary quadratic O_K): there NP membership is trivial, since every unknown takes one of w values.

**Corollary 2.2.** ELE(O) ≤ COMPL_2(O) by a polynomial reduction (Theorem A of ExponentialUnitEquationsInsideRankTwoCompletion). Hence rank-two completion over every ring of S-integers is NP-hard, unconditionally.

## 3. Consequences for the two earlier maps

- ExponentialUnitEquationsInsideRankTwoCompletion, open question 1 (is ELE(O) decidable for some O of unit rank 2?): given 13 it is decidable for every O, and NP-complete at bounded length. Open question 3 (complexity of ELE(Z[1/p])): NP-complete, given 13 for the upper bound. Its Corollary D table changes: at unit rank ≥ 2, three-unknown S-unit equations are no longer an obstacle, so a decision procedure for COMPL_2(O) is no longer known to need anything beyond statement 13. What remains is the interaction with the SL_2-type product gates, exactly as at unit rank 1.
- UnitEquationsAndTheSkolemProblem, its two-barrier table: the cell (4 terms, rank ≥ 2) becomes decidable (NP for systems, P for a single equation). The cell (5 terms, rank 1), Skolem at order 5, becomes P (FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace). Given 13, both corners of the table are effective. The remaining difference between them is one of complexity: systems sharing unknowns are NP-complete already at length 4 (Theorem 2), while one recurrence at fixed order is in P.

## 4. Self-check

- Theorem A needs the unknowns in O_S^* for the same S as O: yes, O^× = O_S^*. Its coefficients are the input constants, of height ≤ n. Λ_S and d are constants of O.
- An unknown appearing in several equations is handled because all block constraints are merged into one linear system before solving.
- The sign and torsion parts are handled by the congruence system mod w. Over Q, w = 2.
- Hardness uses characteristic 0 only to separate 2k − 3 = −1 from the other values, and the domain property only for ε^2 = 1 ⇒ ε = ±1.
