# Rank-two matrix completion is governed by the units of the ring: proofs

Status: informal, not independently audited.

Conventions. R is a commutative ring with 1 ≠ 0. A partial matrix has specified integer entries and independent blanks. COMPL_2(R) asks for row vectors u_i ∈ R² and column vectors w_j ∈ R² with u_i·w_j equal to the specified entry at each specified position. Then UWᵀ is a completion of width 2. POLY(R) is solvability of finite systems over ℤ[x_1, …] in R. All reductions below are syntactic, so they are computable without computing in R.

## 1. The anchored gadgets over an arbitrary ring

**Anchor.** Prescribe a 2×2 identity block on rows a_1, a_2 and columns c_1, c_2. Then A = [a_1; a_2] ∈ GL_2(R) with inverse [c_1 c_2]. Replacing every u by uA^{−1} and every w by Aw keeps all pairings and makes a_r = e_r and c_r = e_r. From now on the anchors are standard. So the entry (u, c_1) is u's first coordinate, and similarly for the other anchors. This lets us **pin** any coordinate of any vector to a constant with one specified entry.

**Fixed vectors.** Every fixed vector below is built with entries in {0, 1}, as in the field reduction.
- Columns: (1, 1) is pinned directly. (1, −1) has first coordinate pinned to 1 and pairing 0 with the row (1, 1). (−1, 1) has second coordinate pinned to 1 and pairing 0 with the row (1, 1).
- Rows: (−1, 0) has second coordinate pinned to 0 and pairing 1 with the column (−1, 1). (0, −1) has first coordinate pinned to 0 and pairing 1 with the column (1, −1).

Each step solves a linear equation with coefficient ±1, so these are valid over every R.

**Scalar gadget for a label x.** Take a row R_x = (x, 1) (second coordinate pinned) and the following vectors.

| vector | pinned | specified pairings | forced value |
|---|---|---|---|
| column U_x = (u, 0) | 2nd = 0 | R_x·U_x = 1 | xu = 1: x ∈ R^×, u = x^{−1} |
| row D_x = (d_1, d_2) | — | D_x·(1,−1) = 0, D_x·U_x = 1 | d_1 = d_2 = x |
| column V_x = (0, v) | 1st = 0 | D_x·V_x = 1 | v = x^{−1} |
| column K_x = (k_1, k) | — | (−1,0)·K_x = 1, R_x·K_x = 0 | k_1 = −1, k = x |
| row Q_x = (0, w) | 1st = 0 | Q_x·K_x = 1 | w = x^{−1} |
| column L_x = (l_1, l_2) | — | (1,−1)·L_x = 0, Q_x·L_x = 1 | l_1 = l_2 = x |
| row P_x = (s, 0) | 2nd = 0 | P_x·L_x = 1 | s = x^{−1} |

Each forcing step solves a linear equation whose coefficient is 1, −1, x or x^{−1}, which are units once the first line holds. **So the gadget is solvable iff x ∈ R^×, and then every auxiliary coordinate is determined.**

**Copies.** A coordinate of a fresh row is forced to equal x by prescribing its pairing with U_x (first coordinate) or V_x (second coordinate) to be 1. A fresh column uses P_x or Q_x. The other coordinate is not restricted.

**Unit gates.**
- x = 1: pin the first coordinate of R_x to 1.
- xy = z: a fresh row with coordinates forced to (x, z), and a fresh column (y, −1), with the second coordinate forced by pairing 1 with the row (0, −1). Prescribe the entry 0. This gives xy − z = 0.
- x + y = z: fresh labels u, v with uz = x and vz = y (two multiplication gates), and a fresh row forced to (u, v) with pairing 1 against the column (1, 1). Since z is a unit, u = xz^{−1} and v = yz^{−1} are units, and the gate says x + y = z.

Every gadget uses fresh rows and columns, so no position receives two requirements. All specified entries are 0 or 1. The size is linear in the number of gates.

**Theorem 1.** For every commutative ring R, the unit gate problem UGATE(R) (systems x = 1, xy = z, x + y = z over R^×) many-one reduces in polynomial time to COMPL_2(R) with {0,1} entries.

