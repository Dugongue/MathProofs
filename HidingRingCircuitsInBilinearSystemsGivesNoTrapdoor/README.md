# Hiding ring circuits in bilinear systems gives no trapdoor

Written proof, not independently audited.

Can the centre compiler of FeasibleManinBilinearSystems, which turns ring circuits over the centre C into bounded bilinear systems, hide an easy-to-invert circuit the way oil-and-vinegar hides its oil space? The masks that keep the B-system shape are matrix code equivalences, and every compiled circuit is low-rank in all three directions of its coefficient tensor, which is what MinRank attacks exploit.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1.1 | The bipartition is public; the natural shape-preserving masks are (k, g, h) ∈ GL_s × GL_r × GL_r, i.e. matrix code equivalence | PROVED |
| 2.1 | Every compiled row has a coefficient matrix of rank ≤ 2 (frame, addition, constant rows rank 1) | PROVED |
| 2.2 | The right-index flattening at a non-frame unknown has rank bounded by its number of rows (constant for bounded fan-out) | PROVED |
| 2.3 | Masks preserve all three rank profiles | PROVED |
| 2.4 | A uniform s-dimensional matrix code with s ≤ r² − 4r − k contains no nonzero rank-≤2 matrix except with probability q^{−k} | PROVED |
| 3.2 | Kernel search places a given low-rank secret direction in a computable subspace with probability ≥ q^{−R} per trial | PROVED |
| 3.4 | The mask is removed in time q^{O(R)}·poly over F_q | KILLED, conditional on the standard MinRank genericity heuristic 3.3 |
| — | Lifting the mod-p attack to the integer version | not worked out |
| — | A trapdoor-invertible central code with no low-rank elements in any direction | OPEN |

## Known versus new

Known: MinRank attacks on multivariate schemes with low-rank central maps (Goubin–Courtois on TTM; Kipnis–Shamir on balanced oil-and-vinegar; Beullens on Rainbow); matrix code equivalence and MEDS. Not found in the literature: the rank analysis of the centre compiler and its consequence for B-system trapdoors.

## Weakest step

Heuristic 3.3 (no accidental linear relations among the contracted vectors N(e_c)v). Without it the kill is not rigorous; Propositions 2.1–2.4 and 3.2 stand on their own.

## Open questions

- A rigorous version of Corollary 3.4.
- Any trapdoor family of B-systems avoiding low-rank elements in all three flattenings while staying efficiently invertible for the owner.

## Credits

L. Goubin, N. T. Courtois; A. Kipnis, A. Shamir; A. Kipnis, J. Patarin, L. Goubin; W. Beullens; T. Chou et al. (MEDS); J. A. Grochow, Y. Qiao.
