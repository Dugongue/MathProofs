# Proofs

Conventions. For a fixed N ≥ 1, an instance of SKOLEM_N is a pair (c, u0) ∈ ℤ^N × ℤ^N written in binary; n is its total length and M = max(1, |c_i|, |u0_i|), so ℓ(M) ≤ n. The sequence is `recSeq N c u0` of SkolemProblem.lean: the window s = (u_k, …, u_{k+N−1}) is shifted left and the new last entry is Σ_i c_i s_{N−1−i}, so u_{k+N} = Σ_i c_i u_{k+N−1−i}. All integer linear recurrences of order at most N (degenerate, non-simple, c_{N−1} = 0 allowed) occur.

Announced statements used (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public), all from SkolemProblem.lean:

- `skolemBound_explicit` = `SkolemBound skolemExplicit`: for all N, M, c, u0 with |c_i|, |u0_i| ≤ M, if some k has u_k = 0 then some k ≤ skolemExplicit N M has u_k = 0.
- `skolemZerosPeriodic_explicit`: for all such data, P(N) := skolemPeriod N = (torsionBound N!)! is positive and, for k, k' > skolemExplicit N M with k ≡ k' mod P(N), u_k = 0 ⟺ u_{k'} = 0.
- `positivity_explicit` (only in Section 8).

External result used.

**Theorem BOW (Bacik–Ouaknine–Worrell, arXiv 2507.11234, Theorems 3.1 and 3.6).** Fix d. Given an integer recurrence of order at most d and a bound N_0 in binary, deciding whether u_k = 0 for some 0 ≤ k ≤ N_0 is disjunctively polynomial-time Turing reducible to EqSLP, hence in coRP. The set of zeros in [0, N_0], as a finite set plus finitely many arithmetic progressions, is computable in FP^EqSLP = FP^RP. The running time is polynomial in the length of the recurrence and in ℓ(N_0) for fixed d; candidate zeros are isolated deterministically by p-adic analysis, and randomness enters only in the final EqSLP test.

## 1. Shape of the announced bound (Result 1)

Fix N. Put F = N!, P = ((2F)^{F+1})!, both constants. From the Lean definition,

R = N² (M+1)^P (2P)^N · F · (N^N (M+1)^N)^N = a_N · (M+1)^{P+N²},

T = (N+1)·(F+1)·2^{2^{tower 4 (2N+F+440)}} · (1 + P(M+1) + N R + (N+1)(F+1)(2F³)(M+2)) + R + 1,

skolemExplicit N M = (N+1)·P·(T+1) + N + P.

Each of 1, P(M+1), (M+2) is at most (M+1)^{P+N²} times a constant, so T ≤ b_N (M+1)^{P+N²} and skolemExplicit N M ≤ C_N (M+1)^{e_N}, e_N = P + N², with constants a_N, b_N, C_N depending only on N. Hence

ℓ(skolemExplicit N M) ≤ e_N ℓ(M+1) + ℓ(C_N) ≤ e_N (n + 1) + c_N. ∎

The number B'(N, M) := 2^{c_N + e_N ℓ(M+1)} ≥ skolemExplicit N M is computable from the instance in time O_N(n): one only writes the exponent. (The integer c_N is a fixed, finite constant; it cannot be written down in practice, which does not affect the asymptotic statement for fixed N.)

## 2. SKOLEM_N ∈ coRP (Result 2)

Map (c, u0) to the bounded instance ((c, u0), B'(N, M)). By Section 1 this is a polynomial-time map, and ℓ(B') = O_N(n). By `skolemBound_explicit`, the recurrence has a zero iff it has a zero in [0, B']. By Theorem BOW (d = N), the bounded problem is in coRP, with running time polynomial in n + ℓ(B') = O_N(n). coRP is closed under polynomial-time many-one reductions. ∎

One-sidedness: the EqSLP test accepts every true zero (a product of candidate terms that vanishes is accepted for every random prime), so instances with a zero are always accepted, and zero-free instances are rejected with probability ≥ 1/2.

## 3. The zero set (Result 3)

Let B = skolemExplicit N M, P = P(N), and compute, with Theorem BOW (function version), the zero set Z_0 of the recurrence on [0, B' + P] (B' ≥ B as above). This is one FP^RP computation of length polynomial in n. Output the finite list Z_0 ∩ [0, B'] and, for every r ∈ (B', B' + P] with u_r = 0, the progression (r, P). Correctness: for k ≤ B' + P membership is read off Z_0. For k > B' + P, let r be the unique element of (B', B' + P] with r ≡ k mod P; both k and r exceed B' ≥ B, so `skolemZerosPeriodic_explicit` gives u_k = 0 ⟺ u_r = 0 ⟺ (r, P) is listed. In the Lean format a progression (first, period) contains k iff first ≤ k and k ≡ first mod period, which is exactly this. ∎

(If Theorem BOW's function version already returns progressions on [0, B'+P], one may simply discard them below B'; nothing changes.)

## 4. Diophantine certificates of zero-freeness (Result 4)

Encode an instance (c, u0) as one natural number x by any polynomial-time bijection between ℕ and finite tuples of signed binary integers (codes not of length 2N are declared "not zero-free"; this is decidable in polynomial time). Let L_N be the set of codes of zero-free order-N instances. Its complement within valid codes is SKOLEM_N ∈ coRP, so L_N ∈ RP ⊆ NP (a rejecting random string is an NP certificate: RP acceptance is one-sided). By NP = D (Yu, hexagon 2612.00279; Lean-verified as `ShortNPD.np_eq_d` in ShortProofNPEqualsD) there are an integer polynomial G_N(x, w_1, …, w_k) and a polynomial q_N with

x ∈ L_N ⟺ ∃ w ∈ ℕ^k, all w_i < 2^{q_N(ℓ(x))}, G_N(x, w) = 0. ∎

Remark. The certificate produced by the proof is concrete: the deterministic part of the BOW algorithm produces polynomially many candidates k_1, …, k_m (with exponentially large values but polynomial length) and the certificate is a prime p of polynomial length with ∏_j u_{k_j} ≢ 0 mod p, checked by repeated squaring of the companion matrix mod p. NP = D converts this into one fixed Diophantine equation. The existence of such a prime when no candidate is a zero is the standard count of prime divisors of a nonzero integer of exponential size.

Asymmetry. The natural existential statement "∃ k: u_k = 0" has a short witness k (Section 1), but checking it is an EqSLP instance; it is not known to be in NP. Its negation is in NP. So, for every fixed order, it is the *insolubility* of the exponential-polynomial equation u_k = 0 that is Diophantine with short witnesses.

## 5. NP-hardness at fixed order (Result 5)

(a) Suppose SAT ≤_m^p SKOLEM_N. As SKOLEM_N ∈ coRP ⊆ coNP (a coRP machine rejects a non-member on some random string, so membership fails iff some string rejects — this puts the complement in NP), we get NP ⊆ coNP, hence NP = coNP.

(b) Suppose SAT ≤_T^p SKOLEM_N. Then NP ⊆ P^{coRP} ⊆ BPP^{BPP} = BPP. By Zachos (1988), NP ⊆ BPP implies PH ⊆ BPP; by Ko (1982), NP ⊆ BPP implies NP = RP. ∎

Consequence. Blondel and Portier proved that Skolem with the order in the input is NP-hard. Given the announced bound, any such reduction must produce recurrences of unbounded order, unless NP ⊆ BPP.

## 6. Derandomization (Result 6)

Theorem BOW reduces bounded Skolem at fixed order disjunctively to EqSLP. Allender, Bürgisser, Kjeldgaard-Pedersen and Miltersen showed EqSLP and arithmetic circuit identity testing are polynomial-time equivalent. If ACIT ∈ P, then EqSLP ∈ P and Section 2 runs deterministically. ∎

## 7. Lower bound on any first-zero bound (Result 7)

Let N ≥ 2 and M ≥ max(2, N). Take c_0 = 2, c_1 = −1, c_i = 0 for i ≥ 2, so u_{k+N} = 2u_{k+N−1} − u_{k+N−2}, and u0_j = j − M for 0 ≤ j < N. Then |c_i| ≤ 2 ≤ M and |u0_j| ≤ M (as 0 ≤ j ≤ N − 1 < M, so 0 < M − j ≤ M). The second difference of u vanishes, so u_k = k − M for all k (true for k < N, and propagated by the recurrence). The only zero is k = M. Hence every function B with `SkolemBound B` satisfies B(N, M) ≥ M. ∎

So a first zero may need ℓ(M) bits, the witness length in Section 2 is optimal up to the constant factor e_N, and no valid bound is polylogarithmic in M. The announced exponent e_N is non-elementary in N; between 1 and e_N nothing is settled here.

## 8. Positivity (Result 8)

`signsExplicit k H` = (x ↦ 2^x)^{[7]}(k! + H + 490), seven exponentials applied to a quantity linear in H, where H bounds the coefficients and initial values in absolute value (a value, not a length). Since H can be 2^n, the threshold is an eight-fold exponential in the input length. Checking the signs of u_0, …, u_{threshold} exactly gives a decision procedure of that order, and the announcement provides no better bound. The known fixed-order upper bounds for positivity at order ≤ 5 (Ouaknine–Worrell: coNP^{PP^{PP^{PP}}}) are not improved. Unlike the Skolem clause, the positivity clause therefore yields decidability but no complexity class below the elementary functions. ∎

## Self-check (adversarial)

- Uniformity: every claim is for fixed N. For N in the input nothing polynomial follows (ℓ of the bound grows like P(N)·ℓ(M)).
- Is the announced bound for the *first* zero or for all zeros? For the first zero (`SkolemBound`), which is exactly what decision needs; the zero-set statement uses the separate periodicity clause.
- coRP vs RP: the side with perfect completeness is "has a zero". Checked in Section 2.
- Could Result 5 contradict Blondel–Portier? No: their reduction has order growing with the instance.
- Weakest step: reliance on Theorem BOW as stated (arXiv version 3 corrects Lemma 3.2).
