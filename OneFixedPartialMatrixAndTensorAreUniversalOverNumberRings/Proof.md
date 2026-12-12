# Proofs

Status: informal, not independently audited.

## 1. Completion with a frame over a domain

**Lemma 1.** Let R be a domain and M a partial matrix with integer entries whose prescribed entries contain an r × r identity block on rows ℰ and columns ℱ. Then M has a completion over R of rank ≤ r (over Frac R) iff there are u_i, v_j ∈ R^r with u_i·v_j = M_ij on every prescribed position.

*Proof.* (⇐) UVᵀ has rank ≤ r. (⇒) Let M′ be a completion. M′[ℰ, ℱ] = I has rank r, so over Frac R every row of M′ lies in the span of the rows ℰ, and M′ = M′[:, ℱ]·M′[ℰ, :]. Take u_i = row i of M′[:, ℱ] and v_j = column j of M′[ℰ, :]. Both have entries in R. ∎

This is FixedObjectUniversalityForDecisionProblems, Lemma 4.1, without the PID hypothesis.

## 2. Fixed universal systems over R

Call R **ℤ-definable** if there is a finite system D(x, ȳ) with integer coefficients such that {x ∈ R : ∃ȳ ∈ R, D(x, ȳ) = 0} = ℤ.

**Lemma 2.** If R is a ℤ-definable domain of characteristic 0, there is a fixed system 𝒮_R in gates z = x + y, z = xy, z = 1, z = E, z = N such that for e, n ∈ ℕ, 𝒮_R(e, n) is solvable in R iff n ∈ W_e.

*Proof.* Start from 𝒮 of the base package, Lemma 1.1, which is solvable over ℤ iff n ∈ W_e. For every unknown z of 𝒮 add a copy of D(z, ȳ_z) in gate form. Solutions over R then have every unknown of 𝒮 in ℤ, and conversely ℤ ⊂ R. ∎

ℤ-definability of the rings in the README:
- ℤ: trivial. ℤ[t]: no definition is needed. By Theorem 1 of IntegerEntryCompletionCollapsesAlongRetractions, an integer-entry pattern is completable over ℤ[t] iff it is completable over ℤ, so the patterns for ℤ serve.
- O_K: Koymans–Pagano (arXiv 2412.01768, Thm 1.2) give a Diophantine definition of ℤ in O_K, with coefficients in O_K. Eliminate them as follows. Add unknowns x_1, …, x_d, subject to the integer equations "x_i x_j = Σ_k c_{ijk} x_k" (the multiplication table of a fixed ℤ-basis ω of O_K) and "Σ a_i x_i = 1" (the coordinates of 1). Then ω_i ↦ x_i extends to a ring endomorphism of O_K, hence to a field embedding K → K, hence to an automorphism σ. Replace each constant c = Σ c_i ω_i by Σ c_i x_i. The resulting integer-coefficient system defines σ(ℤ) = ℤ.
- ℚ: Bhargava–Burungale (arXiv 2611.16130).
- ℤ[1/m]: from a definition over ℚ, x ∈ ℤ ⟺ ∃ȳ ∈ ℚ^k D(x, ȳ) = 0. Write y_i = a_i/b with a_i, b ∈ ℤ[1/m], b ≠ 0, and clear denominators. Nonvanishing is Diophantine in ℤ[1/m]: choose distinct primes q_1, q_2 ∤ m and use b ≠ 0 ⟺ ∃x, y: bx = (q_1y − 1)(q_2y − 1). (⇐) The right side has no root in ℤ[1/m], because its roots 1/q_1 and 1/q_2 are not in ℤ[1/m]. (⇒) Write b = m^k b′ with b′ ∈ ℤ. By the Chinese remainder theorem there is y ∈ ℤ with b′ | (q_1y − 1)(q_2y − 1): for prime powers ℓ^a ∥ b′ with ℓ ≠ q_1 solve q_1y ≡ 1, and for ℓ = q_1 solve q_2y ≡ 1. Then x = (q_1y − 1)(q_2y − 1)/b ∈ ℤ[1/m].
- O_{K,S}: by Bhargava–Burungale (arXiv 2612.08971), abc over K implies that ℤ is Diophantine in K. Transfer to O_{K,S} exactly as for ℤ[1/m]. Nonvanishing is Diophantine in O_{K,S}: take rational primes q_1, q_2 that are not units in O_{K,S} and have no prime of S above them, and run the same CRT argument in O_{K,S}/b, using q_1 invertible modulo every prime not above q_1. Constants are eliminated as for O_K.

## 3. The fixed matrix

**Theorem 3.** For R as above, there is a fixed partial integer matrix M_R(e, n), with prescribed entries in {0, 1} except two entries e and n, completable to rank ≤ 3 over R iff n ∈ W_e.

*Proof.* Apply the carrier construction of the base package, Thm 4.3, to 𝒮_R. Its gadget identities (links, product and sum gadgets, pins B(R^1(z), F_1) = c) are polynomial identities over ℤ, valid in every commutative ring. With Lemma 1, completions over R correspond to solutions of 𝒮_R in R. ∎

## 4. The fixed tensor

**Theorem 4.** For R as above, there is a fixed partial integer 3-tensor T_R(e, n), with specified entries in {−1, 0, 1} except two entries e and n, that has a rank-≤ 2 completion over R iff n ∈ W_e.

*Proof.* TensorRankTwoCompletionIsUndecidable, Lemma 2.1, compiles a gate system Σ over any domain into a partial tensor T_Σ with a completion iff Σ is solvable in R. Each constant gate x = m becomes the single specified entry ⟨H_x, j_1, k_1⟩ = m (§2 there, gate (A)). Apply it to 𝒮_R with E and N as two constant gates. Expand every other integer constant from 1 by doubling and adding. ∎

## 5. Positive characteristic

For F_q[t] and every ring with a retraction onto a finite field, every integer-entry completion problem is decidable. For any ring of characteristic p, linearly marked answer sets are p-periodic (IntegerEntryCompletionCollapsesAlongRetractions, Prop. 7). So the theorem has no analogue there.