*Proof.* Build the partial matrix from the gadgets above. A solution of the gate system over R^× defines all vectors, by the forced values, and so a completion of width 2. Conversely, a width-2 completion, after the anchor normalisation, makes every label a unit and satisfies every gate, by the forced-value table. ∎

## 2. Local rings with large residue field (Theorem 2)

**Theorem 2.** Let R be local with maximal ideal 𝔪 and residue field k = R/𝔪 with |k| ≥ 8. Then POLY(R) ≤_p UGATE(R) ≤_p COMPL_2(R) ≤_p POLY(R). The same holds if R is semilocal and every residue field has at least 8 elements.

*Proof.* In a local ring, r is a unit iff r̄ ≠ 0 in k.

COMPL_2(R) ≤ POLY(R): the completion conditions are a polynomial system in the coordinates of the u_i and w_j.

POLY(R) ≤ UGATE(R): compile the system into gates x + y = z, xy = z, x = 1, x = 0, with a variable for each intermediate value. Integer constants come from 1 by binary arithmetic. Introduce two unit variables x⁺, x⁻ for each variable x, standing for x = x⁺ − x⁻. Every x ∈ R has such a representation: choose x⁻ with x̄⁻ ∉ {0, −x̄}, which is possible since |k| ≥ 3. The gates become:
- x + y = z: x⁺ + y⁺ + z⁻ = x⁻ + y⁻ + z⁺;
- xy = z: x⁺y⁺ + x⁻y⁻ + z⁻ = x⁺y⁻ + x⁻y⁺ + z⁺, with each product named by a unit multiplication gate;
- x = 1: x⁻ + 1 = x⁺, a unit addition gate, where "1" is a label pinned to 1;
- x = 0: identify the labels x⁺ and x⁻.

An equality Σ_{l≤3} σ_l = Σ_{l≤3} τ_l of unit sums is imposed with a fresh unit s: chain unit addition gates s_0 = s, s_l = s_{l−1} + σ_l, and t_0 = s, t_l = t_{l−1} + τ_l, and identify the final labels. This needs s and every partial sum to be units. That forbids s̄ ∈ {0, −σ̄_1, −σ̄_1 − σ̄_2, −σ̄_1 − σ̄_2 − σ̄_3, −τ̄_1, −τ̄_1 − τ̄_2, −τ̄_1 − τ̄_2 − τ̄_3}, at most 7 residues, so a choice exists since |k| ≥ 8. Conversely, any solution of the chains gives Σσ = Στ by cancelling s. So the unit system is solvable iff the original system is.

UGATE(R) ≤ COMPL_2(R) is Theorem 1.

In the semilocal case, choose x⁻ and s residue field by residue field and lift by the Chinese remainder theorem. ∎

**Remark 2.1.** For a field with ≥ 8 elements this is exactly the rank-two field reduction, and for ℚ it is the scheme-level reduction of RankTwoGeometricUniversality. The point of Theorem 2 is that nothing beyond *ample units* is used. Over ℤ, UGATE(ℤ) is a finite problem over {±1}, so Theorem 1 gives no lower bound there, consistent with NP-membership.

**Remark 2.2 (one varying entry).** Over ℤ_(p) (and over ℚ), to fix an input variable x = n with n ≥ 0, pin x⁻ = 1 and x⁺ = n + 1, both units for 0 ≤ n < p − 1. Over ℚ every n ≥ 0 is allowed. Applied to a fixed polynomial system defining a c.e.-complete set (MRDP, transported to ℚ by Bhargava–Burungale), this gives one fixed rational rank-2 pattern, with all other entries in {0, 1} and a single varying entry n + 1, that realises a c.e.-complete set. RankTwoRationalMatrixCompletionIsUndecidable has two varying entries.

## 3. ℤ_(p) (Corollary 3)

**Lemma 3.1.** For a prime p ≥ 5, ℤ is Diophantine over ℤ_(p). Hence POLY(ℤ_(p)) is undecidable (and c.e.-complete).

