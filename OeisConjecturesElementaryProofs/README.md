# Elementary proofs of OEIS conjectures, with extended searches

Status: proofs written by hand; closed forms and counterexample searches checked by exact computation; not independently audited.

| Conjecture | Source | Status | Summary |
|---|---|---|---|
| Every prime p != 3 has no m < p with phi(m)/tau(m) = (p-1)/2 | OEIS A394407 (F. Huber) | PROVED (new as far as we found) | phi(m)/tau(m) <= (m-1)/2 for m >= 2 |
| (n!-1) mod n^2 prime (n != 4) implies n prime and n^2-n-1 prime | OEIS A394678 (C. O. Prestwood) | PROVED. The prime case was already in the entry (Wilson); the composite case is added here | a(n) = n^2-1 for composite n > 4 |
| For odd m > 1: f(m) = 0 iff m is a power of 3 or of 7 | OEIS A397683 | "if" PROVED; "only if" survived search to 10^8 (was 2·10^4) | the order mod b^k has the same prime-to-b part as the order mod b |
| Two conjectures in A390815 (sigma(n) and n!) | OEIS A390815 (C. H. R. Dequatre) | KNOWN-PROVED (Yufeng Liu, Nov 2026) | not claimed here |
| 54 additive conjectures with practical numbers and primes (A390795, A390799, A390818, A389523, A390730, A391037, A391038, A390762) | Z.-W. Sun, OEIS | survived, all n <= 2^26 | see Counterexamples.md, section 4 |
| Three-branch Collatz-type map (A398157), the cycle claim | OEIS A398157/A398223 | survived, starts <= 3·10^9 | |
| 4100 is the only k with binary indices a subset of its prime indices | OEIS A372430 comment | survived, k < 2^54 | |

Known versus new: the composite-n half of A394678, the proof for A394407 and the "if" half of A397683 do not appear in
the entries' current text or revision histories as of 2026-12-07 (searched: the OEIS entries and their histories, and a
web search). We found no refutation of the searched statements in the literature (searched: the OEIS entries and their
histories).

Credits: the conjectures are due to the cited OEIS contributors and to Zhi-Wei Sun. The counterexample to the sibling
conjecture A390793 is due to Scott Moore (May 2026). We used it only to check our code.

Files: `Counterexamples.md` (statements, proofs, search table), `verify.cpp` (exact checks; build with
`g++ -O2 -std=c++17 verify.cpp -o verify`). Verifier output:

```
(1) A394407: m < 10000000 checked, violations other than (m,p)=(1,3): 0
(2) A394678: n <= 3000, mismatches with the closed form: 0
(3) f(3^k) = 0 for 3^k <= 531441 and f(7^k) = 0 for 7^k <= 823543 (each counted in full)
```
