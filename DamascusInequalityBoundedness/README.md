# When is the non-solution set of the generalized Damascus inequality bounded?

Status: written proof, not independently audited. The resulting table was recomputed in exact integer arithmetic by
`verify.cpp` (output in `verify_output.txt`).

C. Sujsuntinukul and C. Chesneau (*Variants of the Damascus inequality*, arXiv:2601.00916) ask whether the set
I_n^m = {x ∈ (0,∞)^m : Π x_j = 1, Σ (x_j^n − 1)/(x_j^{n+1} + 1) > 0} is bounded for m ≥ 3, and suspect that it is not.
They prove it bounded for m = 3, n ≥ 4.

| Result | Status |
|--------|--------|
| I_n^m is unbounded iff (m−2)c_n ≥ 1, where c_n = max (x^n−1)/(x^{n+1}+1) = n/((n+1)ξ_n) and ξ_n is the root > 1 of x^{n+1} = (n+1)x + n | PROVED |
| Bounded: m = 3 (all n); m = 4, n ≤ 4; m = 5, 6 with n = 1 | PROVED |
| Unbounded: m = 4, n ≥ 5; m = 5, 6 with n ≥ 2 (equality case (5,2) included); all m ≥ 7 | PROVED |

So the authors' expectation is right for most parameters and wrong for finitely many families. Each fixed (m,n) is a
sentence of real-closed-field arithmetic. The proof gives one criterion for all of them: one coordinate goes to
infinity, m − 2 coordinates sit at the maximiser ξ_n, and the last coordinate absorbs the product.

Known vs new: no answer found in the literature (searched: arXiv:2601.00916 v1–v3 and web search for the Damascus
inequality). The paper's other open items (the monotonicity Conjecture 5.5 for m = 3 and question (iii)) are not
addressed here.

Files: `Proofs.md` (statement, proof, explicit table), `verify.cpp` (build:
`g++ -O3 -std=c++17 -o verify verify.cpp && ./verify`), `verify_output.txt`.

Credits: the question is due to C. Sujsuntinukul and C. Chesneau. The Damascus inequality is due to F. M. Dannan.
