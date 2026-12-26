# Frankl-complete families and the local frequency criterion

**Status:** written proofs, by hand, not independently audited. **Frankl's union-closed sets conjecture remains open.**

Let K be a family of subsets of a finite set Y. For a random subset X of Y, let c_i be the probability, given i ∈ X, that some member of K inside X contains i. K is *Frankl-complete* if every finite union-closed family containing K has an element of Y in at least half of its members. X. Bai (doi 10.5281/zenodo.25519906, December 2026) proved that c_i ≥ 1/3 for all i is enough, and remarked that a criterion with 1/4 would be interesting. Let θ be the best constant in this criterion.

| # | Statement | Status |
|---|---|---|
| Thm A | θ ≥ 0.303, so the criterion with 1/4 is false. Example: the rows and columns of a 3 × 5 grid have c_i = 19/64 for every cell and are not Frankl-complete. | proved |
| Thm B | θ ≤ 1/3 − 1/40000, so 1/3 is not the best constant either. Equal weights cannot show this (Bai); two different weights do. | proved, using Bai's weight criterion |
| Cor C | Frankl's conjecture holds for a union-closed family that itself satisfies c_i ≥ 1/3 − 1/40000 for all i. | proved, from Thm B |

**Idea for Theorem A.** In a grid the lines through a point are independent, so both c_i and the balance of the natural test families are explicit products and sums. By symmetry the test families add up to a negative balance at every cell.

**Idea for Theorem B.** If equal weights fail at an element i, stability in the edge-isoperimetric inequality gives elements a and b such that, up to small errors, members containing i also contain a, and {i,a,b} ⊆ X forces i to be covered. Then a or b has room to spare in its own inequality and can be given a slightly larger weight.

See [Proof.md](Proof.md) for the proofs, open questions and credits. Bai's Question 11.3, which counts members of K instead of covered sets, is not answered here.
