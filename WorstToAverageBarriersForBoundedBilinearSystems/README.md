# Worst-case to average-case reductions for bounded bilinear systems

Status: written proof, not independently audited.

Bounded B-systems (rows Σ a_ij B(u_i, v_j) = c_q, solutions in a box) are NP-complete for every fixed nonzero bilinear map B (package FeasibleManinBilinearSystems). This package applies the known barriers (Feigenbaum–Fortnow, Bogdanov–Trevisan, Akavia–Goldreich–Goldwasser–Moshkovitz, Hirahara) to this problem exactly, and states what route is still open.

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | Every gap version (solvable in [−N, N] versus unsolvable in [−N', N'], any N' up to ∞, i.e. no integer solution at all) is NP-hard, for every B. | PROVED |
| 2.2 | Hence no non-adaptive worst-case-to-average-case reduction from any gap version to any (NP, samplable) problem unless coNP ⊆ NP/poly. The lattice escape (enlarge the gap until the problem leaves NP-hardness) is unavailable. | PROVED from Bogdanov–Trevisan |
| 2.3 | Non-adaptive reductions from NP-hardness to inverting the planted bilinear map imply coNP ⊆ AM. | PROVED from AGGM |
| 2.4 | Whether the planted map is size-verifiable, which would exclude adaptive reductions too | OPEN |
| 3.1 | Ajtai-type route: worst-case lattice approximation at polynomial factors (a problem in NP ∩ coNP) reduces to inverting the planted bilinear map, for a nondegenerate form, binary inputs, s = Θ(r/log r) rows. | CONDITIONAL route, reduction PROVED (companion package PlantedBilinearMapOneWayness) |
| 3.2 | Non-black-box: DistNP-completeness of a structured distribution μ_B gives (a) AvgP for it ⟹ worst-case approximation of time-bounded Kolmogorov complexity; (b) UP ⊄ DTIME(2^{O(n/log n)}) ⟹ not in AvgP. | PROVED as implications from Hirahara 2018 and 2021 |

Known versus new: the barriers and the lattice escape are known. Their application here, in particular that every gap of the bounded bilinear problem stays NP-hard (so the escape has to change the problem, not the gap) and the Ajtai-type route through a knapsack embedding, was not found in the literature.

## Weakest step

Theorem 3.1 inherits the hypotheses of Micciancio–Peikert 2013 Theorem 1.2 (read from the statement, not re-proved). The barrier theorems are quoted from their papers and abstracts.

## Open questions

- Size-verifiability of the planted map (Open 2.4).
- A worst-case base for general (non-anisotropic, or p > 1) B: for number-field multiplication the route ends at a module knapsack, whose hardness from module lattices is not addressed here.
- A non-black-box route to the planted (cryptographic) distribution, rather than to the Levin-complete one.

## Credits

J. Feigenbaum and L. Fortnow; A. Bogdanov and L. Trevisan; A. Akavia, O. Goldreich, S. Goldwasser, D. Moshkovitz; S. Hirahara; O. Goldreich and S. Goldwasser; D. Aharonov and O. Regev; M. Ajtai; D. Micciancio and P. Mol; D. Micciancio and C. Peikert; S. Ben-David, B. Chor, O. Goldreich, M. Luby.
