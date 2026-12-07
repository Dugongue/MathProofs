# Six OEIS conjectures on Thue–Morse transforms and A003160, proved

Status: written proof, not independently audited. Each statement was also re-checked numerically from the OEIS
definitions by `verify.cpp` (output in `verify_output.txt`).

Every statement below concerns the Thue–Morse word and the integers of even 2-adic valuation, so each lies in the
decidable first-order theory of 2-automatic sequences. They are settled here by short hand proofs (`Proofs.md`)
built on one observation: the {011->0}-transform of Thue–Morse is 0 followed by the 2-block coding
01 -> (empty), 10 -> 00, 00 -> 10, 11 -> 01 of Thue–Morse itself.

| # | OEIS | Statement (author, date) | Status |
|---|------|--------------------------|--------|
| 1 | A285972 | a(n) = A285960(n-1) (R. J. Mathar, 2017) | PROVED (Theorem 1) |
| 2 | A286044 | a(n) = b(b(n-2)) - b(b(n-3)) for n > 3, b = A003160 (V. Yanev, Feb 2026) | PROVED (Theorem 5) |
| 3 | A286045 | a(n)/n -> 4/3 | PROVED (Corollary) |
| 4 | A003157 | positions of 1 in A286044; a(n)/n -> 4 (C. Kimberling, 2017) | PROVED (Prop. 2a, Thm 3, Corollary) |
| 5 | A003160 | ascent indices are A003156 (J. Arndt, 2010) | PROVED (Theorem 6) |
| 6 | A003160, A003157 | a(n) = A003159(n+1) - (n+1) (V. Yanev, Jan 2026); A003157(n) = A036554(n) + n (P. Deléham, 2004), stated without proof | PROVED (Theorems 4, 3) |

Known vs new: as of 2026-12-07 the OEIS entries still label items 1–5 as conjectures and give no proof for item 6. No
proof was found in the literature (searched: OEIS entries and their links, arXiv, web search including B. Cloitre,
"The Thue–Morse Transform", arXiv:2604.06243).

Files:
- `Proofs.md`: statements quoted from the OEIS and complete proofs.
- `verify.cpp`: numerical check from the OEIS definitions, up to about 2.8 million terms. Build:
  `g++ -O3 -std=c++17 -o verify verify.cpp && ./verify`.
- `verify_output.txt`: its output (0 failures in all six checks).

Credits: the conjectures are due to the OEIS contributors named above; A003156–A003158 go back to L. Carlitz,
R. Scoville and V. E. Hoggatt, Jr., "Representations for a special sequence", Fibonacci Quarterly 10 (1972).