*Proof.* By Bhargava–Burungale there is F ∈ ℤ[t, y_1, …, y_n] with ℤ = {t ∈ ℚ : ∃ y ∈ ℚ^n, F(t, y) = 0}. A system over ℚ is combined into one equation by a sum of squares. Let N = deg_y F and F*(t, a, d) = d^N F(t, a/d), a polynomial.

Nonvanishing: for d ∈ ℤ_(p) we claim d ≠ 0 iff ∃ e, w ∈ ℤ_(p) with de = w² − (p + 1). Since p + 1 ≡ 1 mod p, the polynomial w² − (p+1) has the simple root ±1 mod p, so it has a root ω ∈ ℤ_p by Hensel's lemma. Write d = u p^k with u ∈ ℤ_(p)^×. Choose an integer w ≡ ω mod p^k. Then p^k divides w² − (p + 1), and e = (w² − p − 1)/d ∈ ℤ_(p). Conversely, p + 1 is not a square in ℚ: if p + 1 = m², then p = (m − 1)(m + 1), so p = 3. Hence de ≠ 0 and d ≠ 0.

So for t ∈ ℤ_(p): t ∈ ℤ iff ∃ a ∈ ℤ_(p)^n, d, e, w ∈ ℤ_(p) with F*(t, a, d) = 0 and de = w² − p − 1. Indeed, every y ∈ ℚ^n is a/d with a ∈ ℤ^n and d ∈ ℤ ∖ {0}, and conversely a/d ∈ ℚ^n. Adding these conditions for every variable reduces POLY(ℤ) to POLY(ℤ_(p)). POLY(ℤ) is undecidable and c.e.-complete by MRDP. POLY(ℤ_(p)) is c.e. ∎

**Lemma 3.2.** Rank-1 completion over a PID with computable gcd is decidable. This applies to ℤ_(p), ℤ[1/p], F_q[t] and imaginary quadratic PIDs.

*Proof.* The rank-one algorithm of ManinAIFrontiers/completion (§6, "Rank budgets") uses only divisibility, gcds and least common multiples in ℤ, and works verbatim in a PID: set inactive factors to 0; reject a prescribed zero between two active vertices; propagate along a spanning tree of each nonzero component as tα_i and β_j/t over the fraction field; test the cycle equalities; integral factors exist iff the lcm of the denominators of the α_i divides every β_j. ∎

*Proof of Corollary 3.* For p ≥ 11 the residue field F_p has at least 8 elements, so Theorem 2 and Lemma 3.1 make COMPL_2(ℤ_(p)) undecidable, and c.e.-complete since it is c.e. Rank 1 is decidable by Lemma 3.2. Over ℤ, rank 2 is decidable (ManinAIFrontiers/completion) and rank 3 is undecidable (Shitov 1611.01559, Thm 7, with MRDP). ∎

## 4. Fields (Corollary 4)

Rank 1: decidable over a computable field (zero guesses and the cycle condition on scales). For r ≥ 2: COMPL_r(F) ≤ POLY(F) trivially. In the other direction, COMPL_2(F) ≤ COMPL_r(F): append a pinned I_{r−2} with all cross entries specified 0. A completion of the new matrix is block diagonal, with rank equal to the rank of the old completion plus r − 2. For |F| ≥ 8, POLY(F) ≤ COMPL_2(F) by Theorem 2. For the finite fields with fewer than 8 elements, both problems are NP-complete. POLY(F_q) is in NP and NP-hard, and COMPL_2(F_q) is NP-hard by the reduction from (q+1)-colouring in the rank-two field reduction (§3 there: vertex lines are points of ℙ¹(F_q)). So COMPL_r(F) ≡ POLY(F) up to polynomial reductions. ∎

## 5. Imaginary quadratic PIDs (Theorem 5)

Let O be the ring of integers of ℚ(√−D), with class number one, and O = ℤ + ℤθ. Its unit group is finite.

