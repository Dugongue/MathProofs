# Principal α-permanents of inverse M-matrices: answers to three open problems of Sra

**Status:** written proofs, informal, for review. Not independently audited.

Answers Open problems (c) and (d), and (a)/(b) for small orders, from Suvrit Sra's Hexagon 2610.00727 on log-supermodularity of S ↦ per_α(A_S) for inverse M-matrices.

| # | Result | Status |
|---|---|---|
| 1 | For n ≥ 3, every n×n path-product matrix (in particular every inverse M-matrix, symmetrizable or not) and every α ≥ 4(n−2): S ↦ per_α(A_S) is log-supermodular. Answers Open problem (c) yes | PROVED |
| 2 | Optimal threshold n − 5 ≤ α\*_n ≤ 4(n−2) for n ≥ 7, so α\*_n = Θ(n) (lower bound from Sra's Theorem A.1 family) | PROVED |
| 3 | n = 3: all α > 0; n = 4: all α ≥ 1/τ ≈ 0.8393 (2τ³ = 2τ + 1). Every inverse M-matrix of order ≤ 4 satisfies the permanental Koteljanskii inequality, so Sra's 5×5 counterexample has minimal order | PROVED |
| 4 | Lorentzian f_A forces per(A)·per(A_{[n]∖{i,j}}) ≥ per(A_{[n]∖{i}})·per(A_{[n]∖{j}}); Sra's own 5×5 matrix violates it (546·182784 < 9996²), so Open problem (d) has a negative answer | PROVED |
| 5 | Is f_A Lorentzian for every symmetrizable inverse M-matrix? | OPEN (numerical evidence up to n = 7) |

Files: [AlphaPermanentLogSupermodularity.md](AlphaPermanentLogSupermodularity.md) (full proofs); `alphaperm_check.cpp`, `alphaperm_search.cpp`, `lorentz_check.cpp`, `lorentz_sym.cpp` (sanity checks only).

Open: is α\*_n = n − O(1) (data suggest ≈ n − 3.5)? Is α\*_4 = (√5−1)/2 (known in [0.618, 0.8393])? Problem (b) for 0 < α < 4(n−2).

Credits: problems, the 5×5 counterexample and Theorem A.1 are Suvrit Sra's (Hexagon 2610.00727).
