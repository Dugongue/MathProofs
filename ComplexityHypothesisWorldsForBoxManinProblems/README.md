# Complexity hypothesis worlds for box Manin problems

This package records what ten standard complexity hypotheses, and their negations and pairs, say about the Manin programme's feasible results, and what they do not say. The feasible results are box NP-completeness and the box counting identity for every nonzero bilinear B, the repaired BEX dichotomy theorem, invariants versus canonical forms, and real rank-2 completion. A *hypoworld* means a hypothesis world: an open hypothesis H together with everything already proved, here including the facts that ETH is false and VP ≠ VNP in characteristic 0. Most pair contradictions among standard hypotheses are classical; we list them as killed, with citations. What remains is a short list of honest fallout. One equivalence puts ∃ℝ = NP alongside a Manin-type completion problem. A case-split statement fixes the approximation threshold of two-term box systems in both UGC worlds. Counting statements put box counts at the top of PH in every world. We also observe that in the proved world the Kabanets–Impagliazzo theorem says nothing about NEXP ⊄ P/poly.

## Hypotheses (exact forms in Proof.md)
P = NP; NP = coNP; PH infinite; P = BQP; UGC; log-rank; PIT ∈ P; NEXP ⊄ P/poly; VP = VNP over F_q; ∃ℝ = NP.

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | ∃ℝ = NP ⟺ real rank-2 completion is in NP; and, in the P = NP world, ∃ℝ = NP ⟺ real rank-2 completion is in P | C | PROVED (from ∃ℝ-completeness, Top-40 #10 packages) | 3 |
| 2 | For every nonzero B and N, Max-B-SYS_N in the two-term format is a finite-domain Max-CSP; the Raghavendra SDP achieves its threshold α_{B,N} in every world, and in the UGC world beating α_{B,N} + ε is NP-hard. α_{B,N} is computable to any precision | A (case split on UGC) | PROVED (Raghavendra 2008, Raghavendra–Steurer 2009) | 2.5 |
| 3 | PH ⊆ P^{#BOX_N(B)[1]} for every nonzero B, N ≥ N_B; in the world "PH infinite", #BOX_N(B) ∉ FP^{Σ_k^p} for every k | A / D | PROVED (Toda + counting identity of 0eaa0f3) | 2.5 |
| 4 | Exact box counting ∈ FP ⟺ FP = #P, in every world; in the P = NP world box counts have deterministic polynomial-time (1 ± ε)-approximations | C / D | PROVED (0eaa0f3 3.1, Stockmeyer) | 2.5 |
| 5 | In the proved world (VP ≠ VNP over ℂ) the Kabanets–Impagliazzo implication "PIT ∈ P ⇒ NEXP ⊄ P/poly or Perm ∉ AlgP/poly" has a true conclusion outright, so PIT ∈ P yields no Boolean lower bound through it; NEXP ⊄ P/poly is open in both the PIT world and its negation | A (vacuity) | PROVED | 2 |
| 6 | Pair worlds P = NP ∧ PH infinite, NP = coNP ∧ PH infinite, P = NP ∧ PIT ∉ P, P = NP ∧ NEXP ⊆ P/poly, VP = VNP over F_q ∧ PH infinite: inconsistent | B | KILLED as known (Stockmeyer; Sipser–Gács–Lautemann; Kannan; Bürgisser 2000 with Toda) | – |
| 7 | NP = coNP ⟺ box unsolvability of B-systems has short certificates; NP = coNP ⟺ D closed under complement | C | KILLED (restatements) | – |
| 8 | P = BQP, log-rank, NEXP ⊄ P/poly: no fallout on box Manin problems beyond restatements (log-rank's pure-pair transfer is a8cb7ef) | – | KILLED | – |

Status of the package: **written proof, not independently audited.**

## Overlaps
- Result 1 overlaps the decidability-frontier family (assignment 2): rank-2 completion is decidable over ℤ, undecidable over ℚ (by Bhargava–Burungale) and ∃ℝ-complete over ℝ.
- The repaired dichotomy and the relativization barrier are in NoDichotomyRepairedWithPolynomialTimeRelations (ce560b7); p-isomorphism and ETH-false fallout are in BoxManinSystemsArePIsomorphicToSat (5a57fd4).

## Open questions
1. Complexity of rank-2 completion over ℤ: is it in NP? Is it NP-hard?
2. Compute α_{B,N} for B = uv (rank one) and N = 1. Is it the Max-2-Lin-type constant?
3. For which primes p is the counting factor κ_{B,N} of 0eaa0f3 prime to p, making box counts mod p Mod_pP-complete? (Mod 2 they are trivial for symmetric boxes.)

## Credits
L. Stockmeyer; M. Sipser, P. Gács, C. Lautemann; R. Kannan; S. Toda; P. Bürgisser; V. Kabanets and R. Impagliazzo; P. Raghavendra and D. Steurer; J. Canny and M. Schaefer (∃ℝ); F. Manin (Conjecture 7.2).
