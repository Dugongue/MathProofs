# Worst-case to average-case reductions for bounded bilinear systems: what the barriers allow

Written proof, not independently audited.

## 0. Setting

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map; BQBLIN_N(B) is solvability of B-systems in the box [−N, N]; S_φ is the system attached to a 3-CNF φ by the package FeasibleManinBilinearSystems (FMBS), and N_B its constant box. The planted map F_a and the random model modulo a prime Q are those of the companion packages PlantedBilinearMapOneWayness (PM) and RandomBoundedBilinearSystemsSharpThreshold (RT).

## 1. The barriers, as stated in the literature (KNOWN)

**1.1 (Feigenbaum–Fortnow 1993).** If an NP-complete set has a non-adaptive random self-reduction (queries each distributed according to a distribution depending only on the input length), then the polynomial hierarchy collapses to its third level.

**1.2 (Bogdanov–Trevisan 2006).** If there is a non-adaptive worst-case-to-average-case reduction from a language L to a distributional problem (L', D) with L' ∈ NP and D samplable, where "average case" means heuristic algorithms erring on an inverse-polynomial fraction, then L ∈ NP/poly ∩ coNP/poly. If L is NP-hard this gives coNP ⊆ NP/poly and the collapse of PH to Σ₃.

**1.3 (Akavia–Goldreich–Goldwasser–Moshkovitz 2006).** If there is a non-adaptive (randomized) reduction from deciding L to inverting a one-way function f, then L ∈ AM ∩ coAM. If f is size-verifiable (the preimage size |f^{−1}(y)| has an AM protocol), the same conclusion holds for adaptive reductions. Hence such reductions from an NP-hard L imply coNP ⊆ AM.

**1.4 (Hirahara 2018).** The minimum time-bounded Kolmogorov complexity can be approximated within an additive Õ(√k) in polynomial time in the worst case if its average-case version (a DistNP problem) has an errorless heuristic polynomial-time algorithm. The reduction is not black-box, which is how it avoids 1.2.

**1.5 (Hirahara 2021).** UP ⊄ DTIME(2^{O(n/log n)}) ⟹ DistNP ⊄ AvgP; PH ⊄ DTIME(2^{O(n/log n)}) ⟹ DistPH ⊄ AvgP; NP ⊄ DTIME(2^{O(n/log n)}) ⟹ DistNP ⊄ Avg_P P.

**1.6 (lattices, the escape route).** GapSVP_γ is in NP ∩ coAM for γ = O(√(n / log n)) (Goldreich–Goldwasser 2000) and in NP ∩ coNP for γ = O(√n) (Aharonov–Regev 2005). Ajtai's and Regev's worst-case-to-average-case reductions start from such problems at polynomial γ, so 1.2 and 1.3 do not apply: the base is not NP-hard unless the hierarchy collapses.

## 2. Applying the barriers to bounded bilinear systems

**Theorem 2.1 (every gap is NP-hard; PROVED).** For N_B ≤ N ≤ N' ≤ ∞ let GapBQBLIN_{N,N'}(B) be the promise problem with YES instances the systems solvable in [−N, N] and NO instances the systems with no solution in [−N', N'] (for N' = ∞: no integer solution at all). For every nonzero B, φ ↦ S_φ is a deterministic polynomial-time reduction from 3-SAT to GapBQBLIN_{N,N'}(B), for every such N, N'.

*Proof.* φ satisfiable ⟹ S_φ has a solution in [−N_B, N_B] ⊆ [−N, N]. φ unsatisfiable ⟹ S_φ has no integer solution (FMBS Theorem 2.1(a); the soundness direction uses no box, FMBS Remark 2.2), so no solution in any box. ∎

