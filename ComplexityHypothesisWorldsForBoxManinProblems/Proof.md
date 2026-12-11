# Proofs

## 0. Hypotheses and inputs

Hypotheses (open):
- P = NP; NP = coNP; PH infinite (Σ_k^p ≠ Σ_{k+1}^p for all k); P = BQP (languages).
- UGC (Khot): for every ε, δ > 0 there is q such that Unique Games over alphabet q with value ≥ 1 − ε versus ≤ δ is NP-hard.
- log-rank: D^cc(M) ≤ polylog(rank_ℝ M) for Boolean matrices.
- PIT ∈ P: identity testing of arithmetic circuits over ℤ is in deterministic polynomial time.
- NEXP ⊄ P/poly.
- VP = VNP over F_q (nonuniform Valiant classes).
- ∃ℝ = NP.

Inputs (proved):
- (F1) 0eaa0f3, Thm 2.1, 2.1(a), 3.1: for nonzero B and N ≥ N_B, BOX_N(B) is NP-complete; the number of box-N solutions of S_φ equals κ_{B,N}(n, k) · #SAT(φ) with κ ≥ 1 computable in polynomial time.
- (F2) Real rank-2 completion is ∃ℝ-complete under polynomial-time many-one reductions (Top-40 #10 packages 8f376ca, 8e638fb, 8355b6a, a016a05).
- (F3) VP ≠ VNP over ℂ (Hexagon 2611.00954): the permanent family has no polynomial-size arithmetic circuits over ℂ, hence none over ℤ.
- Classical: Toda (PH ⊆ P^{#P[1]}, SIAM J. Comput. 1991); Stockmeyer (approximate counting in FP^{Σ_2^p}, 1985; P = NP collapses PH); Sipser–Gács–Lautemann (BPP ⊆ Σ_2^p); Kannan (Σ_2 EXP ⊄ P/poly, 1982); Kabanets–Impagliazzo (Comput. Complexity 2004: PIT ∈ P ⇒ NEXP ⊄ P/poly or Perm ∉ AlgP/poly); Raghavendra (STOC 2008) and Raghavendra–Steurer (FOCS 2009); Bürgisser (Theoret. Comput. Sci. 2000, recalled: VP = VNP over F_q nonuniformly implies Mod_pP ⊆ P/poly, hence with Toda–Tarui PH ⊆ P/poly and PH = Σ_2^p by Karp–Lipton).

## 1. ∃ℝ = NP (Result 1)

NP ⊆ ∃ℝ always. If ∃ℝ = NP, the completion problem (in ∃ℝ) is in NP. If the completion problem is in NP, every ∃ℝ problem many-one reduces to it (F2), so ∃ℝ ⊆ NP. In the P = NP world the same argument with P in place of NP gives: ∃ℝ = NP = P ⟺ completion ∈ P. ∎

## 2. Two-term box systems under UGC and ¬UGC (Result 2)

A two-term B-system has equations ε_1 B(u_i, v_j) + ε_2 B(u_k, v_l) = c with ε ∈ {±1}, c ∈ ℤ^p. Restricted to the box, every unknown ranges over the finite set [−N, N]^m (u-type) or [−N, N]^n (v-type). Take the domain D = [−N, N]^m ⊔ [−N, N]^n, with a type check built into each relation. Each equation is a relation of arity ≤ 4 on D. Only the finitely many c with |c|_∞ ≤ 2 C_{B,N} give nonempty relations; the rest are the empty relation. So Max-B-SYS_N (maximize the number of satisfied equations) is Max-CSP(Λ_{B,N}) for a finite constraint family Λ_{B,N} on a finite domain.

- In every world: Raghavendra's basic-SDP rounding approximates Max-CSP(Λ) within α_Λ − ε in polynomial time, where α_Λ is the integrality-gap curve of the basic SDP; Raghavendra–Steurer compute α_Λ to within any ε.
- In the UGC world: beating α_Λ + ε is NP-hard (Raghavendra).

So the statement "the basic SDP achieves α_{B,N}, a computable constant" holds in both worlds; UGC adds only optimality. ∎

## 3. Box counts and PH (Result 3)

Toda: PH ⊆ P^{#SAT[1]}. Replace the query #SAT(φ) by #BOX_N(B)(S_φ)/κ_{B,N} (F1): one query and one division. So PH ⊆ P^{#BOX_N(B)[1]} in every world. If #BOX_N(B) ∈ FP^{Σ_k^p}, then PH ⊆ P^{Σ_k^p} = Δ_{k+1}^p, and PH is finite. So in the PH-infinite world, #BOX_N(B) lies in no FP^{Σ_k^p}. ∎

## 4. Exact and approximate counting (Result 4)

#BOX_N(B) ∈ #P (count box solutions with a polynomial-time check). If it is in FP, then #SAT ∈ FP by F1, so FP = #P. The converse is trivial. Stockmeyer approximates every #P function within 1 ± ε in FP^{Σ_2^p}; in the P = NP world Σ_2^p = P, which gives deterministic polynomial-time approximation. Exact counting still needs FP = #P, which P = NP is not known to give. ∎

## 5. Kabanets–Impagliazzo in the proved world (Result 5)

By F3 the permanent has no polynomial-size arithmetic circuits over ℤ for infinitely many n. That is the second disjunct of the Kabanets–Impagliazzo conclusion, so the theorem's conclusion holds in every world, whatever PIT does, and the theorem cannot yield NEXP ⊄ P/poly from PIT ∈ P. The two other routes to NEXP ⊄ P/poly from derandomization that we know (Impagliazzo–Kabanets–Wigderson: NEXP ⊄ P/poly ⟺ NEXP ≠ MA, and Williams-type algorithmic methods) use hypotheses we do not hold. So NEXP ⊄ P/poly is open in both the PIT world and the ¬PIT world. ∎

## 6. Killed pair worlds (Result 6)

- P = NP ∧ PH infinite; NP = coNP ∧ PH infinite: P = NP gives PH = P, and NP = coNP gives PH = NP (Stockmeyer).
- P = NP ∧ PIT ∉ P: PIT ∈ coRP ⊆ BPP ⊆ Σ_2^p ∩ Π_2^p = P (Sipser–Gács–Lautemann).
- P = NP ∧ NEXP ⊆ P/poly: P = NP gives Σ_2 EXP = NEXP by padding, and Kannan gives Σ_2 EXP ⊄ P/poly.
- VP = VNP over F_q ∧ PH infinite: Bürgisser plus Toda–Tarui plus Karp–Lipton (recalled).
All are classical; nothing here is new.

## 7. Killed restatements (Results 7, 8)
- "NP = coNP ⟺ box unsolvability has short certificates" is the definition, given F1. "NP = coNP ⟺ D closed under complement" is NP = D rewritten.
- P = BQP: no programme theorem has quantum content beyond F1 (BQP ∩ NP-complete statements are trivial).
- log-rank: the transfer to pure pairs is a8cb7ef; the converse remains open there.
- NEXP ⊄ P/poly: no feasible Manin statement mentions nondeterministic exponential time.
