# Orbit closure intersection for tensor actions reduces to Hilbert's Nullstellensatz

Status: written proof, not independently audited.

Lysikov and Walter introduced the class TOCI, orbit closure intersection for tensor tuple actions of products of general linear groups, and asked (Question I.11) whether such problems can be put in NP ∩ coAM, and how TOCI relates to TI. This package gives a general upper bound and isolates where a TOCI → TI reduction would have to do its work.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Certificate lemma: x, y are closure-equivalent iff there are one-parameter subgroups with weights of O(D log(dD)) bits each, conjugators g, h and k ∈ G such that the two limits exist and are matched by k. | PROVED (from the KNOWN Richardson–Kempf theorem) |
| 2 | OCI ≤ HN_ℂ (complex Nullstellensatz) under deterministic Karp reductions, for every tensor tuple action of ∏GL and every ∏SL tensor action, including SL_a × SL_b × SL_c on 3-tensors and the null-cone problems. | PROVED |
| 3 | Hence TOCI ⊆ PSPACE, TOCI ⊆ AM under GRH, and TOCI is in the counting hierarchy (by a cited result). The same holds for SL-product OCI. | PROVED (from KNOWN results) |
| 4 | Real version: closure intersection for ∏GL_n(ℝ) or ∏SL_n(ℝ) orbits (Euclidean closures) is in ∃R. | PROVED modulo the real Hilbert–Mumford theorem (Birkes; Richardson–Slodowy) |
| 5 | No continuous map reduces 3-tensor isomorphism to any OCI problem (every G-orbit would have to be closed). | PROVED (elementary) |
| 6 | If closed-orbit representatives were computable in polynomial time, TOCI ≤ TI would follow. Q-rational representatives exist (Kempf). | PROVED as an implication; the hypothesis is OPEN |
| 7 | TOCI ⊆ TI. | OPEN |

## Idea

By the Hilbert–Mumford–Richardson–Kempf theorem, a one-parameter subgroup λ(t) = g diag(t^w) g^{-1} carries x into the unique closed orbit of its closure. The limit exists iff the coordinates of g^{-1}x of negative weight vanish, and it depends only on the sign pattern of the weights on the support. A linear-programming argument then gives integer weights of polynomial bit size. These are guessed as Boolean variables inside a polynomial system, and the conjugators and the matching element are complex variables. The Boolean part of the certificate is small. All the difficulty sits in the continuous conjugators, which is exactly what a reduction to TI would have to compute.

## Known versus not found

- KNOWN: the Richardson/Kempf/Birkes theorems; uniqueness of the closed orbit (Mumford); HN_ℂ ∈ PSPACE, and ∈ AM under GRH (Koiran); the reduction of HN to approximate polynomial satisfiability and its counting-hierarchy membership (arXiv:2610.00644, from its abstract).
- Context: Doğan–Maar–Oliveira–Qiao (CCC 2026) put the case SL_n × SL_n × SL_m with m constant in coRP and say it was previously known only in exponential time. GI ∈ TOCI and TI_U ⊆ TOCI ∩ TI are due to Lysikov–Walter.
- Not found in the literature: the general reduction OCI ≤ HN_ℂ for tensor actions and the resulting AM-under-GRH bound. The argument is short and may be folklore; novelty was checked only against the two papers above and one web search.

## Weakest step

The cited existence theorem for a one-parameter subgroup reaching the closed orbit, and the counting-hierarchy statement, which is taken from an abstract.

## Open questions

- TOCI ⊆ TI (Lysikov–Walter Question I.11), via polynomial-height closed-orbit representatives or a barrier.
- Is OCI for 3-tensors in coAM, or in NP ∩ coAM?
- Is any TOCI problem NP-hard?

## Credits

V. Lysikov and M. Walter (TOCI and its questions); M. L. Doğan, J. Maar, R. Oliveira, Y. Qiao; G. Kempf; R. W. Richardson; D. Birkes; P. Slodowy; D. Mumford; P. Koiran; S. J. Berkowitz; J. A. Grochow, Y. Qiao, V. Futorny, V. V. Sergeichuk (orbit equality reduces to TI).
