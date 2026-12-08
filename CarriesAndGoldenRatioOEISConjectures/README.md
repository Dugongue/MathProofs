# Three OEIS statements: two carry arguments and a golden-ratio equation

Status: written proof, not independently audited. Each statement was also re-checked from the OEIS definitions in
exact integer arithmetic by `verify.cpp` (output in `verify_output.txt`).

| # | OEIS | Statement (author, date) | Status |
|---|------|--------------------------|--------|
| 1 | A048715 | x ≥ 1 is in A048715 (binary expansion matches (100(0)*)*(0\|1\|10)?) iff (x AND 5x) = x and (x OR 3x)/x = 3 (G. Detlefs, 2024, "appears") | PROVED |
| 2 | A048716 | (k AND 4k) = 0 iff C(5k,k) is odd (B. Cloitre, 2003, "it appears") | PROVED |
| 3 | A001519 | the solutions x > 0 of floor(x*phi*floor(x/phi)) = floor(x/phi*floor(x*phi)) are the terms of A001519 (B. Cloitre, 2004, stated without proof) | PROVED |

Item 1: the regular expression says the 1-bits are at least 3 apart. The forward direction is carry-free addition. For
the converse, take the lowest pair of 1-bits at distance 1 (or 2). At that pair, 3x (or 5x) has a carry that erases a
bit of x. Item 2 is Kummer's theorem on carries. Item 3 reduces exactly to xφ{xφ} ≤ 1. That condition holds with
equality only at x = 1, and otherwise picks out the solutions of y² − xy − x² = −1.

Known vs new: as of 2026-12-07 the OEIS entries give no proof of these three statements. The analogous conjecture of
Cloitre in A048715 (C(7n,n) odd) was proved there by F. T. Adams-Watters with the same Kummer argument as item 2.
No proof found in the literature (searched: the OEIS entries and cross-references, web search).

Files: `Proofs.md` (full proofs), `verify.cpp` (build: `g++ -O3 -std=c++17 -o verify verify.cpp && ./verify`; checks
x < 2^26 for items 1 and 2, with Pascal's triangle mod 2 up to k = 2000, and x ≤ 3·10^6 for item 3),
`verify_output.txt`.

Credits: statements by Gary Detlefs and Benoit Cloitre (OEIS).