**Corollary 2.2 (PROVED from 1.2).** For every nonzero B, every N_B ≤ N ≤ N' ≤ ∞, every L' ∈ NP and every samplable D: if there is a non-adaptive worst-case-to-average-case reduction from GapBQBLIN_{N,N'}(B) to (L', D), then coNP ⊆ NP/poly. This includes (L', D) = (BQBLIN_N(B), any samplable distribution), for instance the planted distribution or the random model of RT.

*Proof.* Compose with Theorem 2.1; the composite is a non-adaptive worst-case-to-average-case reduction from 3-SAT, and 1.2 applies. ∎

So, unlike lattices, enlarging the gap does not move the worst-case problem out of the NP-hard range: the Ajtai escape (1.6) is not available for the bilinear problem itself, at any gap, even an infinite one. The reason is structural: the NP-hard instances S_φ are rigid (FMBS Proposition 1.4), they have either constant-size solutions or none at all, so there is no "approximation factor" to trade.

**Corollary 2.3 (PROVED from 1.3).** If some non-adaptive reduction decides an NP-hard language using an oracle that inverts the planted map {F_a} (or any one-way function), then coNP ⊆ AM. For adaptive reductions the same conclusion follows if {F_a} is size-verifiable.

**Open 2.4 (size-verifiability).** In the uniqueness regime of PM Lemma 2.1, the planted preimage size equals the number of box-preserving automorphisms of β mod Q applicable to x, for all but a negligible fraction of planted outputs; but size-verifiability asks for an AM protocol for |F_a^{−1}(y)| on every y, and over Z the exact count on the instances S_φ is #P-hard (FMBS Theorem 3.1). Whether {F_a}, or a variant restricted to outputs with certified small fibres, is size-verifiable is OPEN. If it is, 1.3 excludes even adaptive black-box reductions from NP-hardness to the one-wayness of {F_a}.

## 3. What can be proved instead

**Theorem 3.1 (an Ajtai-type route for the planted bilinear map; CONDITIONAL, from PM Theorem 3.3).** For B a nondegenerate bilinear form (p = 1), box {0, 1}, a suitable polynomial prime Q and s = Θ(rm/log(rm)) rows, there is a (black-box, randomized) reduction from approximating worst-case lattice problems in dimension Θ(n/log n) within Õ(√n · Q), n = rm − s, to inverting the planted map on average. The worst-case base lies, at these polynomial approximation factors, in NP ∩ coNP (1.6), so this reduction is consistent with 1.2 and 1.3.

*Proof.* PM Theorem 3.3: planted inverter ⟹ binary knapsack inverter ⟹ search-LWE with binary errors (Micciancio–Mol duality) ⟹ worst-case lattice approximation (Micciancio–Peikert 2013 Theorem 1.2). ∎

This is the exact analogue of Ajtai's route asked for: the worst-case base is not a bilinear problem but a lattice problem in NP ∩ coNP, and the bilinear map enters only through the embedding of a knapsack (sample the right inputs v yourself, then solve for the coefficient tensor a). By Theorem 2.1 no gap version of the bilinear problem can play the role of the base.

**Corollary 3.2 (non-black-box, from 1.4 and 1.5; PROVED as implications).** Let μ_B be the Levin-complete distribution of the companion package DistributionalCompletenessOfBoundedBilinearSystems (Theorem 1.5 there). For every nonzero B:
(a) if (BQBLIN_{N_B}(B), μ_B) ∈ AvgP, then time-bounded Kolmogorov complexity is approximable within additive Õ(√k) in polynomial time in the worst case;
(b) if UP ⊄ DTIME(2^{O(n/log n)}), then (BQBLIN_{N_B}(B), μ_B) ∉ AvgP.

*Proof.* AvgP (errorless heuristics) is closed under deterministic average-case reductions, and (BQBLIN_{N_B}(B), μ_B) is DistNP-complete under them; so its membership in AvgP is equivalent to DistNP ⊆ AvgP. Apply 1.4 (the average-case MINKT problem is in DistNP) and 1.5. ∎

These are worst-case-to-average-case statements for bounded bilinear systems that are not ruled out by 1.1–1.3, because they are not black-box (1.4) or start from exponential worst-case hardness (1.5). They concern the structured distribution μ_B, not a cryptographic one.

## 4. Summary of the landscape

| Route | Base | Target distribution | Status |
|---|---|---|---|
| non-adaptive black-box, base NP-hard (any gap) | 3-SAT, or GapBQBLIN_{N,N'} | any samplable | excluded unless coNP ⊆ NP/poly (Cor. 2.2) |
| black-box to inverting the planted map, base NP-hard | 3-SAT | planted | non-adaptive excluded unless coNP ⊆ AM (Cor. 2.3); adaptive: OPEN (2.4) |
| Ajtai-type, base lattice problem at polynomial factor | GapSVP/SIVP (NP ∩ coNP) | planted, p = 1, s = Θ(r/log r) | PROVED reduction (Thm 3.1) |
| non-black-box | GapMINKT; UP ⊄ DTIME(2^{O(n/log n)}) | μ_B (Levin-complete) | PROVED implications (Cor. 3.2) |

## 5. Self-check

- Theorem 2.1 uses only the box-free soundness of S_φ. It is stated over Z. For the modular model it is not claimed: S_φ reduced mod Q may acquire spurious solutions, because the primitive idempotent of the centre need not stay primitive mod Q.
- Corollary 2.2 composes reductions; non-adaptivity and the samplability of D are preserved; the composite is a reduction for the language 3-SAT, so 1.2 applies as stated for languages.
- Corollary 3.2 relies on the closure of AvgP under average-case reductions (Ben-David–Chor–Goldreich–Luby) and on the exact statements of Hirahara's theorems as given in their abstracts.
- Weakest step: Theorem 3.1 inherits the weakest step of PM Theorem 3.3 (the precise hypotheses of Micciancio–Peikert Theorem 1.2). The barrier statements 1.1–1.5 are quoted, not re-proved.

## References

J. Feigenbaum, L. Fortnow, Random-self-reducibility of complete sets, SIAM J. Comput. 22 (1993). A. Bogdanov, L. Trevisan, On worst-case to average-case reductions for NP problems, SIAM J. Comput. 36 (2006). A. Akavia, O. Goldreich, S. Goldwasser, D. Moshkovitz, On basing one-way functions on NP-hardness, STOC 2006. S. Hirahara, Non-black-box worst-case to average-case reductions within NP, FOCS 2018. S. Hirahara, Average-case hardness of NP from exponential worst-case hardness assumptions, STOC 2021. O. Goldreich, S. Goldwasser, On the limits of nonapproximability of lattice problems, J. Comput. System Sci. 60 (2000). D. Aharonov, O. Regev, Lattice problems in NP ∩ coNP, J. ACM 52 (2005). M. Ajtai, Generating hard instances of lattice problems, STOC 1996. D. Micciancio, P. Mol, CRYPTO 2011. D. Micciancio, C. Peikert, CRYPTO 2013. S. Ben-David, B. Chor, O. Goldreich, M. Luby, J. Comput. System Sci. 44 (1992). Repository packages FeasibleManinBilinearSystems, DistributionalCompletenessOfBoundedBilinearSystems, RandomBoundedBilinearSystemsSharpThreshold, PlantedBilinearMapOneWayness.
