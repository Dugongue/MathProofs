# Four golden-ratio OEIS statements, proved

Status: written proof, not independently audited. Every statement was also re-checked with integer-exact golden-ratio
arithmetic by `verify.cpp` (output in `verify_output.txt`).

| # | OEIS | Statement (author, date) | Status |
|---|------|--------------------------|--------|
| 1 | A001519 | the solutions x > 1 of x^2 = ceiling(x*phi*floor(x/phi)) are exactly the odd-indexed Fibonacci numbers (B. Cloitre, 2004, "appears") | PROVED |
| 2 | A005206, A293688 | partial sums of the Wythoff swap permutation A002251 equal (n+1)*G(n), G = Hofstadter G (E. Navarrete, 2017; marked as a conjecture by N. J. A. Sloane, 2019) | PROVED |
| 3 | A019446 | indices of records of ceiling(n/phi) are A026351 (I. N. Ianakiev, 2021, "it seems") | PROVED |
| 4 | A060144 | the RUNS transform of floor(n/phi^2) is a version of the Fibonacci word (N. J. A. Sloane, 2025, "appears") | PROVED: 3 followed by the Fibonacci word on {2,3} |

All four live in Fibonacci (Ostrowski) numeration. Item 1 reduces to the norm equation y^2 - xy - x^2 = -1. Item 2 is a
two-case computation on the Beatty partition into lower and upper Wythoff numbers. Items 3 and 4 are short.

Known vs new: as of 2026-12-07 the OEIS entries still mark these as conjectural. No proof found in the literature
(searched: the OEIS entries and their cross-references, web search). Items 3 and 4 are elementary. They are included
because the entries still list them as open.

Files: `Proofs.md`, `verify.cpp` (build: `g++ -O3 -std=c++17 -o verify verify.cpp && ./verify`), `verify_output.txt`.

Credits: conjectures by the OEIS contributors named above.
