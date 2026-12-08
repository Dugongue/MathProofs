# The {0010->2}-transform of the Fibonacci word: two OEIS conjectures proved

Status: written proof, not independently audited. Both statements were also re-checked numerically from the OEIS
definitions by `verify.cpp` (integer-exact floors; output in `verify_output.txt`).

| # | OEIS | Statement | Status |
|---|------|-----------|--------|
| 1 | A285677 / A182761 | the positions of 1 in the {0010->2}-transform of the Fibonacci word are floor(n(7-sqrt 5)/2) (marked "conjectured" in C. Kimberling's program) | PROVED |
| 2 | A285678 | consecutive positions of 0 differ by 2, 3, 4 or 5 (C. Kimberling) | PROVED; only 2, 3, 5 occur |

Key step: the Fibonacci word is 0·10·010·10010·ψ⁴(x) with ψ: 0 -> 10, 1 -> 0, the left-to-right replacement acts
blockwise, and A285677 = 01212·λ(x) with λ(0) = 01012, λ(1) = 12. The gaps between 1s then spell the Fibonacci word
on {2,3}, which gives the Beatty formula.

Known vs new: no proof found in the literature (searched: the OEIS entries A285677, A285678, A182761, A285679,
A285683 and their links; J.-P. Allouche and F. M. Dekking, "Generalized Beatty sequences and complementary triples",
arXiv:1809.03424, whose Theorems 29 and 33 assume the replaced word has no overlap, which fails for 0010; web
search). M. Dekking proved the companion statement for the positions of 2 (A285679, via A285683).

Files: `Proofs.md` (statements and proof), `verify.cpp` (build: `g++ -O3 -std=c++17 -o verify verify.cpp && ./verify`;
checks 5.7 million 1s and 4.3 million 0s), `verify_output.txt`.

Credits: conjectures by Clark Kimberling (OEIS).