**5.1 Factorisation and contents.** Over the PID O, a matrix of rank ≤ 2 over the fraction field factors with width 2 over O. Its column module is free of rank ≤ 2: choose a basis and pad. After rotating the column factors, the conditions are det(u_i, w_j) = c_ij. Guess the zero vectors. For a nonzero vector, its content is the ideal generated by its coordinates, a principal ideal (g). Guess the generator g up to units among the finitely many divisors of the incident nonzero values, divide, and reject non-integral quotients.

**5.2 Group form.** G = SL_2(O) acts transitively on primitive vectors (Bézout). The stabiliser of e_1 is H = {T(t) = (1 t; 0 1) : t ∈ O} = ⟨T(1)⟩ × ⟨T(θ)⟩ ≅ ℤ². For lifts g, h, det(ge_1, he_1) = (g^{−1}h)_21. For c ≠ 0, the matrices with lower-left entry c form the finite union, over residues a mod c with (a, c) = O, of double cosets H A_{a,c} H. The proof is the computation of the audit (1.6), with ℤ replaced by O, and the residues taken modulo the ideal (c), a finite set. For c = 0, the set is ⋃_{u ∈ O^×} diag(u, u^{−1}) H, a finite union because O^× is finite.

**5.3 One exponent equation.** Guess a representative A_e for each nonzero edge e (and a unit for each zero edge). Its transfer is X_e = T(1)^{p_e} T(θ)^{p′_e} A_e T(1)^{q_e} T(θ)^{q′_e} with integer exponents. Choose a spanning forest of the observation graph, set each root label to 1, and define the vertex labels as products of transfers along tree paths. The constraints hold iff every fundamental loop word W_1, …, W_m equals 1 in G. Join them into the single equation z W_1 z W_2 ⋯ z W_m z^{−m} = 1 in G ∗ ⟨z⟩. In the free product, nonidentity G-syllables separated by positive powers of z cannot cancel, so this equation holds iff every W_i = 1. Split each integer exponent into a difference of two exponents in ℕ, reused consistently. The result is an exponent equation in the sense of Lohrey–Zetzsche §3, which allows repeated variables. The constants A_e are words in fixed generators of the finitely generated group G, found by enumeration.

**5.4 Virtual specialness and the conclusion.** A torsion-free finite-index subgroup of PSL_2(O) is the fundamental group of a cusped finite-volume hyperbolic 3-manifold. By Wise's theorem (cited by name) it is virtually compact special. So G is virtually special, and so is G ∗ ⟨z⟩: by Kurosh, a finite-index subgroup is a finite free product of subgroups of special groups and free groups, which embeds in a right-angled Artin group. By Lohrey–Zetzsche Theorem 18, solvability of (compressed) exponent equations over G ∗ ⟨z⟩ is decidable (in NP). Running over the finitely many guesses decides COMPL_2(O). ∎

*Remark 5.4 (why the method stops at infinite units).* If O_S^× is infinite, SL_2(O_S) is an irreducible lattice in a product of at least two rank-one groups. Then every finite-index subgroup has finite abelianisation (Margulis normal subgroup theorem, cited by name). A nontrivial finitely generated subgroup of a right-angled Artin group has infinite abelianisation, because such groups are residually torsion-free nilpotent. So SL_2(O_S) is not virtually special, and Lohrey–Zetzsche does not apply. Also the stabiliser H ≅ (O_S, +) is then not finitely generated when S contains a finite place. On the other side, Theorem 1 makes every unit a copyable label. This is the source of Conjecture 7.

*Remark 5.5 (what the gadgets give over ℤ[1/p]).* Over ℤ[1/p] the labels of Theorem 1 are ±p^k. Multiplication gates give addition of exponents. A column (y, w) paired with the rows (ε, 1) and (1, 1) for a label ε gives (1 − ε)y = constant. Combining two such columns through a free row expresses divisibilities such as (p^b − p^a) | (p^a − 1), that is, (b − a) | a for b > a. So the existential theory of (ℕ, +, |) on exponents is interpretable. That theory is decidable (Lipshitz), so this alone proves nothing. The question is open.
