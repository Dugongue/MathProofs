# One fixed pattern over every subring of a number field: proofs

Status: informal, not independently audited. Notation as in FixedObjectUniversalityForDecisionProblems (below "the base package"). All rings are commutative and unital.

## 0. Input

[SU] (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Corollary 2.2.) For every number field K there is F_K ∈ ℤ[X, W_1, …, W_m] such that for every subring R ⊆ K and every x ∈ R: x ∈ ℤ ⟺ ∃ w ∈ R^m with F_K(x, w) = 0. For x ∈ ℤ the witnesses can be taken in ℤ. This rests on ℤ being Diophantine in K (Bhargava–Burungale 2612.08971, Corollary 1.4, with abc over K, statements 5/6 of Alpöge et al., Dec 2026, confirmed).

## 1. Lemma 1.1 over R

**Lemma 1.1_K.** There is a finite system 𝒮_K of equations of the forms z = x + y, z = x·y, z = 1, z = E, z = N, with E and N occurring once each, such that for every subring R ⊆ K and all e, n ∈ ℕ: 𝒮_K with E := e, N := n has a solution in R ⟺ n ∈ W_e.

*Proof.* Take a universal polynomial U(a, b, x_1, …, x_k) over ℤ: n ∈ W_e ⟺ ∃ x ∈ ℕ^k U(e, n, x) = 0. Write x_i = Σ_{j ≤ 4} y_{ij}² and add, for every y_{ij}, the condition F_K(y_{ij}, w_{ij}) = 0 with fresh unknowns w_{ij}. Over R the y_{ij} are then forced into ℤ, and integer y_{ij} admit witnesses in ℤ ⊆ R. So the system "U(z_E, z_N, Σ y²) = 0 ∧ ⋀ F_K(y_{ij}, w_{ij}) = 0 ∧ z_E = E ∧ z_N = N" is solvable in R iff ∃ x ∈ ℕ^k with U(e, n, x) = 0, iff n ∈ W_e. The direction ⇐ uses that e, n ∈ ℕ ⊆ R. Compile the polynomials into the five forms with an unknown `one` and the constant gadgets of the base package (Lemma 1.1 there). The compilation is a polynomial identity and is valid in every ring. 𝒮_K depends on K only through F_K. ∎

## 2. Theorem 1

Run the proof of Theorem 1.2 of the base package with 𝒮_K in place of 𝒮 and R in place of ℤ.

The frame equations B(E_a, F_b) = δ_ab say E Fᵀ = I in M_r(R). So E ∈ GL_r(R), with inverse Fᵀ (R is commutative). The substitution u ↦ uE^{-1}, v ↦ vEᵀ preserves B and integrality over R. It is a bijection of the solution sets and moves the frame to the standard basis. The carrier equations force u_z = v_z = z ε_1 with z ∈ R. The relation encodings are the same identities as over ℤ. So the B-system Γ*_K with right sides (e, n) is solvable in R^r iff 𝒮_K is solvable in R with E = e and N = n, iff n ∈ W_e (Lemma 1.1_K). Coefficients are in {0, ±1}, with at most three terms.

For a unimodular B over R with Gram matrix G ∈ GL_r(R), substitute y ↦ Gy as in the base package. ∎

## 3. Theorem 2

**Lemma 3.1 (completion ⇔ one-term system over a domain).** Let R be a domain with fraction field K_R. Let M be a partial matrix over R whose prescribed entries contain a 3 × 3 identity block on rows ℰ and columns ℱ. Then M has a completion M′ with entries in R and rank_{K_R} M′ ≤ 3 iff the one-term system "u_i · v_j = M_ij for prescribed (i, j)", u_i, v_j ∈ R³, has a solution.

*Proof.* (⇐) M′ = (u_i · v_j) has rank ≤ 3. (⇒) M′ has rank exactly 3 on the identity block, so over K_R, M′ = M′[:, ℱ] · M′[ℰ, :]. Put u_i = row i of M′[:, ℱ] and v_j = column j of M′[ℰ, :]. Their entries are entries of M′, so they lie in R. ∎

Now run the proof of Theorem 4.3 of the base package with 𝒮_K, over R. The carriers R^b(x), C^b(x), the auxiliary rows A(s), A′(s), the product and sum columns, the links and the pins are one-term equations whose consequences (y = −x, s = −t, z = xy, z = x + y, z = c) are polynomial identities valid in every ring. The frame is normalised as in §2 with r = 3. Integer constants of F_K are produced from the unknown `one` by addition gadgets, so no new fixed values appear. Fixed entries lie in {−1, 0, 1, 2}, as in the base package. Lemma 3.1 turns the one-term pattern into the partial matrix M_K(e, n). Every subring of K is a domain, so Lemma 3.1 applies to all of them.

The index-set statements are Corollary 2.2 of the base package, since R_e = W_e for every e and every R. ∎

## 4. Theorem 3

Let φ(y, z) be positive-existential with integer coefficients. For rings R ⊆ R′, A_R(φ) ⊆ A_{R′}(φ), since witnesses persist. If R′ = ⋃ R_i is an increasing union, A_{R′}(φ) = ⋃ A_{R_i}(φ), since a witness is a finite tuple.

**(a)** Let L be algebraically closed of characteristic 0. By Chevalley's theorem C = φ(L) ⊆ L² is constructible. Constructible families have uniformly bounded fibres: there is N such that for every a ∈ L the fibre C_a ⊆ L is either finite with ≤ N elements or cofinite with complement of ≤ N elements. So for every e ∈ ℕ the row A_L(φ)(e) = ℕ ∩ C_e is finite of size ≤ N or cofinite with ≤ N omissions.

If L is real closed, C is semialgebraic (Tarski), and by cell decomposition every fibre C_a is a union of at most N points and open intervals. So ℕ ∩ C_e changes membership at most 2N times along ℕ.

In both cases fix a c.e. set V that is infinite and coinfinite with infinitely many alternations, for example the even numbers. It has infinitely many indices e with W_e = V, and for each of them A_L(φ)(e) ≠ W_e. ∎

**(b)** Let I = {i : A_{R_i}(φ) = U}. If i < j < k with i, k ∈ I, then U = A_{R_i} ⊆ A_{R_j} ⊆ A_{R_k} = U, so j ∈ I; I is an interval. If I were infinite it would be cofinal, and A_L(φ) = ⋃_{i ∈ I} A_{R_i}(φ) = U with L = ℚ̄ or ℚ̄ ∩ ℝ. That contradicts (a). (ℚ̄ is algebraically closed; ℚ̄ ∩ ℝ is real closed.) ∎

**(c)** If A_K(φ) = U for every K in a directed family 𝒦 with union L, then A_L(φ) = ⋃_{K ∈ 𝒦} A_K(φ) = U, contradicting (a). All number fields form such a family with union ℚ̄. All real number fields (subfields of ℝ) form one with union ℚ̄ ∩ ℝ, since the compositum of real fields is real. ∎

*Remarks.*
1. Subrings of a fixed K are bounded above by K, so (c) does not apply to them. This is why Theorem 1 and Theorem 3 do not conflict.
2. For the large fields of UniformDiophantineIntegersAcrossNumberFields, Theorem 2.1 (ℚ^tr, totally p-adic fields, PAC fields), the argument of (a) needs a bound on the alternations of pe-definable subsets of ℕ. We do not prove it here.
