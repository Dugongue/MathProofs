# Exact quantum ceilings and hard classical certificates

This collection develops a family of sparse Bell, contextuality and optimization theorems from classical parity instances with linear sum-of-squares degree.

- [Regular qubit Bell inequalities](RegularQubitBell.md). Connected simple 4-regular expanders have a constant classical–quantum gap that requires linear classical SOS degree at every threshold strictly below the exact quantum optimum. One complex qubit pair attains that optimum. A 6-regular real-qubit companion uses only three axes.
- [The degree threshold for Max-Cut SDP exactness](SDPExactnessDegree.md). Exactness is polynomial-time decidable at maximum degree three and NP-complete on 4-regular expanders, even with an optimal rational primal and dual pair.
- [Schmidt-rank-four games](SchmidtRankFour.md). Sparse ternary binary-constraint games have perfect Schmidt-rank-four play, a fixed loss for Schmidt number at most three, and a linear classical certificate degree across the full gap.
- [GHZ and contextuality](GHZAndContextuality.md). Sparse three-player XOR games and dimension-eight exclusivity graphs both have exact quantum optima and linear classical certificate degree throughout the gap.
- [Prescribed-girth transfer](GirthTransfer.md). A linear-size reduction for fixed degree and girth preserves the two optima up to the same affine change, preserves the stated dimension bound, and transfers SOS degree lower bounds.

The graph and game arguments are written proofs. [Lean source](BalancedCliqueLean.md) checks the signed parity equivalence used in the balanced-clique construction.
